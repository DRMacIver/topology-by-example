/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions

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
  · subst h0; simp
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
  simp [toFun]

open scoped Classical in
theorem toFun_false (z : KInner) : toFun α β (false, z) =
    if z ∈ vac α β then (true, z) else (false, rho α β z) := by
  simp [toFun]

open scoped Classical in
theorem toFun_swap_toFun_swap (H : Hotel α β) (p : Bool × KInner) :
    toFun α β (swap (toFun α β (swap p))) = p := by
  obtain ⟨b, w⟩ := p
  cases b with
  | true =>
    simp only [swap, Bool.not_true, toFun_false]
    by_cases hw : w ∈ vac α β
    · rw [ite_eq_left hw]
      simp [toFun_false, hw]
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
    have hs : ∀ q, swap (swap q) = q := fun q ↦ by simp [swap]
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
  | true => simp [emb, ext]
  | false => simp [emb, ext, hab.symm]

omit [TopologicalSpace D] in
theorem ext_petal_of_ne {d : D} (ha : d ≠ a) (hb : d ≠ b) (z : KInner) :
    ext Θ a b (petal d z) = petal d z := by
  simp [ext, ha, hb]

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
    · rw [h, hfix _ hz]; simp [emb]
    · rw [h, hfix _ hz]; simp [emb]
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
    left_inv := fun x ↦ by simpa using key Θ.symm x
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
