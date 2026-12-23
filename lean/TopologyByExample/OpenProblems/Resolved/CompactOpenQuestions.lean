/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Pi.Bounds
public import TopologyByExample.OpenProblems.CompactOpenQuestions
public import TopologyByExample.Spaces.DeletedRatNiemytzkiHomeomorphisms
public import TopologyByExample.Spaces.RudinBoxHomeomorphisms
public import TopologyByExample.Spaces.SeqCompactCorkscrewHomeomorphisms
public import TopologyByExample.Spaces.TinyBundle018
public import TopologyByExample.Theorems.Consolidated.CompactOpen
import TopologyByExample.Spaces.CollapsedErdosInfinityHomeomorphisms
import TopologyByExample.Spaces.CompleteErdosHomeomorphisms
import TopologyByExample.Spaces.DuncanSpaceHomeomorphisms
import TopologyByExample.Spaces.ErdosNormExtensionHomeomorphisms
import TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.CompactOpen
import TopologyByExample.Theorems.HomeomorphismGroupExamples3

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.CompactOpenQuestions`

Consolidated from 20 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ErdosInversion.lean
section _Consolidated_001

/-!
# Compact-open inversion on the two Erdős spaces

Ordinary Erdős space is homogeneous by translation and meagre in itself. For complete
Erdős space it suffices to find one orbit escaping compact sets in every neighbourhood.
The proofs are `TopologyByExample.ErdosSpace.not_compactOpenHomeoGroup` and
`TopologyByExample.CompleteErdos.not_compactOpenHomeoGroup`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.ErdosInversion

open CompactOpenQuestions

/-- TBE-OP-5974. Inversion fails on the homeomorphisms of rational Erdős space. -/
public theorem op5974 : ¬ CompactOpenGroupErdosSpace :=
  ErdosSpace.not_compactOpenHomeoGroup

/-- TBE-OP-5964. Inversion also fails on the homeomorphisms of complete Erdős space. -/
public theorem op5964 : ¬ CompactOpenGroupCompleteErdosSpace :=
  CompleteErdos.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.ErdosInversion

end _Consolidated_001

-- Source: KnasterRudinBouquetCompactOpen.lean
section _Consolidated_002

/-!
# Compact-open inversion fails on the Knaster–Kuratowski bouquets

In the Knaster–Kuratowski bouquet `B(D)` over a space `D`, each petal is a copy of the
Knaster–Kuratowski fan without its apex and base point, open in `B(D)`. Write the points of a
petal as pairs `(c, y)`: `c` a point of the Cantor set naming the leg and `y` the height, so that
the distance to the apex is `1 / 2 - y`. The similarity `t ↦ (1 / 9)^m t + β` of the Cantor set
fixing `1 / 4` carries endpoints of deleted intervals to endpoints, so in the cylinder it maps
`[0, 1]` onto one can shrink the legs over the left third of the cylinder by a factor `3`
towards its left end, and stretch them back. This yields a *hotel* on two petals `a` and `b`:
on petal `a` the legs over the left third of the cylinder are shrunk, which empties the legs
over a subcylinder containing `1 / 4`; these are filled by the same legs of petal `b`, whose
remaining legs in the cylinder are stretched to fill the gap. Heights are kept and nothing near
the base point moves, so the hotel extends by the identity to a homeomorphism of `B(D)`.

A compact set of `B(D)` meets only finitely many petals outside a small ball around the apex
and away from the base points, and a compact-open neighbourhood of the identity only asks the
points of petal `a` near the leg over `1 / 4` to move a little. Taking `b` outside these finitely
many petals and `m` large, the hotel lies in any given compact-open neighbourhood of the
identity, while its inverse moves the point at an irrational height over `1 / 4` on petal `a` to
petal `b`. So inversion is discontinuous whenever `D` is infinite
(`TopologyByExample.OpenProblems.Solutions.KnasterBouquetInversion.not_compactOpenHomeoGroup`);
the answer to TBE-OP-5995 is the case of Rudin's Dowker space.

The structure of `D` plays no role: the homeomorphisms used fix every point outside two petals.
The argument is a short construction; it is not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.KnasterBouquetInversion

open KnasterKuratowski

/-! ### Similarities of the Cantor set -/

/-- The affine map `t ↦ α t + β` maps `[0, 1]` into itself and carries the Cantor set exactly
onto the part of the Cantor set in its image. -/
def IsCantorSim (α β : ℝ) : Prop :=
  0 < α ∧ 0 ≤ β ∧ α + β ≤ 1 ∧ ∀ t ∈ Icc (0 : ℝ) 1, (α * t + β ∈ cantorSet ↔ t ∈ cantorSet)

theorem isCantorSim_third : IsCantorSim (1 / 3) 0 := by
  refine ⟨by norm_num, le_rfl, by norm_num, fun t ht ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · rw [cantorSet_eq_union_halves] at h
    rcases h with ⟨s, hs, hst⟩ | ⟨s, hs, hst⟩
    · have : t = s := by linarith
      exact this ▸ hs
    · have := (cantorSet_subset_unitInterval hs).1
      linarith [ht.2]
  · rw [cantorSet_eq_union_halves]
    exact Or.inl ⟨t, h, by ring⟩

theorem isCantorSim_twoThirds : IsCantorSim (1 / 3) (2 / 3) := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun t ht ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · rw [cantorSet_eq_union_halves] at h
    rcases h with ⟨s, hs, hst⟩ | ⟨s, hs, hst⟩
    · have := (cantorSet_subset_unitInterval hs).2
      linarith [ht.1]
    · have : t = s := by linarith
      exact this ▸ hs
  · rw [cantorSet_eq_union_halves]
    exact Or.inr ⟨t, h, by ring⟩

namespace IsCantorSim

variable {α β : ℝ}

theorem mem_Icc (h : IsCantorSim α β) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    α * t + β ∈ Icc (0 : ℝ) 1 := by
  obtain ⟨hα, hβ, h1, -⟩ := h
  constructor <;> nlinarith [ht.1, ht.2]

theorem comp (h : IsCantorSim α β) {α' β' : ℝ} (h' : IsCantorSim α' β') :
    IsCantorSim (α * α') (α * β' + β) := by
  refine ⟨mul_pos h.1 h'.1, add_nonneg (mul_nonneg h.1.le h'.2.1) h.2.1, ?_, fun t ht ↦ ?_⟩
  · nlinarith [h.1, h.2.2.1, h'.2.2.1]
  · rw [show α * α' * t + (α * β' + β) = α * (α' * t + β') + β by ring]
    rw [h.2.2.2 _ (h'.mem_Icc ht), h'.2.2.2 _ ht]

/-- A similarity maps gaps of the Cantor set to gaps. -/
theorem gap (h : IsCantorSim α β) {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1)
    (hgap : ∀ s ∈ Ioo a b, s ∉ cantorSet) :
    ∀ s ∈ Ioo (α * a + β) (α * b + β), s ∉ cantorSet := by
  intro s hs hsC
  have hα := h.1
  set t := (s - β) / α with ht
  have hst : s = α * t + β := by rw [ht]; field_simp; ring
  have h1 : a < t := by rw [ht, lt_div_iff₀ hα]; linarith [hs.1]
  have h2 : t < b := by rw [ht, div_lt_iff₀ hα]; linarith [hs.2]
  refine hgap t ⟨h1, h2⟩ ((h.2.2.2 t ⟨by linarith, by linarith⟩).1 (hst ▸ hsC))

/-- A similarity preserves the endpoints of the deleted intervals inside `(0, 1)`. -/
theorem mem_endpoints_iff (h : IsCantorSim α β) {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) :
    α * t + β ∈ endpoints ↔ t ∈ endpoints := by
  obtain ⟨hα, hβ, h1, hC⟩ := h
  have hI : t ∈ Icc (0 : ℝ) 1 := Ioo_subset_Icc_self ht
  constructor
  · rintro ⟨hc, ⟨d, hd, hd1, hgap⟩ | ⟨d, hd0, hd, hgap⟩⟩
    · refine ⟨(hC t hI).1 hc, Or.inl ⟨min ((d - β) / α) 1, lt_min ?_ ht.2, min_le_right _ _,
        disjoint_left.2 fun s hs hsC ↦ ?_⟩⟩
      · rw [lt_div_iff₀ hα]; linarith
      · have hs1 : s ≤ 1 := (hs.2.trans_le (min_le_right _ _)).le
        have hs2 : α * s + β < d := by
          have := hs.2.trans_le (min_le_left _ _)
          rw [lt_div_iff₀ hα] at this; linarith
        refine disjoint_left.1 hgap ⟨by nlinarith [hs.1], hs2⟩
          ((hC s ⟨by linarith [hs.1, ht.1], hs1⟩).2 hsC)
    · refine ⟨(hC t hI).1 hc, Or.inr ⟨max ((d - β) / α) 0, le_max_right _ _, max_lt ?_ ht.1,
        disjoint_left.2 fun s hs hsC ↦ ?_⟩⟩
      · rw [div_lt_iff₀ hα]; linarith
      · have hs0 : 0 ≤ s := ((le_max_right _ _).trans_lt hs.1).le
        have hs2 : d < α * s + β := by
          have := (le_max_left _ _).trans_lt hs.1
          rw [div_lt_iff₀ hα] at this; linarith
        refine disjoint_left.1 hgap ⟨hs2, by nlinarith [hs.2]⟩
          ((hC s ⟨hs0, by linarith [hs.2, ht.2]⟩).2 hsC)
  · rintro ⟨hc, ⟨d, hd, hd1, hgap⟩ | ⟨d, hd0, hd, hgap⟩⟩
    · refine ⟨(hC t hI).2 hc, Or.inl ⟨α * d + β, by nlinarith, by nlinarith, ?_⟩⟩
      exact disjoint_left.2 fun s hs hsC ↦ IsCantorSim.gap ⟨hα, hβ, h1, hC⟩ hI.1 hd1
        (fun s hs hsC ↦ disjoint_left.1 hgap hs hsC) s hs hsC
    · refine ⟨(hC t hI).2 hc, Or.inr ⟨α * d + β, by nlinarith, by nlinarith, ?_⟩⟩
      exact disjoint_left.2 fun s hs hsC ↦ IsCantorSim.gap ⟨hα, hβ, h1, hC⟩ hd0 hI.2
        (fun s hs hsC ↦ disjoint_left.1 hgap hs hsC) s hs hsC

end IsCantorSim

/-- The gap `(1 / 3, 2 / 3)` of the Cantor set. -/
theorem not_mem_cantorSet_of_mem_Ioo {s : ℝ} (hs : s ∈ Ioo (1 / 3 : ℝ) (2 / 3)) :
    s ∉ cantorSet := by
  intro h
  rw [cantorSet_eq_union_halves] at h
  rcases h with ⟨t, ht, rfl⟩ | ⟨t, ht, rfl⟩
  · linarith [hs.1, (cantorSet_subset_unitInterval ht).2]
  · linarith [hs.2, (cantorSet_subset_unitInterval ht).1]

/-- The gap `(1 / 9, 2 / 9)` of the Cantor set. -/
theorem not_mem_cantorSet_of_mem_Ioo' {s : ℝ} (hs : s ∈ Ioo (1 / 9 : ℝ) (2 / 9)) :
    s ∉ cantorSet :=
  isCantorSim_third.gap (a := 1 / 3) (b := 2 / 3) (by norm_num) (by norm_num)
    (fun _ h ↦ not_mem_cantorSet_of_mem_Ioo h) s (by norm_num at hs ⊢; exact hs)

/-- Arbitrarily small similarities fixing `1 / 4`, with a gap of the Cantor set just to the
left of their image. -/
theorem exists_isCantorSim (n : ℕ) : ∃ α β, IsCantorSim α β ∧ α / 4 + β = 1 / 4 ∧
    α = (1 / 9) ^ (n + 1) ∧ ∀ s ∈ Ioo (β - α) β, s ∉ cantorSet := by
  have hT : IsCantorSim (1 / 9) (2 / 9) := by
    have := isCantorSim_third.comp isCantorSim_twoThirds
    norm_num at this ⊢
    exact this
  induction n with
  | zero =>
    exact ⟨1 / 9, 2 / 9, hT, by norm_num, by norm_num, fun s hs ↦
      not_mem_cantorSet_of_mem_Ioo' (by norm_num at hs ⊢; exact hs)⟩
  | succ n ih =>
    obtain ⟨α, β, h, hfix, hα, -⟩ := ih
    refine ⟨α * (1 / 9), α * (2 / 9) + β, h.comp hT, by linarith, by rw [hα]; ring, ?_⟩
    have := h.gap (a := 1 / 9) (b := 2 / 9) (by norm_num) (by norm_num)
      (fun _ h ↦ not_mem_cantorSet_of_mem_Ioo' h)
    intro s hs
    exact this s ⟨by linarith [hs.1], by linarith [hs.2]⟩


/-- Two similarities with the same offset agree on membership in the Cantor set and in the set of
endpoints at each parameter of `[0, 1)`. -/
theorem IsCantorSim.iff_of_iff {α₁ α₂ β : ℝ} (h₁ : IsCantorSim α₁ β) (h₂ : IsCantorSim α₂ β)
    {t : ℝ} (ht : t ∈ Ico (0 : ℝ) 1) :
    (α₁ * t + β ∈ cantorSet ↔ α₂ * t + β ∈ cantorSet) ∧
      (α₁ * t + β ∈ endpoints ↔ α₂ * t + β ∈ endpoints) := by
  have hI : t ∈ Icc (0 : ℝ) 1 := Ico_subset_Icc_self ht
  refine ⟨(h₁.2.2.2 t hI).trans (h₂.2.2.2 t hI).symm, ?_⟩
  rcases ht.1.eq_or_lt with h0 | h0
  · subst h0; simp only [mul_zero, zero_add]
  · exact (h₁.mem_endpoints_iff ⟨h0, ht.2⟩).trans (h₂.mem_endpoints_iff ⟨h0, ht.2⟩).symm

/-- Two parameters over legs of the same kind. -/
def SameLeg (c c' : ℝ) : Prop := (c ∈ cantorSet ↔ c' ∈ cantorSet) ∧ (c ∈ endpoints ↔ c' ∈ endpoints)

theorem mem_params_of_sameLeg {c c' y : ℝ} (h : SameLeg c c') (hq : (c, y) ∈ params) :
    (c', y) ∈ params :=
  ⟨h.1.1 hq.1, hq.2.1, h.2.symm.trans hq.2.2⟩

theorem sameLeg_shrink {α β c : ℝ} (h : IsCantorSim α β) (hc : c ∈ Icc β (β + α / 3)) :
    SameLeg c (β + (c - β) / 3) := by
  have hα := h.1
  have h3 : IsCantorSim (α * (1 / 3)) β := by
    have := h.comp isCantorSim_third
    rwa [mul_zero, zero_add] at this
  set t := (c - β) / α with ht
  have hct : c = α * t + β := by rw [ht]; field_simp; ring
  have hc' : β + (c - β) / 3 = α * (1 / 3) * t + β := by rw [hct]; ring
  have htI : t ∈ Ico (0 : ℝ) 1 := by
    rw [ht]
    exact ⟨div_nonneg (by linarith [hc.1]) hα.le, by rw [div_lt_iff₀ hα]; linarith [hc.2]⟩
  rw [hc', hct]
  exact h.iff_of_iff h3 htI

theorem sameLeg_stretch {α β c : ℝ} (h : IsCantorSim α β) (hc : c ∈ Icc β (β + α / 9)) :
    SameLeg c (β + 3 * (c - β)) := by
  have hα := h.1
  have h3 : IsCantorSim (α * (1 / 3)) β := by
    have := h.comp isCantorSim_third
    rwa [mul_zero, zero_add] at this
  set t := 3 * (c - β) / α with ht
  have hct : c = α * (1 / 3) * t + β := by rw [ht]; field_simp; ring
  have hc' : β + 3 * (c - β) = α * t + β := by rw [ht]; field_simp; ring
  have htI : t ∈ Ico (0 : ℝ) 1 := by
    rw [ht]
    exact ⟨div_nonneg (by linarith [hc.1]) hα.le, by rw [div_lt_iff₀ hα]; linarith [hc.2]⟩
  rw [hc', hct]
  obtain ⟨h₁, h₂⟩ := h.iff_of_iff h3 htI
  exact ⟨h₁.symm, h₂.symm⟩

/-- The point `1` lies in the Cantor set. -/
theorem one_mem_cantorSet : (1 : ℝ) ∈ cantorSet := by
  refine mem_iInter.2 fun n ↦ ?_
  induction n with
  | zero => exact ⟨zero_le_one, le_rfl⟩
  | succ n ih => exact Or.inr ⟨1, ih, by norm_num⟩

/-- The point `1 / 4` of the Cantor set is not an endpoint of a deleted interval. -/
theorem quarter_not_mem_endpoints : (1 / 4 : ℝ) ∉ endpoints := by
  have key : ∀ ε > 0, ∃ a b, a ∈ cantorSet ∧ b ∈ cantorSet ∧ a < 1 / 4 ∧ 1 / 4 - a < ε ∧
      1 / 4 < b ∧ b - 1 / 4 < ε := by
    intro ε hε
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 9 : ℝ) < 1)
    obtain ⟨α, β, h, hfix, hα, -⟩ := exists_isCantorSim n
    have hlt : α < ε := hα ▸ lt_of_le_of_lt (pow_le_pow_of_le_one (by norm_num) (by norm_num)
      (Nat.le_succ n)) hn
    have h0 := (h.2.2.2 0 ⟨le_rfl, zero_le_one⟩).2 zero_mem_cantorSet
    have h1 := (h.2.2.2 1 ⟨zero_le_one, le_rfl⟩).2 one_mem_cantorSet
    refine ⟨α * 0 + β, α * 1 + β, h0, h1, ?_, ?_, ?_, ?_⟩ <;> nlinarith [h.1]
  rintro ⟨-, ⟨d, hd, -, hgap⟩ | ⟨d, -, hd, hgap⟩⟩
  · obtain ⟨-, b, -, hb, -, -, hb1, hb2⟩ := key (d - 1 / 4) (by linarith)
    exact disjoint_left.1 hgap ⟨hb1, by linarith⟩ hb
  · obtain ⟨a, -, ha, -, ha1, ha2, -⟩ := key (1 / 4 - d) (by linarith)
    exact disjoint_left.1 hgap ⟨by linarith, ha1⟩ ha


/-! ### Leg coordinates on the doubly punctured fan -/

open KnasterDowkerBouquet (KInner kApex kBase)

/-- The point at height `y` over `c` lies at distance `1 / 2 - y` from the apex. -/
theorem dist_legPoint_apex {c y : ℝ} (hc : c ∈ Icc (0 : ℝ) 1) (hy : y ≤ 1 / 2) :
    dist (legPoint (c, y)) KnasterKuratowski.apex = 1 / 2 - y := by
  refine le_antisymm (dist_legPoint_apex_le hc hy) ?_
  rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  refine le_trans ?_ (le_max_right _ _)
  simp only [legPoint, KnasterKuratowski.apex]
  rw [abs_of_nonpos (by linarith)]
  linarith

/-- The parameters `(c, y)` of a point of the doubly punctured fan. -/
def par (z : KInner) : ℝ × ℝ := legParam z.val.val

theorem mem_puncturedFan (z : KInner) : z.val.val ∈ puncturedFan := by
  rcases z.val.property with h | h
  · exact absurd (Subtype.ext h) z.property.1
  · exact h

theorem par_mem (z : KInner) : par z ∈ params := (mem_puncturedFan_iff.1 (mem_puncturedFan z)).2

theorem legPoint_par (z : KInner) : legPoint (par z) = z.val.val :=
  legPoint_legParam (mem_puncturedFan_iff.1 (mem_puncturedFan z)).1

theorem continuous_par : Continuous par :=
  continuousOn_legParam.comp_continuous (continuous_subtypeVal.comp continuous_subtypeVal)
    fun z ↦ (mem_puncturedFan_iff.1 (mem_puncturedFan z)).1

/-- The point of the doubly punctured fan with given parameters. -/
def mkInner (q : ℝ × ℝ) (hq : q ∈ params) (hb : q ≠ baseParam.val) : KInner :=
  ⟨toFan ⟨q, hq⟩, fun h ↦ by
    have : toFan ⟨q, hq⟩ ∈ range toFan := mem_range_self _
    rw [range_toFan] at this
    exact this h, fun h ↦ hb (congrArg Subtype.val (isEmbedding_toFan.injective h))⟩

@[simp]
theorem mkInner_val (q : ℝ × ℝ) (hq hb) : (mkInner q hq hb).val.val = legPoint q := rfl

@[simp]
theorem par_mkInner (q : ℝ × ℝ) (hq hb) : par (mkInner q hq hb) = q :=
  legParam_legPoint (snd_ne_of_mem_params hq)

theorem mkInner_par (z : KInner) (hb) : mkInner (par z) (par_mem z) hb = z :=
  Subtype.ext (Subtype.ext (legPoint_par z))

/-- The distance to the apex depends only on the height. -/
theorem dist_kApex (z : KInner) : dist z.val kApex = 1 / 2 - (par z).2 := by
  rw [Subtype.dist_eq, ← legPoint_par z]
  have h := par_mem z
  exact dist_legPoint_apex (cantorSet_subset_unitInterval h.1) (snd_lt_of_mem_params h).le

/-- Points at the same height are at most as far apart as their legs. -/
theorem dist_le_of_snd_eq {z w : KInner} (h : (par z).2 = (par w).2) :
    dist z.val w.val ≤ |(par z).1 - (par w).1| := by
  rw [Subtype.dist_eq, ← legPoint_par z, ← legPoint_par w, Prod.dist_eq, Real.dist_eq,
    Real.dist_eq]
  have hy := (par_mem z).2.1
  simp only [legPoint, h, sub_self, abs_zero]
  refine max_le ?_ (abs_nonneg _)
  rw [show (par z).1 * (1 - 2 * (par w).2) + (par w).2 - ((par w).1 * (1 - 2 * (par w).2) +
    (par w).2) = ((par z).1 - (par w).1) * (1 - 2 * (par w).2) by ring, abs_mul]
  rw [← h]
  have h1 : |1 - 2 * (par z).2| ≤ 1 := abs_le.2 ⟨by linarith [hy.2], by linarith [hy.1]⟩
  nlinarith [abs_nonneg ((par z).1 - (par w).1)]

/-- The points of the doubly punctured fan whose legs lie over `[a, b]`. -/
def legRegion (a b : ℝ) : Set KInner := {z | (par z).1 ∈ Icc a b}

/-- A region of legs bounded by gaps of the Cantor set is clopen. -/
theorem isClopen_legRegion {a' a b b' : ℝ} (ha : a' < a) (hb : b < b')
    (hga : ∀ s ∈ Ioo a' a, s ∉ cantorSet) (hgb : ∀ s ∈ Ioo b b', s ∉ cantorSet) :
    IsClopen (legRegion a b) := by
  have hc : Continuous fun z ↦ (par z).1 := continuous_fst.comp continuous_par
  refine ⟨isClosed_Icc.preimage hc, ?_⟩
  have : legRegion a b = (fun z ↦ (par z).1) ⁻¹' Ioo a' b' := by
    ext z
    have hz := (par_mem z).1
    simp only [legRegion, mem_preimage, mem_Icc, mem_Ioo]
    change (par z).1 ∈ Icc a b ↔ _
    rw [mem_Icc]
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨by linarith, by linarith⟩
    · rintro ⟨h1, h2⟩
      refine ⟨not_lt.1 fun h ↦ hga _ ⟨h1, h⟩ hz, not_lt.1 fun h ↦ hgb _ ⟨h, h2⟩ hz⟩
  rw [this]
  exact isOpen_Ioo.preimage hc

open scoped Classical in
/-- Move the legs over `[a, b]` by `f`, keeping heights; other points are fixed. -/
def moveLeg (f : ℝ → ℝ) (a b : ℝ) (z : KInner) : KInner :=
  if h : (par z).1 ∈ Icc a b ∧ (f (par z).1, (par z).2) ∈ params ∧
      (f (par z).1, (par z).2) ≠ baseParam.val then mkInner _ h.2.1 h.2.2 else z

theorem moveLeg_of_not_mem {f : ℝ → ℝ} {a b : ℝ} {z : KInner} (hz : z ∉ legRegion a b) :
    moveLeg f a b z = z := by
  rw [moveLeg, dite_eq_right fun h ↦ hz h.1]

theorem par_moveLeg_of_mem {f : ℝ → ℝ} {a b : ℝ} {z : KInner} (hz : z ∈ legRegion a b)
    (hq : (f (par z).1, (par z).2) ∈ params) (hb : (f (par z).1, (par z).2) ≠ baseParam.val) :
    par (moveLeg f a b z) = (f (par z).1, (par z).2) := by
  rw [moveLeg, dite_eq_left ⟨hz, hq, hb⟩, par_mkInner]

theorem snd_par_moveLeg (f : ℝ → ℝ) (a b : ℝ) (z : KInner) :
    (par (moveLeg f a b z)).2 = (par z).2 := by
  unfold moveLeg
  split_ifs with h
  · rw [par_mkInner]
  · rfl

theorem dist_kApex_moveLeg (f : ℝ → ℝ) (a b : ℝ) (z : KInner) :
    dist (moveLeg f a b z).val kApex = dist z.val kApex := by
  rw [dist_kApex, dist_kApex, snd_par_moveLeg]

theorem continuous_moveLeg {f : ℝ → ℝ} (hf : Continuous f) {a b : ℝ}
    (hR : IsClopen (legRegion a b))
    (hok : ∀ z ∈ legRegion a b, (f (par z).1, (par z).2) ∈ params ∧
      (f (par z).1, (par z).2) ≠ baseParam.val) :
    Continuous (moveLeg f a b) := by
  have hind : IsInducing fun z : KInner ↦ z.val.val :=
    IsEmbedding.subtypeVal.isInducing.comp IsEmbedding.subtypeVal.isInducing
  refine hind.continuous_iff.2 ?_
  classical
  have heq : (fun z : KInner ↦ (moveLeg f a b z).val.val) = fun z ↦
      if z ∈ legRegion a b then legPoint (f (par z).1, (par z).2) else z.val.val := by
    funext z
    split_ifs with hz
    · rw [moveLeg, dite_eq_left ⟨hz, hok z hz⟩, mkInner_val]
    · rw [moveLeg_of_not_mem hz]
  change Continuous fun z : KInner ↦ (moveLeg f a b z).val.val
  rw [heq]
  refine Continuous.if (fun z hz ↦ ?_) ?_ (continuous_subtypeVal.comp continuous_subtypeVal)
  · rw [show {x | x ∈ legRegion a b} = legRegion a b from rfl, hR.frontier_eq] at hz
    exact hz.elim
  · exact continuous_legPoint.comp ((hf.comp (continuous_fst.comp continuous_par)).prodMk
      (continuous_snd.comp continuous_par))


theorem par_injective : Function.Injective par := fun z w h ↦
  Subtype.ext (Subtype.ext (by rw [← legPoint_par z, ← legPoint_par w, h]))

/-! ### The hotel

Over the legs in a small Cantor cylinder near `1 / 4`, one petal is shrunk towards the left end
of the cylinder, freeing the legs over a subcylinder containing `1 / 4`; these are filled by the
same legs of a second petal, whose remaining legs are stretched to close the gap. -/

/-- Data for a hotel: a small similarity of the Cantor set fixing `1 / 4`, with a gap just to the
left of its image, far from the leg of the base point. -/
structure Hotel (α β : ℝ) : Prop where
  sim : IsCantorSim α β
  fix : α / 4 + β = 1 / 4
  gapLeft : ∀ s ∈ Ioo (β - α) β, s ∉ cantorSet
  far : 2 * α < |baseParam.val.1 - 1 / 4|

namespace Hotel

variable {α β : ℝ}

/-- Shrink the legs towards `β` by a factor `3`. -/
def shrink (β c : ℝ) : ℝ := β + (c - β) / 3

/-- Stretch the legs away from `β` by a factor `3`. -/
def stretch (β c : ℝ) : ℝ := β + 3 * (c - β)

/-- The shrinking petal map. -/
def lam (α β : ℝ) : KInner → KInner := moveLeg (shrink β) β (β + α / 3)

/-- The stretching petal map. -/
def rho (α β : ℝ) : KInner → KInner := moveLeg (stretch β) β (β + α / 9)

/-- The legs moved by `lam`. -/
abbrev big (α β : ℝ) : Set KInner := legRegion β (β + α / 3)

/-- The legs moved by `rho`. -/
abbrev inner (α β : ℝ) : Set KInner := legRegion β (β + α / 9)

/-- The legs exchanged between the petals. -/
abbrev vac (α β : ℝ) : Set KInner := legRegion (β + 2 * α / 9) (β + α / 3)

theorem gap13 (H : Hotel α β) : ∀ s ∈ Ioo (β + α / 3) (β + 2 * α / 3), s ∉ cantorSet := by
  have := H.sim.gap (a := 1 / 3) (b := 2 / 3) (by norm_num) (by norm_num)
    (fun _ h ↦ not_mem_cantorSet_of_mem_Ioo h)
  intro s hs
  exact this s ⟨by linarith [hs.1], by linarith [hs.2]⟩

theorem gap19 (H : Hotel α β) : ∀ s ∈ Ioo (β + α / 9) (β + 2 * α / 9), s ∉ cantorSet := by
  have := H.sim.gap (a := 1 / 9) (b := 2 / 9) (by norm_num) (by norm_num)
    (fun _ h ↦ not_mem_cantorSet_of_mem_Ioo' h)
  intro s hs
  exact this s ⟨by linarith [hs.1], by linarith [hs.2]⟩

theorem isClopen_big (H : Hotel α β) : IsClopen (big α β) :=
  isClopen_legRegion (a' := β - α) (b' := β + 2 * α / 3) (by linarith [H.sim.1])
    (by linarith [H.sim.1]) H.gapLeft H.gap13

theorem isClopen_inner (H : Hotel α β) : IsClopen (inner α β) :=
  isClopen_legRegion (a' := β - α) (b' := β + 2 * α / 9) (by linarith [H.sim.1])
    (by linarith [H.sim.1]) H.gapLeft H.gap19

theorem isClopen_vac (H : Hotel α β) : IsClopen (vac α β) :=
  isClopen_legRegion (a' := β + α / 9) (b' := β + 2 * α / 3) (by linarith [H.sim.1])
    (by linarith [H.sim.1]) H.gap19 H.gap13

theorem abs_sub_quarter_le (H : Hotel α β) {c : ℝ} (hc : c ∈ Icc β (β + α)) :
    |c - 1 / 4| ≤ α := by
  have := H.fix
  exact abs_le.2 ⟨by linarith [hc.1, H.sim.1], by linarith [hc.2, H.sim.1]⟩

theorem ne_base (H : Hotel α β) {c y : ℝ} (hc : c ∈ Icc β (β + α)) :
    (c, y) ≠ baseParam.val := by
  intro h
  have h1 : c = baseParam.val.1 := congrArg Prod.fst h
  have := H.abs_sub_quarter_le hc
  rw [h1] at this
  linarith [H.far, H.sim.1]

theorem ok_lam (H : Hotel α β) (z : KInner) (hz : z ∈ big α β) :
    (shrink β (par z).1, (par z).2) ∈ params ∧ (shrink β (par z).1, (par z).2) ≠ baseParam.val :=
  ⟨mem_params_of_sameLeg (sameLeg_shrink H.sim hz) (par_mem z),
    H.ne_base ⟨by simp only [shrink]; linarith [hz.1],
      by simp only [shrink]; linarith [hz.2, H.sim.1]⟩⟩

theorem ok_rho (H : Hotel α β) (z : KInner) (hz : z ∈ inner α β) :
    (stretch β (par z).1, (par z).2) ∈ params ∧
      (stretch β (par z).1, (par z).2) ≠ baseParam.val :=
  ⟨mem_params_of_sameLeg (sameLeg_stretch H.sim hz) (par_mem z),
    H.ne_base ⟨by simp only [stretch]; linarith [hz.1],
      by simp only [stretch]; linarith [hz.2, H.sim.1]⟩⟩

theorem par_lam (H : Hotel α β) {z : KInner} (hz : z ∈ big α β) :
    par (lam α β z) = (shrink β (par z).1, (par z).2) :=
  par_moveLeg_of_mem hz (H.ok_lam z hz).1 (H.ok_lam z hz).2

theorem par_rho (H : Hotel α β) {z : KInner} (hz : z ∈ inner α β) :
    par (rho α β z) = (stretch β (par z).1, (par z).2) :=
  par_moveLeg_of_mem hz (H.ok_rho z hz).1 (H.ok_rho z hz).2

theorem lam_mem (H : Hotel α β) {z : KInner} (hz : z ∈ big α β) : lam α β z ∈ inner α β := by
  have h := H.par_lam hz
  change (par (lam α β z)).1 ∈ Icc β (β + α / 9)
  rw [h]
  exact ⟨by simp only [shrink]; linarith [hz.1], by simp only [shrink]; linarith [hz.2]⟩

theorem rho_mem (H : Hotel α β) {z : KInner} (hz : z ∈ inner α β) : rho α β z ∈ big α β := by
  have h := H.par_rho hz
  change (par (rho α β z)).1 ∈ Icc β (β + α / 3)
  rw [h]
  exact ⟨by simp only [stretch]; linarith [hz.1], by simp only [stretch]; linarith [hz.2]⟩

theorem rho_lam (H : Hotel α β) {z : KInner} (hz : z ∈ big α β) : rho α β (lam α β z) = z := by
  apply par_injective
  rw [H.par_rho (H.lam_mem hz), H.par_lam hz]
  ext
  · simp only [stretch, shrink]; ring
  · rfl

theorem lam_rho (H : Hotel α β) {z : KInner} (hz : z ∈ inner α β) : lam α β (rho α β z) = z := by
  apply par_injective
  rw [H.par_lam (H.rho_mem hz), H.par_rho hz]
  ext
  · simp only [stretch, shrink]; ring
  · rfl

theorem lam_of_not_mem {z : KInner} (hz : z ∉ big α β) : lam α β z = z := moveLeg_of_not_mem hz

theorem rho_of_not_mem {z : KInner} (hz : z ∉ inner α β) : rho α β z = z :=
  moveLeg_of_not_mem hz

theorem mem_big_iff (H : Hotel α β) {z : KInner} :
    z ∈ big α β ↔ z ∈ inner α β ∨ z ∈ vac α β := by
  have hα := H.sim.1
  constructor
  · intro hz
    by_cases h : (par z).1 ≤ β + α / 9
    · exact Or.inl ⟨hz.1, h⟩
    · refine Or.inr ⟨not_lt.1 fun h' ↦ H.gap19 _ ⟨not_le.1 h, h'⟩ (par_mem z).1, hz.2⟩
  · rintro (hz | hz)
    · exact ⟨hz.1, by linarith [hz.2]⟩
    · exact ⟨by linarith [hz.1], hz.2⟩

theorem not_mem_vac_of_mem_inner (H : Hotel α β) {z : KInner} (hz : z ∈ inner α β) :
    z ∉ vac α β := fun h ↦ by
  have h1 : (par z).1 ≤ β + α / 9 := hz.2
  have h2 : β + 2 * α / 9 ≤ (par z).1 := h.1
  linarith [H.sim.1]

theorem continuous_lam (H : Hotel α β) : Continuous (lam α β) :=
  continuous_moveLeg (by unfold shrink; fun_prop) H.isClopen_big H.ok_lam

theorem continuous_rho (H : Hotel α β) : Continuous (rho α β) :=
  continuous_moveLeg (by unfold stretch; fun_prop) H.isClopen_inner H.ok_rho

theorem dist_lam_le (H : Hotel α β) (z : KInner) : dist (lam α β z).val z.val ≤ α := by
  by_cases hz : z ∈ big α β
  · refine (dist_le_of_snd_eq (by rw [H.par_lam hz])).trans ?_
    rw [H.par_lam hz]
    simp only [shrink]
    rw [abs_le]
    constructor <;> linarith [hz.1, hz.2, H.sim.1]
  · rw [lam_of_not_mem hz, dist_self]
    exact H.sim.1.le

open scoped Classical in
/-- The hotel on the two petals, tagged `true` and `false`. -/
def toFun (α β : ℝ) (p : Bool × KInner) : Bool × KInner :=
  if p.1 then (true, lam α β p.2) else if p.2 ∈ vac α β then (true, p.2) else (false, rho α β p.2)

/-- Exchange the two petals. -/
def swap (p : Bool × KInner) : Bool × KInner := (!p.1, p.2)

theorem toFun_true (z : KInner) : toFun α β (true, z) = (true, lam α β z) := by
  simp only [toFun, ↓reduceIte]

open scoped Classical in
theorem toFun_false (z : KInner) : toFun α β (false, z) =
    if z ∈ vac α β then (true, z) else (false, rho α β z) := by
  simp only [toFun, Bool.false_eq_true, ↓reduceIte]

open scoped Classical in
theorem toFun_swap_toFun_swap (H : Hotel α β) (p : Bool × KInner) :
    toFun α β (swap (toFun α β (swap p))) = p := by
  obtain ⟨b, w⟩ := p
  cases b with
  | true =>
    simp only [swap, Bool.not_true, toFun_false]
    by_cases hw : w ∈ vac α β
    · rw [ite_eq_left hw]
      simp only [Bool.not_true, toFun_false, hw, ↓reduceIte]
    · rw [ite_eq_right hw]
      simp only [Bool.not_false, toFun_true]
      by_cases hi : w ∈ inner α β
      · rw [H.lam_rho hi]
      · have hb : w ∉ big α β := fun h ↦ (H.mem_big_iff.1 h).elim hi hw
        rw [rho_of_not_mem hi, lam_of_not_mem hb]
  | false =>
    simp only [swap, Bool.not_false, toFun_true, Bool.not_true, toFun_false]
    by_cases hb : w ∈ big α β
    · rw [ite_eq_right (H.not_mem_vac_of_mem_inner (H.lam_mem hb)), H.rho_lam hb]
    · rw [lam_of_not_mem hb, ite_eq_right fun h ↦ hb (H.mem_big_iff.2 (Or.inr h)),
        rho_of_not_mem fun h ↦ hb (H.mem_big_iff.2 (Or.inl h))]

theorem continuous_swap : Continuous swap := by
  unfold swap
  exact ((continuous_of_discreteTopology (f := fun b : Bool ↦ !b)).comp continuous_fst).prodMk
    continuous_snd

open scoped Classical in
theorem continuous_toFun (H : Hotel α β) : Continuous (toFun α β) := by
  refine continuous_prod_of_discrete_left.2 fun b ↦ ?_
  cases b with
  | true =>
    simp only [toFun_true]
    exact continuous_const.prodMk H.continuous_lam
  | false =>
    simp only [toFun_false]
    refine Continuous.if (fun z hz ↦ ?_) (continuous_const.prodMk continuous_id)
      (continuous_const.prodMk H.continuous_rho)
    rw [show {x | x ∈ vac α β} = vac α β from rfl, H.isClopen_vac.frontier_eq] at hz
    exact hz.elim

/-- The hotel, as a homeomorphism of the two petals. -/
def homeo (H : Hotel α β) : Bool × KInner ≃ₜ Bool × KInner where
  toFun := toFun α β
  invFun := swap ∘ toFun α β ∘ swap
  left_inv p := by
    have h := H.toFun_swap_toFun_swap (swap p)
    simp only [Function.comp_apply]
    have hs : ∀ q, swap (swap q) = q := fun q ↦ by simp only [swap, Bool.not_not, Prod.mk.eta]
    rw [hs] at h
    rw [h, hs]
  right_inv p := H.toFun_swap_toFun_swap p
  continuous_toFun := H.continuous_toFun
  continuous_invFun := continuous_swap.comp (H.continuous_toFun.comp continuous_swap)

end Hotel


/-! ### Extending a change of two petals to the bouquet -/

section Extension

open KnasterDowkerBouquet (petal base)

variable {D : Type*} [TopologicalSpace D]

/-- The petals over `a` (tag `true`) and `b` (tag `false`). -/
def emb (a b : D) (p : Bool × KInner) : KnasterDowkerBouquet D := petal (cond p.1 a b) p.2

theorem continuous_emb (a b : D) : Continuous (emb a b) :=
  continuous_prod_of_discrete_left.2 fun c ↦ KnasterDowkerBouquet.continuous_petal (cond c a b)

open scoped Classical in
/-- Apply `Θ` to the petals over `a` and `b`, and fix every other point. -/
def ext (Θ : Bool × KInner → Bool × KInner) (a b : D) :
    KnasterDowkerBouquet D → KnasterDowkerBouquet D
  | .apex => .apex
  | .base d => .base d
  | .petal d z => if d = a then emb a b (Θ (true, z)) else if d = b then emb a b (Θ (false, z))
      else petal d z

variable {Θ : Bool × KInner → Bool × KInner} {a b : D}

omit [TopologicalSpace D] in
theorem ext_emb (hab : a ≠ b) (p : Bool × KInner) : ext Θ a b (emb a b p) = emb a b (Θ p) := by
  obtain ⟨c, w⟩ := p
  cases c with
  | true => simp only [ext, emb, cond_eq_ite, ↓reduceIte]
  | false => simp only [ext, emb, cond_eq_ite, Bool.false_eq_true, ↓reduceIte, hab.symm]

omit [TopologicalSpace D] in
theorem ext_petal_of_ne {d : D} (ha : d ≠ a) (hb : d ≠ b) (z : KInner) :
    ext Θ a b (petal d z) = petal d z := by
  simp only [ext, ha, ↓reduceIte, hb]

omit [TopologicalSpace D] in
theorem ext_petal_eq (hab : a ≠ b) (d : D) (z : KInner) :
    (d = a ∧ ext Θ a b (petal d z) = emb a b (Θ (true, z))) ∨
      (d = b ∧ ext Θ a b (petal d z) = emb a b (Θ (false, z))) ∨
      (d ≠ a ∧ d ≠ b ∧ ext Θ a b (petal d z) = petal d z) := by
  by_cases ha : d = a
  · subst ha
    exact Or.inl ⟨rfl, ext_emb (Θ := Θ) hab (true, z)⟩
  · by_cases hb : d = b
    · subst hb
      exact Or.inr (Or.inl ⟨rfl, ext_emb (Θ := Θ) hab (false, z)⟩)
    · exact Or.inr (Or.inr ⟨ha, hb, ext_petal_of_ne ha hb z⟩)

theorem continuous_ext (hab : a ≠ b) (hΘ : Continuous Θ)
    (hdist : ∀ p, dist (Θ p).2.val kApex = dist p.2.val kApex)
    (hbase : ∃ ε > 0, ∀ p : Bool × KInner, dist p.2.val kBase < ε → Θ p = p) :
    Continuous (ext Θ a b) := by
  obtain ⟨ε, hε, hfix⟩ := hbase
  have hpet : ∀ d, Continuous fun z ↦ ext Θ a b (petal d z) := by
    intro d
    by_cases ha : d = a
    · subst ha
      rw [show (fun z ↦ ext Θ d b (petal d z)) = fun z ↦ emb d b (Θ (true, z)) from
        funext fun z ↦ ext_emb hab (true, z)]
      exact (continuous_emb _ _).comp (hΘ.comp (continuous_const.prodMk continuous_id))
    · by_cases hb : d = b
      · subst hb
        rw [show (fun z ↦ ext Θ a d (petal d z)) = fun z ↦ emb a d (Θ (false, z)) from
          funext fun z ↦ ext_emb hab (false, z)]
        exact (continuous_emb _ _).comp (hΘ.comp (continuous_const.prodMk continuous_id))
      · rw [show (fun z ↦ ext Θ a b (petal d z)) = petal d from
          funext fun z ↦ ext_petal_of_ne ha hb z]
        exact KnasterDowkerBouquet.continuous_petal d
  have hdist' : ∀ d z, ∃ d' w, ext Θ a b (petal d z) = petal d' w ∧
      dist w.val kApex = dist z.val kApex := by
    intro d z
    rcases ext_petal_eq (Θ := Θ) hab d z with ⟨-, h⟩ | ⟨-, h⟩ | ⟨-, -, h⟩
    · exact ⟨_, _, h, hdist _⟩
    · exact ⟨_, _, h, hdist _⟩
    · exact ⟨d, z, h, rfl⟩
  have hnear : ∀ d z, dist z.val kBase < ε → ext Θ a b (petal d z) = petal d z := by
    intro d z hz
    rcases ext_petal_eq (Θ := Θ) hab d z with ⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨-, -, h⟩
    · rw [h, hfix _ hz]; simp only [emb, cond_eq_ite, ↓reduceIte]
    · rw [h, hfix _ hz]; simp only [emb, cond_eq_ite, Bool.false_eq_true, ↓reduceIte]
    · exact h
  refine continuous_def.2 fun U hU ↦ ⟨fun hap ↦ ?_, fun d hd ↦ ?_, fun d ↦ ?_⟩
  · obtain ⟨r, hr, hU1⟩ := hU.1 hap
    refine ⟨r, hr, fun d z hz ↦ ?_⟩
    obtain ⟨d', w, h, hw⟩ := hdist' d z
    change ext Θ a b (petal d z) ∈ U
    rw [h]
    exact hU1 d' w (hw ▸ hz)
  · obtain ⟨V, hV, hdV, ε', hε', hb, hp⟩ := hU.2.1 d hd
    refine ⟨V, hV, hdV, min ε' ε, lt_min hε' hε, fun x hx ↦ hb x hx, fun x hx z hz ↦ ?_⟩
    change ext Θ a b (petal x z) ∈ U
    rw [hnear x z (hz.trans_le (min_le_right _ _))]
    exact hp x hx z (hz.trans_le (min_le_left _ _))
  · exact hU.preimage (hpet d)

/-- A homeomorphism of two petals that keeps distances to the apex and fixes a neighbourhood of
the base point extends, by the identity, to a homeomorphism of the bouquet. -/
def extHomeo (Θ : Bool × KInner ≃ₜ Bool × KInner) (hab : a ≠ b)
    (hdist : ∀ p, dist (Θ p).2.val kApex = dist p.2.val kApex)
    (hbase : ∃ ε > 0, ∀ p : Bool × KInner, dist p.2.val kBase < ε → Θ p = p) :
    KnasterDowkerBouquet D ≃ₜ KnasterDowkerBouquet D :=
  have hdist' : ∀ p, dist (Θ.symm p).2.val kApex = dist p.2.val kApex := fun p ↦ by
    rw [← hdist (Θ.symm p), Θ.apply_symm_apply]
  have hbase' : ∃ ε > 0, ∀ p : Bool × KInner, dist p.2.val kBase < ε → Θ.symm p = p := by
    obtain ⟨ε, hε, h⟩ := hbase
    exact ⟨ε, hε, fun p hp ↦ by rw [Θ.symm_apply_eq, h p hp]⟩
  have key : ∀ (Ψ : Bool × KInner ≃ₜ Bool × KInner) x,
      ext Ψ a b (ext Ψ.symm a b x) = x := by
    intro Ψ x
    cases x with
    | apex => rfl
    | base d => rfl
    | petal d z =>
      rcases ext_petal_eq (Θ := Ψ.symm) hab d z with ⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨ha, hb, h⟩
      · rw [h, ext_emb hab, Ψ.apply_symm_apply]; rfl
      · rw [h, ext_emb hab, Ψ.apply_symm_apply]; rfl
      · rw [h, ext_petal_of_ne ha hb]
  { toFun := ext Θ a b
    invFun := ext Θ.symm a b
    left_inv := fun x ↦ by simpa only [Homeomorph.symm_symm] using key Θ.symm x
    right_inv := key Θ
    continuous_toFun := continuous_ext hab Θ.continuous hdist hbase
    continuous_invFun := continuous_ext hab Θ.symm.continuous hdist' hbase' }

theorem extHomeo_symm_apply (Θ : Bool × KInner ≃ₜ Bool × KInner) (hab : a ≠ b) (hdist hbase)
    (x : KnasterDowkerBouquet D) :
    (extHomeo Θ hab hdist hbase).symm x = ext Θ.symm a b x := rfl

theorem extHomeo_apply (Θ : Bool × KInner ≃ₜ Bool × KInner) (hab : a ≠ b) (hdist hbase)
    (x : KnasterDowkerBouquet D) : extHomeo Θ hab hdist hbase x = ext Θ a b x := rfl

end Extension


/-! ### Distances and the hotel -/

/-- Points of the doubly punctured fan near the base point lie on legs near its leg. -/
theorem exists_near_base {η : ℝ} (hη : 0 < η) :
    ∃ ε > 0, ∀ z : KInner, dist z.val kBase < ε → |(par z).1 - baseParam.val.1| < η := by
  have hb' : baseParam.val.2 ≠ 1 / 2 := snd_ne_of_mem_params baseParam.property
  have hb : (legPoint baseParam.val).2 ≠ 1 / 2 := by rw [legPoint_snd]; exact hb'
  have hca : ContinuousAt legParam (legPoint baseParam.val) :=
    continuousOn_legParam.continuousAt
      ((isOpen_ne_fun continuous_snd continuous_const).mem_nhds hb)
  obtain ⟨ε, hε, h⟩ := Metric.continuousAt_iff.1 hca η hη
  refine ⟨ε, hε, fun z hz ↦ ?_⟩
  have h1 := h (x := z.val.val) hz
  rw [legParam_legPoint hb'] at h1
  have h2 : |(par z).1 - baseParam.val.1| ≤ dist (par z) baseParam.val := by
    rw [← Real.dist_eq, Prod.dist_eq]; exact le_max_left _ _
  exact h2.trans_lt h1

namespace Hotel

variable {α β : ℝ}

theorem dist_homeo (H : Hotel α β) (p : Bool × KInner) :
    dist (H.homeo p).2.val kApex = dist p.2.val kApex := by
  classical
  obtain ⟨c, z⟩ := p
  change dist (toFun α β (c, z)).2.val kApex = _
  cases c with
  | true => rw [toFun_true]; exact dist_kApex_moveLeg _ _ _ _
  | false =>
    rw [toFun_false]
    split_ifs
    · rfl
    · exact dist_kApex_moveLeg _ _ _ _

theorem homeo_of_not_mem (H : Hotel α β) {p : Bool × KInner} (hp : p.2 ∉ big α β) :
    H.homeo p = p := by
  classical
  obtain ⟨c, z⟩ := p
  change toFun α β (c, z) = (c, z)
  cases c with
  | true => rw [toFun_true, lam_of_not_mem hp]
  | false =>
    rw [toFun_false, ite_eq_right fun h ↦ hp (H.mem_big_iff.2 (Or.inr h)),
      rho_of_not_mem fun h ↦ hp (H.mem_big_iff.2 (Or.inl h))]

theorem exists_base (H : Hotel α β) :
    ∃ ε > 0, ∀ p : Bool × KInner, dist p.2.val kBase < ε → H.homeo p = p := by
  obtain ⟨ε, hε, h⟩ := exists_near_base H.sim.1
  refine ⟨ε, hε, fun p hp ↦ H.homeo_of_not_mem fun hb ↦ ?_⟩
  have h1 := h p.2 hp
  have h2 := H.abs_sub_quarter_le (c := (par p.2).1) ⟨hb.1, by linarith [hb.2, H.sim.1]⟩
  have h3 : |baseParam.val.1 - 1 / 4| ≤ |(par p.2).1 - baseParam.val.1| +
      |(par p.2).1 - 1 / 4| := by
    rw [abs_sub_comm ((par p.2).1)]; exact abs_sub_le _ _ _
  linarith [H.far]

theorem homeo_symm_true (H : Hotel α β) {z : KInner} (hz : z ∈ vac α β) :
    H.homeo.symm (true, z) = (false, z) := by
  classical
  change swap (toFun α β (swap (true, z))) = (false, z)
  simp only [swap, Bool.not_true, toFun_false, ite_eq_left hz, Bool.not_true]

end Hotel

/-! ### Failure of continuous inversion -/

/-- If, for every finite family of compact-open conditions satisfied by the identity, some
homeomorphism satisfying them has an inverse moving a point out of a fixed open neighbourhood,
then `Homeo(X)` is not a topological group in the compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_inversion {X : Type*} [TopologicalSpace X] (x : X)
    {W : Set X} (hW : IsOpen W) (hxW : x ∈ W)
    (H : ∀ P : Set (Set X × Set X), P.Finite → (∀ p ∈ P, IsCompact p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2) →
      ∃ h : X ≃ₜ X, (∀ p ∈ P, MapsTo h p.1 p.2) ∧ h.symm x ∉ W) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hc : Continuous (fun f : X ≃ₜ X ↦ f.symm) := h.continuous_symm
  let B : Set (X ≃ₜ X) := Homeomorph.toContinuousMap ⁻¹' {φ : C(X, X) | φ x ∈ W}
  have hB : IsOpen B :=
    (hW.preimage (continuous_eval_const x)).preimage continuous_induced_dom
  obtain ⟨O, hO, hOA⟩ := isOpen_induced_iff.mp (hB.preimage hc)
  have hrefl : (Homeomorph.refl X).toContinuousMap ∈ O := by
    have : Homeomorph.refl X ∈ (fun f : X ≃ₜ X ↦ f.symm) ⁻¹' B := by simpa [B] using hxW
    rw [← hOA] at this
    exact this
  rw [ContinuousMap.compactOpen_eq] at hO
  have hbasis := TopologicalSpace.isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set X) (U : Set X) ↦ {f : C(X, X) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hSfin, hSsub⟩, rfl⟩, hreflS, hSO⟩ := hbasis.isOpen_iff.1 hO _ hrefl
  have hch : ∀ t ∈ S, ∃ p : Set X × Set X,
      IsCompact p.1 ∧ IsOpen p.2 ∧ t = {f : C(X, X) | MapsTo f p.1 p.2} := by
    intro t ht
    obtain ⟨K, hK, U, hU, rfl⟩ := hSsub ht
    exact ⟨(K, U), hK, hU, rfl⟩
  choose! φ hφ using hch
  have hP : ∀ p ∈ φ '' S, IsCompact p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2 := by
    rintro _ ⟨t, ht, rfl⟩
    refine ⟨(hφ t ht).1, (hφ t ht).2.1, fun y hy ↦ ?_⟩
    have hid := hreflS t ht
    rw [(hφ t ht).2.2] at hid
    exact hid hy
  obtain ⟨g, hg, hgx⟩ := H _ (hSfin.image φ) hP
  have hmem : g ∈ (fun f : X ≃ₜ X ↦ f.symm) ⁻¹' B := by
    rw [← hOA]
    apply hSO
    intro t ht
    rw [(hφ t ht).2.2]
    exact hg _ ⟨t, ht, rfl⟩
  exact hgx hmem

section Main

open KnasterDowkerBouquet (petal base apexBall)

variable {D : Type*} [TopologicalSpace D]

/-- A compact set of the bouquet avoiding the apex avoids a ball around it. -/
theorem exists_disjoint_apexBall {K : Set (KnasterDowkerBouquet D)} (hK : IsCompact K)
    (h : .apex ∉ K) : ∃ r > 0, Disjoint K (apexBall r) := by
  have d0 := KnasterDowkerBouquet.d0_pos
  let U : ℕ → Set (KnasterDowkerBouquet D) := fun n ↦
    (KnasterDowkerBouquet.closedApexBall (KnasterDowkerBouquet.d0 / (n + 2)))ᶜ
  have hlt : ∀ n : ℕ, KnasterDowkerBouquet.d0 / (n + 2) < KnasterDowkerBouquet.d0 := fun n ↦
    div_lt_self d0 (by linarith [n.cast_nonneg (α := ℝ)])
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    (KnasterDowkerBouquet.isClosed_closedApexBall (hlt n)).isOpen_compl
  have hcov : K ⊆ ⋃ n, U n := by
    intro x hx
    cases x with
    | apex => exact absurd hx h
    | base d => exact mem_iUnion.2 ⟨0, id⟩
    | petal d z =>
      obtain ⟨n, hn⟩ := exists_nat_gt (KnasterDowkerBouquet.d0 / dist z.val kApex)
      refine mem_iUnion.2 ⟨n, fun hle ↦ ?_⟩
      have hle' : dist z.val kApex ≤ KnasterDowkerBouquet.d0 / (n + 2) := hle
      have hz := KnasterDowkerBouquet.dist_kApex_pos z
      rw [div_lt_iff₀ hz] at hn
      rw [le_div_iff₀ (by positivity)] at hle'
      nlinarith
  have hdir : Directed (· ⊆ ·) U := by
    refine Monotone.directed_le fun m n hmn ↦ compl_subset_compl.2 fun x hx ↦ ?_
    cases x with
    | apex => trivial
    | base d => exact hx
    | petal d z =>
      refine le_trans (show dist z.val kApex ≤ _ from hx) ?_
      gcongr
  obtain ⟨n, hn⟩ := hK.elim_directed_cover U hUo hcov hdir
  refine ⟨KnasterDowkerBouquet.d0 / (n + 2), div_pos d0 (by positivity),
    disjoint_left.2 fun x hxK hxB ↦ hn hxK ?_⟩
  cases x with
  | apex => trivial
  | base d => exact hxB
  | petal d z => exact le_of_lt (show dist z.val kApex < _ from hxB)


/-- Petal points over `S` on legs within `g / 2` of the leg over `1 / 4`, at distance at least `r`
from the apex. -/
def middle (g r : ℝ) (S : Set D) : Set (KnasterDowkerBouquet D) :=
  {x | ∃ d ∈ S, ∃ z : KInner, x = petal d z ∧ |(par z).1 - 1 / 4| ≤ g / 2 ∧
    r ≤ dist z.val kApex}

omit [TopologicalSpace D] in
theorem petal_mem_middle {g r : ℝ} {S : Set D} {d : D} {z : KInner} :
    petal d z ∈ middle g r S ↔ d ∈ S ∧ |(par z).1 - 1 / 4| ≤ g / 2 ∧ r ≤ dist z.val kApex := by
  constructor
  · rintro ⟨d', hd, z', h, h1, h2⟩
    simp only [KnasterDowkerBouquet.petal.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    exact ⟨hd, h1, h2⟩
  · rintro ⟨hd, h1, h2⟩
    exact ⟨d, hd, z, rfl, h1, h2⟩

theorem isClosed_middle {g r : ℝ} (hg : g = |baseParam.val.1 - 1 / 4|) (hg0 : 0 < g)
    (hr : 0 < r) (S : Set D) : IsClosed (middle g r S) := by
  obtain ⟨ε, hε, hnear⟩ := exists_near_base (half_pos hg0)
  rw [← isOpen_compl_iff, KnasterDowkerBouquet.isOpen_iff]
  refine ⟨fun _ ↦ ⟨r, hr, fun d z hz hm ↦ ?_⟩, fun d _ ↦ ⟨univ, isOpen_univ, trivial, ε, hε,
    fun x _ hm ↦ ?_, fun x _ z hz hm ↦ ?_⟩, fun d ↦ ?_⟩
  · exact absurd (petal_mem_middle.1 hm).2.2 (not_le.2 hz)
  · obtain ⟨d', -, z', h, -⟩ := hm
    cases h
  · have h1 := (petal_mem_middle.1 hm).2.1
    have h2 := hnear z hz
    have h3 : |baseParam.val.1 - 1 / 4| ≤ |(par z).1 - baseParam.val.1| + |(par z).1 - 1 / 4| := by
      rw [abs_sub_comm ((par z).1)]; exact abs_sub_le _ _ _
    linarith
  · have heq : petal d ⁻¹' (middle g r S)ᶜ = ({_z | d ∈ S} ∩
        {z : KInner | |(par z).1 - 1 / 4| ≤ g / 2} ∩ {z | r ≤ dist z.val kApex})ᶜ := by
      ext z
      simp only [mem_preimage, mem_compl_iff, petal_mem_middle, mem_inter_iff, and_assoc]
      rfl
    rw [heq]
    have hc : Continuous fun z : KInner ↦ |(par z).1 - 1 / 4| :=
      continuous_abs.comp ((continuous_fst.comp continuous_par).sub continuous_const)
    exact (isClosed_const.inter (isClosed_le hc continuous_const) |>.inter
      (isClosed_le continuous_const (continuous_subtypeVal.dist continuous_const))).isOpen_compl

/-- **The homeomorphism group of a Knaster–Kuratowski bouquet over an infinite space is not a
topological group in the compact-open topology:** inversion is discontinuous. -/
theorem not_compactOpenHomeoGroup [Infinite D] :
    ¬ CompactOpenHomeoGroup (KnasterDowkerBouquet D) := by
  obtain ⟨a⟩ : Nonempty D := inferInstance
  obtain ⟨y0, hy0irr, hy0, hy0'⟩ := exists_irrational_btwn (show (0 : ℝ) < 1 / 2 by norm_num)
  have hq0 : ((1 / 4 : ℝ), y0) ∈ params :=
    ⟨quarter_mem_cantorSet, ⟨hy0.le, hy0'⟩, iff_of_false quarter_not_mem_endpoints hy0irr⟩
  have hb0 : ((1 / 4 : ℝ), y0) ≠ baseParam.val := fun h ↦ by
    have h' : y0 = 0 := congrArg Prod.snd h
    linarith
  set z0 := mkInner _ hq0 hb0
  have hpz0 : par z0 = (1 / 4, y0) := par_mkInner _ _ _
  refine not_compactOpenHomeoGroup_of_inversion (petal a z0)
    (KnasterDowkerBouquet.isOpenEmbedding_petal a).isOpen_range (mem_range_self z0) ?_
  intro P hPfin hP
  have he : baseParam.val.1 ∈ endpoints := someEndpoint_mem
  set g := |baseParam.val.1 - 1 / 4| with hg
  have hg0 : 0 < g := abs_pos.2 (sub_ne_zero.2 fun h ↦ quarter_not_mem_endpoints (h ▸ he))
  -- A radius around the apex.
  have hr_ev : ∀ᶠ r in 𝓝[>] (0 : ℝ), 0 < r ∧ ∀ q ∈ P,
      (.apex ∈ q.1 → apexBall r ⊆ q.2) ∧ (.apex ∉ q.1 → Disjoint q.1 (apexBall r)) := by
    refine eventually_mem_nhdsWithin.and ((eventually_all_finite hPfin).2 fun q hq ↦ ?_)
    obtain ⟨hK, hU, hKU⟩ := hP q hq
    by_cases hap : .apex ∈ q.1
    · obtain ⟨r0, hr0, hU0⟩ := (KnasterDowkerBouquet.isOpen_iff.1 hU).1 (hKU hap)
      filter_upwards [Ioc_mem_nhdsGT hr0] with r hr
      refine ⟨fun _ x hx ↦ ?_, fun h ↦ absurd hap h⟩
      cases x with
      | apex => exact hKU hap
      | base d => exact hx.elim
      | petal d z => exact hU0 d z (lt_of_lt_of_le (show dist z.val kApex < r from hx) hr.2)
    · obtain ⟨r0, hr0, hdis⟩ := exists_disjoint_apexBall hK hap
      filter_upwards [Ioc_mem_nhdsGT hr0] with r hr
      refine ⟨fun h ↦ absurd h hap, fun _ ↦ hdis.mono_right fun x hx ↦ ?_⟩
      cases x with
      | apex => trivial
      | base d => exact hx.elim
      | petal d z => exact lt_of_lt_of_le (show dist z.val kApex < r from hx) hr.2
  obtain ⟨r, hr0, hr⟩ := hr_ev.exists
  -- Finitely many petals carry middle points of the compact sets.
  have hT : ∀ q ∈ P, ∃ t : Finset D, q.1 ∩ middle g r univ ⊆ ⋃ d ∈ t, range (petal d) := by
    intro q hq
    have hc := (hP q hq).1.inter_right (isClosed_middle hg hg0 hr0 univ)
    refine hc.elim_finite_subcover (fun d ↦ range (petal d))
      (fun d ↦ (KnasterDowkerBouquet.isOpenEmbedding_petal d).isOpen_range) fun x hx ↦ ?_
    obtain ⟨d, -, z, rfl, -⟩ := hx.2
    exact mem_iUnion.2 ⟨d, mem_range_self z⟩
  choose! T hT using hT
  have hF : (⋃ q ∈ P, (T q : Set D)).Finite := hPfin.biUnion fun q _ ↦ (T q).finite_toSet
  obtain ⟨b, hb⟩ := (hF.insert a).exists_notMem
  have hab : a ≠ b := fun h ↦ hb (Or.inl h.symm)
  have hbF : ∀ q ∈ P, b ∉ T q := fun q hq h ↦ hb (Or.inr (mem_biUnion hq h))
  -- A uniform margin on the petal over `a`.
  have hδ_ev : ∀ᶠ δ in 𝓝[>] (0 : ℝ), 0 < δ ∧ ∀ q ∈ P,
      Metric.thickening δ (petal a ⁻¹' (q.1 ∩ middle g r {a})) ⊆ petal a ⁻¹' q.2 := by
    refine eventually_mem_nhdsWithin.and ((eventually_all_finite hPfin).2 fun q hq ↦ ?_)
    obtain ⟨hK, hU, hKU⟩ := hP q hq
    have hC : IsCompact (petal a ⁻¹' (q.1 ∩ middle g r {a})) :=
      (KnasterDowkerBouquet.isOpenEmbedding_petal a).isInducing.isCompact_preimage'
        (hK.inter_right (isClosed_middle hg hg0 hr0 {a})) fun x hx ↦ by
          obtain ⟨d, hd, z, rfl, -⟩ := hx.2
          rw [mem_singleton_iff.1 hd]
          exact mem_range_self z
    obtain ⟨δ0, hδ0, hsub⟩ := hC.exists_thickening_subset_open
      (hU.preimage (KnasterDowkerBouquet.continuous_petal a)) fun z hz ↦ hKU hz.1
    filter_upwards [Ioc_mem_nhdsGT hδ0] with δ hδ
    exact (Metric.thickening_mono hδ.2 _).trans hsub
  obtain ⟨δ, hδ0, hδ⟩ := hδ_ev.exists
  -- The hotel.
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (lt_min hδ0 (half_pos hg0))
    (by norm_num : (1 / 9 : ℝ) < 1)
  obtain ⟨α, β, hsim, hfix, hα, hgap⟩ := exists_isCantorSim n
  have hαlt : α < min δ (g / 2) := hα ▸ lt_of_le_of_lt
    (pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ n)) hn
  have H : Hotel α β := ⟨hsim, hfix, hgap, by linarith [min_le_right δ (g / 2)]⟩
  have hG : ∀ z ∈ Hotel.big α β, |(par z).1 - 1 / 4| ≤ g / 2 := fun z hz ↦
    (H.abs_sub_quarter_le ⟨hz.1, by linarith [hz.2, H.sim.1]⟩).trans
      (by linarith [min_le_right δ (g / 2)])
  have htrue : ∀ z, H.homeo (true, z) = (true, Hotel.lam α β z) := Hotel.toFun_true
  refine ⟨extHomeo H.homeo hab H.dist_homeo H.exists_base, fun q hq ↦ ?_, ?_⟩
  · obtain ⟨hK, hU, hKU⟩ := hP q hq
    intro x hx
    change ext (⇑H.homeo) a b x ∈ q.2
    cases x with
    | apex => exact hKU hx
    | base d => exact hKU hx
    | petal d z =>
      by_cases hz : dist z.val kApex < r
      · have hap : .apex ∈ q.1 := by
          by_contra hn
          exact disjoint_left.1 ((hr q hq).2 hn) hx hz
        apply (hr q hq).1 hap
        rcases ext_petal_eq (Θ := ⇑H.homeo) hab d z with ⟨-, he⟩ | ⟨-, he⟩ | ⟨-, -, he⟩
        · rw [he]
          change dist (H.homeo (true, z)).2.val kApex < r
          rw [H.dist_homeo]
          exact hz
        · rw [he]
          change dist (H.homeo (false, z)).2.val kApex < r
          rw [H.dist_homeo]
          exact hz
        · rw [he]
          exact hz
      · rw [not_lt] at hz
        rcases ext_petal_eq (Θ := ⇑H.homeo) hab d z with ⟨rfl, he⟩ | ⟨rfl, he⟩ | ⟨-, -, he⟩
        · rw [he]
          by_cases hzb : z ∈ Hotel.big α β
          · have hzC : z ∈ petal d ⁻¹' (q.1 ∩ middle g r {d}) :=
              ⟨hx, petal_mem_middle.2 ⟨rfl, hG z hzb, hz⟩⟩
            have hmem := hδ q hq (Metric.mem_thickening_iff.2 ⟨z, hzC,
              (H.dist_lam_le z).trans_lt (hαlt.trans_le (min_le_left _ _))⟩)
            rw [htrue]
            exact hmem
          · rw [H.homeo_of_not_mem hzb]
            exact hKU hx
        · rw [he]
          by_cases hzb : z ∈ Hotel.big α β
          · exfalso
            obtain ⟨d', hd', w, hw⟩ := mem_iUnion₂.1
              (hT q hq ⟨hx, petal_mem_middle.2 ⟨trivial, hG z hzb, hz⟩⟩)
            simp only [KnasterDowkerBouquet.petal.injEq] at hw
            exact hbF q hq (hw.1 ▸ hd')
          · rw [H.homeo_of_not_mem hzb]
            exact hKU hx
        · rw [he]
          exact hKU hx
  · change ext (⇑H.homeo.symm) a b (petal a z0) ∉ range (petal a)
    have hz0 : z0 ∈ Hotel.vac α β := by
      change (par z0).1 ∈ Icc _ _
      rw [hpz0]
      constructor <;> linarith [H.sim.1, hfix]
    rw [show petal a z0 = emb a b (true, z0) from rfl, ext_emb hab (true, z0),
      H.homeo_symm_true hz0]
    rintro ⟨w, hw⟩
    simp only [emb, Bool.cond_false, KnasterDowkerBouquet.petal.injEq] at hw
    exact hab hw.1

end Main

open CompactOpenQuestions in
/-- **TBE-OP-5995.** The homeomorphism group of the Knaster–Kuratowski bouquet over Rudin's
Dowker space is not a topological group in the compact-open topology. -/
theorem op5995 : ¬ CompactOpenGroupKnasterRudinBouquet :=
  not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.KnasterBouquetInversion

end
end _Consolidated_002

-- Source: RadialIntervalCompactOpen.lean
section _Consolidated_003

/-!
# TBE-OP-6004: the homeomorphism group of the radial interval topology

The plane with the radial interval topology (a set is open when it meets every line through the
origin in an open set of the line) is not locally compact, but its homeomorphism group is a
topological group in the compact-open topology.

Every homeomorphism fixes the origin, the only point without a countable neighbourhood base. The
segment from the origin to a point `p ≠ 0` is the intersection of all connected sets containing
both ends, so a homeomorphism maps it onto the segment from the origin to the image of `p`. A
compact set lies in finitely many such segments. Hence, for a compact set `K` and a homeomorphism
`h₀`, the homeomorphisms near `h₀` map `K` into one fixed compact set, and their images of one
fixed compact set cover `K`; in a Hausdorff space these two facts give continuity of composition
and of inversion.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.RadialIntervalCompactOpen

section Criterion

variable {X : Type*} [TopologicalSpace X]

/-- A Hausdorff space whose homeomorphisms near any given one map each compact set into a fixed
compact set, and cover each compact set by their images of a fixed compact set, has a
compact-open topological homeomorphism group. -/
theorem compactOpenHomeoGroup_of_bounds [T2Space X]
    (hA : ∀ K : Set X, IsCompact K → ∀ h₀ : X ≃ₜ X, ∃ L : Set X, IsCompact L ∧
      ∃ N : Set (X ≃ₜ X), IsOpen[compactOpenHomeoTopology X] N ∧ h₀ ∈ N ∧
        ∀ h ∈ N, h '' K ⊆ L)
    (hB : ∀ K : Set X, IsCompact K → ∀ h₀ : X ≃ₜ X, ∃ S : Set X, IsCompact S ∧
      ∃ N : Set (X ≃ₜ X), IsOpen[compactOpenHomeoTopology X] N ∧ h₀ ∈ N ∧
        ∀ h ∈ N, K ⊆ h '' S) :
    CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  constructor
  · rw [continuous_induced_rng, ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hU, rfl⟩
    rw [isOpen_iff_mem_nhds]
    rintro ⟨f₀, g₀⟩ hfg₀
    obtain ⟨L, hL, Nf, hNfo, hf₀Nf, hfL⟩ := hA K hK f₀
    have hK1 : IsCompact (f₀ '' K) := hK.image f₀.continuous
    have hK2 : IsCompact (L \ g₀ ⁻¹' U) := hL.diff (hU.preimage g₀.continuous)
    have hdisj : Disjoint (f₀ '' K) (L \ g₀ ⁻¹' U) :=
      Set.disjoint_left.mpr fun _ ⟨x, hx, hxy⟩ hy2 ↦ hy2.2 (hxy ▸ hfg₀ hx)
    obtain ⟨V, W, hVo, hWo, hf₀KV, hsubW, hVW⟩ := SeparatedNhds.of_isCompact_isCompact hK1 hK2 hdisj
    have hg₀ : MapsTo g₀ (L \ W) U := fun y ⟨hyL, hyW⟩ ↦ by
      by_contra hnotU; exact hyW (hsubW ⟨hyL, hnotU⟩)
    let Af : Set (X ≃ₜ X) :=
      Nf ∩ (Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f K V})
    let Bg : Set (X ≃ₜ X) := Homeomorph.toContinuousMap ⁻¹' {g : C(X, X) | MapsTo g (L \ W) U}
    have hAfo : IsOpen Af := hNfo.inter
      ((ContinuousMap.isOpen_setOfPred_mapsTo hK hVo).preimage continuous_induced_dom)
    have hBgo : IsOpen Bg :=
      (ContinuousMap.isOpen_setOfPred_mapsTo (hL.diff hWo) hU).preimage continuous_induced_dom
    refine Filter.mem_of_superset
      (prod_mem_nhds (hAfo.mem_nhds ⟨hf₀Nf, fun x hx ↦ hf₀KV ⟨x, hx, rfl⟩⟩)
        (hBgo.mem_nhds hg₀)) ?_
    rintro ⟨f, g⟩ ⟨⟨hfNf, hfKV⟩, hgU⟩ x hxK
    exact hgU ⟨hfL f hfNf ⟨x, hxK, rfl⟩, Set.disjoint_left.mp hVW (hfKV hxK)⟩
  · rw [continuous_induced_rng, ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hU, rfl⟩
    rw [isOpen_iff_mem_nhds]
    intro f₀ hf₀KU
    obtain ⟨S, hS, Nf, hNfo, hf₀Nf, hfS⟩ := hB K hK f₀
    have hf₀_bad : MapsTo f₀ (S \ U) Kᶜ := fun y ⟨_, hyU⟩ hfyK ↦ by
      have : f₀.symm (f₀ y) ∈ U := hf₀KU hfyK
      rw [f₀.symm_apply_apply] at this
      exact hyU this
    let A : Set (X ≃ₜ X) :=
      Nf ∩ (Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f (S \ U) Kᶜ})
    have hAo : IsOpen A := hNfo.inter
      ((ContinuousMap.isOpen_setOfPred_mapsTo (hS.diff hU) hK.isClosed.isOpen_compl).preimage
        continuous_induced_dom)
    refine Filter.mem_of_superset (hAo.mem_nhds ⟨hf₀Nf, hf₀_bad⟩) ?_
    rintro f ⟨hfNf, hfbad⟩ x hxK
    obtain ⟨y, hyS, rfl⟩ := hfS f hfNf hxK
    change f.symm (f y) ∈ U
    rw [f.symm_apply_apply]
    by_contra hyU
    exact hfbad ⟨hyS, hyU⟩ hxK

end Criterion

section Radial

open RadialInterval

/-- The coordinate map of the radial interval topology to the plane. -/
def toC : RadialInterval → ℂ := toRI.symm

theorem continuous_toC : Continuous toC :=
  continuous_of_lineMap fun u _ ↦ by
    change Continuous fun t : ℝ ↦ (t : ℂ) * u
    fun_prop

/-- The origin. -/
def o : RadialInterval := toRI 0

/-- The points `t p` with `t ∈ J`, as a set cut out by the coordinate `z / p`. -/
theorem image_lineMap_eq {p : ℂ} (hp : p ≠ 0) (J : Set ℝ) :
    lineMap p '' J = {z | (toC z / p).im = 0 ∧ (toC z / p).re ∈ J} := by
  ext z
  constructor
  · rintro ⟨t, ht, rfl⟩
    change ((t : ℂ) * p / p).im = 0 ∧ ((t : ℂ) * p / p).re ∈ J
    rw [mul_div_cancel_right₀ _ hp]
    simpa only [Complex.ofReal_im, Complex.ofReal_re, true_and] using ht
  · rintro ⟨him, hre⟩
    refine ⟨_, hre, ?_⟩
    change toRI (((toC z / p).re : ℂ) * p) = z
    have : ((toC z / p).re : ℂ) = toC z / p := Complex.ext (by simp) (by simp [him])
    rw [this, div_mul_cancel₀ _ hp]
    rfl

theorem isClosed_image_lineMap {p : ℂ} (hp : p ≠ 0) {J : Set ℝ} (hJ : IsClosed J) :
    IsClosed (lineMap p '' J) := by
  rw [image_lineMap_eq hp]
  have hc : Continuous fun z ↦ toC z / p := continuous_toC.div_const p
  exact (isClosed_eq (Complex.continuous_im.comp hc) continuous_const).inter
    (hJ.preimage (Complex.continuous_re.comp hc))

theorem isOpen_image_lineMap {p : ℂ} (hp : p ≠ 0) {J : Set ℝ} (hJ : IsOpen J) (h0 : 0 ∉ J) :
    IsOpen (lineMap p '' J) := by
  rw [image_lineMap_eq hp, isOpen_iff]
  intro u _
  have hre (t : ℝ) : (toC (lineMap u t) / p).re = t * (u / p).re := by
    change ((t : ℂ) * u / p).re = _
    rw [mul_div_assoc, Complex.re_ofReal_mul]
  have him (t : ℝ) : (toC (lineMap u t) / p).im = t * (u / p).im := by
    change ((t : ℂ) * u / p).im = _
    rw [mul_div_assoc, Complex.im_ofReal_mul]
  by_cases h : (u / p).im = 0
  · convert hJ.preimage (continuous_id.mul (continuous_const (y := (u / p).re))) using 1
    ext t
    simp only [preimage_ofPred_eq, him, h, mul_zero, hre, true_and, mem_ofPred_eq, mem_preimage,
        Pi.mul_apply, id_eq]
  · convert isOpen_empty (X := ℝ) using 1
    ext t
    simp only [mem_preimage, mem_ofPred_eq, him, hre, mul_eq_zero, h, or_false,
      mem_empty_iff_false, iff_false, not_and]
    rintro rfl
    simpa only [zero_mul] using h0

/-- The segment from the origin to `p`. -/
def seg (p : ℂ) : Set RadialInterval := lineMap p '' Icc 0 1

theorem isCompact_seg {p : ℂ} (hp : p ≠ 0) : IsCompact (seg p) :=
  isCompact_Icc.image (continuous_lineMap hp)

theorem mem_seg {p : ℂ} {z : RadialInterval} :
    z ∈ seg p ↔ ∃ t ∈ Icc (0 : ℝ) 1, (t : ℂ) * p = toC z := by
  constructor
  · rintro ⟨t, ht, rfl⟩; exact ⟨t, ht, rfl⟩
  · rintro ⟨t, ht, he⟩; exact ⟨t, ht, toRI.symm.injective he⟩

theorem seg_subset {p q : ℂ} (hq : toRI q ∈ seg p) : seg q ⊆ seg p := by
  obtain ⟨c, hc, hcq⟩ := mem_seg.mp hq
  intro z hz
  obtain ⟨d, hd, hdz⟩ := mem_seg.mp hz
  refine mem_seg.mpr ⟨d * c, ⟨mul_nonneg hd.1 hc.1, by nlinarith [hd.1, hd.2, hc.1, hc.2]⟩, ?_⟩
  change (c : ℂ) * p = q at hcq
  rw [← hdz, ← hcq]
  push_cast
  ring

/-- The intersection of all preconnected sets containing two points. -/
def arc (a b : RadialInterval) : Set RadialInterval :=
  ⋂₀ {C | IsPreconnected C ∧ a ∈ C ∧ b ∈ C}

theorem image_arc_subset (h : RadialInterval ≃ₜ RadialInterval) (a b : RadialInterval) :
    h '' arc a b ⊆ arc (h a) (h b) := by
  rintro _ ⟨x, hx, rfl⟩
  refine mem_sInter.mpr fun D ⟨hD, ha, hb⟩ ↦ ?_
  have hC : IsPreconnected (h ⁻¹' D) := by
    rw [← h.image_symm]
    exact hD.image _ h.symm.continuous.continuousOn
  exact mem_sInter.mp hx _ ⟨hC, ha, hb⟩

theorem arc_eq_seg {p : ℂ} (hp : p ≠ 0) : arc o (toRI p) = seg p := by
  apply subset_antisymm
  · refine sInter_subset_of_mem
      ⟨isPreconnected_Icc.image _ (continuous_lineMap hp).continuousOn,
        ⟨0, ⟨le_rfl, zero_le_one⟩, by simp only [lineMap, Complex.ofReal_zero, zero_mul, o]⟩,
        ⟨1, ⟨zero_le_one, le_rfl⟩, by simp only [lineMap, Complex.ofReal_one, one_mul]⟩⟩
  rintro _ ⟨c, hc, rfl⟩
  refine mem_sInter.mpr fun C ⟨hC, h0, h1⟩ ↦ ?_
  rcases hc.1.eq_or_lt with rfl | hc0
  · simpa only [lineMap, Complex.ofReal_zero, zero_mul, o] using h0
  rcases hc.2.eq_or_lt with rfl | hc1
  · simpa only [lineMap, Complex.ofReal_one, one_mul] using h1
  by_contra hz
  have hA := isOpen_image_lineMap hp isOpen_Ioi (lt_irrefl 0 <| hc0.trans ·)
  have hB := (isClosed_image_lineMap hp (isClosed_Ici (a := c))).isOpen_compl
  obtain ⟨y, hyC, hyA, hyB⟩ := hC _ _ hA hB (fun y hy ↦ by
      by_cases hyA : y ∈ lineMap p '' Ioi c
      · exact Or.inl hyA
      refine Or.inr fun ⟨t, ht, hty⟩ ↦ ?_
      rcases (mem_Ici.mp ht).eq_or_lt with rfl | hlt
      · exact hz (hty ▸ hy)
      · exact hyA ⟨t, hlt, hty⟩)
    ⟨toRI p, h1, 1, hc1, by simp only [lineMap, Complex.ofReal_one, one_mul]⟩
    ⟨o, h0, fun ⟨t, ht, hto⟩ ↦ by
      have : (t : ℂ) * p = 0 := toRI.injective hto
      rcases mul_eq_zero.mp this with h | h
      · exact (hc0.trans_le ht).ne' (Complex.ofReal_eq_zero.mp h)
      · exact hp h⟩
  exact hyB (image_mono Ioi_subset_Ici_self hyA)

@[simp] theorem toRI_toC (x : RadialInterval) : toRI (toC x) = x := toRI.apply_symm_apply x

@[simp] theorem toC_toRI (p : ℂ) : toC (toRI p) = p := toRI.symm_apply_apply p

theorem toC_eq_zero {x : RadialInterval} : toC x = 0 ↔ x = o := by
  constructor
  · intro h; rw [← toRI_toC x, h]; rfl
  · rintro rfl; rfl

/-- Every point other than the origin has a countable neighbourhood base. -/
theorem nhds_isCountablyGenerated {x : RadialInterval} (hx : x ≠ o) :
    (𝓝 x).IsCountablyGenerated := by
  set p := toC x
  have hp : p ≠ 0 := fun h ↦ hx (toC_eq_zero.mp h)
  let g : RadialInterval → ℝ := fun z ↦ (toC z / p).re
  have hg : Continuous g := Complex.continuous_re.comp (continuous_toC.div_const p)
  have hgl : g ∘ lineMap p = id := funext fun t ↦ by
    change ((t : ℂ) * p / p).re = t
    rw [mul_div_cancel_right₀ _ hp, Complex.ofReal_re]
  have hi : IsEmbedding (lineMap p) :=
    IsEmbedding.of_comp (continuous_lineMap hp) hg (hgl ▸ IsEmbedding.id)
  have hx1 : lineMap p 1 = x := by simp only [lineMap, Complex.ofReal_one, one_mul, toRI_toC, p]
  have hn : range (lineMap p) ∈ 𝓝 x := mem_of_superset
    ((isOpen_image_lineMap hp isOpen_Ioi (lt_irrefl 0)).mem_nhds ⟨1, zero_lt_one, hx1⟩)
    (image_subset_range _ _)
  rw [← nhdsWithin_eq_nhds.mpr hn, ← hx1, ← hi.map_nhds_eq]
  infer_instance

/-- Every homeomorphism fixes the origin. -/
theorem homeo_o (h : RadialInterval ≃ₜ RadialInterval) : h o = o := by
  by_contra hne
  refine not_firstCountableTopology ⟨fun y ↦ ?_⟩
  by_cases hy : y = o
  · subst hy
    have := nhds_isCountablyGenerated hne
    rw [h.isInducing.nhds_eq_comap]
    infer_instance
  · exact nhds_isCountablyGenerated hy

theorem toC_ne_zero_of_homeo (h : RadialInterval ≃ₜ RadialInterval) {p : ℂ} (hp : p ≠ 0) :
    toC (h (toRI p)) ≠ 0 := fun h0 ↦ by
  rw [toC_eq_zero, ← homeo_o h] at h0
  exact hp (by simpa only [o, EmbeddingLike.apply_eq_iff_eq] using h.injective h0)

theorem image_seg_subset (h : RadialInterval ≃ₜ RadialInterval) {p : ℂ} (hp : p ≠ 0) :
    h '' seg p ⊆ seg (toC (h (toRI p))) := by
  have hq := toC_ne_zero_of_homeo h hp
  rw [← arc_eq_seg hp, ← arc_eq_seg hq, toRI_toC]
  have := image_arc_subset h o (toRI p)
  rwa [homeo_o h] at this

/-- A homeomorphism maps the segment from the origin to `p` onto the segment from the origin to
the image of `p`. -/
theorem image_seg (h : RadialInterval ≃ₜ RadialInterval) {p : ℂ} (hp : p ≠ 0) :
    h '' seg p = seg (toC (h (toRI p))) := by
  refine (image_seg_subset h hp).antisymm fun z hz ↦ ?_
  have hq := toC_ne_zero_of_homeo h hp
  have := image_seg_subset h.symm hq
  simp only [toRI_toC, Homeomorph.symm_apply_apply, toC_toRI] at this
  exact ⟨h.symm z, this ⟨z, hz, rfl⟩, h.apply_symm_apply z⟩


/-- A function of the form `z ↦ G (z / ‖z‖) ‖z‖` is linear on each ray from the origin, hence
continuous, whatever `G` is. -/
theorem continuous_radial (G : ℂ → ℝ) :
    Continuous fun z : RadialInterval ↦ G (toC z / ‖toC z‖) * ‖toC z‖ := by
  refine continuous_of_lineMap fun u hu ↦ ?_
  have hu' : (‖u‖ : ℂ) ≠ 0 := by simpa only [ne_eq, Complex.ofReal_eq_zero, norm_eq_zero] using hu
  have : (fun z : RadialInterval ↦ G (toC z / ‖toC z‖) * ‖toC z‖) ∘ lineMap u =
      fun t : ℝ ↦ G (u / ‖u‖) * ‖u‖ * max t 0 + G (-u / ‖u‖) * ‖u‖ * max (-t) 0 := by
    funext t
    change G ((t : ℂ) * u / ‖(t : ℂ) * u‖) * ‖(t : ℂ) * u‖ = _
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
    rcases lt_trichotomy t 0 with ht | rfl | ht
    · have ht' : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne
      rw [abs_of_neg ht, max_eq_right ht.le, max_eq_left (by linarith)]
      have : (t : ℂ) * u / ((-t * ‖u‖ : ℝ) : ℂ) = -u / ‖u‖ := by
        push_cast
        field_simp
      rw [this]
      ring
    · simp only [Complex.ofReal_zero, zero_mul, abs_zero, div_zero, mul_zero, max_self, neg_zero,
        add_zero]
    · have ht' : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
      rw [abs_of_pos ht, max_eq_left ht.le, max_eq_right (by linarith)]
      have : (t : ℂ) * u / ((t * ‖u‖ : ℝ) : ℂ) = u / ‖u‖ := by
        push_cast
        field_simp
      rw [this]
      ring
  rw [this]
  fun_prop

/-- A compact set lies in finitely many segments from the origin. -/
theorem exists_cover {K : Set RadialInterval} (hK : IsCompact K) :
    ∃ F : Finset ℂ, (∀ p ∈ F, p ≠ 0) ∧ K ⊆ ⋃ p ∈ F, seg p := by
  classical
  obtain ⟨M₀, hM₀⟩ := hK.exists_bound_of_continuousOn continuous_toC.continuousOn
  set M := max M₀ 1
  have hM : 0 < M := lt_of_lt_of_le zero_lt_one (le_max_right _ _)
  let P : ℂ → Prop := fun d ↦ ∃ z ∈ K, toC z ≠ 0 ∧ d = toC z / ‖toC z‖
  have hD : {d | P d}.Finite := by
    by_contra hinf
    let e := Set.Infinite.natEmbedding _ hinf
    let r : ℂ → ℝ := fun d ↦ if h : P d then ‖toC h.choose‖ else 1
    let idx : ℂ → ℝ := fun d ↦ (Function.invFun (fun n ↦ (e n : ℂ)) d : ℕ)
    obtain ⟨B, hB⟩ := hK.bddAbove_image (continuous_radial fun d ↦ idx d / r d).continuousOn
    obtain ⟨n, hn⟩ := exists_nat_gt B
    have hP : P (e n) := (e n).property
    obtain ⟨hzK, hz0, hze⟩ := hP.choose_spec
    have hidx : idx (e n) = n := by
      simp only [idx]
      rw [Function.leftInverse_invFun (fun a b h ↦ e.injective (Subtype.ext h))]
    have hr : r (e n) = ‖toC hP.choose‖ := dite_eq_left hP
    have hval := hB ⟨_, hzK, rfl⟩
    dsimp only at hval
    rw [← hze, hidx, hr, div_mul_cancel₀ _ (norm_ne_zero_iff.mpr hz0)] at hval
    exact absurd hval (not_le.mpr hn)
  refine ⟨insert (M : ℂ) (hD.toFinset.image fun d ↦ (M : ℂ) * d), ?_, fun z hz ↦ ?_⟩
  · intro p hp
    rcases Finset.mem_insert.mp hp with rfl | hp
    · exact_mod_cast hM.ne'
    obtain ⟨d, hd, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨w, _, hw0, rfl⟩ := hD.mem_toFinset.mp hd
    exact mul_ne_zero (by exact_mod_cast hM.ne')
      (div_ne_zero hw0 (by simpa only [ne_eq, Complex.ofReal_eq_zero, norm_eq_zero] using hw0))
  by_cases h0 : toC z = 0
  · refine mem_iUnion₂.mpr ⟨M, Finset.mem_insert_self _ _, mem_seg.mpr ⟨0, ?_, ?_⟩⟩
    · exact ⟨le_rfl, zero_le_one⟩
    · simp only [Complex.ofReal_zero, zero_mul, h0]
  have hn : (‖toC z‖ : ℂ) ≠ 0 := by simpa only [ne_eq, Complex.ofReal_eq_zero,
      norm_eq_zero] using h0
  refine mem_iUnion₂.mpr ⟨M * (toC z / ‖toC z‖), Finset.mem_insert_of_mem
    (Finset.mem_image.mpr ⟨_, hD.mem_toFinset.mpr ⟨z, hz, h0, rfl⟩, rfl⟩),
    mem_seg.mpr ⟨‖toC z‖ / M, ⟨by positivity, ?_⟩, ?_⟩⟩
  · exact (div_le_one hM).mpr ((hM₀ z hz).trans (le_max_left _ _))
  · have hM' : (M : ℂ) ≠ 0 := by exact_mod_cast hM.ne'
    push_cast
    field_simp

/-- The homeomorphisms near `h₀` map a compact set into one fixed compact set. -/
theorem exists_image_subset {K : Set RadialInterval} (hK : IsCompact K)
    (h₀ : RadialInterval ≃ₜ RadialInterval) :
    ∃ L : Set RadialInterval, IsCompact L ∧ ∃ N : Set (RadialInterval ≃ₜ RadialInterval),
      IsOpen[compactOpenHomeoTopology RadialInterval] N ∧ h₀ ∈ N ∧ ∀ h ∈ N, h '' K ⊆ L := by
  let : TopologicalSpace (RadialInterval ≃ₜ RadialInterval) :=
    compactOpenHomeoTopology RadialInterval
  obtain ⟨F, hF0, hKF⟩ := exists_cover hK
  let q : ℂ → ℂ := fun p ↦ toC (h₀ (toRI p))
  have hq : ∀ p ∈ F, q p ≠ 0 := fun p hp ↦ toC_ne_zero_of_homeo h₀ (hF0 p hp)
  refine ⟨⋃ p ∈ F, seg (2 * q p), F.finite_toSet.isCompact_biUnion fun p hp ↦
      isCompact_seg (mul_ne_zero two_ne_zero (hq p hp)),
    ⋂ p ∈ F, Homeomorph.toContinuousMap ⁻¹'
      {f : C(RadialInterval, RadialInterval) | MapsTo f {toRI p} (lineMap (q p) '' Ioo 0 2)},
    isOpen_biInter_finset fun p hp ↦ (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
      (isOpen_image_lineMap (hq p hp) isOpen_Ioo (by simp))).preimage continuous_induced_dom,
    mem_iInter₂.mpr fun (p : ℂ) _ ↦ ?_, fun h hN ↦ ?_⟩
  · intro y hy
    obtain rfl : y = toRI p := hy
    exact ⟨1, ⟨one_pos, one_lt_two⟩,
      by simp only [lineMap, q, Complex.ofReal_one, one_mul, toRI_toC]; rfl⟩
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨p, hpF, hzp⟩ := mem_iUnion₂.mp (hKF hz)
  obtain ⟨t, ht, hte⟩ := (mem_iInter₂.mp hN p hpF) (mem_singleton (toRI p))
  change lineMap (q p) t = h (toRI p) at hte
  have hhz : h z ∈ seg (toC (h (toRI p))) := image_seg h (hF0 p hpF) ▸ ⟨z, hzp, rfl⟩
  refine mem_iUnion₂.mpr ⟨p, hpF, seg_subset (mem_seg.mpr ⟨t / 2, ?_, ?_⟩) hhz⟩
  · exact ⟨by linarith [ht.1], by linarith [ht.2]⟩
  · rw [toC_toRI, ← hte]
    change ((t / 2 : ℝ) : ℂ) * (2 * q p) = (t : ℂ) * q p
    push_cast
    ring

/-- The images of one fixed compact set under the homeomorphisms near `h₀` cover a compact set. -/
theorem exists_subset_image {K : Set RadialInterval} (hK : IsCompact K)
    (h₀ : RadialInterval ≃ₜ RadialInterval) :
    ∃ S : Set RadialInterval, IsCompact S ∧ ∃ N : Set (RadialInterval ≃ₜ RadialInterval),
      IsOpen[compactOpenHomeoTopology RadialInterval] N ∧ h₀ ∈ N ∧ ∀ h ∈ N, K ⊆ h '' S := by
  let : TopologicalSpace (RadialInterval ≃ₜ RadialInterval) :=
    compactOpenHomeoTopology RadialInterval
  obtain ⟨F, hF0, hKF⟩ := exists_cover (hK.image h₀.symm.continuous)
  let q : ℂ → ℂ := fun p ↦ toC (h₀ (toRI p))
  have hq : ∀ p ∈ F, q p ≠ 0 := fun p hp ↦ toC_ne_zero_of_homeo h₀ (hF0 p hp)
  have h2 : ∀ p ∈ F, 2 * p ≠ 0 := fun p hp ↦ mul_ne_zero two_ne_zero (hF0 p hp)
  refine ⟨⋃ p ∈ F, seg (2 * p), F.finite_toSet.isCompact_biUnion fun p hp ↦
      isCompact_seg (h2 p hp),
    ⋂ p ∈ F, Homeomorph.toContinuousMap ⁻¹'
      {f : C(RadialInterval, RadialInterval) | MapsTo f {toRI (2 * p)} (lineMap (q p) '' Ioi 1)},
    isOpen_biInter_finset fun p hp ↦ (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
      (isOpen_image_lineMap (hq p hp) isOpen_Ioi (by simp))).preimage continuous_induced_dom,
    mem_iInter₂.mpr fun (p : ℂ) hp ↦ ?_, fun h hN ↦ ?_⟩
  · rintro _ rfl
    have hmem : h₀ (toRI p) ∈ seg (toC (h₀ (toRI (2 * p)))) := image_seg h₀ (h2 p hp) ▸
      ⟨toRI p, mem_seg.mpr ⟨1 / 2, ⟨by norm_num, by norm_num⟩, by simp⟩, rfl⟩
    obtain ⟨c, hc, hce⟩ := mem_seg.mp hmem
    have hc0 : c ≠ 0 := by
      rintro rfl
      exact hq p hp (by simpa only [Complex.ofReal_zero, zero_mul, q] using hce.symm)
    have hc1 : c ≠ 1 := by
      rintro rfl
      have : h₀ (toRI (2 * p)) = h₀ (toRI p) := by
        rw [← toRI_toC (h₀ (toRI p)), ← hce]
        simp only [Complex.ofReal_one, one_mul, toRI_toC]
      have := toRI.injective (h₀.injective this)
      exact hF0 p hp (by linear_combination this)
    have hc1' : c < 1 := lt_of_le_of_ne hc.2 hc1
    have hc0' : 0 < c := lt_of_le_of_ne hc.1 (Ne.symm hc0)
    refine ⟨1 / c, (one_lt_div hc0').mpr hc1', ?_⟩
    change lineMap (q p) (1 / c) = h₀ (toRI (2 * p))
    rw [← toRI_toC (h₀ (toRI (2 * p)))]
    change toRI (((1 / c : ℝ) : ℂ) * q p) = _
    congr 1
    rw [show q p = (c : ℂ) * toC (h₀ (toRI (2 * p))) from hce.symm]
    have : (c : ℂ) ≠ 0 := by exact_mod_cast hc0
    push_cast
    field_simp
  intro x hx
  obtain ⟨p, hpF, hxp⟩ := mem_iUnion₂.mp (hKF ⟨x, hx, rfl⟩)
  have hxq : x ∈ seg (q p) := by
    rw [← image_seg h₀ (hF0 p hpF)]
    exact ⟨h₀.symm x, hxp, h₀.apply_symm_apply x⟩
  obtain ⟨t, ht, hte⟩ := (mem_iInter₂.mp hN p hpF) (mem_singleton (toRI (2 * p)))
  change lineMap (q p) t = h (toRI (2 * p)) at hte
  have ht0 : 0 < t := zero_lt_one.trans ht
  have hsub : seg (q p) ⊆ h '' seg (2 * p) := by
    rw [image_seg h (h2 p hpF)]
    refine seg_subset (mem_seg.mpr ⟨1 / t, ⟨by positivity, ?_⟩, ?_⟩)
    · exact (div_le_one ht0).mpr (le_of_lt ht)
    · rw [toC_toRI, ← hte]
      change ((1 / t : ℝ) : ℂ) * ((t : ℂ) * q p) = q p
      have : (t : ℂ) ≠ 0 := by exact_mod_cast ht0.ne'
      push_cast
      field_simp
  exact image_mono (subset_biUnion_of_mem (u := fun p ↦ seg (2 * p)) hpF) (hsub hxq)

end Radial

/-- TBE-OP-6004: the homeomorphism group of the radial interval topology is a topological group
in the compact-open topology. -/
theorem op6004 : CompactOpenQuestions.CompactOpenGroupRadialInterval :=
  compactOpenHomeoGroup_of_bounds (fun _ hK h₀ ↦ exists_image_subset hK h₀)
    (fun _ hK h₀ ↦ exists_subset_image hK h₀)

end TopologyByExample.OpenProblems.Solutions.RadialIntervalCompactOpen

end
end _Consolidated_003

-- Source: RswCompactOpen.lean
section _Consolidated_004

/-!
# TBE-OP-6006

The homeomorphism group of the Rubin–Schori–Walsh space is not a topological group in the
compact-open topology. The proof is in `TopologyByExample.Spaces.RSWHomeoGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RswCompactOpen

/-- TBE-OP-6006: the compact-open homeomorphism group of the Rubin–Schori–Walsh space is not a
topological group. -/
theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupRswSpace :=
  rswSpace_not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.RswCompactOpen

end
end _Consolidated_004

-- Source: RudinCompactOpen.lean
section _Consolidated_005

/-!
# TBE-OP-6007 and TBE-OP-6008

The homeomorphism groups of Rudin's Dowker space and of its realcompactification are not
topological groups in the compact-open topology. The construction and proof are in
`TopologyByExample.Spaces.RudinBoxHomeomorphisms`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RudinCompactOpen

/-- TBE-OP-6007: the compact-open homeomorphism group of Rudin's Dowker space is not a
topological group. -/
theorem dowker_disproved : ¬ CompactOpenQuestions.CompactOpenGroupRudinDowkerSpace :=
  RudinDowker.not_compactOpenHomeoGroup

/-- TBE-OP-6008: the compact-open homeomorphism group of Rudin's realcompactification is not a
topological group. -/
theorem realcompactification_disproved :
    ¬ CompactOpenQuestions.CompactOpenGroupRudinRealcompactification :=
  RudinRealcompactification.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.RudinCompactOpen

end
end _Consolidated_005

-- Source: TbeOp5961.lean
section _Consolidated_006

/-!
# Compact-open composition on the collapsed Erdős dispersion space

The collapsed set is closed and discrete, so apart from infinity it has bounded
norm. Conditional coordinate swaps restricted to points with many coordinates equal to one fix it
and descend to the collapse, and the composition argument for the complete Erdős dispersion space
goes through. The proof is `TopologyByExample.CollapsedErdosInfinity.not_compactOpenHomeoGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5961

/-- TBE-OP-5961. Composition is not continuous in the compact-open homeomorphism group of the
collapsed Erdős dispersion space. -/
public theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupCollapsedErdosDispersionSpace :=
  TopologyByExample.CollapsedErdosInfinity.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5961

end _Consolidated_006

-- Source: TbeOp5963.lean
section _Consolidated_007

/-!
# Compact-open composition on the complete Erdős dispersion space

Norm-preserving conditional coordinate swaps of complete dyadic Erdős space
extend over the point at infinity. A swap of two far coordinates is uniformly small, and a second
swap of the first coordinate with a far one fixes the bounded part of any compact set, but their
composite moves a fixed point a definite distance. The proof is
`TopologyByExample.CompleteErdosInfinity.not_compactOpenHomeoGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5963

/-- TBE-OP-5963. Composition is not continuous in the compact-open homeomorphism group of the
complete Erdős dispersion space. -/
public theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupCompleteErdosDispersionSpace :=
  TopologyByExample.CompleteErdosInfinity.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5963

end _Consolidated_007

-- Source: TbeOp5970.lean
section _Consolidated_008

/-!
# TBE-OP-5970

The construction and proof are in `TopologyByExample.Spaces.DeletedRatNiemytzkiHomeomorphisms`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5970

/-- The catalogue statement follows from the space calculation. -/
theorem disproved :
    ¬ CompactOpenQuestions.CompactOpenGroupDeletedRationalBernsteinNiemytzkiCorkscrew :=
  not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5970

end
end _Consolidated_008

-- Source: TbeOp5971.lean
section _Consolidated_009

/-!
# Compact-open composition on the two-point Erdős dispersion double

Norm-preserving conditional coordinate swaps of complete dyadic Erdős space, extended over the
point at infinity, preserve the displacement defining the double and so act on both copies at
once. The composition argument for the complete Erdős dispersion space then applies. The proof
is `TopologyByExample.DispersionDouble.not_compactOpenHomeoGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5971

/-- TBE-OP-5971. Composition is not continuous in the compact-open homeomorphism group of the
two-point Erdős dispersion double. -/
public theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupDispersionPointDouble :=
  DispersionDouble.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5971

end _Consolidated_009

-- Source: TbeOp5972.lean
section _Consolidated_010

/-!
# Compact-open inversion on Duncan's space

Toggling membership of finitely many positive integers preserves asymptotic density
and defines an involutive homeomorphism. A compact set bounds each coordinate, so deleting a
sufficiently long block far out in the sequence escapes the compact set while keeping
the point in a prescribed neighbourhood. The proof is
`TopologyByExample.DuncanSpace.not_compactOpenHomeoGroup`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5972

/-- TBE-OP-5972. The compact-open homeomorphism group of Duncan's space
fails to have continuous inversion. -/
public theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupDuncanSpace :=
  DuncanSpace.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5972

end _Consolidated_010

-- Source: TbeOp5973.lean
section _Consolidated_011

/-!
# Compact-open composition on the Erdős norm-graph extension

Conditional coordinate swaps of complete dyadic Erdős space are the identity
near the adjoined point, so they act on the extension. A swap of two far coordinates is uniformly
close to the identity in the product uniformity, and a second swap of the first coordinate with a
far one fixes any prescribed compact set, but their composite moves a fixed point out of a fixed
neighbourhood. The proof is `TopologyByExample.ErdosNormExtension.not_compactOpenHomeoGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5973

/-- TBE-OP-5973. Composition is not continuous in the compact-open homeomorphism group of the
Erdős norm-graph extension. -/
public theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupErdosNormExtension :=
  TopologyByExample.ErdosNormExtension.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5973

end _Consolidated_011

-- Source: TbeOp5975.lean
section _Consolidated_012

/-!
# Compact-open inversion on the CDH scale space

The space is closed under finite changes of the coordinates of a sequence of natural numbers.
A neighbourhood fixes only an initial segment, whereas a compact set bounds each coordinate.
Changing one later coordinate gives the required escape from any compact test. The proof is
`TopologyByExample.OpenProblemLiteratureSpaces.fitzpatrickZhou_not_compactOpenHomeoGroup`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5975

/-- TBE-OP-5975. Compact-open inversion fails on this non-Polish CDH metric space. -/
public theorem disproved :
    ¬ CompactOpenQuestions.CompactOpenGroupFitzpatrickZhouCdhNonPolishMetric :=
  OpenProblemLiteratureSpaces.fitzpatrickZhou_not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5975

end _Consolidated_012

-- Source: TbeOp5998.lean
section _Consolidated_013

/-!
# TBE-OP-5998

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5998

/-- Kulesza's space fails the compact-open group condition. -/
theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupKuleszaSpace :=
  Kulesza.not_compactOpen

end TopologyByExample.OpenProblems.Solutions.TbeOp5998

end
end _Consolidated_013

-- Source: TbeOp6009.lean
section _Consolidated_014

/-!
# TBE-OP-6009

The construction and proof are in `TopologyByExample.Spaces.SeqCompactCorkscrewHomeomorphisms`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6009

/-- The catalogue statement follows from the space calculation. -/
theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupSeqCompactTychonoffCorkscrew :=
  not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp6009

end
end _Consolidated_014

-- Source: TbeOpBatch53.lean
section _Consolidated_015

/-!
# Batch 53 open-problem solutions (`TBE-OP-6000`, `TBE-OP-6010`, `TBE-OP-6016`)

Disproves `CompactOpenHomeoGroup` for three spaces (`NestedAngles`, `TopologistsSineCurve`, and
`WheelWithoutHub`) in ZFC using `TopologyByExample.Theorems.HomeomorphismGroupExamples3`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Batch53

/-- `TBE-OP-6000`: `NestedAngles` does not have a compact-open topological homeomorphism group. -/
theorem tbe_op_6000 :
    ¬TopologyByExample.OpenProblems.CompactOpenQuestions.CompactOpenGroupNestedAngles :=
  TopologyByExample.nestedAngles_not_compactOpenHomeoGroup

/-- `TBE-OP-6010`: `TopologistsSineCurve` does not have a compact-open topological homeomorphism
group. -/
theorem tbe_op_6010 :
    ¬TopologyByExample.OpenProblems.CompactOpenQuestions.CompactOpenGroupTopologistsSineCurve :=
  TopologyByExample.topologistsSineCurve_not_compactOpenHomeoGroup

/-- `TBE-OP-6016`: `WheelWithoutHub` does not have a compact-open topological homeomorphism
group. -/
theorem tbe_op_6016 :
    ¬TopologyByExample.OpenProblems.CompactOpenQuestions.CompactOpenGroupWheelWithoutHub :=
  TopologyByExample.wheelWithoutHub_not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.Batch53

end
end _Consolidated_015

-- Source: UniformCorkscrewConeCompactOpen.lean
section _Consolidated_016

/-!
# The compact-open homeomorphism group of the uniform cone over the Tychonoff corkscrew

TBE-OP-6014: for the uniform cone over the Tychonoff corkscrew, the compact-open topology does
not make the homeomorphism group a topological group.

A homeomorphism `g` of a space `X` lifts to the homeomorphism of the uniform cone that fixes the
apex and sends `(x, t)` to `(g x, t)` (`UniformCorkscrewConeCompactOpen.coneHomeo`). The lift is a
group homomorphism and, for an R₁ base, a topology inducing map for the compact-open topologies
(`UniformCorkscrewConeCompactOpen.isInducing_coneHomeo`): a compact set of the cone is, above any
positive height, a compact set of `X × (0, 1]`, and the cone's open sets around the apex contain
uniform strips, which every lift preserves. So if the cone's homeomorphism group is a
compact-open topological group, so is that of the base
(`UniformCorkscrewConeCompactOpen.compactOpenHomeoGroup_of_uniformCone`).

For the Tychonoff corkscrew itself composition is not continuous: the upper end has no compact
neighbourhood and is approached by isolated points, and isolated points are dense
(`HomeoGroups.not_compactOpenHomeoGroup_of_isolated_limit`, as for the sequentially compact
variant). Short arguments; not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.UniformCorkscrewConeCompactOpen

open UniformCone

section Lift

variable {X : Type*}

/-- The cone over a self-map: the apex is fixed and heights are kept. -/
def coneFun (f : X → X) (z : UniformCone X) : UniformCone X :=
  Option.map (Prod.map f id) z

theorem coneFun_apex (f : X → X) : coneFun f apex = apex := rfl

theorem coneFun_of (f : X → X) (p : X × ConeHeight) : coneFun f (of p) = of (f p.1, p.2) := rfl

variable [TopologicalSpace X]

theorem continuous_coneFun {f : X → X} (hf : Continuous f) : Continuous (coneFun f) := by
  rw [continuous_def]
  intro s hs
  obtain ⟨hs₁, hs₂⟩ := (isOpen_iff s).mp hs
  refine (isOpen_iff _).mpr ⟨hs₁.preimage (hf.prodMap continuous_id), fun ha ↦ ?_⟩
  obtain ⟨ε, hε, h⟩ := hs₂ ha
  exact ⟨ε, hε, fun p hp ↦ h (f p.1, p.2) hp⟩

/-- The homeomorphism of the uniform cone induced by a homeomorphism of the base. -/
def coneHomeo (g : X ≃ₜ X) : UniformCone X ≃ₜ UniformCone X where
  toFun := coneFun g
  invFun := coneFun g.symm
  left_inv z := by
    cases z with
    | none => rfl
    | some p => exact congrArg some (Prod.ext (g.symm_apply_apply p.1) rfl)
  right_inv z := by
    cases z with
    | none => rfl
    | some p => exact congrArg some (Prod.ext (g.apply_symm_apply p.1) rfl)
  continuous_toFun := continuous_coneFun g.continuous
  continuous_invFun := continuous_coneFun g.symm.continuous

theorem coneHomeo_trans (f g : X ≃ₜ X) :
    coneHomeo (f.trans g) = (coneHomeo f).trans (coneHomeo g) :=
  Homeomorph.ext fun z ↦ by cases z <;> rfl

theorem coneHomeo_symm (f : X ≃ₜ X) : coneHomeo f.symm = (coneHomeo f).symm :=
  Homeomorph.ext fun _ ↦ rfl

/-- `g ↦ g × id` on `X × (0, 1]`, as a map of mapping spaces. -/
def prodHeight (g : C(X, X)) : C(X × ConeHeight, X × ConeHeight) :=
  (g.comp ContinuousMap.fst).prodMk ContinuousMap.snd

theorem continuous_prodHeight [R1Space X] : Continuous (prodHeight (X := X)) :=
  ContinuousMap.continuous_prodMk.comp
    ((ContinuousMap.continuous_precomp _).prodMk continuous_const)

/-- Below a positive height, a compact set of the cone either contains nothing or is carried into
an open set containing the apex. -/
theorem exists_height {K U : Set (UniformCone X)} (hK : IsCompact K) (hU : IsOpen U)
    (hKU : apex ∈ K → apex ∈ U) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ p : X × ConeHeight, of p ∈ K → p.2.val < ε → ∀ y, of (y, p.2) ∈ U := by
  by_cases ha : apex ∈ K
  · obtain ⟨ε, hε, hsub⟩ := exists_strip_subset (hU.mem_nhds (hKU ha))
    exact ⟨ε, hε, fun p _ hp y ↦ hsub hp⟩
  · rcases K.eq_empty_or_nonempty with rfl | hne
    · exact ⟨1, one_pos, fun p hp ↦ hp.elim⟩
    obtain ⟨z, hz, hmin⟩ := hK.exists_isMinOn hne continuous_height.continuousOn
    cases z with
    | none => exact (ha hz).elim
    | some q =>
      refine ⟨q.2.val, q.2.property.1, fun p hp hlt ↦ ?_⟩
      exact ((not_lt.mpr (hmin hp)) hlt).elim

theorem isOpen_setOf_mapsTo [R1Space X] {K U : Set (UniformCone X)} (hK : IsCompact K)
    (hU : IsOpen U) :
    IsOpen[compactOpenHomeoTopology X] {g : X ≃ₜ X | MapsTo (coneHomeo g) K U} := by
  let := compactOpenHomeoTopology X
  by_cases hKU : apex ∈ K → apex ∈ U
  · obtain ⟨ε, hε0, hε⟩ := exists_height hK hU hKU
    let K' := (of : X × ConeHeight → UniformCone X) ⁻¹' (K ∩ {z | ε ≤ height z})
    have hK' : IsCompact K' := by
      refine isOpenEmbedding_of.isInducing.isCompact_preimage'
        (hK.inter_right (isClosed_le continuous_const continuous_height)) ?_
      rintro z ⟨-, hz⟩
      cases z with
      | none =>
        exact ((not_le.mpr hε0) hz).elim
      | some p => exact ⟨p, rfl⟩
    have he : {g : X ≃ₜ X | MapsTo (coneHomeo g) K U} =
        (fun g : X ≃ₜ X ↦ prodHeight g.toContinuousMap) ⁻¹'
          {F | MapsTo F K' (of ⁻¹' U)} := by
      ext g
      refine ⟨fun h p hp ↦ h hp.1, fun h z hz ↦ ?_⟩
      cases z with
      | none => exact hKU hz
      | some p =>
        by_cases hp : ε ≤ p.2.val
        · exact h (show p ∈ K' from ⟨hz, hp⟩)
        · exact hε p hz (not_le.mp hp) (g p.1)
    rw [he]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo hK' (hU.preimage continuous_of)).preimage
      (continuous_prodHeight.comp continuous_induced_dom)
  · have he : {g : X ≃ₜ X | MapsTo (coneHomeo g) K U} = ∅ := by
      push Not at hKU
      exact eq_empty_of_forall_notMem fun g h ↦ hKU.2 (h hKU.1)
    rw [he]
    exact isOpen_empty

theorem continuous_coneHomeo [R1Space X] :
    Continuous[compactOpenHomeoTopology X, compactOpenHomeoTopology (UniformCone X)]
      (coneHomeo (X := X)) := by
  let := compactOpenHomeoTopology X
  let := compactOpenHomeoTopology (UniformCone X)
  refine continuous_induced_rng.mpr (ContinuousMap.continuous_compactOpen.mpr fun K hK U hU ↦ ?_)
  exact isOpen_setOf_mapsTo hK hU

/-- For an R₁ base, lifting to the cone is a topology inducing map of homeomorphism groups. -/
theorem isInducing_coneHomeo [R1Space X] :
    @IsInducing _ _ (compactOpenHomeoTopology X) (compactOpenHomeoTopology (UniformCone X))
      (coneHomeo (X := X)) := by
  let := compactOpenHomeoTopology X
  let := compactOpenHomeoTopology (UniformCone X)
  let b : C(X, UniformCone X) := ⟨base, continuous_base⟩
  have hcomp : (fun G : C(UniformCone X, UniformCone X) ↦ G.comp b) ∘
      (fun h : UniformCone X ≃ₜ UniformCone X ↦ h.toContinuousMap) ∘ coneHomeo =
      b.comp ∘ fun g : X ≃ₜ X ↦ g.toContinuousMap := by
    funext g
    ext x
    rfl
  have hind : IsInducing (b.comp ∘ fun g : X ≃ₜ X ↦ g.toContinuousMap) :=
    (ContinuousMap.isInducing_postcomp b isEmbedding_base.isInducing).comp
      (IsInducing.induced _)
  rw [← hcomp] at hind
  exact IsInducing.of_comp continuous_coneHomeo
    ((ContinuousMap.continuous_precomp b).comp continuous_induced_dom) hind

/-- If the homeomorphisms of the uniform cone form a compact-open topological group, so do those
of an R₁ base. -/
theorem compactOpenHomeoGroup_of_uniformCone [R1Space X]
    (h : CompactOpenHomeoGroup (UniformCone X)) : CompactOpenHomeoGroup X := by
  let := compactOpenHomeoTopology X
  let := compactOpenHomeoTopology (UniformCone X)
  have hi := isInducing_coneHomeo (X := X)
  have hc := continuous_coneHomeo (X := X)
  refine ⟨hi.continuous_iff.mpr ?_, hi.continuous_iff.mpr ?_⟩
  · have he : (coneHomeo ∘ fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) =
        (fun q : (UniformCone X ≃ₜ UniformCone X) × (UniformCone X ≃ₜ UniformCone X) ↦
          q.1.trans q.2) ∘ Prod.map coneHomeo coneHomeo :=
      funext fun p ↦ coneHomeo_trans p.1 p.2
    rw [he]
    exact h.continuous_comp.comp (hc.prodMap hc)
  · have he : (coneHomeo ∘ fun f : X ≃ₜ X ↦ f.symm) =
        (fun f : UniformCone X ≃ₜ UniformCone X ↦ f.symm) ∘ coneHomeo :=
      funext coneHomeo_symm
    rw [he]
    exact h.continuous_symm.comp hc

end Lift

/-! ### The Tychonoff corkscrew -/

section Corkscrew

open TychonoffCorkscrew DeletedTychonoffPlank
open scoped _root_.OnePoint

theorem plank_not_isCompact : ¬IsCompact (univ : Set DeletedTychonoffPlank) := by
  intro h
  have hc := (h.image continuous_subtypeVal).isClosed
  let f : OnePoint OmegaOne → OnePoint OmegaOne × OnePoint ℕ := fun a ↦ (a, ∞)
  have hf : Continuous f := continuous_id.prodMk continuous_const
  have hs : range ((↑) : OmegaOne → OnePoint OmegaOne) ⊆
      f ⁻¹' (Subtype.val '' (univ : Set DeletedTychonoffPlank)) := by
    rintro _ ⟨a, rfl⟩
    exact ⟨mkCoe a ∞, trivial, rfl⟩
  obtain ⟨z, _, hz⟩ := closure_minimal hs (hc.preimage hf)
    (OnePoint.denseRange_coe (∞ : OnePoint OmegaOne))
  exact z.property hz

theorem pos_not_compact_nhds : ¬∃ K : Set TychonoffCorkscrew.Space, IsCompact K ∧ K ∈ 𝓝 .pos := by
  rintro ⟨K, hk, hm⟩
  obtain ⟨U, hs, ho, hu⟩ := mem_nhds_iff.mp hm
  obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp ho).2.2 hu
  have hpre : gluing.chart N ⁻¹' K = univ := eq_univ_of_forall fun y ↦ hs (hN N le_rfl y)
  exact plank_not_isCompact (hpre ▸ (gluing.closedEmbedding_chart N).isCompact_preimage hk)

/-- A point of the bottom row at the first ordinal. -/
noncomputable def corner : DeletedTychonoffPlank := mkCoe ⊥ (0 : ℕ)

theorem isOpen_chart_corner (n : ℤ) :
    IsOpen ({gluing.chart n corner} : Set TychonoffCorkscrew.Space) := by
  have hp : IsOpen ({corner} : Set DeletedTychonoffPlank) := by
    have h := isOpenEmbedding_mkCoe_zero.isOpenMap _ (OmegaOne.isOpen_Iic ⊥)
    rwa [Iic_bot, image_singleton] at h
  rw [← image_singleton (f := gluing.chart n) (a := corner)]
  exact gluing.isOpen_chart_image hp
    (disjoint_singleton_left.mpr (OnePoint.coe_ne_infty _))
    (disjoint_singleton_left.mpr (OnePoint.coe_ne_infty _)) n

/-- Composition is not continuous on the compact-open homeomorphism group of the corkscrew. -/
theorem tychonoffCorkscrew_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup TychonoffCorkscrew.Space := by
  have := TychonoffCorkscrew.scatteredSpace
  refine HomeoGroups.not_compactOpenHomeoGroup_of_isolated_limit ?_ .pos pos_not_compact_nhds ?_
  · rw [dense_iff_inter_open]
    intro U hU ne
    obtain ⟨x, hx, W, hw, hs⟩ := ScatteredSpace.exists_isolated ne
    refine ⟨x, hx, ?_⟩
    change IsOpen ({x} : Set TychonoffCorkscrew.Space)
    apply isOpen_iff_mem_nhds.mpr
    rintro y (rfl : y = x)
    exact mem_of_superset (inter_mem hw (hU.mem_nhds hx)) hs
  · intro U ho hu
    obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp ho).2.2 hu
    refine ⟨fun n ↦ gluing.chart ((n : ℤ) + N) corner,
      fun n ↦ ⟨hN _ (by omega) _, isOpen_chart_corner _⟩, ?_⟩
    apply (gluing.tendsto_pos fun _ ↦ corner).comp (f := fun n : ℕ ↦ (n : ℤ) + N)
    refine tendsto_atTop.mpr fun b ↦ eventually_atTop.mpr ⟨(b - N).toNat, ?_⟩
    exact fun i hi ↦ by omega

end Corkscrew

/-- **TBE-OP-6014.** The compact-open topology does not make the homeomorphism group of the
uniform cone over the Tychonoff corkscrew a topological group. -/
theorem op6014 : ¬CompactOpenQuestions.CompactOpenGroupUniformCorkscrewCone := fun h ↦
  tychonoffCorkscrew_not_compactOpenHomeoGroup (compactOpenHomeoGroup_of_uniformCone h)

end TopologyByExample.OpenProblems.Solutions.UniformCorkscrewConeCompactOpen

end
end _Consolidated_016

-- Source: NiemytzkiCompactOpen.lean
section _Consolidated_017

/-!
# Compact-open homeomorphism groups of the Niemytzki plane and the rational tangent disc space

TBE-OP-6001 and TBE-OP-6005: for the Niemytzki plane and for the rational tangent disc topology,
composition of homeomorphisms is not continuous for the compact-open topology.

More generally let `S` be a subspace of the Niemytzki plane containing the open upper half-plane
and the origin `p = (0, 0)`. A homeomorphism of the plane that fixes every point below some
positive height lifts to a homeomorphism of `S` (`NiemytzkiCompactOpen.lift`). Take
`L = {(10 y, y) : 0 ≤ y ≤ 1 / 100}`, a compact set through `p`, and `U = {p} ∪ D(0, 1)`, where
`D(0, r)` is the disc of radius `r` tangent to the axis at `p`. Given a compact set `K` and a
neighbourhood `V ⊇ {p} ∪ D(0, s)` of `p`, the points of `K` close to `p` lie in `{p} ∪ D(0, s / 4)`.
A square push inside `D(0, s)` moves `a = (w, w / 10) ∈ L` straight down to a point `u` just inside
`D(0, s)` but far from `D(0, s / 4)`, and a second square push, in a square missing `K`, moves `u`
down out of `D(0, 1)`. The composite moves `a` out of `U`, while both pushes pass every
compact-open test near the identity
(`CompactOpenPush.not_compactOpenHomeoGroup_of_comp_escape`). A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.NiemytzkiCompactOpen

open Niemytzki CompactOpenPush

/-! ### Lifting plane homeomorphisms -/

/-- A homeomorphism of the plane fixing every point of height at most `m`. -/
def FixedBelow (h : ℝ × ℝ ≃ₜ ℝ × ℝ) (m : ℝ) : Prop := ∀ q : ℝ × ℝ, q.2 ≤ m → h q = q

variable {h : ℝ × ℝ ≃ₜ ℝ × ℝ} {m : ℝ}

theorem FixedBelow.symm (hf : FixedBelow h m) : FixedBelow h.symm m := fun q hq ↦ by
  rw [Homeomorph.symm_apply_eq, hf q hq]

theorem FixedBelow.le (hf : FixedBelow h m) {q : ℝ × ℝ} (hq : m ≤ q.2) : m ≤ (h q).2 := by
  by_contra! h'
  have h1 : h (h q) = h q := hf (h q) h'.le
  have h2 : h q = q := h.injective h1
  rw [h2] at h'
  linarith

theorem FixedBelow.lt (hf : FixedBelow h m) {q : ℝ × ℝ} (hq : m < q.2) : m < (h q).2 := by
  by_contra! h'
  have h1 : h (h q) = h q := hf (h q) h'
  have h2 : h q = q := h.injective h1
  rw [h2] at h'
  linarith

theorem FixedBelow.snd_nonneg (hf : FixedBelow h m) (hm : 0 ≤ m) {q : ℝ × ℝ} (hq : 0 ≤ q.2) :
    0 ≤ (h q).2 := by
  rcases le_or_gt q.2 m with h1 | h1
  · rw [hf q h1]
    exact hq
  · exact hm.trans (hf.lt h1).le

/-- The map of the Niemytzki plane induced by a homeomorphism of the plane. -/
noncomputable def liftFun (h : ℝ × ℝ ≃ₜ ℝ × ℝ) (p : Niemytzki) : Niemytzki :=
  ofPlane (h p.toPlane)

theorem toPlane_liftFun (hf : FixedBelow h m) (hm : 0 ≤ m) (p : Niemytzki) :
    (liftFun h p).toPlane = h p.toPlane :=
  toPlane_ofPlane (hf.snd_nonneg hm p.snd_nonneg)

theorem liftFun_of_le (hf : FixedBelow h m) (hm : 0 ≤ m) {p : Niemytzki} (hp : p.toPlane.2 ≤ m) :
    liftFun h p = p :=
  toPlane_injective (by rw [toPlane_liftFun hf hm, hf _ hp])

theorem continuous_liftFun (hf : FixedBelow h m) (hm : 0 < m) : Continuous (liftFun h) := by
  refine continuous_iff_continuousAt.2 fun p ↦ ?_
  rcases lt_or_ge p.toPlane.2 m with hp | hp
  · refine continuousAt_id.congr ?_
    have ho : IsOpen {p : Niemytzki | p.toPlane.2 < m} :=
      isOpen_lt (continuous_snd.comp continuous_toPlane) continuous_const
    filter_upwards [ho.mem_nhds hp] with p' hp'
    exact (liftFun_of_le hf hm.le (le_of_lt hp')).symm
  · have hpos : 0 < (h p.toPlane).2 := hm.trans_le (hf.le hp)
    exact ContinuousAt.comp (g := ofPlane) (f := fun p : Niemytzki ↦ h p.toPlane)
      (continuousAt_ofPlane hpos) ((h.continuous.comp continuous_toPlane).continuousAt)

section Lift

variable (S : Set Niemytzki) (hS : ∀ p : Niemytzki, p.toPlane.2 ≠ 0 → p ∈ S)
include hS

theorem liftFun_mem (hf : FixedBelow h m) (hm : 0 < m) {p : Niemytzki} (hp : p ∈ S) :
    liftFun h p ∈ S := by
  rcases le_or_gt p.toPlane.2 m with h1 | h1
  · rw [liftFun_of_le hf hm.le h1]
    exact hp
  · apply hS
    rw [toPlane_liftFun hf hm.le]
    exact (hm.trans (hf.lt h1)).ne'

/-- The homeomorphism of `S` induced by a homeomorphism of the plane fixing every point of height
at most `m > 0`. -/
noncomputable def lift (hf : FixedBelow h m) (hm : 0 < m) : S ≃ₜ S where
  toFun p := ⟨liftFun h p, liftFun_mem S hS hf hm p.property⟩
  invFun p := ⟨liftFun h.symm p, liftFun_mem S hS hf.symm hm p.property⟩
  left_inv p := Subtype.ext (toPlane_injective (by
    simp [toPlane_liftFun hf.symm hm.le, toPlane_liftFun hf hm.le]))
  right_inv p := Subtype.ext (toPlane_injective (by
    simp [toPlane_liftFun hf.symm hm.le, toPlane_liftFun hf hm.le]))
  continuous_toFun := ((continuous_liftFun hf hm).comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := ((continuous_liftFun hf.symm hm).comp continuous_subtypeVal).subtype_mk _

theorem toPlane_lift (hf : FixedBelow h m) (hm : 0 < m) (p : S) :
    (lift S hS hf hm p).val.toPlane = h p.val.toPlane :=
  toPlane_liftFun hf hm.le p.val

end Lift


/-! ### Square pushes -/

theorem abs_sub_le_norm (q a : ℝ × ℝ) : |q.1 - a.1| ≤ ‖q - a‖ ∧ |q.2 - a.2| ≤ ‖q - a‖ := by
  rw [Prod.norm_def]
  exact ⟨le_max_left _ _, le_max_right _ _⟩

theorem fixedBelow_push (c : ℝ × ℝ) {R : ℝ} (hR : 0 < R) (v : ℝ × ℝ) (hv : ‖v‖ < R) :
    FixedBelow (push c hR v hv) (c.2 - R) := fun q hq ↦ by
  apply push_of_le
  have := (abs_sub_le_norm q c).2
  rw [abs_sub_comm, abs_of_nonneg (by linarith)] at this
  linarith

/-! ### The path `L` -/

/-- The slanted segment `y ↦ (10 y, y)`. -/
noncomputable def slant (y : ℝ) : Niemytzki := ofPlane (10 * y, y)

theorem toPlane_slant {y : ℝ} (hy : 0 ≤ y) : (slant y).toPlane = (10 * y, y) :=
  toPlane_ofPlane hy

theorem slant_zero : slant 0 = axisPt 0 := by
  simp only [slant, mul_zero, axisPt]

theorem slant_mem_disc {y r : ℝ} (hy : 0 < y) (hyr : 101 * y < 2 * r) :
    slant y ∈ disc 0 r := by
  rw [slant, ofPlane_mem_disc_iff (show 0 ≤ (10 * y, y).2 from hy.le)]
  simp only [planeDisc, mem_ofPred_eq, sub_zero]
  nlinarith

theorem continuousOn_slant : ContinuousOn slant (Ici 0) := by
  intro y hy
  rcases (mem_Ici.1 hy).eq_or_lt with rfl | hy
  · unfold ContinuousWithinAt
    rw [slant_zero]
    refine ((hasBasis_nhds_axisPt 0).tendsto_right_iff).2 fun r hr ↦ ?_
    filter_upwards [self_mem_nhdsWithin,
      nhdsWithin_le_nhds (Iio_mem_nhds (show (0 : ℝ) < 2 * r / 101 by positivity))] with u hu hur
    rcases (mem_Ici.1 hu).eq_or_lt with rfl | hu0
    · exact Or.inl slant_zero
    · refine Or.inr (slant_mem_disc hu0 ?_)
      have : u < 2 * r / 101 := hur
      linarith
  · exact (ContinuousAt.comp (g := ofPlane) (f := fun y : ℝ ↦ (10 * y, y))
      (continuousAt_ofPlane (q := (10 * y, y)) hy)
      (by fun_prop : Continuous fun y : ℝ ↦ (10 * y, y)).continuousAt).continuousWithinAt

/-! ### The two squares -/

/-- The square of the first push lies in the tangent disc of radius `s`. -/
theorem sqF_alg {s w c' x y : ℝ} (hs : 0 < s) (hw : 0 < w) (hws : w ≤ s / 20)
    (hc's : c' * s = 3 / 4) (hc' : 0 < c') (hx : |x - w| < w / 10 - c' * w ^ 2)
    (hy : |y - w / 10| < w / 10 - c' * w ^ 2) : x ^ 2 + y ^ 2 < 2 * s * y := by
  rw [abs_lt] at hx hy
  have hc'w : c' * w ≤ 3 / 80 := by nlinarith
  have hy0 : c' * w ^ 2 < y := by linarith
  have hy1 : y < w / 5 := by nlinarith
  have hx0 : 0 < x := by nlinarith
  have hx1 : x < 11 / 10 * w := by nlinarith
  have hA : x ^ 2 < 121 / 100 * w ^ 2 := by nlinarith
  have hypos : 0 < y := lt_trans (by positivity) hy0
  have hB : y ^ 2 < y * (w / 5) := by rw [sq]; exact mul_lt_mul_of_pos_left hy1 hypos
  have hC : c' * w ^ 2 * (2 * s - w / 5) < y * (2 * s - w / 5) :=
    mul_lt_mul_of_pos_right hy0 (by linarith)
  have hD : c' * w ^ 2 * (2 * s - w / 5) = 3 / 2 * w ^ 2 - c' * w * w ^ 2 / 5 := by
    linear_combination (2 * w ^ 2) * hc's
  have hE : c' * w * w ^ 2 / 5 ≤ 3 / 400 * w ^ 2 := by nlinarith
  nlinarith

/-- The square of the second push lies above the axis, near the origin, and outside the closed
tangent disc of radius `s / 4`. -/
theorem sqG_alg {s w c ε x y : ℝ} (hs : 0 < s) (hw : 0 < w) (hws : w ≤ s / 20)
    (hwε : w ≤ ε / 2) (hcs : c * s = 7 / 8)
    (hx : |x - w| < (c - 1 / 8) * w ^ 2) (hy : |y - c * w ^ 2| < (c - 1 / 8) * w ^ 2) :
    0 < y ∧ max |x| |y| < ε ∧ 2 * (s / 4) * y < x ^ 2 + y ^ 2 := by
  rw [abs_lt] at hx hy
  have hcw : c * w ≤ 7 / 160 := by nlinarith
  have hy0 : w ^ 2 / 8 < y := by nlinarith
  have hy1 : y < 2 * c * w ^ 2 := by nlinarith
  have hx0 : w * (153 / 160) < x := by nlinarith
  have hx1 : x < 2 * w := by nlinarith
  have hypos : 0 < y := lt_trans (by positivity) hy0
  refine ⟨hypos, ?_, ?_⟩
  · rw [abs_of_pos (by nlinarith), abs_of_pos hypos]
    exact max_lt (by linarith) (by nlinarith)
  · have hsq : s * y < 2 * (c * s) * w ^ 2 := by nlinarith
    rw [hcs] at hsq
    nlinarith

theorem not_mem_planeDisc_one (w : ℝ) : (w, w ^ 2 / 4) ∉ planeDisc 0 1 := by
  simp only [planeDisc, mem_ofPred_eq, sub_zero]
  nlinarith [sq_nonneg (w ^ 2)]

/-! ### The main argument -/

/-- In a subspace of the Niemytzki plane containing the open upper half-plane and the origin,
composition of homeomorphisms is not continuous for the compact-open topology. -/
theorem not_compactOpenHomeoGroup {S : Set Niemytzki}
    (hS : ∀ p : Niemytzki, p.toPlane.2 ≠ 0 → p ∈ S) (h0 : axisPt 0 ∈ S) :
    ¬ CompactOpenHomeoGroup S := by
  have hmemL : ∀ y : Icc (0 : ℝ) (1 / 100), slant y ∈ S := by
    rintro ⟨y, hy0, -⟩
    rcases hy0.eq_or_lt with rfl | hy
    · rw [slant_zero]
      exact h0
    · exact hS _ (by rw [toPlane_slant hy.le]; exact hy.ne')
  let ℓ : Icc (0 : ℝ) (1 / 100) → S := fun y ↦ ⟨slant y, hmemL y⟩
  have hℓ : Continuous ℓ :=
    ((continuousOn_slant.mono Icc_subset_Ici_self).domRestrict).subtype_mk _
  let p0 : S := ⟨axisPt 0, h0⟩
  let U : Set S := Subtype.val ⁻¹' insert (axisPt 0) (disc 0 1)
  have hU : IsOpen U := (isOpen_insert_disc 0 one_pos).preimage continuous_subtypeVal
  have hLU : range ℓ ⊆ U := by
    rintro _ ⟨⟨y, hy0, hy1⟩, rfl⟩
    rcases hy0.eq_or_lt with rfl | hy
    · exact Or.inl slant_zero
    · exact Or.inr (slant_mem_disc hy (by linarith))
  refine not_compactOpenHomeoGroup_of_comp_escape p0 (isCompact_range hℓ) hU hLU ?_
  intro K V hK hV hp0V
  -- the tangent disc inside `V`
  obtain ⟨s0, hs0, hs0V⟩ : ∃ s0, 0 < s0 ∧
      ∀ q : S, q.val ∈ insert (axisPt 0) (disc 0 s0) → q ∈ V := by
    obtain ⟨u, hu, huV⟩ := mem_nhds_subtype S p0 V |>.1 (hV.mem_nhds hp0V)
    obtain ⟨r, hr, hru⟩ := (hasBasis_nhds_axisPt 0).mem_iff.1 hu
    exact ⟨r, hr, fun q hq ↦ huV (hru hq)⟩
  obtain ⟨s, hs, hs1, hss0⟩ : ∃ s : ℝ, 0 < s ∧ s ≤ 1 ∧ s ≤ s0 :=
    ⟨min s0 1, lt_min hs0 one_pos, min_le_right _ _, min_le_left _ _⟩
  have hsV : ∀ q : S, q.val ∈ disc 0 s → q ∈ V := fun q hq ↦
    hs0V q (Or.inr (disc_mono hss0 hq))
  -- points of `K` near the origin lie in `{p} ∪ D(0, s / 4)`
  obtain ⟨ε, hε, hεK⟩ : ∃ ε > 0, ∀ k ∈ K, ‖k.val.toPlane‖ < ε →
      k.val ∈ insert (axisPt 0) (disc 0 (s / 4)) := by
    let N : Set S := Subtype.val ⁻¹' insert (axisPt 0) (disc 0 (s / 4))
    have hN : IsOpen N := (isOpen_insert_disc 0 (by positivity)).preimage continuous_subtypeVal
    have hC : IsCompact ((fun k : S ↦ k.val.toPlane) '' (K \ N)) :=
      (hK.diff hN).image (continuous_toPlane.comp continuous_subtypeVal)
    have h0C : (0 : ℝ × ℝ) ∉ (fun k : S ↦ k.val.toPlane) '' (K \ N) := by
      rintro ⟨k, ⟨-, hkN⟩, hk0⟩
      apply hkN
      left
      refine toPlane_injective ?_
      simp only at hk0
      rw [hk0, toPlane_axisPt]
      rfl
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hC.isClosed.isOpen_compl 0 h0C
    refine ⟨ε, hε, fun k hk hkε ↦ ?_⟩
    by_contra hkN
    exact hball (mem_ball_zero_iff.2 hkε) ⟨k, ⟨hk, hkN⟩, rfl⟩
  -- the parameters
  obtain ⟨w, hw, hws, hwε⟩ : ∃ w : ℝ, 0 < w ∧ w ≤ s / 20 ∧ w ≤ ε / 2 :=
    ⟨min (s / 20) (ε / 2), lt_min (by positivity) (by positivity), min_le_left _ _,
      min_le_right _ _⟩
  obtain ⟨c, hcs, hc⟩ : ∃ c : ℝ, c * s = 7 / 8 ∧ 0 < c :=
    ⟨7 / (8 * s), by field_simp, by positivity⟩
  obtain ⟨c', hc's, hc'⟩ : ∃ c' : ℝ, c' * s = 3 / 4 ∧ 0 < c' :=
    ⟨3 / (4 * s), by field_simp, by positivity⟩
  have hcw : c * w ≤ 7 / 160 := by nlinarith
  have hc'w : c' * w ≤ 3 / 80 := by nlinarith
  have hc1 : 7 / 8 ≤ c := by nlinarith
  -- the pushes: `a = (w, w / 10)` to `u = (w, c w²)` to `z = (w, w² / 4)`
  have hRf : 0 < w / 10 - c' * w ^ 2 := by nlinarith
  have hRg : 0 < (c - 1 / 8) * w ^ 2 := by nlinarith
  have hvf : ‖((w, c * w ^ 2) : ℝ × ℝ) - (w, w / 10)‖ < w / 10 - c' * w ^ 2 := by
    rw [Prod.norm_def]
    simp only [Prod.mk_sub_mk, sub_self, norm_zero, Real.norm_eq_abs]
    rw [abs_of_neg (by nlinarith), max_eq_right (by nlinarith)]
    nlinarith
  have hvg : ‖((w, w ^ 2 / 4) : ℝ × ℝ) - (w, c * w ^ 2)‖ < (c - 1 / 8) * w ^ 2 := by
    rw [Prod.norm_def]
    simp only [Prod.mk_sub_mk, sub_self, norm_zero, Real.norm_eq_abs]
    rw [abs_of_neg (by nlinarith), max_eq_right (by nlinarith)]
    nlinarith
  let F := push ((w, w / 10) : ℝ × ℝ) hRf _ hvf
  let G := push ((w, c * w ^ 2) : ℝ × ℝ) hRg _ hvg
  have hFfix : FixedBelow F (c' * w ^ 2) := by
    have := fixedBelow_push ((w, w / 10) : ℝ × ℝ) hRf _ hvf
    convert this using 1
    ring
  have hGfix : FixedBelow G (w ^ 2 / 8) := by
    have := fixedBelow_push ((w, c * w ^ 2) : ℝ × ℝ) hRg _ hvg
    convert this using 1
    ring
  have hFm : 0 < c' * w ^ 2 := by positivity
  have hGm : 0 < w ^ 2 / 8 := by positivity
  let f : S ≃ₜ S := lift S hS hFfix hFm
  let g : S ≃ₜ S := lift S hS hGfix hGm
  have hsqF : ∀ q : ℝ × ℝ, ‖q - (w, w / 10)‖ < w / 10 - c' * w ^ 2 → q ∈ planeDisc 0 s := by
    intro q hq
    obtain ⟨h1, h2⟩ := abs_sub_le_norm q (w, w / 10)
    simp only [planeDisc, mem_ofPred_eq, sub_zero]
    exact sqF_alg hs hw hws hc's hc' (h1.trans_lt hq) (h2.trans_lt hq)
  have hyL : w / 10 ∈ Icc (0 : ℝ) (1 / 100) := ⟨by positivity, by linarith⟩
  refine ⟨f, g, ?_, ?_, ℓ ⟨w / 10, hyL⟩, ⟨⟨w / 10, hyL⟩, rfl⟩, ?_⟩
  · -- `f` passes the test
    intro y _
    rcases push_eq_or_mem ((w, w / 10) : ℝ × ℝ) hRf _ hvf y.val.toPlane with hy | ⟨hy1, hy2⟩
    · left
      refine Subtype.ext (toPlane_injective ?_)
      rw [toPlane_lift S hS hFfix hFm]
      exact hy
    · right
      refine ⟨hsV y (hsqF _ hy1), hsV (f y) ?_⟩
      have : (f y).val.toPlane = F y.val.toPlane := toPlane_lift S hS hFfix hFm y
      rw [disc_eq_preimage, mem_preimage, this]
      exact hsqF _ hy2
  · -- `g` fixes `K`
    intro y hy
    left
    refine Subtype.ext (toPlane_injective ?_)
    rw [toPlane_lift S hS hGfix hGm]
    rcases push_eq_or_mem ((w, c * w ^ 2) : ℝ × ℝ) hRg _ hvg y.val.toPlane with hy' | ⟨hy1, -⟩
    · exact hy'
    · exfalso
      obtain ⟨h1, h2⟩ := abs_sub_le_norm y.val.toPlane (w, c * w ^ 2)
      obtain ⟨hpos, hε', hout⟩ :=
        sqG_alg hs hw hws hwε hcs (h1.trans_lt hy1) (h2.trans_lt hy1)
      have hnorm : ‖y.val.toPlane‖ < ε := by
        rw [Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs]
        exact hε'
      rcases hεK y hy hnorm with h | h
      · rw [h, toPlane_axisPt] at hpos
        exact lt_irrefl _ hpos
      · have : y.val.toPlane ∈ planeDisc 0 (s / 4) := h
        simp only [planeDisc, mem_ofPred_eq, sub_zero] at this
        linarith
  · -- the composite sends `a` out of `U`
    have hfa : (f (ℓ ⟨w / 10, hyL⟩)).val.toPlane = (w, c * w ^ 2) := by
      rw [toPlane_lift S hS hFfix hFm]
      change F (slant (w / 10)).toPlane = _
      rw [toPlane_slant (by positivity)]
      have : ((10 * (w / 10), w / 10) : ℝ × ℝ) = (w, w / 10) := by
        congr 1
        ring
      rw [this]
      change push ((w, w / 10) : ℝ × ℝ) hRf _ hvf (w, w / 10) = _
      rw [push_center]
      abel
    have hz : (g (f (ℓ ⟨w / 10, hyL⟩))).val.toPlane = (w, w ^ 2 / 4) := by
      rw [toPlane_lift S hS hGfix hGm, hfa]
      change push ((w, c * w ^ 2) : ℝ × ℝ) hRg _ hvg (w, c * w ^ 2) = _
      rw [push_center]
      abel
    intro hU'
    rcases hU' with h | h
    · rw [h, toPlane_axisPt] at hz
      have := congrArg Prod.snd hz
      simp only at this
      have : 0 < w ^ 2 / 4 := by positivity
      linarith
    · have : (g (f (ℓ ⟨w / 10, hyL⟩))).val.toPlane ∈ planeDisc 0 1 := h
      rw [hz] at this
      exact not_mem_planeDisc_one w this

/-- TBE-OP-6001: the Niemytzki plane. -/
theorem op6001 : ¬ CompactOpenQuestions.CompactOpenGroupNiemytzkiPlane := fun h ↦
  not_compactOpenHomeoGroup (S := univ) (fun _ _ ↦ trivial) trivial
    ((Homeomorph.compactOpenHomeoGroup_iff (Homeomorph.Set.univ Niemytzki)).2 h)

/-- TBE-OP-6005: the rational tangent disc topology. -/
theorem op6005 : ¬ CompactOpenQuestions.CompactOpenGroupRationalTangentDisc :=
  not_compactOpenHomeoGroup (S := RationalTangentDisc.carrier) (fun _ hp ↦ Or.inl hp)
    (Or.inr ⟨0, by simp only [Rat.cast_zero, toPlane_axisPt]⟩)

end TopologyByExample.OpenProblems.Solutions.NiemytzkiCompactOpen

end
end _Consolidated_017

-- Source: SineCurveCompactOpen.lean
section _Consolidated_018

/-!
# The compact-open homeomorphism group of the topologist's sine curve

TBE-OP-6010: for the topologist's sine curve `S = {(0, 0)} ∪ {(x, sin x⁻¹) : 0 < x ≤ 1}`,
composition of homeomorphisms is not continuous for the compact-open topology.

Parametrise the graph by `t ↦ (t⁻¹, sin t)`, `t ≥ 1`. A homeomorphism of `ℝ` fixing every point
outside a compact interval of `(1, ∞)` induces a homeomorphism of `S` fixing the origin
(`SineCurveCompactOpen.lift`). Take `L = {origin} ∪ {(1 / (kπ), 0)}` and
`U = {|y| < 1 / 2}`. Given a compact set `K` and a neighbourhood `V` of the origin, choose `κ`
small and `T = kπ` large. A push supported in `(T - κ, T + κ)`, where the curve stays near the
origin, moves the parameter `T` to `T + 0.95 κ`; the inverse of a push supported in
`(T + 0.9 κ, T + π - 0.9 κ)`, where `|sin| > κ / 2` and so (for `T` large) the curve misses `K`,
moves it on to the peak `T + π / 2`. Both pass every compact-open test near the identity, and the
composite moves a point of `L` out of `U`
(`CompactOpenPush.not_compactOpenHomeoGroup_of_comp_escape`). A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric Real

namespace TopologyByExample.OpenProblems.Solutions.SineCurveCompactOpen

open SineCurves TopologistsSineCurve CompactOpenPush

/-- A homeomorphism of the line fixing every point outside `(A, B)`. -/
def FixedOff (φ : ℝ ≃ₜ ℝ) (A B : ℝ) : Prop := ∀ t : ℝ, t ≤ A ∨ B ≤ t → φ t = t

variable {φ : ℝ ≃ₜ ℝ} {A B : ℝ}

theorem FixedOff.symm (hf : FixedOff φ A B) : FixedOff φ.symm A B := fun t ht ↦ by
  rw [Homeomorph.symm_apply_eq, hf t ht]

theorem FixedOff.gt (hf : FixedOff φ A B) {t : ℝ} (ht : A < t) : A < φ t := by
  by_contra! h'
  have h2 : φ t = t := φ.injective (hf (φ t) (Or.inl h'))
  rw [h2] at h'
  linarith

theorem FixedOff.one_le (hf : FixedOff φ A B) (hA : 1 ≤ A) {t : ℝ} (ht : 1 ≤ t) : 1 ≤ φ t := by
  rcases le_or_gt t A with h | h
  · rw [hf t (Or.inl h)]
    exact ht
  · exact hA.trans (hf.gt h).le

/-- The point of the graph with parameter `t`. -/
noncomputable def pt (t : ℝ) : ℝ × ℝ := (t⁻¹, sin t)

theorem pt_mem {t : ℝ} (ht : 1 ≤ t) : pt t ∈ sineCurve :=
  Or.inr ⟨t⁻¹, ⟨inv_pos.2 (by linarith), inv_le_one_of_one_le₀ ht⟩, by simp only [inv_inv, pt]⟩

theorem fst_mem_Ioc {p : TopologistsSineCurve} (h : 0 < p.val.1) : p.val.1 ∈ Ioc 0 1 :=
  (of_mem_graph (mem_graph_of_pos p.property h)).1

theorem val_eq_pt {p : TopologistsSineCurve} (h : 0 < p.val.1) : p.val = pt p.val.1⁻¹ := by
  have := (of_mem_graph (mem_graph_of_pos p.property h)).2
  ext
  · simp only [pt, inv_inv]
  · simp only [this, pt, inv_inv]

theorem one_le_inv {p : TopologistsSineCurve} (h : 0 < p.val.1) : 1 ≤ p.val.1⁻¹ :=
  one_le_inv₀ h |>.2 (fst_mem_Ioc h).2

/-- The map of the sine curve induced by a homeomorphism of the parameter line. -/
noncomputable def liftFun (hf : FixedOff φ A B) (hA : 1 ≤ A) (p : TopologistsSineCurve) :
    TopologistsSineCurve :=
  if h : 0 < p.val.1 then ⟨pt (φ p.val.1⁻¹), pt_mem (hf.one_le hA (one_le_inv h))⟩ else p

theorem val_liftFun_of_pos (hf : FixedOff φ A B) (hA : 1 ≤ A) {p : TopologistsSineCurve}
    (h : 0 < p.val.1) : (liftFun hf hA p).val = pt (φ p.val.1⁻¹) := by
  simp only [liftFun, h, ↓reduceDIte]

theorem liftFun_of_not_pos (hf : FixedOff φ A B) (hA : 1 ≤ A) {p : TopologistsSineCurve}
    (h : ¬ 0 < p.val.1) : liftFun hf hA p = p := by
  simp only [liftFun, h, ↓reduceDIte]

theorem liftFun_of_lt (hf : FixedOff φ A B) (hA : 1 ≤ A) (hB : 0 < B)
    {p : TopologistsSineCurve} (hp : p.val.1 < B⁻¹) : liftFun hf hA p = p := by
  by_cases h : 0 < p.val.1
  · refine Subtype.ext ?_
    rw [val_liftFun_of_pos hf hA h, hf _ (Or.inr ?_), ← val_eq_pt h]
    rw [le_inv_comm₀ hB h]
    exact hp.le
  · exact liftFun_of_not_pos hf hA h

theorem continuousAt_pt {t : ℝ} (ht : t ≠ 0) : ContinuousAt pt t :=
  (continuousAt_inv₀ ht).prodMk continuous_sin.continuousAt

theorem continuous_liftFun (hf : FixedOff φ A B) (hA : 1 ≤ A) (hB : 0 < B) :
    Continuous (liftFun hf hA) := by
  refine continuous_iff_continuousAt.2 fun p ↦ ?_
  by_cases h : 0 < p.val.1
  · rw [IsInducing.subtypeVal.continuousAt_iff]
    have ho : IsOpen {q : TopologistsSineCurve | 0 < q.val.1} :=
      isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)
    have he : (fun q ↦ (liftFun hf hA q).val) =ᶠ[𝓝 p] fun q ↦ pt (φ q.val.1⁻¹) := by
      filter_upwards [ho.mem_nhds h] with q hq
      exact val_liftFun_of_pos hf hA hq
    refine ContinuousAt.congr ?_ he.symm
    have h1 : 1 ≤ φ p.val.1⁻¹ := hf.one_le hA (one_le_inv h)
    have hc : ContinuousAt (fun q : TopologistsSineCurve ↦ q.val.1⁻¹) p :=
      ContinuousAt.comp (g := fun x : ℝ ↦ x⁻¹) (f := fun q : TopologistsSineCurve ↦ q.val.1)
        (continuousAt_inv₀ h.ne') (continuous_fst.comp continuous_subtypeVal).continuousAt
    exact ContinuousAt.comp (g := pt) (f := fun q : TopologistsSineCurve ↦ φ q.val.1⁻¹)
      (continuousAt_pt (by linarith)) (φ.continuous.continuousAt.comp hc)
  · have h0 : p.val.1 = 0 := le_antisymm (not_lt.1 h) (fst_nonneg p.property)
    refine continuousAt_id.congr ?_
    have ho : IsOpen {q : TopologistsSineCurve | q.val.1 < B⁻¹} :=
      isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const
    filter_upwards [ho.mem_nhds (show p.val.1 < B⁻¹ by rw [h0]; positivity)] with q hq
    exact (liftFun_of_lt hf hA hB hq).symm

theorem liftFun_symm_liftFun (hf : FixedOff φ A B) (hA : 1 ≤ A) (p : TopologistsSineCurve) :
    liftFun hf.symm hA (liftFun hf hA p) = p := by
  by_cases h : 0 < p.val.1
  · have h1 : 1 ≤ φ p.val.1⁻¹ := hf.one_le hA (one_le_inv h)
    have hv := val_liftFun_of_pos hf hA h
    have h2 : 0 < (liftFun hf hA p).val.1 := by
      rw [hv]
      exact inv_pos.2 (by linarith)
    refine Subtype.ext ?_
    rw [val_liftFun_of_pos hf.symm hA h2, hv, val_eq_pt h]
    simp only [pt, inv_inv, Homeomorph.symm_apply_apply]
  · rw [liftFun_of_not_pos hf hA h, liftFun_of_not_pos hf.symm hA h]

/-- The homeomorphism of the sine curve induced by a homeomorphism of the parameter line fixing
every point outside `(A, B)`, where `1 ≤ A` and `0 < B`. -/
noncomputable def lift (hf : FixedOff φ A B) (hA : 1 ≤ A) (hB : 0 < B) :
    TopologistsSineCurve ≃ₜ TopologistsSineCurve where
  toFun := liftFun hf hA
  invFun := liftFun hf.symm hA
  left_inv := liftFun_symm_liftFun hf hA
  right_inv p := by
    have := liftFun_symm_liftFun (φ := φ.symm) hf.symm hA p
    simpa only [Homeomorph.symm_symm] using this
  continuous_toFun := continuous_liftFun hf hA hB
  continuous_invFun := continuous_liftFun hf.symm hA hB

theorem fixedOff_push (c : ℝ) {R : ℝ} (hR : 0 < R) (v : ℝ) (hv : ‖v‖ < R) :
    FixedOff (push c hR v hv) (c - R) (c + R) := fun t ht ↦ by
  apply push_of_le
  rw [Real.norm_eq_abs]
  rcases ht with ht | ht
  · rw [abs_of_nonpos (by linarith)]
    linarith
  · rw [abs_of_nonneg (by linarith)]
    linarith

/-! ### Estimates on the sine -/

theorem abs_sin_sub (t : ℝ) (n : ℕ) : |sin t| = |sin (t - n * π)| := by
  have := sin_add_nat_mul_pi (t - n * π) n
  rw [sub_add_cancel] at this
  rw [this, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]

theorem half_lt_sin {κ θ : ℝ} (hκ : 0 < κ) (h1 : 9 / 10 * κ < θ) (h2 : θ < π - 9 / 10 * κ) :
    κ / 2 < sin θ := by
  have hpi := pi_gt_three
  have hpi' := pi_lt_d2
  rcases le_or_gt θ (π / 2) with h | h
  · have := mul_le_sin (by linarith) h
    have : 2 / π * (9 / 10 * κ) < 2 / π * θ := by gcongr
    have : κ / 2 < 2 / π * (9 / 10 * κ) := by
      rw [div_mul_eq_mul_div, lt_div_iff₀ (by positivity)]
      nlinarith
    linarith
  · rw [← sin_pi_sub]
    have := mul_le_sin (show 0 ≤ π - θ by linarith) (by linarith)
    have : 2 / π * (9 / 10 * κ) < 2 / π * (π - θ) := by gcongr; linarith
    have : κ / 2 < 2 / π * (9 / 10 * κ) := by
      rw [div_mul_eq_mul_div, lt_div_iff₀ (by positivity)]
      nlinarith
    linarith

/-! ### The main argument -/

/-- The point `(1 / ((n + 1) π), 0)` of the sine curve. -/
noncomputable def zero (n : ℕ) : TopologistsSineCurve :=
  ⟨pt ((n + 1 : ℕ) * π), pt_mem (by
    have : (1 : ℝ) ≤ (n + 1 : ℕ) := by exact_mod_cast Nat.succ_pos n
    nlinarith [pi_gt_three])⟩

theorem tendsto_zero : Tendsto zero atTop (𝓝 origin) := by
  rw [tendsto_subtype_rng]
  change Tendsto (fun n : ℕ ↦ pt ((n + 1 : ℕ) * π)) atTop (𝓝 ((0 : ℝ), (0 : ℝ)))
  have h1 : Tendsto (fun n : ℕ ↦ ((n + 1 : ℕ) * π : ℝ)) atTop atTop :=
    (tendsto_natCast_atTop_atTop.comp (tendsto_add_atTop_nat 1)).atTop_mul_const pi_pos
  refine (tendsto_inv_atTop_zero.comp h1).prodMk_nhds ?_
  simp only [sin_nat_mul_pi]
  exact tendsto_const_nhds

/-- TBE-OP-6010: composition of homeomorphisms of the topologist's sine curve is not continuous
for the compact-open topology. -/
theorem op6010 : ¬ CompactOpenQuestions.CompactOpenGroupTopologistsSineCurve := by
  change ¬ CompactOpenHomeoGroup TopologistsSineCurve
  let U : Set TopologistsSineCurve := {q | |q.val.2| < 1 / 2}
  have hU : IsOpen U :=
    isOpen_lt (continuous_abs.comp (continuous_snd.comp continuous_subtypeVal)) continuous_const
  have hLU : insert origin (range zero) ⊆ U := by
    rintro _ (rfl | ⟨n, rfl⟩)
    · change |(0 : ℝ)| < 1 / 2
      norm_num
    · change |sin ((n + 1 : ℕ) * π)| < 1 / 2
      rw [sin_nat_mul_pi]
      norm_num
  refine not_compactOpenHomeoGroup_of_comp_escape origin tendsto_zero.isCompact_insert_range hU
    hLU ?_
  intro K V hK hV hoV
  obtain ⟨ρ, hρ, hρV⟩ := Metric.isOpen_iff.1 hV origin hoV
  obtain ⟨κ, hκ, hκρ, hκ4⟩ : ∃ κ : ℝ, 0 < κ ∧ κ < ρ ∧ κ ≤ 1 / 4 :=
    ⟨min (ρ / 2) (1 / 4), lt_min (by positivity) (by norm_num),
      (min_le_left _ _).trans_lt (by linarith), min_le_right _ _⟩
  -- points of `K` with small abscissa are low
  obtain ⟨δ, hδ, hδK⟩ : ∃ δ > 0, ∀ q ∈ K, q.val.1 < δ → |q.val.2| < κ / 2 := by
    let K' := K ∩ {q : TopologistsSineCurve | κ / 2 ≤ |q.val.2|}
    have hK' : IsCompact K' := hK.inter_right
      (isClosed_le continuous_const (continuous_abs.comp (continuous_snd.comp
        continuous_subtypeVal)))
    have hC : IsCompact ((fun q : TopologistsSineCurve ↦ q.val.1) '' K') :=
      hK'.image (continuous_fst.comp continuous_subtypeVal)
    have h0 : (0 : ℝ) ∉ (fun q : TopologistsSineCurve ↦ q.val.1) '' K' := by
      rintro ⟨q, ⟨-, hq⟩, hq0⟩
      simp only at hq0
      have : q.val = (0, 0) := by
        rcases q.property with h | h
        · exact h
        · exact absurd hq0 (of_mem_graph h).1.1.ne'
      have hq' : κ / 2 ≤ |q.val.2| := hq
      rw [this] at hq'
      simp only [abs_zero] at hq'
      linarith
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hC.isClosed.isOpen_compl 0 h0
    refine ⟨δ, hδ, fun q hq hqδ ↦ ?_⟩
    by_contra! hle
    refine hball ?_ ⟨q, ⟨hq, hle⟩, rfl⟩
    rw [mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg (fst_nonneg q.property)]
    exact hqδ
  -- the parameter `T = (n + 1) π`
  obtain ⟨n, hn⟩ := exists_nat_gt (2 + δ⁻¹ + ρ⁻¹)
  set T : ℝ := (n + 1 : ℕ) * π with hT
  have hT0 : 2 + δ⁻¹ + ρ⁻¹ < T := by
    have : (n : ℝ) < (n + 1 : ℕ) := by exact_mod_cast Nat.lt_succ_self n
    have : (n + 1 : ℕ) * 1 ≤ (n + 1 : ℕ) * π := by
      gcongr
      linarith [pi_gt_three]
    linarith
  have hinv : ∀ t : ℝ, T - 1 ≤ t → t⁻¹ < δ ∧ t⁻¹ < ρ := by
    intro t ht
    have hδi := inv_pos.2 hδ
    have hρi := inv_pos.2 hρ
    have ht1 : 0 < t := by linarith
    refine ⟨?_, ?_⟩
    · rw [inv_lt_comm₀ ht1 hδ]; linarith
    · rw [inv_lt_comm₀ ht1 hρ]; linarith
  have hpi := pi_gt_three
  -- the first push
  have hRf : 0 < κ := hκ
  have hvf : ‖(19 / 20 * κ : ℝ)‖ < κ := by
    rw [Real.norm_eq_abs, abs_of_pos (by positivity)]
    linarith
  have hFfix := fixedOff_push T hRf _ hvf
  have hA1 : 1 ≤ T - κ := by linarith [inv_pos.2 hδ, inv_pos.2 hρ]
  have hB1 : 0 < T + κ := by linarith
  let f := lift hFfix hA1 hB1
  -- the second push
  have hRg : 0 < π / 2 - 9 / 10 * κ := by linarith
  have hvg : ‖(19 / 20 * κ - π / 2 : ℝ)‖ < π / 2 - 9 / 10 * κ := by
    rw [Real.norm_eq_abs, abs_of_neg (by linarith)]
    linarith
  have hGfix := (fixedOff_push (T + π / 2) hRg _ hvg).symm
  have hA2 : 1 ≤ T + π / 2 - (π / 2 - 9 / 10 * κ) := by linarith
  have hB2 : 0 < T + π / 2 + (π / 2 - 9 / 10 * κ) := by linarith
  let g := lift hGfix hA2 hB2
  -- points of the curve with parameter near `T` lie in `V`
  have hnearV : ∀ t : ℝ, |t - T| < κ → ∀ q : TopologistsSineCurve, q.val = pt t → q ∈ V := by
    intro t ht q hq
    apply hρV
    rw [mem_ball, Subtype.dist_eq, hq]
    change dist (pt t) ((0 : ℝ), (0 : ℝ)) < ρ
    rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_zero, sub_zero]
    rw [abs_lt] at ht
    have h1 := hinv t (by linarith)
    refine max_lt ?_ ?_
    · rw [abs_of_pos (inv_pos.2 (by linarith))]
      exact h1.2
    · change |sin t| < ρ
      rw [abs_sin_sub t (n + 1)]
      have := abs_sin_le_abs (x := t - ((n + 1 : ℕ) : ℝ) * π)
      rw [← hT] at this
      have : |t - T| < κ := abs_lt.2 ht
      linarith
  refine ⟨f, g, ?_, ?_, zero n, mem_insert_of_mem _ ⟨n, rfl⟩, ?_⟩
  · -- `f` passes the test
    intro y _
    by_cases hy : 0 < y.val.1
    · rcases push_eq_or_mem T hRf _ hvf y.val.1⁻¹ with h | ⟨h1, h2⟩
      · left
        refine Subtype.ext ?_
        change (liftFun hFfix hA1 y).val = y.val
        rw [val_liftFun_of_pos hFfix hA1 hy, h, ← val_eq_pt hy]
      · right
        rw [Real.norm_eq_abs] at h1 h2
        exact ⟨hnearV _ h1 y (val_eq_pt hy),
          hnearV _ h2 (f y) (val_liftFun_of_pos hFfix hA1 hy)⟩
    · left
      exact liftFun_of_not_pos hFfix hA1 hy
  · -- `g` fixes `K`
    intro y hyK
    left
    by_cases hy : 0 < y.val.1
    · refine Subtype.ext ?_
      change (liftFun hGfix hA2 y).val = y.val
      rw [val_liftFun_of_pos hGfix hA2 hy]
      rcases push_symm_eq_or_mem (T + π / 2) hRg _ hvg y.val.1⁻¹ with h | ⟨h1, -⟩
      · rw [h, ← val_eq_pt hy]
      · exfalso
        rw [Real.norm_eq_abs, abs_lt] at h1
        set t := y.val.1⁻¹ with ht
        have hyt : y.val.1 = t⁻¹ := by rw [ht, inv_inv]
        have hsmall : |y.val.2| < κ / 2 :=
          hδK y hyK (by rw [hyt]; exact (hinv t (by linarith)).1)
        have hy2 : y.val.2 = sin t := by
          have := congrArg Prod.snd (val_eq_pt hy)
          simpa only [pt, inv_inv] using this
        rw [hy2, abs_sin_sub t (n + 1), ← hT] at hsmall
        have hlow := half_lt_sin hκ (θ := t - T) (by linarith) (by linarith)
        rw [abs_of_pos (by linarith)] at hsmall
        linarith
    · exact liftFun_of_not_pos hGfix hA2 hy
  · -- the composite sends `zero n` to the peak
    have hz0 : 0 < (zero n).val.1 := by
      change 0 < T⁻¹
      exact inv_pos.2 (by linarith)
    have hzinv : (zero n).val.1⁻¹ = T := by
      change T⁻¹⁻¹ = T
      rw [inv_inv]
    have hfz : (f (zero n)).val = pt (T + 19 / 20 * κ) := by
      change (liftFun hFfix hA1 (zero n)).val = _
      rw [val_liftFun_of_pos hFfix hA1 hz0, hzinv, push_center]
    have hfpos : 0 < (f (zero n)).val.1 := by
      rw [hfz]
      exact inv_pos.2 (by linarith)
    have hgfz : (g (f (zero n))).val = pt (T + π / 2) := by
      change (liftFun hGfix hA2 (f (zero n))).val = _
      rw [val_liftFun_of_pos hGfix hA2 hfpos, hfz]
      have : (pt (T + 19 / 20 * κ)).1⁻¹ = T + 19 / 20 * κ := by simp only [pt, inv_inv]
      rw [this]
      congr 1
      rw [Homeomorph.symm_apply_eq, push_center]
      ring
    intro hU'
    change |(g (f (zero n))).val.2| < 1 / 2 at hU'
    rw [hgfz] at hU'
    change |sin (T + π / 2)| < 1 / 2 at hU'
    rw [abs_sin_sub _ (n + 1), ← hT, add_sub_cancel_left, sin_pi_div_two] at hU'
    norm_num at hU'

end TopologyByExample.OpenProblems.Solutions.SineCurveCompactOpen

end
end _Consolidated_018

-- Source: BridgeTreeCompactOpen.lean
section _Consolidated_019

/-!
# Compact-open inversion fails on the ultrafilter bridge trees

The ultrafilter bridge tree `T(B)` over a space `B` is built from countably many apexes, a
copy of `B`, and fresh copies of the ultrafilter bridge attached at every vertex. The bridge is
the union of countably many rows, each a copy of the parameter space `Z` of the punctured
Knaster–Kuratowski fan, approaching one lower point along a free ultrafilter. Its lower point is
glued to the vertex and the marked points `topPt n` of the rows to the apexes; every other point
is a new vertex carrying its own bridges.

**Relabelling.** A homeomorphism `σ` of the bridge fixing its lower point and all marked points
acts on `T(B)` by applying `σ` to the bridge at the root `apex 0` and carrying the subtree above
each of its points along with the same addresses. This is a homeomorphism of `T(B)`, since `T(B)`
has the final topology for the seed and the bridges.

**Hotels.** As for the Knaster–Kuratowski bouquets
(`TopologyByExample.OpenProblems.Solutions.KnasterRudinBouquetCompactOpen`), an endpoint-preserving
similarity `t ↦ 3⁻ᵏ (t + 2) / 9` of the Cantor set gives a homeomorphism of two rows `a` and `b`.
It shrinks the legs of row `a` over a small clopen cylinder, which frees the legs over a
subcylinder containing `3⁻ᵏ / 4`; these are filled from row `b`, whose legs are stretched. Heights
are kept and points move by less than `3⁻ᵏ`.

**Why a compact witness is needed.** A relabelling sends the subtree above a point to the subtree
above its image. The strict subtree above a vertex `x` is open, so the compact-open condition
"send a given point of it into it" forces `x` to stay fixed. A single vertex can therefore never
witness the discontinuity of inversion. The witness is instead the compact set `K₀` of vertices
over the points `(3⁻ᵏ / 4, y₀)` of row `a`, `k ∈ ℕ`, together with their limit `(0, y₀)`, where
`y₀` is an irrational height; the open set is the union of the subtrees above row `a`.

**The argument.** A compact set of `T(B)` meets the ordinary points of only finitely many
bridges. So it meets the subtrees above only finitely many vertices of the root bridge, whose
legs the hotel must avoid. It meets only finitely many rows of the root bridge near the legs
close to `0`, and row `a` in a compact piece there. Choosing `b` outside these rows and `k` large,
the relabelled hotel satisfies any finitely many compact-open conditions satisfied by the
identity, while its inverse moves the vertex over `(3⁻ᵏ / 4, y₀)` of row `a` to row `b`. So
inversion is discontinuous for every base space `B`
(`TopologyByExample.OpenProblems.Solutions.BridgeTreeInversion.not_compactOpenHomeoGroup`), which
answers TBE-OP-5945 to TBE-OP-5958. The argument is not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.BridgeTreeInversion

open KnasterKuratowski KnasterBouquetInversion

/-! ### Hotels on the parameter space of the fan -/

/-- The parameter space of the punctured fan, which is the fibre of the bridge. -/
abbrev Z := BiconnectedBridge.Z

/-- Data for a hotel over the Cantor cylinder `[β, β + α]`: a similarity of the Cantor set with
a gap just to the left of its image. -/
structure Cyl (α β : ℝ) : Prop where
  sim : IsCantorSim α β
  gapLeft : ∀ s ∈ Ioo (β - α) β, s ∉ cantorSet

namespace Cyl

variable {α β : ℝ}

theorem gap13 (H : Cyl α β) : ∀ s ∈ Ioo (β + α / 3) (β + 2 * α / 3), s ∉ cantorSet := by
  have := H.sim.gap (a := 1 / 3) (b := 2 / 3) (by norm_num) (by norm_num)
    (fun _ h ↦ not_mem_cantorSet_of_mem_Ioo h)
  intro s hs
  exact this s ⟨by linarith [hs.1], by linarith [hs.2]⟩

theorem gap19 (H : Cyl α β) : ∀ s ∈ Ioo (β + α / 9) (β + 2 * α / 9), s ∉ cantorSet := by
  have := H.sim.gap (a := 1 / 9) (b := 2 / 9) (by norm_num) (by norm_num)
    (fun _ h ↦ not_mem_cantorSet_of_mem_Ioo' h)
  intro s hs
  exact this s ⟨by linarith [hs.1], by linarith [hs.2]⟩

end Cyl

/-- The points of the fan whose legs lie over `[a, b]`. -/
def region (a b : ℝ) : Set Z := {z | z.val.1 ∈ Icc a b}

theorem isClopen_region {a' a b b' : ℝ} (ha : a' < a) (hb : b < b')
    (hga : ∀ s ∈ Ioo a' a, s ∉ cantorSet) (hgb : ∀ s ∈ Ioo b b', s ∉ cantorSet) :
    IsClopen (region a b) := by
  have hc : Continuous fun z : Z ↦ z.val.1 := continuous_fst.comp continuous_subtypeVal
  refine ⟨isClosed_Icc.preimage hc, ?_⟩
  have : region a b = (fun z : Z ↦ z.val.1) ⁻¹' Ioo a' b' := by
    ext z
    have hz := z.property.1
    simp only [region, mem_preimage, mem_Icc, mem_Ioo]
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨by linarith, by linarith⟩
    · rintro ⟨h1, h2⟩
      exact ⟨not_lt.1 fun h ↦ hga _ ⟨h1, h⟩ hz, not_lt.1 fun h ↦ hgb _ ⟨h, h2⟩ hz⟩
  rw [this]
  exact isOpen_Ioo.preimage hc

open scoped Classical in
/-- Move the legs over `[a, b]` by `f`, keeping heights; other points are fixed. -/
def mv (f : ℝ → ℝ) (a b : ℝ) (z : Z) : Z :=
  if h : z.val.1 ∈ Icc a b ∧ (f z.val.1, z.val.2) ∈ params then ⟨_, h.2⟩ else z

theorem mv_of_not_mem {f : ℝ → ℝ} {a b : ℝ} {z : Z} (hz : z ∉ region a b) : mv f a b z = z := by
  rw [mv, dite_eq_right fun h ↦ hz h.1]

theorem val_mv_of_mem {f : ℝ → ℝ} {a b : ℝ} {z : Z} (hz : z ∈ region a b)
    (hq : (f z.val.1, z.val.2) ∈ params) : (mv f a b z).val = (f z.val.1, z.val.2) := by
  rw [mv, dite_eq_left ⟨hz, hq⟩]

theorem continuous_mv {f : ℝ → ℝ} (hf : Continuous f) {a b : ℝ} (hR : IsClopen (region a b))
    (hok : ∀ z ∈ region a b, (f z.val.1, z.val.2) ∈ params) : Continuous (mv f a b) := by
  refine IsInducing.subtypeVal.continuous_iff.2 ?_
  classical
  have heq : (fun z : Z ↦ (mv f a b z).val) = fun z ↦
      if z ∈ region a b then (f z.val.1, z.val.2) else z.val := by
    funext z
    split_ifs with hz
    · exact val_mv_of_mem hz (hok z hz)
    · rw [mv_of_not_mem hz]
  change Continuous fun z : Z ↦ (mv f a b z).val
  rw [heq]
  refine Continuous.if (fun z hz ↦ ?_) ?_ continuous_subtypeVal
  · rw [show {x | x ∈ region a b} = region a b from rfl, hR.frontier_eq] at hz
    exact hz.elim
  · exact (hf.comp (continuous_fst.comp continuous_subtypeVal)).prodMk
      (continuous_snd.comp continuous_subtypeVal)

namespace Cyl

variable {α β : ℝ}

/-- Shrink the legs towards `β` by a factor `3`. -/
def shrink (β c : ℝ) : ℝ := β + (c - β) / 3

/-- Stretch the legs away from `β` by a factor `3`. -/
def stretch (β c : ℝ) : ℝ := β + 3 * (c - β)

/-- Shrink the legs of the cylinder `big`. -/
def lam (α β : ℝ) : Z → Z := mv (shrink β) β (β + α / 3)

/-- Stretch the legs of the cylinder `inner`. -/
def rho (α β : ℝ) : Z → Z := mv (stretch β) β (β + α / 9)

/-- The legs moved by the hotel. -/
abbrev big (α β : ℝ) : Set Z := region β (β + α / 3)

/-- The image of `big` under shrinking. -/
abbrev inner (α β : ℝ) : Set Z := region β (β + α / 9)

/-- The legs vacated by shrinking. -/
abbrev vac (α β : ℝ) : Set Z := region (β + 2 * α / 9) (β + α / 3)

theorem isClopen_big (H : Cyl α β) : IsClopen (big α β) :=
  isClopen_region (by linarith [H.sim.1]) (by linarith [H.sim.1]) (fun s hs ↦ H.gapLeft s hs)
    H.gap13

theorem isClopen_inner (H : Cyl α β) : IsClopen (inner α β) :=
  isClopen_region (by linarith [H.sim.1]) (by linarith [H.sim.1]) (fun s hs ↦ H.gapLeft s hs)
    H.gap19

theorem isClopen_vac (H : Cyl α β) : IsClopen (vac α β) :=
  isClopen_region (by linarith [H.sim.1]) (by linarith [H.sim.1]) H.gap19 H.gap13

theorem ok_lam (H : Cyl α β) (z : Z) (hz : z ∈ big α β) :
    (shrink β z.val.1, z.val.2) ∈ params :=
  mem_params_of_sameLeg (sameLeg_shrink H.sim hz) z.property

theorem ok_rho (H : Cyl α β) (z : Z) (hz : z ∈ inner α β) :
    (stretch β z.val.1, z.val.2) ∈ params :=
  mem_params_of_sameLeg (sameLeg_stretch H.sim hz) z.property

theorem val_lam (H : Cyl α β) {z : Z} (hz : z ∈ big α β) :
    (lam α β z).val = (shrink β z.val.1, z.val.2) :=
  val_mv_of_mem hz (H.ok_lam z hz)

theorem val_rho (H : Cyl α β) {z : Z} (hz : z ∈ inner α β) :
    (rho α β z).val = (stretch β z.val.1, z.val.2) :=
  val_mv_of_mem hz (H.ok_rho z hz)

theorem lam_mem (H : Cyl α β) {z : Z} (hz : z ∈ big α β) : lam α β z ∈ inner α β := by
  change (lam α β z).val.1 ∈ Icc β (β + α / 9)
  rw [H.val_lam hz]
  simp only [shrink]
  constructor <;> linarith [hz.1, hz.2]

theorem rho_mem (H : Cyl α β) {z : Z} (hz : z ∈ inner α β) : rho α β z ∈ big α β := by
  change (rho α β z).val.1 ∈ Icc β (β + α / 3)
  rw [H.val_rho hz]
  simp only [stretch]
  constructor <;> linarith [hz.1, hz.2]

theorem rho_lam (H : Cyl α β) {z : Z} (hz : z ∈ big α β) : rho α β (lam α β z) = z := by
  apply Subtype.ext
  rw [H.val_rho (H.lam_mem hz), H.val_lam hz]
  simp only [shrink, stretch]
  exact Prod.ext (by ring) rfl

theorem lam_rho (H : Cyl α β) {z : Z} (hz : z ∈ inner α β) : lam α β (rho α β z) = z := by
  apply Subtype.ext
  rw [H.val_lam (H.rho_mem hz), H.val_rho hz]
  simp only [shrink, stretch]
  exact Prod.ext (by ring) rfl

theorem lam_of_not_mem {z : Z} (hz : z ∉ big α β) : lam α β z = z := mv_of_not_mem hz

theorem rho_of_not_mem {z : Z} (hz : z ∉ inner α β) : rho α β z = z := mv_of_not_mem hz

theorem mem_big_iff (H : Cyl α β) {z : Z} : z ∈ big α β ↔ z ∈ inner α β ∨ z ∈ vac α β := by
  constructor
  · intro h
    by_cases h1 : z.val.1 ≤ β + α / 9
    · exact Or.inl ⟨h.1, h1⟩
    · refine Or.inr ⟨not_lt.1 fun h2 ↦ H.gap19 _ ⟨not_le.1 h1, h2⟩ z.property.1, h.2⟩
  · rintro (h | h)
    · exact ⟨h.1, by linarith [h.2, H.sim.1]⟩
    · exact ⟨by linarith [h.1, H.sim.1], h.2⟩

theorem not_mem_vac_of_mem_inner (H : Cyl α β) {z : Z} (hz : z ∈ inner α β) :
    z ∉ vac α β := by
  intro h
  have h1 : z.val.1 ≤ β + α / 9 := hz.2
  have h2 : β + 2 * α / 9 ≤ z.val.1 := h.1
  linarith [H.sim.1]

theorem continuous_lam (H : Cyl α β) : Continuous (lam α β) :=
  continuous_mv (by unfold shrink; fun_prop) H.isClopen_big H.ok_lam

theorem continuous_rho (H : Cyl α β) : Continuous (rho α β) :=
  continuous_mv (by unfold stretch; fun_prop) H.isClopen_inner H.ok_rho

theorem dist_lam_le (H : Cyl α β) (z : Z) : dist (lam α β z) z ≤ α := by
  by_cases hz : z ∈ big α β
  · rw [Subtype.dist_eq, H.val_lam hz, Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_self,
      abs_zero]
    refine max_le ?_ H.sim.1.le
    simp only [shrink]
    rw [abs_le]
    constructor <;> linarith [hz.1, hz.2, H.sim.1]
  · rw [lam_of_not_mem hz, dist_self]
    exact H.sim.1.le

/-- Exchange the two copies. -/
def swap (p : Bool × Z) : Bool × Z := (!p.1, p.2)

theorem continuous_swap : Continuous swap :=
  ((continuous_of_discreteTopology (f := fun b : Bool ↦ !b)).comp continuous_fst).prodMk
    continuous_snd

open scoped Classical in
/-- The hotel on two copies of the fan, tagged `true` and `false`. -/
def toFun (α β : ℝ) (p : Bool × Z) : Bool × Z :=
  if p.1 then (true, lam α β p.2) else if p.2 ∈ vac α β then (true, p.2) else (false, rho α β p.2)

theorem toFun_true (z : Z) : toFun α β (true, z) = (true, lam α β z) := by
  simp only [toFun, ↓reduceIte]

open scoped Classical in
theorem toFun_false (z : Z) : toFun α β (false, z) =
    if z ∈ vac α β then (true, z) else (false, rho α β z) := by
  simp only [toFun, Bool.false_eq_true, ↓reduceIte]

open scoped Classical in
theorem toFun_swap_toFun_swap (H : Cyl α β) (p : Bool × Z) :
    toFun α β (swap (toFun α β (swap p))) = p := by
  obtain ⟨b, w⟩ := p
  cases b with
  | true =>
    simp only [swap, Bool.not_true, toFun_false]
    by_cases hw : w ∈ vac α β
    · rw [ite_eq_left hw]
      simp only [Bool.not_true, toFun_false, hw, ↓reduceIte]
    · rw [ite_eq_right hw]
      simp only [Bool.not_false, toFun_true]
      by_cases hi : w ∈ inner α β
      · rw [H.lam_rho hi]
      · have hb : w ∉ big α β := fun h ↦ (H.mem_big_iff.1 h).elim hi hw
        rw [rho_of_not_mem hi, lam_of_not_mem hb]
  | false =>
    simp only [swap, Bool.not_false, toFun_true, Bool.not_true, toFun_false]
    by_cases hb : w ∈ big α β
    · rw [ite_eq_right (H.not_mem_vac_of_mem_inner (H.lam_mem hb)), H.rho_lam hb]
    · rw [lam_of_not_mem hb, ite_eq_right fun h ↦ hb (H.mem_big_iff.2 (Or.inr h)),
        rho_of_not_mem fun h ↦ hb (H.mem_big_iff.2 (Or.inl h))]

open scoped Classical in
theorem continuous_toFun (H : Cyl α β) : Continuous (toFun α β) := by
  refine continuous_prod_of_discrete_left.2 fun b ↦ ?_
  cases b with
  | true =>
    simp only [toFun_true]
    exact continuous_const.prodMk H.continuous_lam
  | false =>
    simp only [toFun_false]
    refine Continuous.if (fun z hz ↦ ?_) (continuous_const.prodMk continuous_id)
      (continuous_const.prodMk H.continuous_rho)
    rw [show {x | x ∈ vac α β} = vac α β from rfl, H.isClopen_vac.frontier_eq] at hz
    exact hz.elim

/-- The hotel, as a homeomorphism of two copies of the fan. -/
def homeo (H : Cyl α β) : Bool × Z ≃ₜ Bool × Z where
  toFun := toFun α β
  invFun := swap ∘ toFun α β ∘ swap
  left_inv p := by
    have h := H.toFun_swap_toFun_swap (swap p)
    simp only [Function.comp_apply]
    have hs : ∀ q, swap (swap q) = q := fun q ↦ by simp only [swap, Bool.not_not, Prod.mk.eta]
    rw [hs] at h
    rw [h, hs]
  right_inv p := H.toFun_swap_toFun_swap p
  continuous_toFun := H.continuous_toFun
  continuous_invFun :=
    continuous_swap.comp (H.continuous_toFun.comp continuous_swap)

theorem homeo_of_not_mem (H : Cyl α β) {p : Bool × Z} (hp : p.2 ∉ big α β) :
    H.homeo p = p := by
  classical
  obtain ⟨c, z⟩ := p
  change toFun α β (c, z) = (c, z)
  cases c with
  | true => rw [toFun_true, lam_of_not_mem hp]
  | false =>
    rw [toFun_false, ite_eq_right fun h ↦ hp (H.mem_big_iff.2 (Or.inr h)),
      rho_of_not_mem fun h ↦ hp (H.mem_big_iff.2 (Or.inl h))]

theorem homeo_true (H : Cyl α β) (z : Z) : H.homeo (true, z) = (true, lam α β z) :=
  toFun_true z

theorem homeo_symm_true (H : Cyl α β) {z : Z} (hz : z ∈ vac α β) :
    H.homeo.symm (true, z) = (false, z) := by
  classical
  change swap (toFun α β (swap (true, z))) = (false, z)
  simp only [swap, Bool.not_true, toFun_false, ite_eq_left hz, Bool.not_true]

theorem homeo_false_of_mem (H : Cyl α β) {z : Z} (hz : z ∈ big α β) :
    (H.homeo (false, z)).2 ∈ big α β := by
  classical
  change (toFun α β (false, z)).2 ∈ big α β
  rw [toFun_false]
  split_ifs with hv
  · exact hz
  · exact H.rho_mem (((H.mem_big_iff).1 hz).resolve_right hv)

end Cyl

/-! ### Two rows of the bridge -/

open BiconnectedBridge (Space slice row neg topPt)

/-- The rows `a` (tag `true`) and `b` (tag `false`) of the bridge. -/
def emb (a b : ℕ) (p : Bool × Z) : Space := slice (cond p.1 a b) p.2

theorem continuous_emb (a b : ℕ) : Continuous (emb a b) :=
  continuous_prod_of_discrete_left.2 fun c ↦ BiconnectedBridge.continuous_slice (cond c a b)

theorem eq_slice_of_mem_row {x : Space} {n : ℕ} (hx : x ∈ row n) : x = slice n x.val.1 :=
  Subtype.ext (Prod.ext rfl hx)

theorem slice_mem_row_iff {n m : ℕ} {z : Z} : slice n z ∈ row m ↔ n = m :=
  UltrafilterCorkscrew.UltrafilterNat.ofNat_injective.eq_iff

open scoped Classical in
/-- Apply `Θ` to the rows `a` and `b`, and fix every other point. -/
def onRows (Θ : Bool × Z → Bool × Z) (a b : ℕ) (x : Space) : Space :=
  if x ∈ row a then emb a b (Θ (true, x.val.1))
  else if x ∈ row b then emb a b (Θ (false, x.val.1)) else x

variable {Θ : Bool × Z → Bool × Z} {a b : ℕ}

theorem onRows_emb (hab : a ≠ b) (p : Bool × Z) : onRows Θ a b (emb a b p) = emb a b (Θ p) := by
  obtain ⟨c, z⟩ := p
  cases c with
  | true =>
    change onRows Θ a b (slice a z) = _
    rw [onRows, ite_eq_left (slice_mem_row_iff.2 rfl)]
    rfl
  | false =>
    change onRows Θ a b (slice b z) = _
    rw [onRows, ite_eq_right (fun h ↦ hab (slice_mem_row_iff.1 h).symm),
      ite_eq_left (slice_mem_row_iff.2 rfl)]
    rfl

theorem onRows_of_not_mem {x : Space} (ha : x ∉ row a) (hb : x ∉ row b) : onRows Θ a b x = x := by
  rw [onRows, ite_eq_right ha, ite_eq_right hb]

theorem onRows_cases (hab : a ≠ b) (x : Space) :
    (∃ p, x = emb a b p ∧ onRows Θ a b x = emb a b (Θ p)) ∨
      (x ∉ row a ∧ x ∉ row b ∧ onRows Θ a b x = x) := by
  by_cases ha : x ∈ row a
  · have hx : x = emb a b (true, x.val.1) := eq_slice_of_mem_row ha
    exact Or.inl ⟨_, hx, by rw [hx, onRows_emb hab]; rfl⟩
  · by_cases hb : x ∈ row b
    · have hx : x = emb a b (false, x.val.1) := eq_slice_of_mem_row hb
      exact Or.inl ⟨_, hx, by rw [hx, onRows_emb hab]; rfl⟩
    · exact Or.inr ⟨ha, hb, onRows_of_not_mem ha hb⟩

theorem continuous_onRows (hΘ : Continuous Θ) : Continuous (onRows Θ a b) := by
  classical
  have hz : Continuous fun x : Space ↦ x.val.1 := continuous_fst.comp continuous_subtypeVal
  have hfr : ∀ n, frontier {x : Space | x ∈ row n} = ∅ := fun n ↦
    (BiconnectedBridge.isClopen_row n).frontier_eq
  refine Continuous.if (fun x hx ↦ ?_) ((continuous_emb a b).comp
    (hΘ.comp (continuous_const.prodMk hz))) (Continuous.if (fun x hx ↦ ?_)
      ((continuous_emb a b).comp (hΘ.comp (continuous_const.prodMk hz))) continuous_id)
  · rw [hfr] at hx; exact hx.elim
  · rw [hfr] at hx; exact hx.elim

/-- A homeomorphism of the bridge fixing the lower point and every marked point. -/
structure PortHomeo where
  /-- The underlying homeomorphism. -/
  toHomeo : Space ≃ₜ Space
  map_neg : toHomeo neg = neg
  map_topPt : ∀ n, toHomeo (topPt n) = topPt n

/-- A homeomorphism of two rows fixing the two marked points gives a port homeomorphism. -/
def rowHomeo (Θ : Bool × Z ≃ₜ Bool × Z) (hab : a ≠ b)
    (hq : ∀ c, Θ (c, BiconnectedBridge.q) = (c, BiconnectedBridge.q)) : PortHomeo :=
  have key : ∀ (Ψ : Bool × Z ≃ₜ Bool × Z) x, onRows Ψ a b (onRows Ψ.symm a b x) = x := by
    intro Ψ x
    rcases onRows_cases (Θ := Ψ.symm) hab x with ⟨p, rfl, h⟩ | ⟨ha, hb, h⟩
    · rw [h, onRows_emb hab, Ψ.apply_symm_apply]
    · rw [h, onRows_of_not_mem ha hb]
  { toHomeo :=
      { toFun := onRows Θ a b
        invFun := onRows Θ.symm a b
        left_inv := fun x ↦ by simpa only [Homeomorph.symm_symm] using key Θ.symm x
        right_inv := key Θ
        continuous_toFun := continuous_onRows Θ.continuous
        continuous_invFun := continuous_onRows Θ.symm.continuous }
    map_neg := onRows_of_not_mem (BiconnectedBridge.neg_notMem_row a)
      (BiconnectedBridge.neg_notMem_row b)
    map_topPt := fun n ↦ by
      change onRows Θ a b (topPt n) = topPt n
      by_cases ha : n = a
      · subst ha
        exact (onRows_emb (Θ := Θ) hab (true, BiconnectedBridge.q)).trans
          (congrArg (emb _ _) (hq true))
      · by_cases hb : n = b
        · subst hb
          exact (onRows_emb (Θ := Θ) hab (false, BiconnectedBridge.q)).trans
            (congrArg (emb _ _) (hq false))
        · exact onRows_of_not_mem (fun h ↦ ha (slice_mem_row_iff.1 h))
            (fun h ↦ hb (slice_mem_row_iff.1 h)) }

theorem rowHomeo_apply (Θ : Bool × Z ≃ₜ Bool × Z) (hab : a ≠ b) (hq) (x : Space) :
    (rowHomeo Θ hab hq).toHomeo x = onRows Θ a b x := rfl

theorem rowHomeo_symm_apply (Θ : Bool × Z ≃ₜ Bool × Z) (hab : a ≠ b) (hq) (x : Space) :
    (rowHomeo Θ hab hq).toHomeo.symm x = onRows Θ.symm a b x := rfl

namespace PortHomeo

/-- The inverse port homeomorphism. -/
def symm (s : PortHomeo) : PortHomeo where
  toHomeo := s.toHomeo.symm
  map_neg := by rw [Homeomorph.symm_apply_eq, s.map_neg]
  map_topPt n := by rw [Homeomorph.symm_apply_eq, s.map_topPt]

/-- The action on ordinary points. -/
def ord (s : PortHomeo) (x : BiconnectedBridge.Ord) : BiconnectedBridge.Ord :=
  ⟨s.toHomeo x.val, fun h ↦ x.property.1 (s.toHomeo.injective (h.trans s.map_neg.symm)),
    fun n h ↦ x.property.2 n (s.toHomeo.injective (h.trans (s.map_topPt n).symm))⟩

theorem ord_symm_ord (s : PortHomeo) (x : BiconnectedBridge.Ord) : s.ord (s.symm.ord x) = x :=
  Subtype.ext (s.toHomeo.apply_symm_apply x.val)

end PortHomeo

/-! ### Relabelling the tree -/

open BiconnectedBridgeTree

variable {B : Type*}

/-- The root vertex, at which the hotel acts. -/
abbrev root : BiconnectedBridgeTree B := .apex 0

open scoped Classical in
/-- Apply a port homeomorphism to the bridge attached at the root, carrying every subtree along
with its addresses. -/
def lift (s : PortHomeo) : BiconnectedBridgeTree B → BiconnectedBridgeTree B
  | .apex n => .apex n
  | .base b => .base b
  | .child w x => .child (lift s w) (if w = root then s.ord x else x)

theorem lift_eq_root_iff (s : PortHomeo) (w : BiconnectedBridgeTree B) :
    lift s w = root ↔ w = root := by
  cases w <;> simp [lift]

open scoped Classical in
theorem lift_copy (s : PortHomeo) (w : BiconnectedBridgeTree B) (x : Space) :
    lift s (copy w x) = copy (lift s w) (if w = root then s.toHomeo x else x) := by
  rcases bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · split_ifs <;> simp [s.map_neg]
  · split_ifs <;> simp [s.map_topPt, lift]
  · rw [copy_ord, lift]
    split_ifs with h
    · exact (copy_ord _ (s.ord p)).symm
    · exact (copy_ord _ p).symm

theorem lift_root_copy (s : PortHomeo) (x : Space) :
    lift s (copy (root : BiconnectedBridgeTree B) x) = copy root (s.toHomeo x) := by
  rw [lift_copy, ite_eq_left rfl]; rfl

theorem lift_symm_lift (s : PortHomeo) (v : BiconnectedBridgeTree B) :
    lift s (lift s.symm v) = v := by
  induction v with
  | apex n => rfl
  | base b => rfl
  | child w x ih =>
    by_cases h : w = root
    · subst h
      simp only [lift, ↓reduceIte, PortHomeo.ord_symm_ord]
    · have h' : ¬ lift s.symm w = root := fun h' ↦ h ((lift_eq_root_iff _ _).1 h')
      simp only [lift, h, h', ite_false, ih]

variable [TopologicalSpace B]

/-- A map out of the tree is continuous when it is continuous on the seed and on every bridge. -/
theorem continuous_of_forall {Y : Type*} [TopologicalSpace Y] {f : BiconnectedBridgeTree B → Y}
    (hb : Continuous (f ∘ base)) (hc : ∀ w, Continuous (f ∘ copy w)) : Continuous f :=
  continuous_def.2 fun _ hU ↦ ⟨hU.preimage hb, fun w ↦ hU.preimage (hc w)⟩

theorem continuous_lift (s : PortHomeo) : Continuous (lift (B := B) s) := by
  classical
  refine continuous_of_forall (by simpa only [Function.comp_def, lift] using continuous_base)
    fun w ↦ ?_
  have : lift s ∘ copy w = copy (lift s w) ∘ fun x ↦ if w = root then s.toHomeo x else x :=
    funext fun x ↦ lift_copy s w x
  rw [this]
  refine (continuous_copy _).comp ?_
  split_ifs
  · exact s.toHomeo.continuous
  · exact continuous_id

/-- The relabelling homeomorphism of the tree. -/
def liftHomeo (s : PortHomeo) : BiconnectedBridgeTree B ≃ₜ BiconnectedBridgeTree B where
  toFun := lift s
  invFun := lift s.symm
  left_inv v := by simpa only [PortHomeo.symm, Homeomorph.symm_symm] using lift_symm_lift s.symm v
  right_inv := lift_symm_lift s
  continuous_toFun := continuous_lift s
  continuous_invFun := continuous_lift s.symm

theorem liftHomeo_apply (s : PortHomeo) (v : BiconnectedBridgeTree B) :
    liftHomeo s v = lift s v := rfl

theorem liftHomeo_symm_apply (s : PortHomeo) (v : BiconnectedBridgeTree B) :
    (liftHomeo s).symm v = lift s.symm v := rfl

/-! ### Subtrees below the root bridge -/

/-- `v` lies in the subtree of a child of the root over a point of `V`. -/
def InSub (V : Set Space) : BiconnectedBridgeTree B → Prop
  | .apex _ => False
  | .base _ => False
  | .child w x => (w = root ∧ x.val ∈ V) ∨ InSub V w

/-- `V` contains no port of the bridge. -/
def PortFree (V : Set Space) : Prop := neg ∉ V ∧ ∀ n, topPt n ∉ V

omit [TopologicalSpace B] in
theorem inSub_copy {V : Set Space} (hV : PortFree V) (w : BiconnectedBridgeTree B) (x : Space) :
    InSub V (copy w x) ↔ (x ∉ range topPt ∧ InSub V w) ∨ (w = root ∧ x ∈ V) := by
  rcases bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · simp only [copy_neg, hV.1, and_false, or_false]
    exact ⟨fun h ↦ ⟨fun ⟨n, hn⟩ ↦ BiconnectedBridge.topPt_ne_neg n hn, h⟩, fun h ↦ h.2⟩
  · simp only [copy_topPt, InSub, mem_range_self, not_true_eq_false, false_and, hV.2 n,
      and_false, or_false]
  · rw [copy_ord, InSub]
    have : p.val ∉ range topPt := fun ⟨n, hn⟩ ↦ p.property.2 n hn.symm
    simp only [this, not_false_eq_true, true_and]
    tauto

omit [TopologicalSpace B] in
theorem inSub_copy_root {V : Set Space} (hV : PortFree V) (x : Space) :
    InSub V (copy (root : BiconnectedBridgeTree B) x) ↔ x ∈ V := by
  rw [inSub_copy hV]
  simp only [mem_range, not_exists, InSub, and_false, true_and, false_or]

theorem isOpen_inSub {V : Set Space} (hV : IsOpen V) (hPF : PortFree V) :
    IsOpen {v : BiconnectedBridgeTree B | InSub V v} := by
  classical
  refine isOpen_iff.2 ⟨?_, fun w ↦ ?_⟩
  · have : base ⁻¹' {v : BiconnectedBridgeTree B | InSub V v} = ∅ := by
      ext; simp only [preimage_ofPred_eq, InSub, ofPred_false, mem_empty_iff_false]
    rw [this]; exact isOpen_empty
  · have hT : IsOpen (range topPt)ᶜ := by
      rw [← image_univ]; exact (BiconnectedBridge.isClosed_topPts univ).isOpen_compl
    have : copy w ⁻¹' {v | InSub V v} =
        {x | x ∉ range topPt ∧ InSub V w} ∪ {x | w = root ∧ x ∈ V} := by
      ext x; exact inSub_copy hPF w x
    rw [this]
    refine IsOpen.union ?_ ?_
    · by_cases h : InSub V w
      · have : {x | x ∉ range topPt ∧ InSub V w} = (range topPt)ᶜ := by
          ext x; exact and_iff_left h
        rw [this]; exact hT
      · have : {x : Space | x ∉ range topPt ∧ InSub V w} = ∅ := by
          ext x; exact iff_of_false (fun hx ↦ h hx.2) id
        rw [this]; exact isOpen_empty
    · by_cases h : w = root
      · have : {x | w = root ∧ x ∈ V} = V := by ext x; exact and_iff_right h
        rw [this]; exact hV
      · have : {x : Space | w = root ∧ x ∈ V} = ∅ := by
          ext x; exact iff_of_false (fun hx ↦ h hx.1) id
        rw [this]; exact isOpen_empty

omit [TopologicalSpace B] in
theorem inSub_singleton_unique {x x' : Space} {w : BiconnectedBridgeTree B}
    (h : InSub {x} w) (h' : InSub {x'} w) : x = x' := by
  induction w with
  | apex n => exact h.elim
  | base b => exact h.elim
  | child w y ih =>
    rcases h with ⟨hw, hx⟩ | h
    · rcases h' with ⟨-, hx'⟩ | h'
      · exact (mem_singleton_iff.1 hx).symm.trans (mem_singleton_iff.1 hx')
      · subst hw; exact h'.elim
    · rcases h' with ⟨hw, -⟩ | h'
      · subst hw; exact h.elim
      · exact ih h h'

omit [TopologicalSpace B] in
theorem exists_of_inSub {V : Set Space} {w : BiconnectedBridgeTree B} (h : InSub V w) :
    ∃ x ∈ V, InSub {x} w := by
  induction w with
  | apex n => exact h.elim
  | base b => exact h.elim
  | child w y ih =>
    rcases h with ⟨hw, hy⟩ | h
    · exact ⟨y.val, hy, Or.inl ⟨hw, rfl⟩⟩
    · obtain ⟨x, hx, hxw⟩ := ih h
      exact ⟨x, hx, Or.inr hxw⟩

omit [TopologicalSpace B] in
theorem lift_of_not_inSub (s : PortHomeo) {v : BiconnectedBridgeTree B}
    (hv : ¬ InSub {x | s.toHomeo x ≠ x} v) : lift s v = v := by
  induction v with
  | apex n => rfl
  | base b => rfl
  | child w y ih =>
    simp only [InSub, not_or, not_and] at hv
    rw [lift, ih hv.2]
    split_ifs with h
    · exact congrArg _ (Subtype.ext (not_not.1 (hv.1 h)))
    · rfl

/-- The children of the root over points of `S`. -/
def level (S : Set Space) : Set (BiconnectedBridgeTree B) :=
  {v | ∃ y : BiconnectedBridge.Ord, v = .child root y ∧ y.val ∈ S}

omit [TopologicalSpace B] in
theorem copy_mem_level {S : Set Space} (hS : PortFree S) (w : BiconnectedBridgeTree B)
    (x : Space) : copy w x ∈ level S ↔ (x = neg ∧ w ∈ level S) ∨ (w = root ∧ x ∈ S) := by
  rcases bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · simp only [copy_neg, true_and, hS.1, and_false, or_false]
  · simp only [copy_topPt, hS.2 n, and_false, or_false]
    constructor
    · rintro ⟨y, hy, -⟩; cases hy
    · rintro ⟨h, -⟩; exact (BiconnectedBridge.topPt_ne_neg n h).elim
  · rw [copy_ord]
    constructor
    · rintro ⟨y, hy, hyS⟩
      simp only [BiconnectedBridgeTree.child.injEq] at hy
      obtain ⟨rfl, rfl⟩ := hy
      exact Or.inr ⟨rfl, hyS⟩
    · rintro (⟨h, -⟩ | ⟨rfl, h⟩)
      · exact (p.property.1 h).elim
      · exact ⟨p, rfl, h⟩

theorem isClosed_level {S : Set Space} (hS : IsClosed S) (hPF : PortFree S) :
    IsClosed (level (B := B) S) := by
  classical
  refine isClosed_iff.2 ⟨?_, fun w ↦ ?_⟩
  · have : base ⁻¹' level (B := B) S = ∅ := by
      ext b; simp only [mem_preimage, level, mem_empty_iff_false, iff_false]
      rintro ⟨y, hy, -⟩; cases hy
    rw [this]; exact isClosed_empty
  · have : copy w ⁻¹' level S = {x | x = neg ∧ w ∈ level S} ∪ {x | w = root ∧ x ∈ S} := by
      ext x; exact copy_mem_level hPF w x
    rw [this]
    refine IsClosed.union ?_ ?_
    · by_cases h : w ∈ level S
      · have : {x | x = neg ∧ w ∈ level S} = {neg} := by ext x; exact and_iff_left h
        rw [this]; exact isClosed_singleton
      · have : {x : Space | x = neg ∧ w ∈ level S} = ∅ := by
          ext x; exact iff_of_false (fun hx ↦ h hx.2) id
        rw [this]; exact isClosed_empty
    · by_cases h : w = root
      · have : {x | w = root ∧ x ∈ S} = S := by ext x; exact and_iff_right h
        rw [this]; exact hS
      · have : {x : Space | w = root ∧ x ∈ S} = ∅ := by
          ext x; exact iff_of_false (fun hx ↦ h hx.1) id
        rw [this]; exact isClosed_empty

/-! ### Compact sets of the tree -/

instance : Nonempty BiconnectedBridge.Ord :=
  ⟨⟨slice 0 BiconnectedBridge.p,
    fun h ↦ BiconnectedBridge.neg_notMem_row 0 (h ▸ slice_mem_row_iff.2 rfl),
    fun _ h ↦ BiconnectedBridge.p_ne_q (congrArg (fun x : Space ↦ x.val.1) h)⟩⟩

/-- A compact set whose every subset is closed is finite. -/
theorem finite_of_isCompact_of_forall_isClosed {X : Type*} [TopologicalSpace X] {S : Set X}
    (hS : IsCompact S) (hcl : ∀ T ⊆ S, IsClosed T) : S.Finite := by
  obtain ⟨t, ht⟩ := hS.elim_finite_subcover (fun s : S ↦ (S \ {s.val})ᶜ)
    (fun s ↦ (hcl _ sdiff_subset).isOpen_compl) fun x hx ↦
      mem_iUnion.2 ⟨⟨x, hx⟩, fun h ↦ h.2 rfl⟩
  refine (t.finite_toSet.image Subtype.val).subset fun x hx ↦ ?_
  obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 (ht hx)
  have : x = s.val := by
    by_contra hne
    exact hxs ⟨hx, hne⟩
  exact ⟨s, hs, this.symm⟩

/-- A compact set of the tree meets the ordinary points of only finitely many bridges. -/
theorem finite_bodies {K : Set (BiconnectedBridgeTree B)} (hK : IsCompact K) :
    {w | ∃ y : BiconnectedBridge.Ord, BiconnectedBridgeTree.child w y ∈ K}.Finite := by
  classical
  set D := {w | ∃ y : BiconnectedBridge.Ord, BiconnectedBridgeTree.child w y ∈ K}
  choose! y hy using fun w (hw : w ∈ D) ↦ hw
  set S := (fun w ↦ BiconnectedBridgeTree.child w (y w)) '' D
  have hcl : ∀ T ⊆ S, IsClosed T := by
    intro T hT
    refine isClosed_iff.2 ⟨?_, fun w ↦ ?_⟩
    · have : base ⁻¹' T = ∅ := by
        ext b
        simp only [mem_preimage, mem_empty_iff_false, iff_false]
        intro hb
        obtain ⟨w, -, hw⟩ := hT hb
        cases hw
      rw [this]; exact isClosed_empty
    · refine (((finite_singleton neg).insert (y w).val).subset ?_).isClosed
      intro x hx
      rcases bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
      · exact Or.inr rfl
      · obtain ⟨w', -, hw'⟩ := hT hx
        simp only [copy_topPt, reduceCtorEq] at hw'
      · obtain ⟨w', -, hw'⟩ := hT hx
        rw [copy_ord] at hw'
        simp only [BiconnectedBridgeTree.child.injEq] at hw'
        obtain ⟨rfl, rfl⟩ := hw'
        exact Or.inl rfl
  have hSK : S ⊆ K := by
    rintro _ ⟨w, hw, rfl⟩
    exact hy w hw
  have hS := finite_of_isCompact_of_forall_isClosed (hK.of_isClosed_subset (hcl S le_rfl) hSK) hcl
  refine hS.of_finite_image fun w _ w' _ h ↦ ?_
  simp only [BiconnectedBridgeTree.child.injEq] at h
  exact h.1

/-! ### Failure of continuous inversion -/

/-- If, for every finite family of compact-open conditions satisfied by the identity, some
homeomorphism satisfying them has an inverse failing a fixed compact-open condition satisfied by
the identity, then `Homeo(X)` is not a topological group in the compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_inversion {X : Type*} [TopologicalSpace X] {K₀ W₀ : Set X}
    (hK₀ : IsCompact K₀) (hW₀ : IsOpen W₀) (hKW : K₀ ⊆ W₀)
    (H : ∀ P : Set (Set X × Set X), P.Finite → (∀ p ∈ P, IsCompact p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2) →
      ∃ h : X ≃ₜ X, (∀ p ∈ P, MapsTo h p.1 p.2) ∧ ¬ MapsTo h.symm K₀ W₀) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hc : Continuous (fun f : X ≃ₜ X ↦ f.symm) := h.continuous_symm
  let Bs : Set (X ≃ₜ X) := Homeomorph.toContinuousMap ⁻¹' {φ : C(X, X) | MapsTo φ K₀ W₀}
  have hB : IsOpen Bs :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hK₀ hW₀).preimage continuous_induced_dom
  obtain ⟨O, hO, hOA⟩ := isOpen_induced_iff.mp (hB.preimage hc)
  have hrefl : (Homeomorph.refl X).toContinuousMap ∈ O := by
    have : Homeomorph.refl X ∈ (fun f : X ≃ₜ X ↦ f.symm) ⁻¹' Bs := fun x hx ↦ hKW hx
    rw [← hOA] at this
    exact this
  rw [ContinuousMap.compactOpen_eq] at hO
  have hbasis := TopologicalSpace.isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set X) (U : Set X) ↦ {f : C(X, X) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hSfin, hSsub⟩, rfl⟩, hreflS, hSO⟩ := hbasis.isOpen_iff.1 hO _ hrefl
  have hch : ∀ t ∈ S, ∃ p : Set X × Set X,
      IsCompact p.1 ∧ IsOpen p.2 ∧ t = {f : C(X, X) | MapsTo f p.1 p.2} := by
    intro t ht
    obtain ⟨K, hK, U, hU, rfl⟩ := hSsub ht
    exact ⟨(K, U), hK, hU, rfl⟩
  choose! φ hφ using hch
  have hP : ∀ p ∈ φ '' S, IsCompact p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2 := by
    rintro _ ⟨t, ht, rfl⟩
    refine ⟨(hφ t ht).1, (hφ t ht).2.1, fun y hy ↦ ?_⟩
    have hid := hreflS t ht
    rw [(hφ t ht).2.2] at hid
    exact hid hy
  obtain ⟨g, hg, hgx⟩ := H _ (hSfin.image φ) hP
  have hmem : g ∈ (fun f : X ≃ₜ X ↦ f.symm) ⁻¹' Bs := by
    rw [← hOA]
    apply hSO
    intro t ht
    rw [(hφ t ht).2.2]
    exact hg _ ⟨t, ht, rfl⟩
  exact hgx hmem

/-! ### Hotels at the legs over `3⁻ᵏ / 4` -/

theorem isCantorSim_pow (k : ℕ) : IsCantorSim ((1 / 3) ^ k) 0 := by
  induction k with
  | zero => exact ⟨by norm_num, le_rfl, by norm_num, fun t _ ↦ by simp⟩
  | succ k ih =>
    have := ih.comp isCantorSim_third
    rwa [mul_zero, add_zero, ← pow_succ] at this

theorem isCantorSim_ninth : IsCantorSim (1 / 9) (2 / 9) := by
  obtain ⟨α, β, h, hfix, hα, -⟩ := exists_isCantorSim 0
  norm_num at hα
  subst hα
  obtain rfl : β = 2 / 9 := by linarith
  exact h

theorem cyl (k : ℕ) : Cyl ((1 / 3) ^ k * (1 / 9)) ((1 / 3) ^ k * (2 / 9)) := by
  refine ⟨?_, fun s hs ↦ ?_⟩
  · have := (isCantorSim_pow k).comp isCantorSim_ninth
    rwa [add_zero] at this
  · have g := (isCantorSim_pow k).gap (a := 1 / 9) (b := 2 / 9) (by norm_num) (by norm_num)
      (fun s hs ↦ not_mem_cantorSet_of_mem_Ioo' hs)
    exact g s ⟨by linarith [hs.1], by linarith [hs.2]⟩

theorem pow_mem_cantorSet (k : ℕ) : (1 / 3 : ℝ) ^ k ∈ cantorSet := by
  have := ((isCantorSim_pow k).2.2.2 1 ⟨zero_le_one, le_rfl⟩).2 one_mem_cantorSet
  rwa [mul_one, add_zero] at this

/-- The point `0` of the Cantor set is not an endpoint of a deleted interval. -/
theorem zero_not_mem_endpoints : (0 : ℝ) ∉ endpoints := by
  rintro ⟨-, ⟨d, hd, -, hgap⟩ | ⟨d, hd0, hd, -⟩⟩
  · obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hd (by norm_num : (1 / 3 : ℝ) < 1)
    exact disjoint_left.1 hgap ⟨by positivity, hk⟩ (pow_mem_cantorSet k)
  · linarith

theorem someEndpoint_pos : 0 < someEndpoint := by
  have h0 : someEndpoint ≠ 0 := fun h ↦ zero_not_mem_endpoints (h ▸ someEndpoint_mem)
  exact lt_of_le_of_ne (cantorSet_subset_unitInterval someEndpoint_mem.1).1 (Ne.symm h0)

theorem mem_params_leg (k : ℕ) {y : ℝ} (hy : y ∈ Ico (0 : ℝ) (1 / 2)) (hirr : Irrational y) :
    ((1 / 3 : ℝ) ^ k * (1 / 4), y) ∈ params := by
  have hI : (1 / 4 : ℝ) ∈ Ioo (0 : ℝ) 1 := ⟨by norm_num, by norm_num⟩
  have hc := ((isCantorSim_pow k).2.2.2 (1 / 4) (Ioo_subset_Icc_self hI)).2 quarter_mem_cantorSet
  have he := (isCantorSim_pow k).mem_endpoints_iff hI
  rw [add_zero] at hc he
  exact ⟨hc, hy, iff_of_false (fun h ↦ quarter_not_mem_endpoints (he.1 h)) hirr⟩

theorem mem_params_zero {y : ℝ} (hy : y ∈ Ico (0 : ℝ) (1 / 2)) (hirr : Irrational y) :
    ((0 : ℝ), y) ∈ params :=
  ⟨zero_mem_cantorSet, hy, iff_of_false zero_not_mem_endpoints hirr⟩

/-! ### A row of the root bridge -/

/-- The leg of a point of the bridge. -/
def legX (x : Space) : ℝ := x.val.1.val.1

theorem continuous_legX : Continuous legX :=
  continuous_fst.comp (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal))

theorem legX_neg : legX neg = someEndpoint := rfl

theorem legX_topPt (n : ℕ) : legX (topPt n) = someEndpoint := rfl

theorem legX_slice (n : ℕ) (z : Z) : legX (slice n z) = z.val.1 := rfl

theorem portFree_of_legX_lt {S : Set Space} (h : ∀ x ∈ S, legX x < someEndpoint) :
    PortFree S :=
  ⟨fun hn ↦ (h _ hn).ne (legX_neg), fun n hn ↦ (h _ hn).ne (legX_topPt n)⟩

theorem portFree_row (a : ℕ) : PortFree (row a \ {topPt a}) := by
  refine ⟨fun h ↦ BiconnectedBridge.neg_notMem_row a h.1, fun n h ↦ h.2 ?_⟩
  rw [(BiconnectedBridge.topPt_mem_row n a).1 h.1]
  rfl

theorem isOpen_row_diff (a : ℕ) : IsOpen (row a \ {topPt a}) :=
  (BiconnectedBridge.isClopen_row a).isOpen.sdiff isClosed_singleton

theorem slice_ne_topPt {n : ℕ} {z : Z} (hz : z.val.1 < someEndpoint) : slice n z ≠ topPt n :=
  fun h ↦ hz.ne (congrArg legX h)

/-- On the legs at most `ρ < e`, a row of the root bridge embeds into the tree. -/
theorem isInducing_rowMap (a : ℕ) {ρ : ℝ} (hρ : ρ < someEndpoint) :
    IsInducing fun z : {z : Z // z.val.1 ≤ ρ} ↦
      (copy root (slice a z.val) : BiconnectedBridgeTree B) := by
  have hc : Continuous fun z : {z : Z // z.val.1 ≤ ρ} ↦
      (copy root (slice a z.val) : BiconnectedBridgeTree B) :=
    (continuous_copy _).comp ((BiconnectedBridge.continuous_slice a).comp continuous_subtypeVal)
  refine ⟨le_antisymm hc.le_induced (TopologicalSpace.le_def.2 fun s hs ↦ ?_)⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hs
  have hO : IsOpen (slice a '' V \ {topPt a}) :=
    ((BiconnectedBridge.isOpenEmbedding_slice a).isOpenMap V hV).sdiff isClosed_singleton
  have hPF : PortFree (slice a '' V \ {topPt a}) := by
    refine ⟨fun ⟨⟨z, _, hz⟩, _⟩ ↦ BiconnectedBridge.neg_notMem_row a
      (hz ▸ slice_mem_row_iff.2 rfl), fun n ⟨⟨z, _, hz⟩, hn⟩ ↦ hn ?_⟩
    have : n = a := ((BiconnectedBridge.topPt_mem_row n a).1 (hz ▸ slice_mem_row_iff.2 rfl))
    rw [this]; rfl
  refine isOpen_induced_iff.2 ⟨_, isOpen_inSub (B := B) hO hPF, ?_⟩
  ext z
  change InSub _ _ ↔ _
  rw [inSub_copy_root hPF]
  constructor
  · rintro ⟨⟨w, hw, hwz⟩, -⟩
    change z.val ∈ V
    rw [← (BiconnectedBridge.isOpenEmbedding_slice a).injective hwz]
    exact hw
  · intro hz
    exact ⟨⟨_, hz, rfl⟩, slice_ne_topPt (z.property.trans_lt hρ)⟩

/-! ### The main theorem -/

/-- **The homeomorphism group of an ultrafilter bridge tree is not a topological group in the
compact-open topology:** inversion is discontinuous. -/
theorem not_compactOpenHomeoGroup (B : Type*) [TopologicalSpace B] :
    ¬ CompactOpenHomeoGroup (BiconnectedBridgeTree B) := by
  classical
  obtain ⟨y0, hy0irr, hy0, hy0'⟩ := exists_irrational_btwn (show (0 : ℝ) < 1 / 2 by norm_num)
  have hy0I : y0 ∈ Ico (0 : ℝ) (1 / 2) := ⟨hy0.le, hy0'⟩
  set e := someEndpoint with he_def
  have he : 0 < e := someEndpoint_pos
  let c : ℕ → Z := fun k ↦ ⟨_, mem_params_leg k hy0I hy0irr⟩
  let c₀ : Z := ⟨_, mem_params_zero hy0I hy0irr⟩
  have hpow : Tendsto (fun k : ℕ ↦ (1 / 3 : ℝ) ^ k) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have hlim : Tendsto c atTop (𝓝 c₀) := by
    refine tendsto_subtype_rng.2 (Tendsto.prodMk_nhds ?_ tendsto_const_nhds)
    simpa only [one_div, inv_pow, zero_mul] using hpow.mul_const (1 / 4 : ℝ)
  let f0 : Z → BiconnectedBridgeTree B := fun z ↦ copy root (slice 0 z)
  have hf0 : Continuous f0 :=
    (continuous_copy _).comp (BiconnectedBridge.continuous_slice 0)
  have hK₀ : IsCompact (f0 '' insert c₀ (range c)) := hlim.isCompact_insert_range.image hf0
  have hW₀ := isOpen_inSub (B := B) (isOpen_row_diff 0) (portFree_row 0)
  have hirr_ne : ∀ z : Z, z.val.2 = y0 → slice 0 z ∈ row 0 \ {topPt 0} := by
    intro z hz
    refine ⟨slice_mem_row_iff.2 rfl, fun h ↦ hy0irr ⟨1 / 4, ?_⟩⟩
    have h' := congrArg (fun x : Space ↦ x.val.1.val.2) (mem_singleton_iff.1 h)
    rw [← hz]
    refine Eq.trans ?_ h'.symm
    norm_num [topPt, slice, BiconnectedBridge.q]
  refine not_compactOpenHomeoGroup_of_inversion hK₀ hW₀ ?_ ?_
  · rintro _ ⟨z, hz, rfl⟩
    refine (inSub_copy_root (portFree_row 0) _).2 (hirr_ne _ ?_)
    rcases hz with rfl | ⟨k, rfl⟩ <;> rfl
  intro P hPfin hP
  set ρ := e / 2 with hρ_def
  have hρ0 : 0 < ρ := half_pos he
  have hρe : ρ < e := half_lt_self he
  let Sρ : Set Space := {x | legX x ≤ ρ}
  have hSρ : IsClosed Sρ := isClosed_le continuous_legX continuous_const
  have hSρPF : PortFree Sρ := portFree_of_legX_lt fun x hx ↦ lt_of_le_of_lt hx hρe
  have hL : IsClosed (level (B := B) Sρ) := isClosed_level hSρ hSρPF
  have hSa : IsClosed (Sρ ∩ row 0) := hSρ.inter (BiconnectedBridge.isClopen_row 0).isClosed
  have hSaPF : PortFree (Sρ ∩ row 0) :=
    portFree_of_legX_lt fun x hx ↦ lt_of_le_of_lt hx.1 hρe
  have hLa : IsClosed (level (B := B) (Sρ ∩ row 0)) := isClosed_level hSa hSaPF
  have hind := isInducing_rowMap (B := B) 0 hρe
  -- The data attached to each compact-open condition.
  have hdata : ∀ pr ∈ P, ∃ t : Finset ℕ, ∃ Lg : Set ℝ, ∃ δ : ℝ, Lg.Finite ∧ 0 < δ ∧
      (pr.1 ∩ level Sρ ⊆ ⋃ n ∈ t, {v | InSub (row n \ {topPt n}) v}) ∧
      (∀ w y x, BiconnectedBridgeTree.child w y ∈ pr.1 → InSub {x} w → legX x ∈ Lg) ∧
      (∀ z : Z, z.val.1 ≤ ρ → f0 z ∈ pr.1 → ∀ z' : Z, dist z' z < δ → f0 z' ∈ pr.2) := by
    intro pr hpr
    obtain ⟨hK, hU, hKU⟩ := hP pr hpr
    have hcov : pr.1 ∩ level Sρ ⊆
        ⋃ n, {v : BiconnectedBridgeTree B | InSub (row n \ {topPt n}) v} := by
      rintro _ ⟨-, y, rfl, -⟩
      rcases BiconnectedBridge.eq_neg_or_slice y.val with h | ⟨n, z, h⟩
      · exact (y.property.1 h).elim
      · refine mem_iUnion.2 ⟨n, Or.inl ⟨rfl, ?_, fun h' ↦ y.property.2 n (mem_singleton_iff.1 h')⟩⟩
        rw [h]
        exact slice_mem_row_iff.2 rfl
    obtain ⟨t, ht⟩ := (hK.inter_right hL).elim_finite_subcover _
      (fun n ↦ isOpen_inSub (isOpen_row_diff n) (portFree_row n)) hcov
    set D := {w | ∃ y : BiconnectedBridge.Ord, BiconnectedBridgeTree.child w y ∈ pr.1}
    have hD : D.Finite := finite_bodies hK
    have hKa : IsCompact (Subtype.val '' ((fun z : {z : Z // z.val.1 ≤ ρ} ↦
        (copy root (slice 0 z.val) : BiconnectedBridgeTree B)) ⁻¹'
          (pr.1 ∩ level (Sρ ∩ row 0)))) := by
      refine (hind.isCompact_preimage' (hK.inter_right hLa) ?_).image continuous_subtypeVal
      rintro _ ⟨-, y, rfl, hyS, hyrow⟩
      refine ⟨⟨y.val.val.1, hyS⟩, ?_⟩
      change copy root (slice 0 y.val.val.1) = _
      rw [← eq_slice_of_mem_row hyrow, copy_ord]
    obtain ⟨δ, hδ, hsub⟩ := hKa.exists_thickening_subset_open (hU.preimage hf0) (by
      rintro _ ⟨z, hz, rfl⟩
      exact hKU hz.1)
    refine ⟨t, ⋃ w ∈ D, legX '' {x | InSub {x} w}, δ,
      hD.biUnion fun w _ ↦ (Set.Subsingleton.finite fun x hx x' hx' ↦
        inSub_singleton_unique hx hx').image _, hδ, ht, ?_, ?_⟩
    · intro w y x hwy hx
      exact mem_iUnion₂.2 ⟨w, ⟨y, hwy⟩, x, hx, rfl⟩
    · intro z hzρ hz z' hz'
      refine hsub (Metric.mem_thickening_iff.2 ⟨z, ⟨⟨z, hzρ⟩, ⟨hz, ?_⟩, rfl⟩, hz'⟩)
      exact (copy_mem_level hSaPF root _).2 (Or.inr ⟨rfl, hzρ, slice_mem_row_iff.2 rfl⟩)
  choose! t Lg δ hLg hδ hT hE hM using hdata
  -- The second row, and the cylinder.
  have hF : (⋃ pr ∈ P, (t pr : Set ℕ)).Finite := hPfin.biUnion fun pr _ ↦ (t pr).finite_toSet
  obtain ⟨b, hb⟩ := (hF.insert 0).exists_notMem
  have hab : (0 : ℕ) ≠ b := fun h ↦ hb (Or.inl h.symm)
  have hbT : ∀ pr ∈ P, b ∉ t pr := fun pr hpr h ↦ hb (Or.inr (mem_biUnion hpr h))
  have hLfin : (⋃ pr ∈ P, Lg pr).Finite := hPfin.biUnion hLg
  have hk_ev : ∀ᶠ k in atTop, (1 / 3 : ℝ) ^ k < ρ ∧ (∀ pr ∈ P, (1 / 3 : ℝ) ^ k < δ pr) ∧
      ∀ x ∈ ⋃ pr ∈ P, Lg pr, 0 < x → (1 / 3 : ℝ) ^ k < x := by
    refine (hpow.eventually (gt_mem_nhds hρ0)).and
      (((eventually_all_finite hPfin).2 fun pr hpr ↦ hpow.eventually (gt_mem_nhds (hδ pr hpr))).and
        ((eventually_all_finite hLfin).2 fun x _ ↦ ?_))
    by_cases hx : 0 < x
    · exact (hpow.eventually (gt_mem_nhds hx)).mono fun _ h _ ↦ h
    · exact Eventually.of_forall fun _ h ↦ absurd h hx
  obtain ⟨k, hkρ, hkδ, hkL⟩ := hk_ev.exists
  set tk := (1 / 3 : ℝ) ^ k with htk_def
  have htk : 0 < tk := by positivity
  have H : Cyl (tk * (1 / 9)) (tk * (2 / 9)) := cyl k
  have hbig : ∀ z ∈ Cyl.big (tk * (1 / 9)) (tk * (2 / 9)), 0 < z.val.1 ∧ z.val.1 < tk := by
    intro z hz
    have h1 : tk * (2 / 9) ≤ z.val.1 := hz.1
    have h2 : z.val.1 ≤ tk * (2 / 9) + tk * (1 / 9) / 3 := hz.2
    constructor <;> linarith
  have hq : ∀ c, H.homeo (c, BiconnectedBridge.q) = (c, BiconnectedBridge.q) := fun c ↦
    H.homeo_of_not_mem fun h ↦ by
      have h1 := (hbig _ h).2
      have h2 : (BiconnectedBridge.q).val.1 = e := rfl
      linarith
  let σ := rowHomeo H.homeo hab hq
  have hmoved : ∀ x, σ.toHomeo x ≠ x →
      ∃ c z, x = emb 0 b (c, z) ∧ z ∈ Cyl.big (tk * (1 / 9)) (tk * (2 / 9)) := by
    intro x hx
    rcases onRows_cases (Θ := H.homeo) hab x with ⟨⟨c, z⟩, rfl, h⟩ | ⟨-, -, h⟩
    · refine ⟨c, z, rfl, by_contra fun hz ↦ hx ?_⟩
      rw [rowHomeo_apply, h, H.homeo_of_not_mem hz]
    · exact (hx h).elim
  refine ⟨liftHomeo σ, fun pr hpr ↦ ?_, ?_⟩
  · intro v hv
    rw [liftHomeo_apply]
    by_cases hm : InSub {x | σ.toHomeo x ≠ x} v
    swap
    · rw [lift_of_not_inSub σ hm]
      exact (hP pr hpr).2.2 hv
    cases v with
    | apex n => exact hm.elim
    | base _ => exact hm.elim
    | child w y =>
      rcases hm with ⟨rfl, hy⟩ | hw
      · obtain ⟨c, z, hyz, hz⟩ := hmoved _ hy
        have hz' := hbig z hz
        have hzρ : z.val.1 ≤ ρ := by linarith [hz'.2]
        cases c with
        | false =>
          exfalso
          have hmem : BiconnectedBridgeTree.child root y ∈ pr.1 ∩ level Sρ :=
            ⟨hv, y, rfl, show legX y.val ≤ ρ by rw [hyz]; exact hzρ⟩
          obtain ⟨n, hn, hin⟩ := mem_iUnion₂.1 (hT pr hpr hmem)
          rcases hin with ⟨-, hyrow, -⟩ | hin
          · rw [hyz] at hyrow
            have : b = n := slice_mem_row_iff.1 hyrow
            exact hbT pr hpr (this ▸ hn)
          · exact hin.elim
        | true =>
          have hyc : BiconnectedBridgeTree.child root y = f0 z := by
            rw [← copy_ord, hyz]; rfl
          rw [hyc]
          change lift σ (copy root (emb 0 b (true, z))) ∈ pr.2
          rw [lift_root_copy, rowHomeo_apply, onRows_emb hab, H.homeo_true]
          exact hM pr hpr z hzρ (hyc ▸ hv) _
            ((H.dist_lam_le z).trans_lt (by linarith [hkδ pr hpr]))
      · exfalso
        obtain ⟨x, hx, hxw⟩ := exists_of_inSub hw
        have hLx := hE pr hpr w y x hv hxw
        obtain ⟨c, z, rfl, hz⟩ := hmoved x hx
        have hz' := hbig z hz
        have := hkL _ (mem_iUnion₂.2 ⟨pr, hpr, hLx⟩) hz'.1
        have h3 : legX (emb 0 b (c, z)) = z.val.1 := rfl
        linarith [hz'.2]
  · intro hmaps
    have hck : c k ∈ Cyl.vac (tk * (1 / 9)) (tk * (2 / 9)) := by
      change tk * (1 / 4) ∈ Icc _ _
      constructor <;> linarith
    have := hmaps (mem_image_of_mem f0 (mem_insert_of_mem _ ⟨k, rfl⟩))
    rw [liftHomeo_symm_apply] at this
    change InSub _ (lift σ.symm (copy root (slice 0 (c k)))) at this
    rw [lift_root_copy, inSub_copy_root (portFree_row 0)] at this
    have h2 : σ.symm.toHomeo (slice 0 (c k)) = slice b (c k) := by
      change onRows H.homeo.symm 0 b (emb 0 b (true, c k)) = emb 0 b (false, c k)
      rw [onRows_emb hab, H.homeo_symm_true hck]
    rw [h2] at this
    exact hab (slice_mem_row_iff.1 this.1).symm

/-! ### The fourteen catalogue questions -/

open CompactOpenQuestions

/-- **TBE-OP-5945.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5945 : ¬ CompactOpenGroupBridgeTreeBalogh :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5946.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5946 : ¬ CompactOpenGroupBridgeTreeBingH :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5947.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5947 : ¬ CompactOpenGroupBridgeTreeCorkscrew :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5948.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5948 : ¬ CompactOpenGroupBridgeTreeCorkscrewBalogh :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5949.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5949 : ¬ CompactOpenGroupBridgeTreeDeletedCorkscrew :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5950.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5950 : ¬ CompactOpenGroupBridgeTreeDeletedCorkscrewBalogh :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5951.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5951 : ¬ CompactOpenGroupBridgeTreeDeletedPlank :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5952.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5952 : ¬ CompactOpenGroupBridgeTreeDeletedPlankBalogh :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5953.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5953 : ¬ CompactOpenGroupBridgeTreeOmegaOnePlusOne :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5954.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5954 : ¬ CompactOpenGroupBridgeTreeOrdinal :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5955.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5955 : ¬ CompactOpenGroupBridgeTreePlank :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5956.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5956 : ¬ CompactOpenGroupBridgeTreePlankBalogh :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5957.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5957 : ¬ CompactOpenGroupBridgeTreePlankOrdinal :=
  not_compactOpenHomeoGroup _

/-- **TBE-OP-5958.** Inversion is discontinuous on the homeomorphism group of this bridge tree. -/
theorem op5958 : ¬ CompactOpenGroupBridgeTreePoint :=
  not_compactOpenHomeoGroup _

end TopologyByExample.OpenProblems.Solutions.BridgeTreeInversion

end
end _Consolidated_019

-- Source: KnasterBouquetsCompactOpen.lean
section _Consolidated_020

/-!
# Compact-open inversion fails on the Knaster–Kuratowski bouquets over the named bases

The general theorem
`TopologyByExample.OpenProblems.Solutions.KnasterBouquetInversion.not_compactOpenHomeoGroup`
shows that the homeomorphism group of a Knaster–Kuratowski bouquet over an infinite space is not
a topological group in the compact-open topology. This file applies it to the bases of the nine
compact-open group problems for Knaster–Kuratowski bouquets listed below: each base is shown to
be infinite, and the corresponding Proposition is refuted.

This file was written by Claude Haiku 5.5 (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.KnasterBouquetsCompactOpen

open TopologyByExample.OpenProblems.Solutions.KnasterBouquetInversion

/-- The Balogh space is infinite, since its index type `Set ℕ` is infinite. -/
theorem infinite_balogh : Infinite TopologyByExample.Balogh.Space :=
  Infinite.of_injective (fun a : Set ℕ ↦ (⟨a, 0⟩ : TopologyByExample.Balogh.Space))
    fun _ _ h ↦ congrArg TopologyByExample.Balogh.Layers.index h

/-- The deleted Tychonoff plank is infinite, as the complement of a point in an infinite type. -/
theorem infinite_deletedTychonoffPlank :
    Infinite TopologyByExample.DeletedTychonoffPlank :=
  Set.infinite_coe_iff.mpr (Set.Finite.infinite_compl (Set.finite_singleton _))

/-- The Tychonoff corkscrew is infinite: it contains a copy of the deleted Tychonoff plank. -/
theorem infinite_tychonoffCorkscrew : Infinite TopologyByExample.TychonoffCorkscrew.Space := by
  have := infinite_deletedTychonoffPlank
  exact Infinite.of_injective
    (fun y : TopologyByExample.DeletedTychonoffPlank ↦
      (TopologyByExample.DoubleJones.Space.point 0 y : TopologyByExample.TychonoffCorkscrew.Space))
    fun _ _ h ↦ by simpa only [DoubleJones.Space.point.injEq, true_and] using h

/-- The deleted Tychonoff corkscrew is infinite, as the complement of a point. -/
theorem infinite_deletedTychonoffCorkscrew :
    Infinite TopologyByExample.DeletedTychonoffCorkscrew.Space := by
  have := infinite_tychonoffCorkscrew
  exact Set.infinite_coe_iff.mpr (Set.Finite.infinite_compl (Set.finite_singleton _))

/-- TBE-OP-5987: compact-open inversion fails on the Knaster–Kuratowski bouquet over the
Balogh space. -/
theorem op5987 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterBaloghBouquet := by
  have := infinite_balogh
  exact not_compactOpenHomeoGroup (D := TopologyByExample.Balogh.Space)

/-- TBE-OP-5988: compact-open inversion fails on the Knaster–Kuratowski bouquet over Bing's
example H. -/
theorem op5988 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterBingHBouquet :=
  not_compactOpenHomeoGroup (D := TopologyByExample.BingExampleH.Space)

/-- TBE-OP-5989: compact-open inversion fails on the Knaster–Kuratowski bouquet over the deleted
Tychonoff corkscrew. -/
theorem op5989 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterDeletedCorkscrewBouquet := by
  have := infinite_deletedTychonoffCorkscrew
  exact not_compactOpenHomeoGroup (D := TopologyByExample.DeletedTychonoffCorkscrew.Space)

/-- TBE-OP-5990: compact-open inversion fails on the Knaster–Kuratowski bouquet over the deleted
Tychonoff plank. -/
theorem op5990 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterDeletedPlankBouquet := by
  have := infinite_deletedTychonoffPlank
  exact not_compactOpenHomeoGroup (D := TopologyByExample.DeletedTychonoffPlank)

/-- TBE-OP-5992: compact-open inversion fails on the Knaster–Kuratowski bouquet over `ω₁`. -/
theorem op5992 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterOmegaOneBouquet :=
  not_compactOpenHomeoGroup (D := TopologyByExample.OmegaOne)

/-- TBE-OP-5993: compact-open inversion fails on the Knaster–Kuratowski bouquet over the one-point
compactification of `ω₁`. -/
theorem op5993 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterOmegaOnePlusOneBouquet :=
  not_compactOpenHomeoGroup (D := OnePoint TopologyByExample.OmegaOne)

/-- TBE-OP-5994: compact-open inversion fails on the Knaster–Kuratowski bouquet over the sum of
`ω₁` and the Tychonoff plank. -/
theorem op5994 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterOmegaOneTychonoffBouquet :=
  not_compactOpenHomeoGroup (D := TopologyByExample.OmegaOneSumTychonoffPlank)

/-- TBE-OP-5996: compact-open inversion fails on the Knaster–Kuratowski bouquet over the Tychonoff
corkscrew. -/
theorem op5996 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterTychonoffCorkscrewBouquet := by
  have := infinite_tychonoffCorkscrew
  exact not_compactOpenHomeoGroup (D := TopologyByExample.TychonoffCorkscrew.Space)

/-- TBE-OP-5997: compact-open inversion fails on the Knaster–Kuratowski bouquet over the Tychonoff
plank. -/
theorem op5997 : ¬ CompactOpenQuestions.CompactOpenGroupKnasterTychonoffPlankBouquet :=
  not_compactOpenHomeoGroup (D := OnePoint TopologyByExample.OmegaOne × OnePoint ℕ)

end TopologyByExample.OpenProblems.Solutions.KnasterBouquetsCompactOpen

end

end _Consolidated_020
