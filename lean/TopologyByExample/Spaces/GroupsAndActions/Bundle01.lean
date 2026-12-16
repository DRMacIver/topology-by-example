/-
Copyright (c) 2026 David R. MacIver et al. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Normed.Module.RCLike.Real
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.Nat.Nth
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Order.Filter.CountablyGenerated
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Ordinal.FixedPoint
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Order.LeftRightNhds
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.General.Bundle03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
import all TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.Wallace.Bundle01
public import TopologyByExample.Spaces.Wallace.Bundle02
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.GroupsAndActions.Bundle01`

Consolidated from 16 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.ArensHomeoFixed
section _Consolidated_001

/-!
# A fixed-point-free homeomorphism of the simplified Arens square

Reflection exchanges the two corners. Squaring the height simultaneously moves every point
of the open square. The inverse reflects in the same axis and takes square roots.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.SimplifiedArensSquare

private structure Height where
  f : ℝ → ℝ
  cont : Continuous f
  zero : f 0 = 0
  bounds : ∀ y, 0 < y → y < 1 → 0 < f y ∧ f y < 1

private def Height.move (h : Height) (p : SimplifiedArensSquare) : SimplifiedArensSquare :=
  ⟨(1 - p.toPlane.1, h.f p.toPlane.2), by
    rcases p.cases with rfl | rfl | ⟨hx, hx', hy, hy'⟩
    · exact .inr (.inl (by simp [h.zero]))
    · exact .inl (by simp [h.zero])
    · exact .inr (.inr ⟨sub_pos.mpr hx', sub_lt_self _ hx, h.bounds _ hy hy'⟩)⟩

private theorem Height.move_left (h : Height) : h.move left = right :=
  toPlane_injective (show (1 - (0 : ℝ), h.f 0) = (1, 0) by simp [h.zero])

private theorem Height.move_right (h : Height) : h.move right = left :=
  toPlane_injective (show (1 - (1 : ℝ), h.f 0) = (0, 0) by simp [h.zero])

private theorem Height.pos (h : Height) {p : SimplifiedArensSquare} (hp : p.toPlane.2 ≠ 0) :
    0 < (h.move p).toPlane.2 :=
  (h.bounds _ (bounds_of_ne hp).2.2.1 (bounds_of_ne hp).2.2.2).1

private theorem Height.small (h : Height) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ p : SimplifiedArensSquare, p.toPlane.2 < δ → (h.move p).toPlane.2 < ε := by
  obtain ⟨δ, hδ, hsub⟩ := Metric.isOpen_iff.mp (isOpen_Iio.preimage h.cont) 0
    (show h.f 0 < ε by rwa [h.zero])
  refine ⟨δ, hδ, fun p hp ↦ hsub ?_⟩
  simpa [Metric.mem_ball, Real.dist_eq, abs_of_nonneg p.snd_nonneg] using hp

private theorem Height.continuous_move (h : Height) : Continuous h.move := by
  refine continuous_iff_continuousAt.mpr fun p ↦
    ((hasBasis_nhds p).tendsto_iff (hasBasis_nhds (h.move p))).mpr fun ε hε ↦ ?_
  obtain ⟨δ, hδ, hsmall⟩ := h.small hε
  rcases p.cases with rfl | rfl | hp
  · rw [h.move_left, basic_right]
    refine ⟨δ, hδ, fun q hq ↦ ?_⟩
    rw [basic_left] at hq
    rcases hq with rfl | ⟨hx, hy, hn⟩
    · exact Or.inl h.move_left
    exact Or.inr ⟨show 1 / 2 < 1 - q.toPlane.1 by linarith, hsmall q hy, (h.pos hn).ne'⟩
  · rw [h.move_right, basic_left]
    refine ⟨δ, hδ, fun q hq ↦ ?_⟩
    rw [basic_right] at hq
    rcases hq with rfl | ⟨hx, hy, hn⟩
    · exact Or.inl h.move_right
    exact Or.inr ⟨show 1 - q.toPlane.1 < 1 / 2 by linarith, hsmall q hy, (h.pos hn).ne'⟩
  · let F : ℝ × ℝ → ℝ × ℝ := fun z ↦ (1 - z.1, h.f z.2)
    have hc : Continuous F :=
      (continuous_const.sub continuous_fst).prodMk (h.cont.comp _root_.continuous_snd)
    obtain ⟨r, hr, hdist⟩ := Metric.continuousAt_iff.mp (hc.continuousAt (x := p.toPlane)) ε hε
    refine ⟨r, hr, fun q hq ↦ ?_⟩
    rw [basic_of_ne hp.2.2.1.ne'] at hq
    rw [basic_of_ne (h.pos hp.2.2.1.ne').ne']
    exact ⟨hdist hq.1, (h.pos hq.2).ne'⟩

private def square : Height where
  f y := y ^ 2
  cont := continuous_id.pow 2
  zero := by norm_num
  bounds y hy hy' := ⟨by positivity, by nlinarith⟩

private def root : Height where
  f := Real.sqrt
  cont := Real.continuous_sqrt
  zero := Real.sqrt_zero
  bounds y hy hy' := ⟨Real.sqrt_pos.mpr hy, (Real.sqrt_lt' one_pos).mpr (by simpa)⟩

/-- Reflection in the vertical midline combined with squaring the height. -/
def reflectSquare : SimplifiedArensSquare ≃ₜ SimplifiedArensSquare where
  toFun := square.move
  invFun := root.move
  left_inv p := by
    apply toPlane_injective
    exact Prod.ext (sub_sub_cancel _ _) (Real.sqrt_sq p.snd_nonneg)
  right_inv p := by
    apply toPlane_injective
    exact Prod.ext (sub_sub_cancel _ _) (Real.sq_sqrt p.snd_nonneg)
  continuous_toFun := square.continuous_move
  continuous_invFun := root.continuous_move

/-- The simplified Arens square admits a fixed-point-free homeomorphism. -/
theorem not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty SimplifiedArensSquare := by
  intro h
  obtain ⟨p, hp⟩ := h.out reflectSquare
  have hx : 1 - p.toPlane.1 = p.toPlane.1 := congrArg (fun x ↦ x.toPlane.1) hp
  have hy : p.toPlane.2 ^ 2 = p.toPlane.2 := congrArg (fun x ↦ x.toPlane.2) hp
  rcases p.cases with rfl | rfl | hb
  · norm_num at hx
  · norm_num at hx
  · nlinarith [hb.2.2.1, hb.2.2.2]

end TopologyByExample.SimplifiedArensSquare

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ArmTailBooleanGroup
section _Consolidated_002

/-!
# A compact homogeneous space that is not core-compact

The points are the finite subsets of `ℕ × ℕ`, a Boolean group under symmetric difference `∆`.
For `i n : ℕ` the *arm tail* `A i n` consists of `∅` and the singletons `{(i, j)}` with `n ≤ j`.
The closed subbasic sets are the translates `{x | a ∆ x ∈ B}` with `B = {∅}` or `B = A i n`;
the topology is generated by their complements.

* Translations `x ↦ g ∆ x` permute the subbasis, so the space is homogeneous.
* Every closed subbasic set `{x | a ∆ x ∈ B}` contains its centre `a` and lies in
  `{x | (a ∆ x).card ≤ 1}`; two such sets with different centres meet in a finite set. By
  Alexander's subbasis theorem the space is compact.
* Every basic open set containing `{(0, 0)}` contains a tail of some arm `{(i, j)}`, `j ≥ N`.
  The complements of the arm tails `A i n`, `n : ℕ`, cover the open set `{∅}ᶜ`, but finitely
  many of them miss a tail of the arm `i`. So no neighbourhood of `{(0, 0)}` is way below `{∅}ᶜ`.

The space and its properties are in the namespace `TopologyByExample.ArmTailBooleanGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped symmDiff

namespace TopologyByExample.ArmTailBooleanGroup

/-- The points of the witness: finite subsets of `ℕ × ℕ`. -/
abbrev Pt : Type := Finset (ℕ × ℕ)

/-- The arm tail `A i n`: the empty set together with the singletons `{(i, j)}`, `n ≤ j`. -/
def armTail (i n : ℕ) : Set Pt := {x | x = ∅ ∨ ∃ j, n ≤ j ∧ x = {(i, j)}}

/-- The closed sets that are translated to form the closed subbasis. -/
def baseClosed : Set (Set Pt) := {{∅}} ∪ range fun p : ℕ × ℕ ↦ armTail p.1 p.2

/-- The open subbasis: complements of translates of the base closed sets. -/
def subbasis : Set (Set Pt) := {s | ∃ a : Pt, ∃ B ∈ baseClosed, s = {x | a ∆ x ∈ B}ᶜ}

/-- The topology generated by `subbasis`. -/
@[instance_reducible] def topology : TopologicalSpace Pt := generateFrom subbasis

attribute [local instance] topology

/-- Every base closed set contains `∅`. -/
theorem empty_mem_of_mem_baseClosed {B : Set Pt} (hB : B ∈ baseClosed) : (∅ : Pt) ∈ B := by
  rcases hB with rfl | ⟨p, rfl⟩
  · exact mem_singleton _
  · exact Or.inl rfl

/-- Every member of a base closed set has at most one element. -/
theorem card_le_one_of_mem_baseClosed {B : Set Pt} (hB : B ∈ baseClosed) {x : Pt} (hx : x ∈ B) :
    x.card ≤ 1 := by
  rcases hB with rfl | ⟨p, rfl⟩
  · rw [mem_singleton_iff.1 hx]; simp
  · rcases hx with rfl | ⟨j, -, rfl⟩ <;> simp

/-- Two "stars" `{x | (a ∆ x).card ≤ 1}` with different centres meet in a finite set. -/
theorem finite_star_inter {a b : Pt} (hab : a ≠ b) :
    {x : Pt | (a ∆ x).card ≤ 1 ∧ (b ∆ x).card ≤ 1}.Finite := by
  classical
  refine ((((a ∆ b).powerset.image fun s ↦ a ∆ s) : Finset Pt) : Set Pt).toFinite.subset ?_
  rintro x ⟨hs, ht⟩
  rw [Finset.mem_coe, Finset.mem_image]
  refine ⟨a ∆ x, Finset.mem_powerset.2 fun p hp ↦ ?_, symmDiff_symmDiff_cancel_left a x⟩
  by_cases hpt : p ∈ b ∆ x
  · exfalso
    have hst : a ∆ x = b ∆ x := by
      ext q
      constructor
      · intro hq
        rw [Finset.card_le_one.1 hs q hq p hp]; exact hpt
      · intro hq
        rw [Finset.card_le_one.1 ht q hq p hpt]; exact hp
    exact hab (symmDiff_left_injective x hst)
  · simp only [Finset.mem_symmDiff] at hp hpt ⊢
    tauto

/-- Every closed subbasic set contains its centre and lies in the star of its centre. -/
theorem subbasis_compl {s : Set Pt} (hs : s ∈ subbasis) :
    ∃ a : Pt, a ∉ s ∧ ∀ x ∉ s, (a ∆ x).card ≤ 1 := by
  obtain ⟨a, B, hB, rfl⟩ := hs
  refine ⟨a, ?_, fun x hx ↦ ?_⟩
  · simp only [mem_compl_iff, mem_ofPred_eq, symmDiff_self, not_not]
    exact empty_mem_of_mem_baseClosed hB
  · simp only [mem_compl_iff, mem_ofPred_eq, not_not] at hx
    exact card_le_one_of_mem_baseClosed hB hx

/-- The witness is compact, by Alexander's subbasis theorem. -/
theorem compactSpace : CompactSpace Pt := by
  classical
  refine compactSpace_generateFrom rfl fun P hPS hP ↦ ?_
  have hcov (x : Pt) : ∃ p ∈ P, x ∈ p := by
    have : x ∈ ⋃₀ P := hP ▸ mem_univ x
    exact this
  obtain ⟨p₀, hp₀P, -⟩ := hcov ∅
  obtain ⟨a, ha, haS⟩ := subbasis_compl (hPS hp₀P)
  obtain ⟨p₁, hp₁P, hap₁⟩ := hcov a
  obtain ⟨b, hb, hbS⟩ := subbasis_compl (hPS hp₁P)
  have hab : a ≠ b := by rintro rfl; exact hb hap₁
  choose! q hqP hq using hcov
  let E : Set Pt := {x | (a ∆ x).card ≤ 1 ∧ (b ∆ x).card ≤ 1}
  have hE : E.Finite := finite_star_inter hab
  refine ⟨{p₀, p₁} ∪ q '' E, ?_, ((toFinite _).union (hE.image q)), ?_⟩
  · rintro p ((rfl | rfl) | ⟨x, -, rfl⟩)
    · exact hp₀P
    · exact hp₁P
    · exact hqP x
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx₀ : x ∈ p₀
    · exact ⟨p₀, Or.inl (Or.inl rfl), hx₀⟩
    by_cases hx₁ : x ∈ p₁
    · exact ⟨p₁, Or.inl (Or.inr rfl), hx₁⟩
    exact ⟨q x, Or.inr ⟨x, ⟨haS x hx₀, hbS x hx₁⟩, rfl⟩, hq x⟩

/-- Translation by `g` maps the subbasis into itself. -/
theorem continuous_translate (g : Pt) : Continuous fun x : Pt ↦ g ∆ x := by
  refine continuous_generateFrom_iff.2 ?_
  rintro s ⟨a, B, hB, rfl⟩
  refine isOpen_generateFrom_of_mem ⟨a ∆ g, B, hB, ?_⟩
  ext x
  simp [symmDiff_assoc]

/-- Translation by `g` as a homeomorphism. -/
def translate (g : Pt) : Pt ≃ₜ Pt where
  toFun x := g ∆ x
  invFun x := g ∆ x
  left_inv x := symmDiff_symmDiff_cancel_left g x
  right_inv x := symmDiff_symmDiff_cancel_left g x
  continuous_toFun := continuous_translate g
  continuous_invFun := continuous_translate g

/-- The witness is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace Pt :=
  ⟨fun x y ↦ ⟨translate (x ∆ y), by
    change (x ∆ y) ∆ x = y
    rw [symmDiff_comm x y, symmDiff_assoc, symmDiff_self, symmDiff_bot]⟩⟩

/-- The empty set is neutral for symmetric difference. -/
theorem emptySymmDiff (x : Pt) : (∅ : Pt) ∆ x = x := bot_symmDiff x

/-- Every open subbasic set contains a tail of every arm but one. -/
theorem exists_arm_tail_subset {s : Set Pt} (hs : s ∈ subbasis) :
    ∃ i₀ N : ℕ, ∀ i j : ℕ, i ≠ i₀ → N ≤ j → ({(i, j)} : Pt) ∈ s := by
  classical
  obtain ⟨a, B, hB, rfl⟩ := hs
  by_cases ha : a = ∅
  · subst ha
    rcases hB with rfl | ⟨⟨i₀, n⟩, rfl⟩
    · exact ⟨0, 0, fun i j _ _ ↦ by simp⟩
    · refine ⟨i₀, 0, fun i j hi _ ↦ ?_⟩
      simp only [mem_compl_iff, mem_ofPred_eq, armTail, emptySymmDiff, not_or,
        not_exists, not_and]
      refine ⟨by simp, fun k _ h ↦ hi ?_⟩
      have := Finset.singleton_injective h
      exact congrArg Prod.fst this
  · refine ⟨0, a.sup Prod.snd + 1, fun i j _ hj hmem ↦ ?_⟩
    simp only [mem_ofPred_eq] at hmem
    have hcard := card_le_one_of_mem_baseClosed hB hmem
    have hpa : (i, j) ∉ a := fun h ↦ by
      have := Finset.le_sup (f := Prod.snd) h
      simp only at this
      omega
    obtain ⟨q, hq⟩ := Finset.ne_empty_iff_nonempty.1 ha
    have hqa : q ∈ a ∆ {(i, j)} := by
      rw [Finset.mem_symmDiff]
      exact Or.inl ⟨hq, fun h ↦ hpa (Finset.mem_singleton.1 h ▸ hq)⟩
    have hpa' : (i, j) ∈ a ∆ {(i, j)} := by
      rw [Finset.mem_symmDiff]
      exact Or.inr ⟨Finset.mem_singleton_self _, hpa⟩
    have := Finset.card_le_one.1 hcard q hqa (i, j) hpa'
    exact hpa (this ▸ hq)

/-- Every open set containing `{(0, 0)}` contains a tail of some arm. -/
theorem exists_arm_tail_of_mem_nhds {V : Set Pt} (hV : IsOpen V) (hx : ({(0, 0)} : Pt) ∈ V) :
    ∃ i N : ℕ, ∀ j : ℕ, N ≤ j → ({(i, j)} : Pt) ∈ V := by
  classical
  obtain ⟨W, ⟨f, ⟨hf, hfS⟩, rfl⟩, -, hWV⟩ :=
    (isTopologicalBasis_of_subbasis rfl).exists_subset_of_mem_open hx hV
  have hex : ∀ s ∈ f, ∃ i₀ N : ℕ, ∀ i j : ℕ, i ≠ i₀ → N ≤ j → ({(i, j)} : Pt) ∈ s :=
    fun s hs ↦ exists_arm_tail_subset (hfS hs)
  choose! i₀ N hN using hex
  let F := hf.toFinset
  refine ⟨(F.image i₀).sup id + 1, F.sup N, fun j hj ↦ hWV fun s hs ↦ ?_⟩
  refine hN s hs _ _ ?_ ((Finset.le_sup (f := N) (hf.mem_toFinset.2 hs)).trans hj)
  intro h
  have h2 : i₀ s ≤ (F.image i₀).sup id :=
    Finset.le_sup (f := id) (Finset.mem_image_of_mem i₀ (hf.mem_toFinset.2 hs))
  omega

/-- The witness is not core-compact. -/
theorem not_coreCompactSpace : ¬ CoreCompactSpace Pt := by
  classical
  intro h
  have hU : IsOpen ({∅}ᶜ : Set Pt) := by
    refine isOpen_generateFrom_of_mem ⟨∅, {∅}, Or.inl rfl, ?_⟩
    ext x; simp
  obtain ⟨V, hVo, hxV, hVU, hway⟩ :=
    h.exists_wayBelowOpen _ hU {(0, 0)} (by simp)
  obtain ⟨i, M, hM⟩ := exists_arm_tail_of_mem_nhds hVo hxV
  let G : ℕ → Set Pt := fun n ↦ (armTail i n)ᶜ
  have hGo (n : ℕ) : IsOpen (G n) := by
    refine isOpen_generateFrom_of_mem ⟨∅, armTail i n, Or.inr ⟨(i, n), rfl⟩, ?_⟩
    ext x; simp [G, emptySymmDiff]
  have hcov : ({∅}ᶜ : Set Pt) ⊆ ⋃₀ range G := by
    intro x hx
    by_cases hex : ∃ j, x = {(i, j)}
    · obtain ⟨j, rfl⟩ := hex
      refine ⟨G (j + 1), ⟨j + 1, rfl⟩, ?_⟩
      simp only [G, armTail, mem_compl_iff, mem_ofPred_eq, not_or, not_exists, not_and]
      refine ⟨by simp, fun k hk h ↦ ?_⟩
      have := congrArg Prod.snd (Finset.singleton_injective h)
      simp only at this
      omega
    · refine ⟨G 0, ⟨0, rfl⟩, ?_⟩
      simp only [G, armTail, mem_compl_iff, mem_ofPred_eq, not_or, not_exists, not_and]
      exact ⟨hx, fun k _ h ↦ hex ⟨k, h⟩⟩
  obtain ⟨ℱ, hℱG, hℱ, hVℱ⟩ := hway (range G) (by rintro _ ⟨n, rfl⟩; exact hGo n) hcov
  have hidx : ∀ s ∈ ℱ, ∃ n, G n = s := fun s hs ↦ hℱG hs
  choose! n hn using hidx
  obtain ⟨K, hK⟩ := (hℱ.image n).bddAbove
  obtain ⟨s, hsℱ, hjs⟩ := hVℱ (hM (max K M) (le_max_right _ _))
  have hnK : n s ≤ max K M := (hK ⟨s, hsℱ, rfl⟩).trans (le_max_left _ _)
  rw [← hn s hsℱ] at hjs
  exact hjs (Or.inr ⟨max K M, hnK, rfl⟩)

end TopologyByExample.ArmTailBooleanGroup

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
section _Consolidated_003

/-!
# TBE-OP-4925: a compact T₁ space whose homeomorphism group is not compact-open topological

We disprove `ImplicationCompactT1CompactOpenHomeoGroup`: the Hausdorff hypothesis cannot be
weakened to T₁ in Arens's theorem `HomeoGroups.compact_t2_compactOpenHomeoGroup`. The space is
the grid `ℕ × ℤ` of isolated points with two added points: `apex`, whose neighbourhoods contain
all but finitely many points of the half grid `ℕ × ℕ`, and `infinity`, whose neighbourhoods are
cofinite. It is compact and T₁. Translating row `n` by one step is a homeomorphism `fₙ`, and
`fₙ` tends to the identity in the compact-open topology as `n → ∞`, but `fₙ⁻¹` never maps the
compact open half grid `{apex} ∪ ℕ × ℕ` into itself, so inversion is not continuous.

The construction and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was checked; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/
public section

open Set Filter Topology

namespace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace

/-- A compact `T₁` space whose homeomorphism group fails compact-open inversion continuity. -/
public inductive Point where
  | apex
  | infinity
  | cell (row : ℕ) (column : ℤ)
  deriving DecidableEq

open Point

/-- The half-grid `{apex} ∪ ℕ × ℕ`. -/
public def half : Set Point := ofPred fun
  | apex => True
  | infinity => False
  | cell _ j => 0 ≤ j

public instance : TopologicalSpace Point where
  IsOpen U := (infinity ∈ U → Uᶜ.Finite) ∧ (apex ∈ U → (half \ U).Finite)
  isOpen_univ := by simp
  isOpen_inter U V hU hV := by
    constructor
    · intro ⟨hu, hv⟩
      simpa only [compl_inter] using (hU.1 hu).union (hV.1 hv)
    · intro ⟨hu, hv⟩
      exact ((hU.2 hu).union (hV.2 hv)).subset (by grind)
  isOpen_sUnion F hF := by
    constructor
    · rintro ⟨U, hUF, hi⟩
      exact ((hF U hUF).1 hi).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hUF))
    · rintro ⟨U, hUF, ha⟩
      exact ((hF U hUF).2 ha).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hUF))

public instance : T1Space Point where
  t1 x := isOpen_compl_iff.mp
    ⟨fun _ ↦ by simp, fun _ ↦ (finite_singleton x).subset (by grind)⟩

private theorem half_open : IsOpen half := ⟨False.elim, fun _ ↦ by simp⟩

/-- A point whose neighborhoods miss only finitely many points of a set makes it compact. -/
private theorem compact_of_cofinite_at {K : Set Point} {p : Point} (hp : p ∈ K)
    (h : ∀ U : Set Point, IsOpen U → p ∈ U → (K \ U).Finite) : IsCompact K := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hp)
  obtain ⟨t, ht⟩ := (h _ (ho i) hi).isCompact.elim_finite_subcover U ho
    ((sdiff_subset : K \ U i ⊆ K).trans hcov)
  refine ⟨insert i t, fun x hx ↦ ?_⟩
  by_cases hxi : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self .., hxi⟩
  · obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp (ht ⟨hx, hxi⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hjx⟩

public instance : CompactSpace Point :=
  ⟨compact_of_cofinite_at (mem_univ infinity) fun U hU hi ↦ by
    simpa only [← compl_eq_univ_sdiff] using hU.1 hi⟩

private theorem half_compact : IsCompact half :=
  compact_of_cofinite_at (p := apex) trivial fun _ hU ha ↦ hU.2 ha

private theorem isolated_compact_finite {K : Set Point} (hK : IsCompact K)
    (hi : infinity ∉ K) (ha : apex ∉ K) : K.Finite := by
  apply hK.finite
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  have hxo : IsOpen ({x} : Set Point) :=
    ⟨fun h ↦ (hi (mem_singleton_iff.mp h ▸ hx)).elim,
      fun h ↦ (ha (mem_singleton_iff.mp h ▸ hx)).elim⟩
  exact ⟨{x}, hxo, by simp [hx]⟩

private def shift (n : ℕ) (d : ℤ) : Point → Point
  | apex => apex
  | infinity => infinity
  | cell i j => cell i (if i = n then j + d else j)

private def rowEquiv (n : ℕ) (d : ℤ) : Point ≃ Point where
  toFun := shift n d
  invFun := shift n (-d)
  left_inv := by rintro (_ | _ | ⟨i, j⟩) <;> simp [shift]; split <;> simp_all
  right_inv := by rintro (_ | _ | ⟨i, j⟩) <;> simp [shift]; split <;> simp_all

private theorem shift_half (n : ℕ) : MapsTo (shift n 1) half half := by
  intro x hx
  cases x with
  | apex => trivial
  | infinity => exact hx
  | cell i j =>
    change 0 ≤ j at hx
    change 0 ≤ (if i = n then j + 1 else j)
    split <;> omega

private theorem continuous_shift (n : ℕ) (d : ℤ) (hd : d = 1 ∨ d = -1) :
    Continuous (shift n d) := by
  apply continuous_def.mpr
  intro U hU
  constructor
  · intro hi
    exact (hU.1 hi).preimage (rowEquiv n d).injective.injOn
  · intro ha
    have hfin := (hU.2 ha).preimage (rowEquiv n d).injective.injOn
    apply (hfin.insert (cell n 0)).subset
    rintro x ⟨hx, hxu⟩
    by_cases hs : shift n d x ∈ half
    · exact Or.inr ⟨hs, hxu⟩
    · left
      cases x with
      | apex => contradiction
      | infinity => contradiction
      | cell i j =>
        change 0 ≤ j at hx
        change ¬ 0 ≤ (if i = n then j + d else j) at hs
        split at hs <;> simp_all; omega

private def motion (n : ℕ) : Point ≃ₜ Point where
  toEquiv := rowEquiv n 1
  continuous_toFun := continuous_shift n 1 (Or.inl rfl)
  continuous_invFun := continuous_shift n (-1) (Or.inr rfl)

/-- All sufficiently late row translations fix a given finite set pointwise. -/
private theorem eventually_fix {F : Set Point} (hf : F.Finite) :
    ∀ᶠ n in atTop, ∀ x ∈ F, motion n x = x := by
  apply hf.eventually_all.mpr
  rintro (_ | _ | ⟨i, j⟩) _
  · exact Eventually.of_forall fun _ ↦ rfl
  · exact Eventually.of_forall fun _ ↦ rfl
  · filter_upwards [eventually_gt_atTop i] with n hn
    change cell i (if i = n then j + 1 else j) = cell i j
    simp [hn.ne]

private theorem eventually_maps {K U : Set Point} (hK : IsCompact K) (hU : IsOpen U)
    (hKU : K ⊆ U) : ∀ᶠ n in atTop, MapsTo (motion n) K U := by
  by_cases hi : infinity ∈ K
  · filter_upwards [eventually_fix (hU.1 (hKU hi))] with n hn x hx
    by_contra h
    exact h (by rw [(motion n).injective (hn _ h)]; exact hKU hx)
  by_cases ha : apex ∈ K
  · have hfin := isolated_compact_finite (hK.inter_right half_open.isClosed_compl)
      (fun h ↦ hi h.1) (fun h ↦ h.2 (by trivial))
    filter_upwards [eventually_fix hfin, eventually_fix (hU.2 (hKU ha))] with n hn hm x hx
    by_cases hxh : x ∈ half
    · have hmhalf : motion n x ∈ half := shift_half n hxh
      by_contra h
      have he := (motion n).injective (hm _ ⟨hmhalf, h⟩)
      exact h (by rw [he]; exact hKU hx)
    · rw [hn x ⟨hx, hxh⟩]
      exact hKU hx
  · filter_upwards [eventually_fix (isolated_compact_finite hK hi ha)] with n hn x hx
    rw [hn x hx]
    exact hKU hx

/-- Inversion is discontinuous in the compact-open topology on `Homeo(Point)`. -/
public theorem inversion_fails : ¬ CompactOpenHomeoGroup Point := by
  intro h
  let : TopologicalSpace (Point ≃ₜ Point) := compactOpenHomeoTopology Point
  have induced : IsInducing (fun f : Point ≃ₜ Point ↦ f.toContinuousMap) :=
    .induced _
  have conv : Tendsto motion atTop (𝓝 (Homeomorph.refl Point)) := by
    rw [induced.tendsto_nhds_iff]
    exact ContinuousMap.tendsto_nhds_compactOpen.mpr fun _ hK _ hU hKU ↦
      eventually_maps hK hU hKU
  have invconv := h.continuous_symm.continuousAt.tendsto.comp conv
  rw [induced.tendsto_nhds_iff] at invconv
  have ev := ContinuousMap.tendsto_nhds_compactOpen.mp invconv half half_compact half half_open
    (fun _ hx ↦ hx)
  obtain ⟨n, hn⟩ := ev.exists
  have impossible := hn (x := cell n 0) (le_refl (0 : ℤ))
  change 0 ≤ (if n = n then (0 : ℤ) + -1 else 0) at impossible
  simp at impossible

end TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CountableSupportGroup
section _Consolidated_004

/-!
# A sequentially compact non-sequential topological group

In the product group `ℝ → ZMod 2` consider the subgroup `H` of functions that are constant off a
countable set.

* `H` is sequentially compact: a sequence has a subsequence whose terms are all eventually equal
  to the same constant `c`; the exceptional sets of the subsequence lie in a countable set `S`,
  on which the countable product `S → ZMod 2` is compact metrizable, so a further subsequence
  converges there, and off `S` it is constantly `c`.
* The functions of countable support form a sequentially closed subset of `H` (the support of a
  pointwise limit lies in the union of the supports) whose closure contains the constant
  function `1`, so `H` is not sequential.

The declarations are in the namespace `TopologyByExample.CountableSupportGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CountableSupportGroup

/-- Functions `ℝ → ZMod 2` that are constant off a countable set. -/
def H : AddSubgroup (ℝ → ZMod 2) where
  carrier := {f | ∃ c : ZMod 2, {x | f x ≠ c}.Countable}
  zero_mem' := ⟨0, by simp⟩
  add_mem' := by
    rintro f g ⟨c, hc⟩ ⟨d, hd⟩
    refine ⟨c + d, (hc.union hd).mono fun x hx ↦ ?_⟩
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact hx (by simp [h.1, h.2])
  neg_mem' := by
    rintro f ⟨c, hc⟩
    exact ⟨-c, hc.mono fun x hx ↦ fun h ↦ hx (by simpa using congrArg Neg.neg h)⟩

theorem tendsto_H {u : ℕ → H} {g : H} :
    Tendsto u atTop (𝓝 g) ↔
      ∀ x, Tendsto (fun n ↦ (u n : ℝ → ZMod 2) x) atTop (𝓝 ((g : ℝ → ZMod 2) x)) := by
  rw [nhds_subtype, tendsto_comap_iff, tendsto_pi_nhds]
  rfl

theorem eventually_eq_of_tendsto {u : ℕ → ZMod 2} {a : ZMod 2} (h : Tendsto u atTop (𝓝 a)) :
    ∀ᶠ n in atTop, u n = a :=
  h ((isOpen_discrete {a}).mem_nhds rfl)

instance : SeqCompactSpace H := by
  refine ⟨fun u _ ↦ ?_⟩
  choose c hc using fun n ↦ (u n).property
  obtain ⟨c₀, hinf⟩ := Finite.exists_infinite_fiber c
  have hinf' : (c ⁻¹' {c₀}).Infinite := infinite_coe_iff.1 hinf
  set ψ := Nat.nth (· ∈ c ⁻¹' {c₀})
  have hψ : StrictMono ψ := Nat.nth_strictMono hinf'
  have hcψ : ∀ n, c (ψ n) = c₀ := fun n ↦ Nat.nth_mem_of_infinite hinf' n
  set S := ⋃ n, {x | (u (ψ n) : ℝ → ZMod 2) x ≠ c (ψ n)}
  have hS : S.Countable := countable_iUnion fun n ↦ hc (ψ n)
  have := hS.to_subtype
  obtain ⟨a, φ, hφ, ha⟩ := SeqCompactSpace.tendsto_subseq
    fun n (x : S) ↦ (u (ψ n) : ℝ → ZMod 2) x
  classical
  let g : ℝ → ZMod 2 := fun x ↦ if h : x ∈ S then a ⟨x, h⟩ else c₀
  have hg : g ∈ H := ⟨c₀, hS.mono fun x hx ↦ by
    by_contra h
    exact hx (by simp [g, h])⟩
  refine ⟨⟨g, hg⟩, trivial, ψ ∘ φ, hψ.comp hφ, tendsto_H.2 fun x ↦ ?_⟩
  by_cases hx : x ∈ S
  · have := tendsto_pi_nhds.1 ha ⟨x, hx⟩
    simpa [g, hx] using this
  · have hconst : ∀ n, (u (ψ (φ n)) : ℝ → ZMod 2) x = c₀ := fun n ↦ by
      by_contra h
      exact hx (mem_iUnion.2 ⟨φ n, by simpa [hcψ] using h⟩)
    have hgx : g x = c₀ := by simp [g, hx]
    change Tendsto (fun n ↦ (u (ψ (φ n)) : ℝ → ZMod 2) x) atTop (𝓝 (g x))
    simp only [hconst, hgx]
    exact tendsto_const_nhds

/-- The constant function `1`, an element of `H`. -/
def one : H := ⟨fun _ ↦ 1, ⟨1, by simp⟩⟩

/-- The elements of `H` with countable support. -/
def C : Set H := {f | {x | (f : ℝ → ZMod 2) x ≠ 0}.Countable}

theorem isSeqClosed_C : IsSeqClosed C := by
  intro u p hu hp
  refine (countable_iUnion hu).mono fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := (eventually_eq_of_tendsto (tendsto_H.1 hp x)).exists
  exact mem_iUnion.2 ⟨n, by simpa [hn] using hx⟩

theorem one_notMem_C : one ∉ C := by
  intro h
  refine Cardinal.not_countable_real (h.mono fun x _ ↦ ?_)
  simp [one]

theorem one_mem_closure_C : one ∈ closure C := by
  classical
  rw [mem_closure_iff]
  intro o ho hone
  obtain ⟨t, ht, rfl⟩ := isOpen_induced_iff.1 ho
  obtain ⟨I, w, hw, hIt⟩ := isOpen_pi_iff.1 ht _ hone
  let f : ℝ → ZMod 2 := fun x ↦ if x ∈ I then 1 else 0
  have hfin : {x | f x ≠ 0}.Countable := I.countable_toSet.mono fun x hx ↦ by
    by_contra h
    exact hx (by simp [f, show x ∉ I from h])
  refine ⟨⟨f, 0, hfin⟩, hIt fun x hx ↦ ?_, hfin⟩
  have : f x = 1 := by simp [f, Finset.mem_coe.1 hx]
  change f x ∈ w x
  rw [this]
  exact (hw x hx).2

theorem not_sequentialSpace : ¬SequentialSpace H := fun _ ↦
  one_notMem_C (isSeqClosed_C.isClosed.closure_subset one_mem_closure_C)

end TopologyByExample.CountableSupportGroup

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CountableUltrafilterGroup
section _Consolidated_005

/-!
# A countable Boolean group whose topology is given by a free ultrafilter

Let `𝓤` be a free ultrafilter on `ℕ` and let `G` be the Boolean group of finitely supported
functions `ℕ → ZMod 2`. For `A ∈ 𝓤` the elements supported in `A` form a subgroup `H A`, and these
subgroups form a basis of neighbourhoods of the identity for a group topology on `G`.

The group `G` is countable and Hausdorff, it is not discrete, and it has no injective convergent
sequence: if `g n → 1` with `g` injective, the largest element of the support of `g n` pushes the
cofinite filter forward onto `𝓤`, which would make the free ultrafilter `𝓤` countably generated.

The construction is standard; nothing here is claimed as new.

## Main results

* `CountableUltrafilterGroup`: the group, with its topology.
* `CountableUltrafilterGroup.admitsTopologicalGroupStructure`, `countable`, `t2Space`,
  `not_discreteTopology`, `not_hasNontrivialConvergentSequence`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Filter Set Topology

namespace TopologyByExample

/-- A free ultrafilter on `ℕ` is not countably generated. -/
theorem not_isCountablyGenerated_hyperfilter_nat :
    ¬ (hyperfilter ℕ : Filter ℕ).IsCountablyGenerated := by
  intro hcg
  obtain ⟨u, hu⟩ := exists_antitone_basis (hyperfilter ℕ : Filter ℕ)
  have hinf : ∀ k, (u k).Infinite := fun k hfin ↦
    notMem_hyperfilter_of_finite hfin (hu.mem k)
  -- a strictly increasing sequence with `a k ∈ u k`
  let a : ℕ → ℕ := fun k ↦ Nat.rec (hinf 0).nonempty.some
    (fun k ak ↦ ((hinf (k + 1)).exists_gt ak).choose) k
  have ha_mem : ∀ k, a k ∈ u k := by
    intro k
    cases k with
    | zero => exact (hinf 0).nonempty.some_mem
    | succ k => exact ((hinf (k + 1)).exists_gt (a k)).choose_spec.1
  have ha_lt : ∀ k, a k < a (k + 1) := fun k ↦
    ((hinf (k + 1)).exists_gt (a k)).choose_spec.2
  have ha_mono : StrictMono a := strictMono_nat_of_lt_succ ha_lt
  have ha_basis : ∀ k j, k ≤ j → a j ∈ u k := fun k j hkj ↦
    (hu.antitone hkj) (ha_mem j)
  let B : Set ℕ := a '' {j | Even j}
  have hB : ∀ s ∈ (hyperfilter ℕ : Filter ℕ),
      (∃ j, Even j ∧ a j ∈ s) ∧ ∃ j, ¬Even j ∧ a j ∈ s := by
    intro s hs
    obtain ⟨k, -, hk⟩ := hu.toHasBasis.mem_iff.1 hs
    refine ⟨⟨2 * k, even_two_mul k, hk (ha_basis k (2 * k) (by omega))⟩,
      ⟨2 * k + 1, fun ⟨r, hr⟩ ↦ by omega, hk (ha_basis k (2 * k + 1) (by omega))⟩⟩
  rcases (hyperfilter ℕ).mem_or_compl_mem B with h | h
  · obtain ⟨j, hj, hjB⟩ := (hB B h).2
    obtain ⟨i, hi, hij⟩ := hjB
    exact hj (ha_mono.injective hij ▸ hi)
  · obtain ⟨j, hj, hjB⟩ := (hB _ h).1
    exact hjB ⟨j, hj, rfl⟩

/-- The Boolean group of finitely supported functions `ℕ → ZMod 2`, written multiplicatively. -/
def CountableUltrafilterGroup : Type := Multiplicative (ℕ →₀ ZMod 2)

namespace CountableUltrafilterGroup

instance : CommGroup CountableUltrafilterGroup :=
  inferInstanceAs (CommGroup (Multiplicative (ℕ →₀ ZMod 2)))

instance countable : Countable CountableUltrafilterGroup :=
  inferInstanceAs (Countable (ℕ →₀ ZMod 2))

/-- The support of an element, as a set of natural numbers. -/
def supp (x : CountableUltrafilterGroup) : Finset ℕ := (Multiplicative.toAdd x).support

theorem supp_mul_subset (x y : CountableUltrafilterGroup) : supp (x * y) ⊆ supp x ∪ supp y := by
  change (Multiplicative.toAdd x + Multiplicative.toAdd y).support ⊆ _
  exact Finsupp.support_add

theorem supp_inv (x : CountableUltrafilterGroup) : supp x⁻¹ = supp x := by
  change (-Multiplicative.toAdd x).support = _
  exact Finsupp.support_neg _

theorem supp_eq_empty {x : CountableUltrafilterGroup} : supp x = ∅ ↔ x = 1 := by
  change (Multiplicative.toAdd x).support = ∅ ↔ _
  rw [Finsupp.support_eq_empty]
  exact toAdd_eq_zero

/-- The subgroup of elements supported in `A`. -/
def H (A : Set ℕ) : Set CountableUltrafilterGroup := {x | (supp x : Set ℕ) ⊆ A}

/-- The neighbourhood basis of the identity: the subgroups `H A` for `A` in a free ultrafilter. -/
@[instance_reducible]
def basis : GroupFilterBasis CountableUltrafilterGroup :=
  groupFilterBasisOfComm (H '' (hyperfilter ℕ : Filter ℕ).sets)
    ⟨H univ, univ, univ_mem, rfl⟩
    (by
      rintro _ _ ⟨A, hA, rfl⟩ ⟨B, hB, rfl⟩
      exact ⟨H (A ∩ B), ⟨A ∩ B, inter_mem hA hB, rfl⟩,
        fun x hx ↦ ⟨fun i hi ↦ (hx hi).1, fun i hi ↦ (hx hi).2⟩⟩)
    (by
      rintro _ ⟨A, -, rfl⟩
      simp [H, supp_eq_empty.2 rfl])
    (by
      rintro _ ⟨A, hA, rfl⟩
      refine ⟨H A, ⟨A, hA, rfl⟩, ?_⟩
      rintro _ ⟨x, hx, y, hy, rfl⟩ i hi
      rcases Finset.mem_union.1 (supp_mul_subset x y hi) with h | h
      exacts [hx h, hy h])
    (by
      rintro _ ⟨A, hA, rfl⟩
      refine ⟨H A, ⟨A, hA, rfl⟩, fun x hx ↦ ?_⟩
      change (supp x⁻¹ : Set ℕ) ⊆ A
      rw [supp_inv]
      exact hx)

instance : TopologicalSpace CountableUltrafilterGroup := basis.topology

instance : IsTopologicalGroup CountableUltrafilterGroup := basis.isTopologicalGroup

theorem admitsTopologicalGroupStructure :
    AdmitsTopologicalGroupStructure CountableUltrafilterGroup :=
  ⟨⟨inferInstance, inferInstance⟩⟩

theorem hasBasis_nhds_one :
    (𝓝 (1 : CountableUltrafilterGroup)).HasBasis (fun A ↦ A ∈ hyperfilter ℕ) H := by
  have := basis.nhds_one_hasBasis
  refine ⟨fun s ↦ ?_⟩
  rw [this.mem_iff]
  constructor
  · rintro ⟨_, ⟨A, hA, rfl⟩, hs⟩
    exact ⟨A, hA, hs⟩
  · rintro ⟨A, hA, hs⟩
    exact ⟨H A, ⟨A, hA, rfl⟩, hs⟩

theorem t2Space : T2Space CountableUltrafilterGroup := by
  rw [basis.t2Space_iff_sInter_subset rfl]
  intro x hx
  by_contra hne
  have hA : ((supp x : Set ℕ))ᶜ ∈ hyperfilter ℕ :=
    compl_mem_hyperfilter_of_finite (supp x).finite_toSet
  obtain ⟨i, hi⟩ : (supp x).Nonempty :=
    Finset.nonempty_of_ne_empty (fun h ↦ hne (supp_eq_empty.1 h))
  exact (hx _ ⟨_, hA, rfl⟩ hi) hi

theorem not_discreteTopology : ¬ DiscreteTopology CountableUltrafilterGroup := by
  intro hd
  obtain ⟨A, hA, hsub⟩ := hasBasis_nhds_one.mem_iff.1
    (isOpen_discrete ({1} : Set CountableUltrafilterGroup) |>.mem_nhds rfl)
  obtain ⟨a, ha⟩ := (hyperfilter ℕ).nonempty_of_mem hA
  let x : CountableUltrafilterGroup := Multiplicative.ofAdd (Finsupp.single a 1)
  have hx : x ∈ H A := by
    intro i hi
    have : i ∈ (Finsupp.single a (1 : ZMod 2)).support := hi
    rw [Finsupp.mem_support_single] at this
    exact this.1 ▸ ha
  have h1 := hsub hx
  have : (Finsupp.single a (1 : ZMod 2)) = 0 := congrArg Multiplicative.toAdd h1
  exact one_ne_zero (Finsupp.single_eq_zero.1 this)

theorem not_hasNontrivialConvergentSequence :
    ¬ HasNontrivialConvergentSequence CountableUltrafilterGroup := by
  rintro ⟨g, x, hg, hgx⟩
  -- translate the sequence to the identity
  let f : ℕ → CountableUltrafilterGroup := fun n ↦ x⁻¹ * g n
  have hf : Tendsto f atTop (𝓝 1) := by
    have := (tendsto_const_nhds (x := x⁻¹)).mul hgx
    simpa [f] using this
  have hfi : Function.Injective f := fun m n h ↦ hg (mul_left_cancel h)
  have hne : ∀ᶠ n in atTop, f n ≠ 1 := by
    have hfin : {n | f n = 1}.Finite :=
      Set.Subsingleton.finite fun m hm n hn ↦ hfi (hm.trans hn.symm)
    rw [← Nat.cofinite_eq_atTop]
    exact hfin.eventually_cofinite_notMem
  let m : ℕ → ℕ := fun n ↦ (supp (f n)).sup id
  have hle : map m atTop ≤ (hyperfilter ℕ : Filter ℕ) := by
    intro A hA
    rw [mem_map]
    filter_upwards [hf (hasBasis_nhds_one.mem_of_mem hA), hne] with n hn hn1
    obtain ⟨i, hi, hsup⟩ := Finset.exists_mem_eq_sup (supp (f n))
      (Finset.nonempty_of_ne_empty fun h ↦ hn1 (supp_eq_empty.1 h)) id
    change m n ∈ A
    simp only [m, hsup, id]
    exact hn hi
  have heq := (hyperfilter ℕ).unique hle
  apply not_isCountablyGenerated_hyperfilter_nat
  rw [← heq]
  infer_instance

end CountableUltrafilterGroup

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.FragaRodriguesWallace
section _Consolidated_006

/-!
# The Fraga–Rodrigues countably compact group and Wallace semigroup

This module exposes two canonical space carriers from the ZFC construction of J. T. Fraga and
V. de O. Rodrigues (arXiv:2608.17317, ported in `TopologyByExample.OpenProblems.Solutions.Wallace`):

1. `FragaRodriguesGroup`: the free Abelian group of rank `𝔠` equipped with the Fraga–Rodrigues
   Hausdorff countably compact group topology without nontrivial convergent sequences (and not
   `ω`-bounded).
2. `FragaRodriguesWallaceSemigroup`: its nonnegative cone with the subspace topology, a commutative
   Tychonoff countably compact cancellative topological semigroup that is not a group (a ZFC
   Wallace semigroup) with no nontrivial convergent sequences.

## References

* J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and countably compact torsion-free
  Abelian groups in ZFC*, arXiv:2608.17317 (2026), preprint.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Cardinal Filter Topology TopologicalSpace
open TopologyByExample.Wallace TopologyByExample.Wallace.TriangularPreprocess

namespace TopologyByExample.Spaces.FragaRodriguesWallace

/-! ### 1. The Fraga–Rodrigues countably compact free Abelian group -/

/-- The Fraga–Rodrigues countably compact free Abelian group of rank `𝔠` in ZFC. -/
def FragaRodriguesGroup : Type := ContinuumFreeGroup

instance : TopologicalSpace FragaRodriguesGroup :=
  continuumFullSeparationPackage.initialTopology

instance : Nonempty FragaRodriguesGroup := ⟨(0 : ContinuumFreeGroup)⟩

instance : Nontrivial FragaRodriguesGroup := by
  have : Infinite ContinuumIndex := continuumIndex_infinite
  let i : ContinuumIndex := Classical.choice inferInstance
  refine ⟨(0 : ContinuumFreeGroup), Finsupp.single i (1 : ℤ), ?_⟩
  intro h
  have h1 := congrArg (fun f : ContinuumFreeGroup ↦ f i) h
  simp at h1

/-- `FragaRodriguesGroup` is Hausdorff. -/
theorem group_t2Space : T2Space FragaRodriguesGroup :=
  continuumFullSeparationPackage.initial_t2Space

/-- `FragaRodriguesGroup` admits a compatible topological group structure. -/
theorem group_admitsTopologicalGroupStructure :
    AdmitsTopologicalGroupStructure FragaRodriguesGroup := by
  have hadd : @IsTopologicalAddGroup ContinuumFreeGroup
      continuumFullSeparationPackage.initialTopology _ :=
    continuumFullSeparationPackage.initial_isTopologicalAddGroup
  let grp : Group FragaRodriguesGroup :=
    (inferInstance : Group (Multiplicative ContinuumFreeGroup))
  refine ⟨⟨grp, ?_⟩⟩
  exact @IsTopologicalGroup.mk FragaRodriguesGroup _ grp
    ⟨hadd.continuous_add⟩ ⟨hadd.continuous_neg⟩

/-- `FragaRodriguesGroup` is countably compact. -/
theorem group_countablyCompactSpace : CountablyCompactSpace FragaRodriguesGroup :=
  continuumFullSeparationPackage.initial_countablyCompactSpace

/-- `FragaRodriguesGroup` has no nontrivial convergent sequence. -/
theorem group_not_hasNontrivialConvergentSequence :
    ¬ HasNontrivialConvergentSequence FragaRodriguesGroup := by
  rintro ⟨⟨f, x, hinj, htend⟩⟩
  have hev : ∀ᶠ n in atTop, f n = x :=
    continuumFullSeparationPackage.initial_onlyEventuallyConstantConvergentSequences f x htend
  rw [Filter.eventually_atTop] at hev
  obtain ⟨N, hN⟩ := hev
  have heq : f N = f (N + 1) := (hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm
  exact Nat.ne_of_lt (Nat.lt_succ_self N) (hinj heq)

/-- `FragaRodriguesGroup` is not `ω`-bounded. -/
theorem group_not_omegaBounded :
    ¬ ∀ s : Set FragaRodriguesGroup, s.Countable → IsCompact (closure s) := by
  intro hω
  have : Infinite ContinuumIndex := continuumIndex_infinite
  exact @TopologyByExample.OpenProblems.Solutions.TbeOp0667.finsupp_int_not_isOmegaBounded
    ContinuumIndex (Classical.choice inferInstance)
    continuumFullSeparationPackage.initialTopology
    continuumFullSeparationPackage.initial_isTopologicalAddGroup
    continuumFullSeparationPackage.initial_t2Space
    hω

/-- `FragaRodriguesGroup` has cardinality `𝔠`. -/
theorem group_card_eq_continuum : #FragaRodriguesGroup = Cardinal.continuum :=
  mk_continuumFreeGroup

/-! ### 2. The Fraga–Rodrigues Wallace semigroup -/

/-- The Fraga–Rodrigues commutative Tychonoff Wallace semigroup (the nonnegative cone of
`FragaRodriguesGroup` with the subspace topology). -/
def FragaRodriguesWallaceSemigroup : Type := positiveCone ContinuumIndex

instance : TopologicalSpace FragaRodriguesWallaceSemigroup :=
  TopologicalSpace.induced
    (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup))
    continuumFullSeparationPackage.initialTopology

/-- Inclusion of `FragaRodriguesWallaceSemigroup` into `FragaRodriguesGroup`. -/
def wallaceToGroup (z : FragaRodriguesWallaceSemigroup) : FragaRodriguesGroup :=
  Subtype.val z

instance : Nonempty FragaRodriguesWallaceSemigroup := ⟨(0 : positiveCone ContinuumIndex)⟩

instance : Nontrivial FragaRodriguesWallaceSemigroup := by
  have : Infinite ContinuumIndex := continuumIndex_infinite
  let i : ContinuumIndex := Classical.choice inferInstance
  let e : positiveCone ContinuumIndex := ⟨Finsupp.single i (1 : ℤ), by
    intro j
    by_cases h : j = i
    · subst h; simp
    · simp [Ne.symm h]⟩
  refine ⟨(0 : positiveCone ContinuumIndex), e, ?_⟩
  intro h
  have h1 : ((0 : positiveCone ContinuumIndex) : ContinuumFreeGroup) i =
      (e : ContinuumFreeGroup) i :=
    congrArg (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup) i) h
  change (0 : ℤ) = (Finsupp.single i (1 : ℤ)) i at h1
  simp at h1

/-- `FragaRodriguesWallaceSemigroup` is Tychonoff (`T₃.₅`). -/
theorem wallace_t35Space : T35Space FragaRodriguesWallaceSemigroup := by
  have : T35Space FragaRodriguesGroup := continuumFullSeparationPackage.initial_t35Space
  exact (Subtype.val_injective (p := fun x : ContinuumFreeGroup ↦ x ∈ positiveCone ContinuumIndex)
    |>.isEmbedding_induced (f := wallaceToGroup)).t35Space

/-- `FragaRodriguesWallaceSemigroup` is completely regular. -/
theorem wallace_completelyRegularSpace : CompletelyRegularSpace FragaRodriguesWallaceSemigroup :=
  letI := wallace_t35Space; inferInstance

/-- `FragaRodriguesWallaceSemigroup` is Hausdorff. -/
theorem wallace_t2Space : T2Space FragaRodriguesWallaceSemigroup :=
  letI := wallace_t35Space; inferInstance

/-- `FragaRodriguesWallaceSemigroup` is a commutative Wallace semigroup (countably compact,
Hausdorff, cancellative, non-group topological monoid). -/
theorem wallace_isWallaceSemigroup :
    @IsWallaceSemigroup (positiveCone ContinuumIndex)
      (inferInstance : TopologicalSpace FragaRodriguesWallaceSemigroup) _ := by
  let C : SeparationPackage ContinuumIndex := continuumFullSeparationPackage
  let : TopologicalSpace ContinuumFreeGroup := C.initialTopology
  have : IsTopologicalAddGroup ContinuumFreeGroup := C.initial_isTopologicalAddGroup
  have : T2Space ContinuumFreeGroup := C.initial_t2Space
  have : Infinite ContinuumIndex := continuumIndex_infinite
  exact positiveCone_isWallace_of_limitProperty ContinuumIndex (Classical.choice inferInstance)
    C.positiveCone_hasWallaceLimitProperty

/-- `FragaRodriguesWallaceSemigroup` is countably compact. -/
theorem wallace_countablyCompactSpace : CountablyCompactSpace FragaRodriguesWallaceSemigroup :=
  wallace_isWallaceSemigroup.2.2.2.1

/-- `FragaRodriguesWallaceSemigroup` has no nontrivial convergent sequence. -/
theorem wallace_not_hasNontrivialConvergentSequence :
    ¬ HasNontrivialConvergentSequence FragaRodriguesWallaceSemigroup := by
  rintro ⟨⟨f, x, hinj, htend⟩⟩
  have hcont : Continuous wallaceToGroup := continuous_induced_dom
  have hinj' : Function.Injective (fun n ↦ wallaceToGroup (f n)) :=
    Subtype.val_injective.comp hinj
  exact group_not_hasNontrivialConvergentSequence
    ⟨⟨_, _, hinj', (hcont.tendsto x).comp htend⟩⟩

/-- `FragaRodriguesWallaceSemigroup` has cardinality `𝔠`. -/
theorem wallace_card_eq_continuum : #FragaRodriguesWallaceSemigroup = Cardinal.continuum := by
  apply le_antisymm
  · rw [← group_card_eq_continuum]
    exact Cardinal.mk_le_of_injective Subtype.val_injective
  · have hI : #ContinuumIndex = Cardinal.continuum := by simp [ContinuumIndex]
    rw [← hI]
    refine Cardinal.mk_le_of_injective
      (f := fun i : ContinuumIndex ↦ (⟨Finsupp.single i (1 : ℤ), fun j ↦ by
        by_cases h : j = i
        · subst h; simp
        · simp [Ne.symm h]⟩ : positiveCone ContinuumIndex)) ?_
    intro i j hij
    by_contra hne
    have h : (Finsupp.single i (1 : ℤ)) i = (Finsupp.single j (1 : ℤ)) i :=
      congrArg (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup) i) hij
    rw [Finsupp.single_eq_same, Finsupp.single_eq_of_ne hne] at h
    exact one_ne_zero h

end TopologyByExample.Spaces.FragaRodriguesWallace

end
end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.IncidenceActions
section _Consolidated_007

/-!
# Recognizing translations by incidence

If a homeomorphism fixes the identity, it can only invert individual elements.
In an abelian group it either inverts every element or fixes every element. A
suitable initial set of labels rules out inversion. Two noncommuting involutions
give another way to force rigidity of the point stabilizer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence

variable {G : Type*} [Group G] {S : Set G}

/-- Every homeomorphism fixing the identity fixes all points. -/
def Sharp (S : Set G) : Prop :=
  ∀ f : Point S ≃ₜ Point S, f ⟨1⟩ = ⟨1⟩ → ∀ x, f x = x

private theorem shift_form (h : Sharp S) (f : Point S ≃ₜ Point S) :
    ∃ g : G, ∀ x, (f x).val = g * x.val := by
  let g := (f ⟨1⟩).val
  let e := f.trans (left S g⁻¹)
  have he : e ⟨1⟩ = ⟨1⟩ := Point.ext (show g⁻¹ * g = 1 from inv_mul_cancel _)
  refine ⟨g, fun x ↦ ?_⟩
  have hx : g⁻¹ * (f x).val = x.val := congrArg Point.val (h e he x)
  rw [← hx, mul_inv_cancel_left]

/-- The action is sharply transitive. -/
theorem unique (h : Sharp S) : UniquelyHomogeneousSpace (Point S) where
  out x y := by
    obtain ⟨f, hf⟩ := (homogeneous (S := S)).out x y
    refine ⟨f, hf, fun g hg ↦ ?_⟩
    obtain ⟨a, ha⟩ := shift_form h f
    obtain ⟨b, hb⟩ := shift_form h g
    have he : a = b := mul_right_cancel ((ha x).symm.trans (by rw [hf, ← hg, hb]))
    apply Homeomorph.ext
    intro z
    exact Point.ext ((hb z).trans (by rw [ha, he]))

/-- Complements of points are compact and open, so the homeomorphism group
with the compact-open topology is discrete. -/
theorem compactOpen (h : Sharp S) : CompactOpenHomeoGroup (Point S) := by
  let X := Point S
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let o : X := ⟨1⟩
  have hd : DiscreteTopology (X ≃ₜ X) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro f
    have hs : {f} = {g : X ≃ₜ X | MapsTo g {o}ᶜ {f o}ᶜ} := by
      ext g
      constructor
      · rintro rfl x hx he
        exact hx (g.injective he)
      · intro hg
        have he : g.symm (f o) = o := by
          by_contra hn
          exact hg (show g.symm (f o) ∈ ({o}ᶜ : Set X) from hn) (g.apply_symm_apply _)
        exact ((unique h).out o (f o)).unique (g.symm_apply_eq.mp he).symm rfl
    rw [hs]
    have hk : IsCompact ({o}ᶜ : Set X) := noetherianSpace_iff_isCompact.mp noetherian _
    exact (ContinuousMap.isOpen_setOfPred_mapsTo hk
      (isClosed_singleton (x := f o)).isOpen_compl).preimage continuous_induced_dom
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

/-- Left translations commute if the underlying group is commutative. -/
theorem abelian {A : Type*} [CommGroup A] {T : Set A} (h : Sharp T) :
    AbelianHomeomorphismGroup (Point T) where
  out f g := by
    obtain ⟨a, ha⟩ := shift_form h f
    obtain ⟨b, hb⟩ := shift_form h g
    apply Homeomorph.ext
    intro x
    apply Point.ext
    change (g (f x)).val = (f (g x)).val
    rw [ha, hb, ha, hb, mul_left_comm]

/-- Noncommuting elements give noncommuting translations. -/
theorem not_abelian {a b : G} (hne : a * b ≠ b * a) : ¬ AbelianHomeomorphismGroup (Point S) := by
  intro h
  have he := DFunLike.congr_fun (h.out (left S b) (left S a)) ⟨1⟩
  exact hne (by simpa [left] using congrArg Point.val he)

/-- Translations of a Boolean group can interchange any pair of points. -/
theorem bihomogeneous (hi : ∀ a : G, a⁻¹ = a) : BihomogeneousSpace (Point S) where
  out x y := by
    let a := y.val * x.val⁻¹
    refine ⟨left S a, Point.ext (show a * x.val = y.val by simp [a]), Point.ext ?_⟩
    change a * y.val = x.val
    rw [← hi a]
    simp [a, mul_assoc]

/-- A noninvolutory element cannot be interchanged with the identity. -/
theorem not_bihomogeneous (h : Sharp S) {a : G} (hne : a⁻¹ ≠ a) :
    ¬ BihomogeneousSpace (Point S) := by
  intro hb
  obtain ⟨f, hf, hg⟩ := hb.out ⟨1⟩ ⟨a⟩
  obtain ⟨b, he⟩ := shift_form h f
  have he' : b = a := by simpa [hf] using (he ⟨1⟩).symm
  subst b
  have haa : a * a = 1 := by simpa [hg] using (he ⟨a⟩).symm
  exact hne (mul_right_cancel ((inv_mul_cancel a).trans haa.symm))

private theorem iterate_val (f : Point S ≃ₜ Point S) {g : G} (hg : ∀ x, (f x).val = g * x.val)
    (n : ℕ) (x : Point S) : (f^[n] x).val = g ^ n * x.val := by
  induction n with
  | zero => simp
  | succ n ih => rw [Function.iterate_succ_apply', hg, ih, pow_succ', mul_assoc]

/-- Finite orders in the group give finite orders of all homeomorphisms. -/
theorem torsion (h : Sharp S) (ht : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TorsionHomeomorphismGroup (Point S) where
  out f := by
    obtain ⟨g, hg⟩ := shift_form h f
    obtain ⟨n, hn, he⟩ := ht g
    refine ⟨n, hn, funext fun x ↦ Point.ext ?_⟩
    rw [iterate_val f hg, he, one_mul]; rfl

/-- An element of infinite order gives a homeomorphism of infinite order. -/
theorem not_torsion {g : G} (ht : ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬ TorsionHomeomorphismGroup (Point S) := by
  intro h
  obtain ⟨n, hn, he⟩ := h.out (left S g)
  have hi := iterate_val (left S g) (g := g) (fun _ ↦ rfl) n ⟨1⟩
  rw [he] at hi
  exact ht n hn (by simpa using hi.symm)

variable [Infinite G]

private theorem sign (h : Labels S) (hc : FC G) (f : Point S ≃ₜ Point S)
    (hf : f ⟨1⟩ = ⟨1⟩) (x : Point S) : f x = x ∨ (f x).val = x.val⁻¹ := by
  simpa [hf, Point.ext_iff] using preserves h hc f ⟨1⟩ x

/-- Boolean labels force each normalized homeomorphism to be the identity. -/
theorem sharp_boolean (h : Labels S) (hc : FC G) (hi : ∀ x : G, x⁻¹ = x) : Sharp S := by
  intro f hf x
  exact (sign h hc f hf x).elim id fun e ↦ Point.ext (e.trans (hi _))

private theorem mixed (h : Labels S) (hc : FC G) (f : Point S ≃ₜ Point S)
    (hf : f ⟨1⟩ = ⟨1⟩) (x y : Point S) (hx : f x ≠ x) (hy : f y = y) :
    x.val * y.val = y.val⁻¹ * x.val := by
  have he := (sign h hc f hf x).resolve_left hx
  have hp := preserves h hc f x y
  rw [he, hy, inv_inv, mul_inv_rev, inv_inv] at hp
  exact hp.resolve_left fun e ↦ hx (Point.ext (he.trans (mul_right_cancel e).symm))

/-- In the abelian case a point moved by a normalized homeomorphism forces
global inversion, which is ruled out by the initial choice of labels. -/
theorem sharp_asymmetric {A : Type*} [CommGroup A] [Infinite A] {T : Set A} (h : Labels T)
    (ha : ∀ a : A, ∃ x ∈ T, a * x⁻¹ ∉ T) : Sharp T := by
  intro f hf x
  by_contra hx
  have hinv (y : Point T) : (f y).val = y.val⁻¹ := by
    rcases sign h (fc_comm A) f hf y with hy | hy
    · have he := mixed h (fc_comm A) f hf x y hx hy
      rw [mul_comm] at he
      rw [hy]
      exact mul_right_cancel he
    · exact hy
  obtain ⟨g, hg⟩ := map_block h (fc_comm A) f 1
  obtain ⟨a, ha', hn⟩ := ha g⁻¹
  have hm : f ⟨a⟩ ∈ block T g := hg ▸ mem_image_of_mem f (show (⟨a⟩ : Point T) ∈ block T 1 by
    simpa [block] using ha')
  exact hn (by simpa [block, hinv] using hm)

private theorem commutes (h : Labels S) (hc : FC G) (f : Point S ≃ₜ Point S)
    (hf : f ⟨1⟩ = ⟨1⟩) (x : Point S) (hx : f x ≠ x) {a : G} (ha : a⁻¹ = a) :
    x.val * a = a * x.val := by
  have hy : f ⟨a⟩ = ⟨a⟩ := (sign h hc f hf ⟨a⟩).elim id (fun e ↦ Point.ext (e.trans ha))
  simpa only [ha] using mixed h hc f hf x ⟨a⟩ hx hy

/-- Two noncommuting involutions force a trivial stabilizer. -/
theorem sharp_involutions (h : Labels S) (hc : FC G) {a b : G} (ha : a⁻¹ = a) (hb : b⁻¹ = b)
    (hne : a * b ≠ b * a) : Sharp S := by
  intro f hf x
  by_contra hx
  have hy : f ⟨a * b⟩ = ⟨a * b⟩ := by
    by_contra hy
    have he : a * b * a = a * (a * b) := commutes h hc f hf _ hy ha
    rw [mul_assoc] at he
    exact hne (mul_left_cancel he.symm)
  have he : x.val * (a * b) = (a * b)⁻¹ * x.val := mixed h hc f hf x _ hx hy
  rw [← mul_assoc, commutes h hc f hf x hx ha, mul_assoc, commutes h hc f hf x hx hb,
    ← mul_assoc, mul_inv_rev, ha, hb] at he
  exact hne (mul_right_cancel he)

end TopologyByExample.Spaces.Incidence

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.LexicographicPlaneGroup
section _Consolidated_008

/-!
# The lexicographic plane

The lexicographic plane `ℝ ×ₗ ℝ` (`RDisc ×ₗ ℝ`, with the first coordinate discrete), equipped with
the order topology of the lexicographic linear order, is:
* **Linearly orderable** by construction.
* **A topological group** under coordinatewise addition `(x₁, y₁) + (x₂, y₂) = (x₁ + x₂, y₁ + y₂)`:
  the lexicographic order topology coincides with `Discrete ℝ × Euclidean ℝ`, since every open
  interval `((x, a), (x, b))` is `{x} × (a, b)`.
* **Without a countable dispersion set:** for any countable `D ⊆ ℝ × ℝ`, there exists `x ∈ ℝ`
  with `{x} × ℝ ⊆ Dᶜ`, and `{x} × ℝ` is a nontrivial connected subset of `Dᶜ`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LexicographicPlane

/-- A copy of `ℝ` with the discrete topology and the usual linear order. -/
public structure RDisc where
  /-- The underlying real number. -/
  val : ℝ

public noncomputable instance : LinearOrder RDisc := LinearOrder.lift' RDisc.val fun _ _ h ↦ by
  cases ‹RDisc›; cases ‹RDisc›; congr

public instance : TopologicalSpace RDisc := ⊥

public instance : DiscreteTopology RDisc := ⟨rfl⟩

/-- The lexicographic plane `ℝ_discrete ×ₗ ℝ` as a type with the lexicographic order. -/
public abbrev X : Type := RDisc ×ₗ ℝ

/-- The product topology `Discrete ℝ × Euclidean ℝ` on `RDisc ×ₗ ℝ`. -/
public instance productTopology : TopologicalSpace X :=
  inferInstanceAs (TopologicalSpace (RDisc × ℝ))

/-- The product topology `Discrete ℝ × Euclidean ℝ` has the same open sets as the lexicographic
order topology. -/
public theorem isOpen_iff_lexOrder (U : Set X) :
    @IsOpen X productTopology U ↔ @IsOpen X (Preorder.topology X) U := by
  have hOrd : @OrderTopology X (Preorder.topology X) _ :=
    @OrderTopology.mk X (Preorder.topology X) _ rfl
  constructor
  · intro hU
    rw [@isOpen_iff_forall_mem_open X (Preorder.topology X)]
    intro p hpU
    have hcont : Continuous (fun y : ℝ ↦ (toLex ((ofLex p).1, y) : X)) :=
      show Continuous (fun y : ℝ ↦ ((ofLex p).1, y)) from
        continuous_const.prodMk continuous_id
    have hslice_open : IsOpen {y : ℝ | toLex ((ofLex p).1, y) ∈ U} :=
      hU.preimage hcont
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hslice_open (ofLex p).2 (by simpa using hpU)
    have hOC : @OrderClosedTopology X (Preorder.topology X) _ :=
      @OrderTopology.to_orderClosedTopology X (Preorder.topology X) _ hOrd
    refine ⟨Ioo (toLex ((ofLex p).1, (ofLex p).2 - ε)) (toLex ((ofLex p).1, (ofLex p).2 + ε)),
      ?_, @isOpen_Ioo X (Preorder.topology X) _ hOC _ _, ?_⟩
    · intro q hq
      have h1_ge : (ofLex p).1 ≤ (ofLex q).1 := by
        rcases Prod.Lex.lt_iff.1 hq.1 with h | ⟨h, _⟩ <;> exact h.le
      have h1_le : (ofLex q).1 ≤ (ofLex p).1 := by
        rcases Prod.Lex.lt_iff.1 hq.2 with h | ⟨h, _⟩ <;> exact h.le
      have h1_eq : (ofLex q).1 = (ofLex p).1 := le_antisymm h1_le h1_ge
      have h2_gt : (ofLex p).2 - ε < (ofLex q).2 := by
        rcases Prod.Lex.lt_iff.1 hq.1 with h | ⟨_, h⟩
        · exact absurd h1_eq h.ne'
        · exact h
      have h2_lt : (ofLex q).2 < (ofLex p).2 + ε := by
        rcases Prod.Lex.lt_iff.1 hq.2 with h | ⟨_, h⟩
        · exact absurd h1_eq h.ne
        · exact h
      have hq_mem : (ofLex q).2 ∈ Metric.ball (ofLex p).2 ε := by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        exact ⟨by linarith, by linarith⟩
      have hq_eq : q = toLex ((ofLex p).1, (ofLex q).2) := by
        cases q; exact congrArg toLex (Prod.ext h1_eq rfl)
      rw [hq_eq]
      exact hball hq_mem
    · refine ⟨Prod.Lex.lt_iff.2 (Or.inr ⟨rfl, ?_⟩), Prod.Lex.lt_iff.2 (Or.inr ⟨rfl, ?_⟩)⟩
      · change (ofLex p).2 - ε < (ofLex p).2; linarith
      · change (ofLex p).2 < (ofLex p).2 + ε; linarith
  · intro hU
    have hle : productTopology ≤ Preorder.topology X := by
      rw [hOrd.topology_eq_generate_intervals]
      refine le_generateFrom ?_
      rintro S ⟨a, rfl | rfl⟩
      · have hEq : Ioi a =
            ofLex ⁻¹' ((Ioi (ofLex a).1 ×ˢ univ) ∪ ({(ofLex a).1} ×ˢ Ioi (ofLex a).2)) := by
          ext q
          simp only [mem_Ioi, Prod.Lex.lt_iff, mem_preimage, mem_union, mem_prod, mem_univ,
            and_true, mem_singleton_iff]
          constructor
          · rintro (h | ⟨h1, h2⟩)
            · exact Or.inl h
            · exact Or.inr ⟨h1.symm, h2⟩
          · rintro (h | ⟨h1, h2⟩)
            · exact Or.inl h
            · exact Or.inr ⟨h1.symm, h2⟩
        rw [hEq]
        exact ((isOpen_discrete _).prod isOpen_univ).union ((isOpen_discrete _).prod isOpen_Ioi)
      · have hEq : Iio a =
            ofLex ⁻¹' ((Iio (ofLex a).1 ×ˢ univ) ∪ ({(ofLex a).1} ×ˢ Iio (ofLex a).2)) := by
          ext q
          simp only [mem_Iio, Prod.Lex.lt_iff, mem_preimage, mem_union, mem_prod, mem_univ,
            and_true, mem_singleton_iff]
        rw [hEq]
        exact ((isOpen_discrete _).prod isOpen_univ).union ((isOpen_discrete _).prod isOpen_Iio)
    exact hle U hU

/-- The product topology is the order topology of the lexicographic order. -/
public theorem topEq : productTopology = Preorder.topology X :=
  TopologicalSpace.ext_iff.2 isOpen_iff_lexOrder

/-- The lexicographic plane is linearly orderable. -/
public theorem linearlyOrderable_X : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  ⟨inferInstance, ⟨topEq⟩⟩

/-- The lexicographic plane is a topological group under coordinatewise addition. -/
public theorem admitsTopologicalGroupStructure_X : AdmitsTopologicalGroupStructure X := by
  let e : X ≃ Multiplicative (ℝ × ℝ) :=
    { toFun := fun p ↦ Multiplicative.ofAdd ((ofLex p).1.val, (ofLex p).2)
      invFun := fun q ↦ toLex (⟨(Multiplicative.toAdd q).1⟩, (Multiplicative.toAdd q).2)
      left_inv := fun ⟨⟨_⟩, _⟩ ↦ rfl
      right_inv := fun ⟨_, _⟩ ↦ rfl }
  let G : Group X := e.group
  refine ⟨G, ?_⟩
  let _ : Group X := G
  have hfst : Continuous (fun p : X ↦ (ofLex p).1) := continuous_fst
  have hsnd : Continuous (fun p : X ↦ (ofLex p).2) := continuous_snd
  refine { continuous_mul := ?_, continuous_inv := ?_ }
  · have hf1 :
        Continuous (fun pq : X × X ↦ (⟨(ofLex pq.1).1.val + (ofLex pq.2).1.val⟩ : RDisc)) :=
      (continuous_of_discreteTopology
        (f := fun ab : RDisc × RDisc ↦ (⟨ab.1.val + ab.2.val⟩ : RDisc))).comp
        ((hfst.comp continuous_fst).prodMk (hfst.comp continuous_snd))
    have hf2 : Continuous (fun pq : X × X ↦ (ofLex pq.1).2 + (ofLex pq.2).2) :=
      (hsnd.comp continuous_fst).add (hsnd.comp continuous_snd)
    exact hf1.prodMk hf2
  · have hi1 : Continuous (fun p : X ↦ (⟨-(ofLex p).1.val⟩ : RDisc)) :=
      (continuous_of_discreteTopology (f := fun a : RDisc ↦ (⟨-a.val⟩ : RDisc))).comp hfst
    have hi2 : Continuous (fun p : X ↦ -(ofLex p).2) := hsnd.neg
    exact hi1.prodMk hi2

/-- The lexicographic plane has no countable dispersion set. -/
public theorem not_hasCountableDispersionSet_X : ¬ HasCountableDispersionSet X := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hfst_cnt : ((fun p : X ↦ (ofLex p).1.val) '' D).Countable := hDcnt.image _
  have hnot_univ : ((fun p : X ↦ (ofLex p).1.val) '' D) ≠ univ := fun h ↦
    Cardinal.not_countable_real (h ▸ hfst_cnt)
  obtain ⟨x, hx⟩ : ∃ x : ℝ, x ∉ (fun p : X ↦ (ofLex p).1.val) '' D := by
    by_contra h
    push Not at h
    exact hnot_univ (eq_univ_of_forall h)
  let f : ℝ → X := fun y ↦ toLex (⟨x⟩, y)
  have hf_cont : Continuous f :=
    show Continuous (fun y : ℝ ↦ ((⟨x⟩ : RDisc), y)) from continuous_const.prodMk continuous_id
  have hrange_sub : range f ⊆ Dᶜ := by
    rintro _ ⟨y, rfl⟩ hyD
    exact hx ⟨toLex (⟨x⟩, y), hyD, rfl⟩
  have hsub := hDtd (range f) hrange_sub (isPreconnected_range hf_cont)
  have h01 : toLex ((⟨x⟩ : RDisc), (0 : ℝ)) = toLex ((⟨x⟩ : RDisc), (1 : ℝ)) :=
    hsub ⟨0, rfl⟩ ⟨1, rfl⟩
  exact zero_ne_one (congrArg (fun p : X ↦ (ofLex p).2) h01)

/-- The lexicographic plane has more than one point. -/
instance : Nontrivial X := ⟨⟨toLex (⟨0⟩, 0), toLex (⟨0⟩, 1), by simp⟩⟩

end TopologyByExample.LexicographicPlane

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.OpenDenseRigid
section _Consolidated_009

/-!
# Rigidity and arcs in the topology of dense open sets

Let `A` be a metrizable Baire space without isolated points, and give its points the topology of
its dense open sets (`TopologyByExample.Spaces.OpenDense.X A`).

* Countable sets of `A` have dense complement (they are meagre), so a countable closed set of `A`
  is closed for the coarser topology; in particular points are closed, and the coarser topology is
  `T₁`.
* A homeomorphism `h` of the coarser topology is continuous for the topology of `A`: if `xₙ → p`
  but `h xₙ` stays at distance `≥ ε` from `h p` along a subsequence `uₖ`, then `{p} ∪ {uₖ}` is
  countable and closed, so is its image under `h`, and so is the part of that image at distance
  `≥ ε` from `h p`; its preimage under `h` is a closed set containing every `uₖ`, hence also
  their limit `p`, which is absurd. So rigidity passes from `A` to the coarser topology, and so
  does injective path connectedness, since paths stay continuous.
* If `A` is Hausdorff and no injective path of `A` has range with nonempty interior, an injective
  path of `A` is a closed map into the coarser topology (the image of a closed subset of `[0, 1]`
  is compact, hence closed, with empty interior), so it is an arc there, and arc connectedness
  passes to the coarser topology.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster. Arc embedding repair by Claude Opus 5.5 (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.Spaces.OpenDense

variable {A : Type} [TopologicalSpace A]

/-- The identity on the underlying points, from the coarser topology to the original one. -/
def toOrig : X A → A := fun x ↦ x

/-- Arc connectedness passes to the coarser dense-open topology. -/
theorem injectivelyPathConnectedSpace
    [InjectivelyPathConnectedSpace A] : InjectivelyPathConnectedSpace (X A) := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path (toOrig x) (toOrig y) hxy
  exact ⟨p.map continuous_f, fun s t hst => hp hst⟩

/-- In a Hausdorff space `A` whose injective paths all have range with empty interior, an
injective path of `A` is an embedding into the dense-open topology: the image of a closed subset
of `[0, 1]` is compact, hence closed in `A`, and has empty interior, so it stays closed. -/
theorem isEmbedding_of_injective [T2Space A]
    (hA : ∀ γ : unitInterval → A, Continuous γ → Injective γ → interior (range γ) = ∅)
    {γ : unitInterval → A} (hγ : Continuous γ) (hinj : Injective γ) :
    IsEmbedding fun t ↦ f (γ t) := by
  refine (IsClosedEmbedding.of_continuous_injective_isClosedMap (continuous_f.comp hγ)
    (fun _ _ h ↦ hinj h) fun C hC ↦ ?_).isEmbedding
  have hcl := closed_image _ (hC.isCompact.image hγ).isClosed (eq_empty_of_subset_empty
    ((interior_mono (image_subset_range γ C)).trans (hA γ hγ hinj).subset))
  rwa [image_image] at hcl

/-- If a Hausdorff injectively path connected space `A` has no injective path whose range has
nonempty interior, then the dense-open topology is arc connected. -/
theorem arcConnectedSpace [T2Space A] [InjectivelyPathConnectedSpace A]
    (hA : ∀ γ : unitInterval → A, Continuous γ → Injective γ → interior (range γ) = ∅) :
    ArcConnectedSpace (X A) := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path (toOrig x) (toOrig y) hxy
  exact ⟨p.map continuous_f, isEmbedding_of_injective hA p.continuous hp⟩

variable [BaireSpace A] [T1Space A]

/-- In a Baire space without isolated points, countable sets have dense complement. -/
theorem dense_compl_of_countable (hY : ∀ x : A, ¬ IsOpen ({x} : Set A)) {s : Set A}
    (hs : s.Countable) : Dense sᶜ := by
  have hsing : ∀ x : A, IsMeagre ({x} : Set A) := fun x => by
    refine IsNowhereDense.isMeagre (isClosed_singleton.isNowhereDense_iff.2 ?_)
    rcases subset_singleton_iff_eq.1 (interior_subset (s := ({x} : Set A))) with h | h
    · exact h
    · exact absurd (h ▸ isOpen_interior) (hY x)
  have : IsMeagre s := by
    rw [← biUnion_of_singleton s]
    exact isMeagre_biUnion hs fun x _ => hsing x
  exact dense_of_mem_residual this

/-- A countable closed set of `A` is closed in the dense-open topology. -/
theorem isClosed_of_countable (hY : ∀ x : A, ¬ IsOpen ({x} : Set A)) {F : Set (X A)}
    (hF : IsClosed (f ⁻¹' F : Set A)) (hc : (f ⁻¹' F : Set A).Countable) : IsClosed F :=
  ⟨⟨hF.isOpen_compl, fun _ ↦ dense_compl_of_countable hY hc⟩⟩

variable [MetrizableSpace A]

/-- A homeomorphism of the dense-open topology is continuous for the topology of `A`. -/
theorem continuous_of_homeomorph (hY : ∀ x : A, ¬ IsOpen ({x} : Set A))
    (h : X A ≃ₜ X A) : Continuous fun y : A => toOrig (h (f y)) := by
  let _ := metrizableSpaceMetric A
  set g : A → A := fun y => toOrig (h (f y)) with hf
  refine continuous_iff_seqContinuous.2 fun {x p} hx => ?_
  by_contra hnot
  rw [Metric.tendsto_atTop] at hnot
  push Not at hnot
  obtain ⟨ε, hε, hfreq⟩ := hnot
  have hfr : ∃ᶠ n in atTop, ε ≤ dist (g (x n)) (g p) :=
    Filter.frequently_atTop.2 fun N => by
      obtain ⟨n, hn, h⟩ := hfreq N
      exact ⟨n, hn, h⟩
  obtain ⟨φ, hφ, hφε⟩ := extraction_of_frequently_atTop hfr
  have hu : Tendsto (x ∘ φ) atTop (𝓝 p) := hx.comp hφ.tendsto_atTop
  let T : Set (X A) := f '' insert p (range (x ∘ φ))
  have hTc : (f ⁻¹' T : Set A).Countable :=
    ((countable_range _).insert p).mono fun y hy => by
      obtain ⟨z, hz, hzy⟩ := hy
      exact (show z = y from hzy) ▸ hz
  have hT : IsClosed T :=
    isClosed_of_countable hY (by
      have : (f ⁻¹' T : Set A) = insert p (range (x ∘ φ)) := by
        ext y; exact ⟨fun ⟨z, hz, hzy⟩ => (show z = y from hzy) ▸ hz, fun hy => ⟨y, hy, rfl⟩⟩
      rw [this]
      exact hu.isCompact_insert_range.isClosed) hTc
  have hhT : IsClosed (h '' T) := h.isClosedMap _ hT
  have hhTc : (f ⁻¹' (h '' T) : Set A).Countable := (hTc.image h).mono fun y hy => hy
  have hhT' : IsClosed (f ⁻¹' (h '' T) : Set A) := hhT.preimage continuous_f
  let R : Set A := (f ⁻¹' (h '' T)) ∩ {z | ε ≤ dist z (g p)}
  have hR : IsClosed R :=
    hhT'.inter (isClosed_le continuous_const (continuous_id.dist continuous_const))
  have hRc : R.Countable := hhTc.mono inter_subset_left
  have hR' : IsClosed (f '' R : Set (X A)) := by
    refine isClosed_of_countable hY ?_ ?_
    · have : (f ⁻¹' (f '' R) : Set A) = R := preimage_image_eq _ fun _ _ h => h
      rw [this]; exact hR
    · exact (hRc.image f).mono fun y hy => hy
  have hS : IsClosed (h ⁻¹' (f '' R)) := hR'.preimage h.continuous
  have hS' : IsClosed (f ⁻¹' (h ⁻¹' (f '' R)) : Set A) := hS.preimage continuous_f
  have hmem : p ∈ (f ⁻¹' (h ⁻¹' (f '' R)) : Set A) :=
    hS'.mem_of_tendsto hu (Eventually.of_forall fun k =>
      ⟨g (x (φ k)), ⟨⟨f (x (φ k)), ⟨x (φ k), Or.inr ⟨k, rfl⟩, rfl⟩, rfl⟩, hφε k⟩, rfl⟩)
  obtain ⟨z, ⟨-, hz⟩, hzp⟩ := hmem
  have : z = g p := hzp
  rw [this] at hz
  have hz' : ε ≤ dist (g p) (g p) := hz
  rw [dist_self] at hz'
  exact absurd hz' (not_le.2 hε)

/-- Rigidity passes to the dense-open topology. -/
theorem rigidSpace (hY : ∀ x : A, ¬ IsOpen ({x} : Set A)) [RigidSpace A] :
    RigidSpace (X A) := by
  refine ⟨fun h => ?_⟩
  let g : A ≃ₜ A :=
    { toFun := fun y => toOrig (h (f y))
      invFun := fun y => toOrig (h.symm (f y))
      left_inv := fun y => h.symm_apply_apply (f y)
      right_inv := fun y => h.apply_symm_apply (f y)
      continuous_toFun := continuous_of_homeomorph hY h
      continuous_invFun := continuous_of_homeomorph hY h.symm }
  have hg : g = Homeomorph.refl A := RigidSpace.out g
  ext y
  exact congrArg (fun k : A ≃ₜ A => k (toOrig y)) hg

omit [MetrizableSpace A] in
/-- Points are closed in the dense-open topology. -/
theorem t1Space (hY : ∀ x : A, ¬ IsOpen ({x} : Set A)) : T1Space (X A) :=
  ⟨fun x ↦ isClosed_of_countable hY (isClosed_singleton (x := toOrig x))
    (countable_singleton (toOrig x))⟩

end TopologyByExample.Spaces.OpenDense

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.OrderedRigidity
section _Consolidated_010

/-!
# Rigidity of the ordered tree

A set of size below the label at x can enter child branches of only bounded
rank. An interval between higher-ranked children misses the set away from x.
Conversely the left children, one at each rank, accumulate at x.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.Spaces.OrderedTree

open LotCard LotKey

/-- Labels give lower bounds on the sizes of accumulating sets. -/
theorem lower (x : List J) {S : Set X} (hx : pt x ∉ S) (hc : pt x ∈ closure S) :
    label x ≤ #S := by
  by_contra! h
  let T := {a : A x | ∃ (j : J) (v : List J), pt (x ++ j :: v) ∈ S ∧ LotKey.rank A x j = a}
  have ht : #T ≤ #S := by
    choose j v hv he using fun a : T ↦ a.property
    apply mk_le_of_injective (f := fun a ↦ (⟨_, hv a⟩ : S))
    intro a b hab
    have eq : x ++ j a :: v a = x ++ j b :: v b := congrArg word (congrArg Subtype.val hab)
    have hj := (List.cons.inj (List.append_cancel_left eq)).1
    exact Subtype.ext ((he a).symm.trans ((congrArg (LotKey.rank A x) hj).trans (he b)))
  obtain ⟨a, ha⟩ := small_bounded x T (ht.trans_lt h)
  obtain ⟨y, hy, hs⟩ := mem_closure_iff.mp hc _ isOpen_Ioo
    (show pt x ∈ Ioo (lo x a) (hi x a) from ⟨lo_lt x a, lt_hi x a⟩)
  obtain ⟨u, hu⟩ := interval x (word y) a hy
  have ey : y = pt (x ++ u) := congrArg pt hu.symm
  subst y
  cases u with
  | nil => exact hx (by simpa using hs)
  | cons j v =>
    rcases LotKey.exclude A x a j (ha _ ⟨j, v, hs, rfl⟩) with hl | hr
    · exact hy.1.not_ge (LotOrder.less _ (key_injective A) x j _ v [] hl).le
    · exact hy.2.not_ge (LotOrder.less _ (key_injective A) x _ j [] v hr).le

theorem witness (x : List J) : pt x ∈ closure (range (lo x)) := by
  rw [mem_closure_iff]
  intro U ho hx
  obtain ⟨y, z, ⟨hy, hz⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hx)
  obtain ⟨a, ha⟩ := approach x (word y) hy
  exact ⟨_, hs ⟨ha, (lo_lt x a).trans hz⟩, mem_range_self _⟩

private theorem le_image (e : X ≃ₜ X) (x : X) :
    label (word (e x)) ≤ label (word x) := by
  have hn : e x ∉ e '' range (lo (word x)) := by
    rintro ⟨_, ⟨a, rfl⟩, he⟩
    exact (lo_lt (word x) a).ne (e.injective he)
  have hc := image_closure_subset_closure_image e.continuous
    (mem_image_of_mem e (witness (word x)))
  exact (lower _ hn hc).trans (mk_image_le.trans (mk_range_le.trans (sizeA _).le))

instance : RigidSpace X where
  out e := by
    apply Homeomorph.ext
    intro x
    exact congrArg pt (LotCard.inj (le_antisymm (le_image e x)
      (by simpa using le_image e.symm (e x))))

theorem crowded (x : X) : ¬IsOpen ({x} : Set X) := by
  intro h
  obtain ⟨y, hy, a, rfl⟩ := mem_closure_iff.mp (witness (word x)) _ h (mem_singleton x)
  exact (lo_lt (word x) a).ne hy

theorem closed (S : Set X) (hs : S.Countable) : IsClosed S := by
  apply isClosed_of_closure_subset
  intro x hx
  by_contra hn
  exact (large (word x)).not_ge ((lower (word x) hn hx).trans
    (mk_le_aleph0_iff.mpr hs.to_subtype))

instance : DenselyOrdered X where
  dense y x h := by
    obtain ⟨a, ha⟩ := approach (word x) (word y) h
    exact ⟨_, ha, lo_lt (word x) a⟩

theorem huge : 2 ^ 𝔠 < #X := by
  exact BranchCard.huge.trans_le (size.ge.trans (mk_le_of_injective
    (f := fun i ↦ pt [i]) (fun _ _ he ↦ (List.cons.inj he).1)))

instance : Uncountable X :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans ((Cardinal.cantor _).trans huge))

end TopologyByExample.Spaces.OrderedTree

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.RationalAffinePlaneHomeomorphisms
section _Consolidated_011

/-!
# Countably many homeomorphisms of the rational co-line plane

A homeomorphism fixing the vertices of the unit square preserves the three families of
parallel lines given by the two coordinates and their difference. Its coordinate functions
therefore come from a single additive map on the rationals fixing one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5701

open TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace Set

attribute [local instance] planeTopology

private theorem exists_outside (p q : Plane) : ∃ r, r ∉ spanLine p q := by
  by_contra! h
  have h₁ := affineSpan_pair_eq_of_mem_of_mem_of_ne (h (0, 0)) (h (1, 0))
    (show ((0, 0) : Plane) ≠ (1, 0) by simp)
  have h₂ : (0, 1) ∈ spanLine 0 (1, 0) := by
    change ((0, 1) : Plane) ∈ line[ℚ, ((0, 0) : Plane), (1, 0)]
    rw [h₁]
    exact h _
  rw [← horizontal_line] at h₂
  simp [horizontal] at h₂

private theorem map_line (e : Plane ≃ₜ Plane) {p q r : Plane}
    (hne : p ≠ q) (hr : r ∈ spanLine p q) : e r ∈ spanLine (e p) (e q) := by
  obtain ⟨s, hs⟩ := exists_outside p q
  have hi : (spanLine p q).Infinite := by
    apply (Set.infinite_range_of_injective (AffineMap.lineMap_injective ℚ hne)).mono
    rintro _ ⟨t, rfl⟩
    exact AffineMap.lineMap_mem_affineSpan_pair t p q
  obtain ⟨_, ⟨a, b, rfl⟩, he⟩ := image_line_subset e ⟨p, q, rfl⟩ hi hs
  have h₁ := affineSpan_pair_eq_of_mem_of_mem_of_ne
    (he (mem_image_of_mem e (left_mem_affineSpan_pair ℚ p q)))
    (he (mem_image_of_mem e (right_mem_affineSpan_pair ℚ p q))) (e.injective.ne hne)
  change e r ∈ line[ℚ, e p, e q]
  rw [h₁]
  exact he (mem_image_of_mem e hr)

private theorem preserves_level (e : Plane ≃ₜ Plane) (h0 : e 0 = 0)
    (d : Plane →ₗ[ℚ] ℚ) (a : Plane) (ha : a ≠ 0) (hea : e a = a)
    (hker : ∀ x, d x = 0 ↔ x ∈ spanLine 0 a) {p q : Plane}
    (h : d p = d q) : d (e p) = d (e q) := by
  have zero (f : Plane ≃ₜ Plane) (hf : f 0 = 0) (hf' : f a = a) (x : Plane) (hx : d x = 0) :
      d (f x) = 0 := by
    apply (hker _).2
    simpa only [hf, hf'] using map_line f ha.symm ((hker _).1 hx)
  by_contra hn
  have hne : e p ≠ e q := fun he ↦ hn (congrArg d he)
  let t := -d (e p) / (d (e q) - d (e p))
  let r := AffineMap.lineMap (e p) (e q) t
  have hr : d r = 0 := by
    dsimp [r, t]
    rw [AffineMap.lineMap_apply_module', map_add, map_smul, map_sub, smul_eq_mul,
      div_mul_cancel₀ _ (sub_ne_zero.mpr (Ne.symm hn)), neg_add_cancel]
  have h' := zero e.symm (e.symm_apply_eq.mpr h0.symm) (e.symm_apply_eq.mpr hea.symm) r hr
  have hr' : e.symm r ∈ line[ℚ, p, q] := by
    change e.symm r ∈ spanLine p q
    simpa only [e.symm_apply_apply, r] using
      map_line e.symm hne (AffineMap.lineMap_mem_affineSpan_pair t (e p) (e q))
  obtain ⟨u, hu⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.1 hr'
  rw [← hu, AffineMap.lineMap_apply_module', map_add, map_smul, map_sub, ← h,
    sub_self, smul_zero, zero_add] at h'
  exact hn ((zero e h0 hea p h').trans (zero e h0 hea q (h.symm.trans h')).symm)

private theorem fixes (e : Plane ≃ₜ Plane) (h0 : e 0 = 0)
    (h1 : e (1, 0) = (1, 0)) (h2 : e (0, 1) = (0, 1)) (h3 : e (1, 1) = (1, 1))
    (p : Plane) : e p = p := by
  let f (x : ℚ) := (e (x, 0)).1
  let g (y : ℚ) := (e (0, y)).2
  have hx (x y : ℚ) : (e (x, y)).1 = f x := by
    apply preserves_level e h0 (LinearMap.fst ℚ ℚ ℚ) (0, 1) (by simp) h2 _ (p := (x, y))
      (q := (x, 0)) rfl
    rintro ⟨a, b⟩
    rw [← vertical_line]
    simp [vertical, eq_comm]
  have hy (x y : ℚ) : (e (x, y)).2 = g y := by
    apply preserves_level e h0 (LinearMap.snd ℚ ℚ ℚ) (1, 0) (by simp) h1 _ (p := (x, y))
      (q := (0, y)) rfl
    rintro ⟨a, b⟩
    rw [← horizontal_line]
    simp [horizontal, eq_comm]
  have hsub (x y : ℚ) : f x - g y = f (x - y) := by
    have hg : g 0 = 0 := congrArg Prod.snd h0
    have hd (z : Plane) : (LinearMap.fst ℚ ℚ ℚ - LinearMap.snd ℚ ℚ ℚ) z = 0 ↔
        z ∈ spanLine 0 (1, 1) := by
      rcases z with ⟨a, b⟩
      change a - b = 0 ↔ ((a, b) : Plane) ∈ line[ℚ, (0 : Plane), (1, 1)]
      rw [mem_affineSpan_pair_iff_exists_lineMap_eq]
      simp [AffineMap.lineMap_apply_module', Prod.smul_mk, sub_eq_zero]
    have h := preserves_level e h0 _ (1, 1) (by simp) h3 hd
      (p := (x, y)) (q := (x - y, 0)) (sub_zero _).symm
    change (e (x, y)).1 - (e (x, y)).2 = (e (x - y, 0)).1 - (e (x - y, 0)).2 at h
    rwa [hx, hy, hx, hy, hg, sub_zero] at h
  have hf : f 0 = 0 := congrArg Prod.fst h0
  have fg (x : ℚ) : f x = g x := sub_eq_zero.mp (by simpa [hf] using hsub x x)
  let F : ℚ →+ ℚ := {
    toFun := f
    map_zero' := hf
    map_add' := fun x y ↦ by
      have h := hsub (x + y) y
      rwa [add_sub_cancel_right, ← fg, sub_eq_iff_eq_add] at h }
  have hF : F 1 = 1 := congrArg Prod.fst h1
  have hf' (x : ℚ) : f x = x := by
    change F x = x
    simpa [smul_eq_mul, hF] using map_rat_smul F x (1 : ℚ)
  rcases p with ⟨x, y⟩
  exact Prod.ext ((hx x y).trans (hf' x)) ((hy x y).trans ((fg y).symm.trans (hf' y)))

/-- The rational co-line plane has countably many homeomorphisms. -/
theorem countableHomeomorphismGroup :
    CountableHomeomorphismGroup Spaces.RationalAffinePlaneCoLineSpace.Space := by
  apply (Homeomorph.countableHomeomorphismGroup_iff equivPlane).2
  let eval (e : Plane ≃ₜ Plane) := (e 0, e (1, 0), e (0, 1), e (1, 1))
  suffices Function.Injective eval from ⟨this.countable⟩
  intro e f he
  obtain ⟨h0, h1, h2, h3⟩ := by simpa only [eval, Prod.mk.injEq] using he
  apply Homeomorph.ext
  intro p
  exact f.symm_apply_eq.mp (fixes (e.trans f.symm)
    (f.symm_apply_eq.mpr h0) (f.symm_apply_eq.mpr h1) (f.symm_apply_eq.mpr h2)
    (f.symm_apply_eq.mpr h3) p)

end TopologyByExample.OpenProblems.Solutions.TbeOp5701

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.RigidBranch
section _Consolidated_012

/-!
# A rigid zero-dimensional space with all countable sets closed

At a vertex x the least cardinality of a set missing x but accumulating at x
is exactly k(x). Smaller sets meet too few child branches. Conversely, taking
k(x) immediate children gives such a set.

A homeomorphism preserves this minimum. Choosing different bounds at every
vertex therefore makes the space rigid, even though it has no isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Spaces.Branch

variable {I : Type} (k : List I → Cardinal.{0}) [Fact (∀ x, ℵ₀ < k x)]

/-- A set missing x needs at least k(x) points to accumulate there. -/
theorem lower (x : X k) {A : Set (X k)} (hx : x ∉ A) (hc : x ∈ closure A) :
    k (val k x) ≤ #A := by
  let S := {i : I | ∃ y : A, (i :: val k x) <:+ val k y.val}
  have hs : #S ≤ #A := by
    choose f hf using fun i : S ↦ i.property
    apply mk_le_of_injective (f := f)
    intro i j he
    have hi := hf i
    rw [he] at hi
    have h := List.suffix_of_suffix_length_le hi (hf j) (le_refl _)
    exact Subtype.ext (List.cons.inj (h.eq_of_length rfl)).1
  by_contra! h
  have ho := basic_open k x S (hs.trans_lt h)
  obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hc _ ho (mem_basic k x S)
  rcases hy with rfl | ⟨i, hi, hh⟩
  · exact hx ha
  exact hi ⟨⟨y, ha⟩, hh⟩

variable (upper : ∀ x, k x ≤ #I)

include upper in
/-- The lower bound is attained by immediate children. -/
theorem witness (x : X k) : ∃ A : Set (X k), x ∉ A ∧ x ∈ closure A ∧ #A ≤ k (val k x) := by
  obtain ⟨e⟩ := (le_def (k (val k x)).out I).mp ((mk_out _).le.trans (upper (val k x)))
  let f := fun i ↦ pt k (e i :: val k x)
  refine ⟨range f, ?_, ?_, mk_range_le.trans (mk_out _).le⟩
  · rintro ⟨i, he⟩
    have := congrArg (fun z ↦ (val k z).length) he
    exact Nat.succ_ne_self (val k x).length this
  rw [mem_closure_iff]
  intro U ho hx
  obtain ⟨S, hs, hsub⟩ := (nhds k x U).mp (ho.mem_nhds hx)
  have he : #(range e) = k (val k x) := (mk_range_eq e e.injective).trans (mk_out _)
  have hd : ¬ range e ⊆ S := fun h ↦ (he.ge.trans (mk_le_mk_of_subset h)).not_gt hs
  obtain ⟨_, ⟨i, rfl⟩, hn⟩ := not_subset.mp hd
  exact ⟨f i, hsub (Or.inr ⟨e i, hn, List.suffix_refl _⟩), i, rfl⟩

include upper in
private theorem le_image (f : X k ≃ₜ X k) (x : X k) : k (val k (f x)) ≤ k (val k x) := by
  obtain ⟨A, hx, hc, ha⟩ := witness k upper x
  have hn : f x ∉ f '' A := by
    rintro ⟨z, hz, he⟩
    exact hx (f.injective he ▸ hz)
  exact (lower k _ hn (image_closure_subset_closure_image f.continuous
    (mem_image_of_mem f hc))).trans (mk_image_le.trans ha)

include upper in
/-- Every point is determined by its minimum size of an accumulating set. -/
theorem rigid (hinj : Function.Injective k) : RigidSpace (X k) where
  out f := by
    apply Homeomorph.ext
    intro x
    apply hinj
    exact le_antisymm (le_image k upper f x)
      (by simpa using le_image k upper f.symm (f x))

include upper in
theorem crowded (x : X k) : ¬ IsOpen ({x} : Set (X k)) := by
  intro ho
  obtain ⟨A, hx, hc, _⟩ := witness k upper x
  obtain ⟨y, rfl, hy⟩ := mem_closure_iff.mp hc _ ho (mem_singleton x)
  exact hx hy

theorem closed_countable (A : Set (X k)) (ha : A.Countable) : IsClosed A := by
  apply isClosed_of_closure_subset
  intro x hx
  by_contra hn
  exact (bound k x).not_ge ((lower k x hn hx).trans (mk_le_aleph0_iff.mpr ha.to_subtype))

end TopologyByExample.Spaces.Branch

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.RigidCW
section _Consolidated_013

/-!
# A rigid CW-complex

Each point receives a distinct infinite cardinal label. At every point of every open
cell, attach that many cells of the next dimension, collapsing each boundary sphere to
the given point. The topology recovers the label of a point as the largest size of a
disjoint family of nonclosed sets made closed by adjoining the point.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.RigidCW

/-- The level indices and the enumerations of points and attached cells. -/
structure Data where
  /-- A common index set for the cells and points at each level. -/
  A : Type
  /-- The number of cells to attach at each point. -/
  κ : ℕ × A → Cardinal.{0}
  /-- The labels distinguish points. -/
  injective : Injective κ
  /-- Each label dominates the size of a cell. -/
  lower : ∀ p, 𝔠 ≤ κ p
  /-- The interiors of the cells partition a level. -/
  e : ∀ n : ℕ, (A × ↥(ball (0 : Fin n → ℝ) 1)) ≃ A
  /-- The family of next-level cells indexed by their attaching points. -/
  w : ∀ n : ℕ, A ≃ Σ a : A, (κ (n, a)).out
  /-- A distinguished index. -/
  a₀ : A

namespace Data

variable (D : Data)

/-- Points are indexed by their dimension and their position at that level. -/
structure X where
  /-- Dimension of the unique open cell containing the point. -/
  level : ℕ
  /-- Index within the level. -/
  index : D.A

instance : Nontrivial D.X :=
  ⟨⟨0, D.a₀⟩, ⟨1, D.a₀⟩, fun h ↦ Nat.zero_ne_one (congrArg X.level h)⟩

/-- The zeroth level alone has cardinality `#D.A`. -/
theorem mk_le : #D.A ≤ #D.X :=
  mk_le_of_injective (f := fun a ↦ (⟨0, a⟩ : D.X)) (fun _ _ h ↦ congrArg X.index h)

/-- The parameter space of an `n`-cell, with the maximum norm. -/
abbrev E (n : ℕ) := Fin n → ℝ

/-- Coordinates for the open cell. -/
abbrev B (n : ℕ) := ball (0 : E n) 1

private lemma mem_zero_ball (v : E 0) : v ∈ B 0 := by
  rw [Subsingleton.elim v 0]
  exact mem_ball_self zero_lt_one

/-- The attaching point, with a dummy value at dimension zero. -/
def parent : ℕ → D.A → D.X
  | 0, c => ⟨0, c⟩
  | n + 1, c => ⟨n, (D.w n c).1⟩

open Classical in
/-- The characteristic map, constant on the exterior of the ball. -/
def chart (n : ℕ) (c : D.A) (v : E n) : D.X :=
  if h : v ∈ B n then ⟨n, D.e n (c, ⟨v, h⟩)⟩ else D.parent n c

private lemma chart_in (n : ℕ) (c : D.A) {v : E n} (hv : v ∈ B n) :
    D.chart n c v = ⟨n, D.e n (c, ⟨v, hv⟩)⟩ := by
  unfold chart
  exact dite_eq_left hv

private lemma chart_out (n : ℕ) (c : D.A) {v : E n} (hv : v ∉ B n) :
    D.chart n c v = D.parent n c := by
  unfold chart
  exact dite_eq_right hv

private lemma chart_dim (n : ℕ) (c : D.A) (v : E n) :
    (D.chart n c v).level ≤ n := by
  by_cases h : v ∈ B n
  · rw [D.chart_in n c h]
  rw [D.chart_out n c h]
  cases n with
  | zero => exact le_rfl
  | succ n => exact Nat.le_succ n

private lemma chart_decode (n : ℕ) (a : D.A) :
    D.chart n ((D.e n).symm a).1 ((D.e n).symm a).2.val = ⟨n, a⟩ := by
  rw [D.chart_in n _ ((D.e n).symm a).2.property, Prod.mk.eta, Equiv.apply_symm_apply]

/-- The final topology of the characteristic maps. -/
instance topo : TopologicalSpace D.X :=
  ⨆ n, ⨆ c, TopologicalSpace.coinduced (D.chart n c) inferInstance

private lemma open_iff (U : Set D.X) :
    IsOpen U ↔ ∀ n c, IsOpen (D.chart n c ⁻¹' U) := by
  simp only [isOpen_iSup_iff, isOpen_coinduced]

private lemma closed_iff (U : Set D.X) :
    IsClosed U ↔ ∀ n c, IsClosed (D.chart n c ⁻¹' U) := by
  simp only [← isOpen_compl_iff, D.open_iff, preimage_compl]

private lemma continuous_chart (n : ℕ) (c : D.A) : Continuous (D.chart n c) :=
  continuous_def.mpr fun U hU ↦ (D.open_iff U).mp hU n c

/-! ## Descendants of subsets of an open cell -/

/-- Index of the ancestor at level `n`, for points at or above that level. -/
def ancestor (n : ℕ) : ℕ → D.A → D.A
  | 0, a => a
  | m + 1, a =>
    if n < m + 1 then ancestor n m (D.w m ((D.e (m + 1)).symm a).1).1 else a

private lemma ancestor_self (n : ℕ) (a : D.A) : D.ancestor n n a = a := by
  cases n <;> simp [ancestor]

/-- Descendants of the cell points whose coordinates lie in `V`. -/
def sector (n : ℕ) (c : D.A) (V : Set (E n)) : Set D.X :=
  {x | n ≤ x.level ∧ ((D.e n).symm (D.ancestor n x.level x.index)).1 = c ∧
    ((D.e n).symm (D.ancestor n x.level x.index)).2.val ∈ V}

private lemma sector_level (n : ℕ) (c a : D.A) (V : Set (E n)) :
    (⟨n, a⟩ : D.X) ∈ D.sector n c V ↔
      ((D.e n).symm a).1 = c ∧ ((D.e n).symm a).2.val ∈ V := by
  simp [sector, ancestor_self]

private lemma sector_mono (n : ℕ) (c : D.A) {V W : Set (E n)} (h : V ⊆ W) :
    D.sector n c V ⊆ D.sector n c W := fun _ hx ↦ ⟨hx.1, hx.2.1, h hx.2.2⟩

private lemma sector_chart (n : ℕ) (c d : D.A) (V : Set (E n)) (v : E n) :
    D.chart n d v ∈ D.sector n c V ↔ v ∈ B n ∧ d = c ∧ v ∈ V := by
  by_cases h : v ∈ B n
  · rw [D.chart_in n d h, D.sector_level, Equiv.symm_apply_apply]
    simp [h]
  rw [D.chart_out n d h]
  cases n with
  | zero => exact (h (mem_zero_ball v)).elim
  | succ n => simp [h, parent, sector]

private lemma preimage_own (n : ℕ) (c : D.A) (V : Set (E n)) :
    D.chart n c ⁻¹' D.sector n c V = B n ∩ V := by
  ext v
  simp [sector_chart]

private lemma sector_above (n m : ℕ) (c d : D.A) (V : Set (E n)) (h : n ≤ m)
    (v : E (m + 1)) :
    D.chart (m + 1) d v ∈ D.sector n c V ↔ D.parent (m + 1) d ∈ D.sector n c V := by
  by_cases hv : v ∈ B (m + 1)
  · rw [D.chart_in _ _ hv]
    simp [sector, parent, ancestor, h, Nat.le_succ_of_le h]
  rw [D.chart_out _ _ hv]

private lemma preimage_other (n : ℕ) (c : D.A) (V : Set (E n)) (m : ℕ) (d : D.A)
    (h : (m, d) ≠ (n, c)) :
    D.chart m d ⁻¹' D.sector n c V = ∅ ∨ D.chart m d ⁻¹' D.sector n c V = univ := by
  rcases lt_trichotomy m n with hlt | rfl | hgt
  · left
    exact eq_empty_of_forall_notMem fun v hv ↦
      (not_le.mpr hlt) (hv.1.trans (D.chart_dim m d v))
  · left
    exact eq_empty_of_forall_notMem fun v hv ↦
      h (congrArg (Prod.mk m) ((D.sector_chart m c d V v).mp hv).2.1)
  · cases m with
    | zero => omega
    | succ m =>
      have ha := D.sector_above n m c d V (Nat.le_of_lt_succ hgt)
      by_cases hp : D.parent (m + 1) d ∈ D.sector n c V
      · exact Or.inr (eq_univ_of_forall fun v ↦ (ha v).mpr hp)
      exact Or.inl (eq_empty_of_forall_notMem fun v hv ↦ hp ((ha v).mp hv))

private lemma sector_open (n : ℕ) (c : D.A) {V : Set (E n)} (ho : IsOpen V) :
    IsOpen (D.sector n c V) := by
  rw [D.open_iff]
  intro m d
  by_cases h : (m, d) = (n, c)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    rw [D.preimage_own]
    exact isOpen_ball.inter ho
  rcases D.preimage_other n c V m d h with e | e
  · rw [e]; exact isOpen_empty
  · rw [e]; exact isOpen_univ

private lemma sector_closed (n : ℕ) (c : D.A) {V : Set (E n)} (hc : IsClosed V)
    (hb : V ⊆ B n) : IsClosed (D.sector n c V) := by
  rw [D.closed_iff]
  intro m d
  by_cases h : (m, d) = (n, c)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    rw [D.preimage_own, inter_eq_self_of_subset_right hb]
    exact hc
  rcases D.preimage_other n c V m d h with e | e
  · rw [e]; exact isClosed_empty
  · rw [e]; exact isClosed_univ

private lemma separate {m n : ℕ} {a b : D.A} (h : m ≤ n)
    (hne : (⟨n, a⟩ : D.X) ≠ ⟨m, b⟩) :
    Disjoint (𝓝 (⟨n, a⟩ : D.X)) (𝓝 (⟨m, b⟩ : D.X)) := by
  let c := ((D.e n).symm a).1
  let v := ((D.e n).symm a).2.val
  have hv : v ∈ B n := ((D.e n).symm a).2.property
  have hex : ∃ V : Set (E n), IsOpen V ∧ v ∈ V ∧ (⟨m, b⟩ : D.X) ∉ D.sector n c V := by
    by_cases hy : (⟨m, b⟩ : D.X) ∈ D.sector n c univ
    · obtain rfl : m = n := le_antisymm h hy.1
      have hc := ((D.sector_level _ c b univ).mp hy).1
      refine ⟨{((D.e m).symm b).2.val}ᶜ, isClosed_singleton.isOpen_compl, ?_, ?_⟩
      · intro he
        apply hne
        apply congrArg (@X.mk D m)
        exact (D.e m).symm.injective (Prod.ext hc.symm (Subtype.ext he))
      · exact fun hx ↦ ((D.sector_level _ c b _).mp hx).2 rfl
    exact ⟨univ, isOpen_univ, mem_univ _, hy⟩
  obtain ⟨V, ho, hvV, hV⟩ := hex
  obtain ⟨K, hK, hc, hs⟩ :=
    exists_mem_nhds_isClosed_subset ((isOpen_ball.inter ho).mem_nhds ⟨hv, hvV⟩)
  refine Filter.disjoint_iff.mpr ⟨D.sector n c (interior K), ?_, (D.sector n c K)ᶜ,
    ?_, disjoint_compl_right.mono_left (D.sector_mono n c interior_subset)⟩
  · exact (D.sector_open n c isOpen_interior).mem_nhds
      ((D.sector_level n c a _).mpr ⟨rfl, mem_interior_iff_mem_nhds.mpr hK⟩)
  · exact (D.sector_closed n c hc (hs.trans inter_subset_left)).isOpen_compl.mem_nhds
      (fun hy ↦ hV (D.sector_mono n c (hs.trans inter_subset_right) hy))

/-- A small closed neighborhood inside an open cell separates a point from any
other point of the same or a lower level, after passing to descendants. -/
instance : T2Space D.X := by
  rw [t2Space_iff_disjoint_nhds]
  rintro ⟨n, a⟩ ⟨m, b⟩ h
  rcases le_total m n with hmn | hnm
  · exact D.separate hmn h
  exact (D.separate hnm h.symm).symm

/-! ## The CW structure -/

private def coord (n : ℕ) (x : D.X) : E n := ((D.e n).symm x.index).2.val

private lemma coord_chart (n : ℕ) (c : D.A) {v : E n} (hv : v ∈ B n) :
    D.coord n (D.chart n c v) = v := by
  rw [D.chart_in n c hv]
  simp [coord]

private def cellMap (n : ℕ) (c : D.A) : PartialEquiv (E n) D.X where
  toFun := D.chart n c
  invFun := D.coord n
  source := B n
  target := D.chart n c '' B n
  map_source' v hv := mem_image_of_mem _ hv
  map_target' x _ := ((D.e n).symm x.index).2.property
  left_inv' _ hv := D.coord_chart n c hv
  right_inv' := by
    rintro _ ⟨v, hv, rfl⟩
    rw [D.coord_chart n c hv]

private lemma continuousOn_coord (n : ℕ) (c : D.A) :
    ContinuousOn (D.coord n) (D.chart n c '' B n) := by
  rw [_root_.continuousOn_iff']
  intro V hV
  refine ⟨D.sector n c V, D.sector_open n c hV, ?_⟩
  ext x
  by_cases hx : x ∈ D.chart n c '' B n
  · obtain ⟨v, hv, rfl⟩ := hx
    simp only [mem_inter_iff, mem_preimage, D.coord_chart n c hv, D.sector_chart, hv,
      true_and]
  simp [hx]

private lemma chart_disjoint :
    (univ : Set (Σ _ : ℕ, D.A)).PairwiseDisjoint
      (fun i ↦ D.chart i.1 i.2 '' B i.1) := by
  rintro ⟨n, c⟩ _ ⟨m, d⟩ _ hne
  apply Set.disjoint_left.mpr
  rintro _ ⟨v, hv, rfl⟩ ⟨u, hu, he⟩
  change D.chart m d u = D.chart n c v at he
  rw [D.chart_in m d hu, D.chart_in n c hv] at he
  obtain ⟨rfl, he⟩ := X.mk.inj he
  have hdc := congrArg Prod.fst ((D.e m).injective he)
  exact hne (congrArg (Sigma.mk m) hdc.symm)

private lemma mem_own (n : ℕ) (a : D.A) :
    (⟨n, a⟩ : D.X) ∈ D.chart n ((D.e n).symm a).1 '' closedBall 0 1 :=
  ⟨_, ball_subset_closedBall ((D.e n).symm a).2.property, D.chart_decode n a⟩

private lemma chart_mem_closed (n : ℕ) (c : D.A) (v : E n) :
    D.chart n c v ∈ D.chart n c '' closedBall 0 1 := by
  by_cases hv : v ∈ B n
  · exact mem_image_of_mem _ (ball_subset_closedBall hv)
  cases n with
  | zero => exact (hv (mem_zero_ball v)).elim
  | succ n =>
    obtain ⟨u, hu⟩ := (NormedSpace.sphere_nonempty (x := (0 : E (n + 1)))).mpr
      (show (0 : ℝ) ≤ 1 from zero_le_one)
    refine ⟨u, sphere_subset_closedBall hu, ?_⟩
    rw [D.chart_out _ c (Set.disjoint_left.mp sphere_disjoint_ball hu), D.chart_out _ c hv]

private lemma chart_frontier (n : ℕ) (c : D.A) :
    ∃ I : ℕ → Finset D.A, MapsTo (D.chart n c) (sphere 0 1)
      (⋃ m < n, ⋃ j ∈ I m, D.chart m j '' closedBall 0 1) := by
  cases n with
  | zero =>
    exact ⟨fun _ ↦ ∅, fun v hv ↦
      (Set.disjoint_left.mp sphere_disjoint_ball hv (mem_zero_ball v)).elim⟩
  | succ n =>
    let a := (D.w n c).1
    let j := ((D.e n).symm a).1
    refine ⟨fun _ ↦ {j}, fun v hv ↦ ?_⟩
    rw [D.chart_out _ c (Set.disjoint_left.mp sphere_disjoint_ball hv)]
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨Nat.lt_succ_self n, mem_iUnion.mpr
      ⟨j, mem_iUnion.mpr ⟨Finset.mem_singleton_self j, D.mem_own n a⟩⟩⟩⟩

/-- All the attaching maps are constant on the boundary sphere. -/
instance : CWComplexSpace D.X := by
  refine ⟨inferInstance, ⟨Topology.CWComplex.mk (fun _ ↦ D.A) D.cellMap (fun _ _ ↦ rfl)
    (fun n c ↦ (D.continuous_chart n c).continuousOn) D.continuousOn_coord
    D.chart_disjoint D.chart_frontier ?_ ?_⟩⟩
  · intro H _ hh
    rw [D.closed_iff]
    intro n c
    have hc := (hh n c).preimage (D.continuous_chart n c)
    rw [preimage_inter, show D.chart n c ⁻¹' (D.cellMap n c '' closedBall 0 1) = univ from
      eq_univ_of_forall (D.chart_mem_closed n c), inter_univ] at hc
    exact hc
  · apply eq_univ_of_forall
    rintro ⟨n, a⟩
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨_, D.mem_own n a⟩⟩

/-! ## How many disjoint sets can be made closed by adjoining a point? -/

/-- Cardinality of the family of cells attached to a point. -/
abbrev label (p : D.X) := D.κ (p.level, p.index)

private lemma label_injective : Injective D.label := by
  rintro ⟨n, a⟩ ⟨m, b⟩ h
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj (D.injective h)
  rfl

/-- The cell with index `i` among the cells attached to `p`. -/
def child (p : D.X) (i : (D.label p).out) : D.A :=
  (D.w p.level).symm ⟨p.index, i⟩

private lemma child_injective (p : D.X) : Injective (D.child p) := by
  intro i j h
  exact eq_of_heq (Sigma.mk.inj_iff.mp ((D.w p.level).symm.injective h)).2

private lemma parent_child (p : D.X) (i : (D.label p).out) :
    D.parent (p.level + 1) (D.child p i) = p := by
  simp [parent, child]

/-- The open cell attached at `p` with index `i`, together with all its descendants. -/
def branch (p : D.X) (i : (D.label p).out) : Set D.X :=
  D.sector (p.level + 1) (D.child p i) univ

/-- A branch is an open subset of the complex. -/
lemma branch_open (p : D.X) (i : (D.label p).out) : IsOpen (D.branch p i) :=
  D.sector_open _ _ isOpen_univ

/-- Two distinct branches at a point are disjoint. -/
lemma branch_disjoint (p : D.X) :
    Pairwise fun i j ↦ Disjoint (D.branch p i) (D.branch p j) := by
  intro i j h
  exact Set.disjoint_left.mpr fun _ hi hj ↦
    h (D.child_injective p (hi.2.1.symm.trans hj.2.1))

/-- The characteristic map pulls the branch back to a nonclosed ball. -/
lemma branch_not_closed (p : D.X) (i : (D.label p).out) :
    ¬IsClosed (D.branch p i) := by
  intro h
  have hc := (D.closed_iff _).mp h (p.level + 1) (D.child p i)
  rw [branch, D.preimage_own, inter_univ] at hc
  obtain ⟨u, hu⟩ := (NormedSpace.sphere_nonempty (x := (0 : E (p.level + 1)))).mpr
    (show (0 : ℝ) ≤ 1 from zero_le_one)
  apply Set.disjoint_left.mp sphere_disjoint_ball hu
  change u ∈ B (p.level + 1)
  rw [← hc.closure_eq, B, closure_ball _ one_ne_zero]
  exact sphere_subset_closedBall hu

/-- Adjoining the attaching point makes each branch closed. -/
lemma branch_closed_insert (p : D.X) (i : (D.label p).out) :
    IsClosed (insert p (D.branch p i)) := by
  rw [D.closed_iff]
  intro m d
  by_cases h : (m, d) = (p.level + 1, D.child p i)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h.symm
    suffices D.chart (p.level + 1) (D.child p i) ⁻¹' insert p (D.branch p i) = univ by
      rw [this]; exact isClosed_univ
    apply eq_univ_of_forall
    intro v
    by_cases hv : v ∈ B (p.level + 1)
    · exact Or.inr ((D.sector_chart _ _ _ _ _).mpr ⟨hv, rfl, mem_univ _⟩)
    exact Or.inl ((D.chart_out _ _ hv).trans (D.parent_child p i))
  rw [insert_eq, preimage_union]
  refine (isClosed_singleton.preimage (D.continuous_chart m d)).union ?_
  unfold branch
  rcases D.preimage_other _ _ _ _ _ h with e | e
  · rw [e]; exact isClosed_empty
  · rw [e]; exact isClosed_univ

-- The maps incident with p are its own map and those of its immediate children.
private abbrev Domain (p : D.X) := E p.level ⊕ ((D.label p).out × E (p.level + 1))

private def incident (p : D.X) : D.Domain p → D.X :=
  Sum.elim (D.chart p.level ((D.e p.level).symm p.index).1)
    (fun z ↦ D.chart (p.level + 1) (D.child p z.1) z.2)

private lemma incident_hit (p : D.X) (m : ℕ) (d : D.A) (v : E m)
    (h : D.chart m d v = p) (u : E m) :
    ∃ z : D.Domain p, D.incident p z = D.chart m d u := by
  subst p
  by_cases hv : v ∈ B m
  · rw [D.chart_in m d hv]
    refine ⟨Sum.inl u, ?_⟩
    simp [incident]
  rw [D.chart_out m d hv]
  cases m with
  | zero => exact (hv (mem_zero_ball v)).elim
  | succ m =>
    refine ⟨Sum.inr ((D.w m d).2, u), ?_⟩
    exact congrArg (fun c ↦ D.chart (m + 1) c u) ((D.w m).symm_apply_apply d)

private lemma hit_of_insert (p : D.X) {U : Set D.X} (hu : ¬IsClosed U)
    (hc : IsClosed (insert p U)) : ∃ z : D.Domain p, D.incident p z ∈ U := by
  rw [D.closed_iff] at hu hc
  push Not at hu
  obtain ⟨m, d, h⟩ := hu
  have hv : ∃ v, D.chart m d v = p := by
    by_contra! hn
    apply h
    have he : D.chart m d ⁻¹' insert p U = D.chart m d ⁻¹' U := by
      ext v
      simp [hn]
    exact he ▸ hc m d
  obtain ⟨v, hv⟩ := hv
  obtain ⟨u, hu⟩ := Set.ne_empty_iff_nonempty.mp
    (show D.chart m d ⁻¹' U ≠ ∅ from fun he ↦ h (he.symm ▸ isClosed_empty))
  obtain ⟨z, hz⟩ := D.incident_hit p m d v hv u
  exact ⟨z, hz.symm ▸ hu⟩

private lemma dim_size (n : ℕ) : #(E n) ≤ 𝔠 := by
  rw [mk_arrow, Cardinal.lift_id, Cardinal.lift_id, mk_real]
  exact (power_le_power_left continuum_pos.ne' (mk_le_aleph0_iff.mpr inferInstance)).trans
    continuum_power_aleph0.le

private lemma domain_size (p : D.X) : #(D.Domain p) ≤ D.label p := by
  have h : 𝔠 ≤ D.label p := D.lower _
  have hi := aleph0_le_continuum.trans h
  rw [mk_sum, mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.lift_id, Cardinal.lift_id,
    mk_out]
  calc
    _ ≤ D.label p + D.label p * D.label p := add_le_add ((dim_size _).trans h)
      (mul_le_mul' le_rfl ((dim_size _).trans h))
    _ = D.label p := by rw [mul_eq_self hi, add_eq_self hi]

private lemma upper_bound {ι : Type} (p : D.X) (U : ι → Set D.X)
    (hd : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (hn : ∀ i, ¬IsClosed (U i)) (hc : ∀ i, IsClosed (insert p (U i))) :
    #ι ≤ D.label p := by
  choose z hz using fun i ↦ D.hit_of_insert p (hn i) (hc i)
  refine (mk_le_of_injective (f := z) ?_).trans (D.domain_size p)
  intro i j he
  by_contra h
  exact Set.disjoint_left.mp (hd h) (hz i) (he.symm ▸ hz j)

private lemma label_le (h : D.X ≃ₜ D.X) (p : D.X) : D.label p ≤ D.label (h p) := by
  rw [← mk_out (D.label p)]
  apply D.upper_bound (h p) (fun i ↦ h '' D.branch p i)
  · exact fun _ _ hij ↦ (disjoint_image_iff h.injective).mpr (D.branch_disjoint p hij)
  · exact fun i hc ↦ D.branch_not_closed p i (h.isClosed_image.mp hc)
  intro i
  rw [← image_insert_eq]
  exact h.isClosed_image.mpr (D.branch_closed_insert p i)

/-- The topology recovers each label, so a self-homeomorphism fixes every point. -/
instance : RigidSpace D.X := by
  constructor
  intro h
  apply Homeomorph.ext
  intro p
  apply D.label_injective
  exact le_antisymm (by simpa using D.label_le h.symm (h p)) (D.label_le h p)

/-! ## Consequences for covers and countability -/

/-- At each point there are uncountably many branches. -/
lemma index_large (p : D.X) : ℵ₀ < #(D.label p).out := by
  rw [mk_out]
  exact aleph0_lt_continuum.trans_le (D.lower (p.level, p.index))

private lemma not_countable : ¬Countable D.A := by
  intro hc
  let p : D.X := ⟨0, D.a₀⟩
  exact (D.index_large p).not_ge
    ((mk_le_of_injective (D.child_injective p)).trans (mk_le_aleph0_iff.mpr hc))

private def piece (c : D.A) : Set D.X := D.sector 0 c univ

private lemma piece_open (c : D.A) : IsOpen (D.piece c) := D.sector_open 0 c isOpen_univ

private lemma piece_ne (c : D.A) : (D.piece c).Nonempty :=
  ⟨D.chart 0 c 0, (D.sector_chart _ _ _ _ _).mpr ⟨mem_zero_ball _, rfl, mem_univ _⟩⟩

private lemma piece_eq {c d : D.A} {x : D.X} (hc : x ∈ D.piece c) (hd : x ∈ D.piece d) :
    c = d := hc.2.1.symm.trans hd.2.1

/-- The descendant sets of the vertices form an uncountable disjoint open family. -/
theorem not_ccc : ¬∀ S : Set (Set D.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hi : Injective D.piece := by
    intro c d he
    obtain ⟨x, hx⟩ := D.piece_ne c
    exact D.piece_eq hx (he ▸ hx)
  apply D.not_countable
  apply countable_univ_iff.mp
  apply countable_of_injective_of_countable_image hi.injOn
  rw [image_univ]
  apply h
  · rintro _ ⟨c, rfl⟩
    exact ⟨D.piece_open c, D.piece_ne c⟩
  rintro _ ⟨c, rfl⟩ _ ⟨d, rfl⟩ hne
  exact Set.disjoint_left.mpr fun _ hc hd ↦ hne (congrArg D.piece (D.piece_eq hc hd))

/-- Separable spaces have the countable chain condition. -/
theorem not_separable : ¬SeparableSpace D.X :=
  fun _ ↦ D.not_ccc countableChainCondition_of_separableSpace

/-- The open cover by descendants of all vertices has no countable subcover. -/
theorem not_lindelof : ¬LindelofSpace D.X := by
  intro h
  have hcov : univ ⊆ ⋃ c, D.piece c := fun x _ ↦
    mem_iUnion.mpr ⟨_, Nat.zero_le _, rfl, mem_univ _⟩
  obtain ⟨r, hr, hsub⟩ :=
    isLindelof_univ.elim_countable_subcover D.piece D.piece_open hcov
  apply D.not_countable
  apply countable_univ_iff.mp
  apply hr.mono
  intro c _
  obtain ⟨x, hx⟩ := D.piece_ne c
  obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.mp (hsub (mem_univ x))
  exact (D.piece_eq hx hxd).symm ▸ hd

private lemma chart_branch_unique (p : D.X) (m : ℕ) (d : D.A) {u v : E m}
    {i j : (D.label p).out} (hu : D.chart m d u ∈ D.branch p i)
    (hv : D.chart m d v ∈ D.branch p j) : i = j := by
  rcases (hu.1.trans (D.chart_dim m d u)).eq_or_lt with h | h
  · subst m
    exact D.child_injective p
      (((D.sector_chart _ _ _ _ _).mp hu).2.1.symm.trans ((D.sector_chart _ _ _ _ _).mp hv).2.1)
  cases m with
  | zero => omega
  | succ m =>
    have hi := (D.sector_above _ m _ d _ (Nat.le_of_lt_succ h) u).mp hu
    have hj := (D.sector_above _ m _ d _ (Nat.le_of_lt_succ h) v).mp hv
    exact D.child_injective p (hi.2.1.symm.trans hj.2.1)

/-- A set obtained by choosing one point from each of any collection of distinct
branches at a point is closed. Each characteristic map meets at most one branch. -/
theorem branch_selection_closed (p : D.X) {ι : Type} {f : ι → (D.label p).out}
    (hf : Injective f) (x : ι → D.X) (hx : ∀ i, x i ∈ D.branch p (f i)) :
    IsClosed (range x) := by
  rw [D.closed_iff]
  intro m d
  have hs : (range (D.chart m d) ∩ range x).Subsingleton := by
    rintro _ ⟨⟨u, rfl⟩, i, hi⟩ _ ⟨⟨v, rfl⟩, j, hj⟩
    have he := hf (D.chart_branch_unique p m d (hi ▸ hx i) (hj ▸ hx j))
    exact hi.symm.trans ((congrArg x he).trans hj)
  have hc := hs.isClosed.preimage (D.continuous_chart m d)
  simpa only [preimage_inter, preimage_range, univ_inter] using hc

/-- The attaching point belongs to the closure of each branch. -/
theorem mem_closure_branch (p : D.X) (i : (D.label p).out) : p ∈ closure (D.branch p i) := by
  by_contra h
  have he : closure (D.branch p i) = D.branch p i := by
    apply Subset.antisymm _ subset_closure
    intro x hx
    rcases closure_minimal (subset_insert _ _) (D.branch_closed_insert p i) hx with he | hin
    · exact (h (he ▸ hx)).elim
    exact hin
  exact D.branch_not_closed p i (he ▸ isClosed_closure)

/-- No point has a countable neighborhood base. -/
theorem not_firstCountable_at (p : D.X) : ¬(𝓝 p).IsCountablyGenerated := by
  intro h
  obtain ⟨V, _, hV⟩ := (nhds_basis_opens p).exists_antitone_subbasis
  let : Uncountable (D.label p).out := aleph0_lt_mk_iff.mp (D.index_large p)
  let f := Infinite.natEmbedding (D.label p).out
  choose x hx hmem using fun n ↦
    mem_closure_iff_nhds.mp (D.mem_closure_branch p (f n)) (V n) (hV.mem n)
  have hc := D.branch_selection_closed p f.injective x hmem
  have hp : p ∉ range x := by
    rintro ⟨n, hn⟩
    have hm := (hmem n).1
    rw [hn] at hm
    exact Nat.not_succ_le_self _ hm
  obtain ⟨n, hn⟩ := hV.mem_iff.mp (hc.isOpen_compl.mem_nhds hp)
  exact hn (hx n) (mem_range_self n)

/-- The space fails first countability. -/
theorem not_firstCountable : ¬FirstCountableTopology D.X :=
  fun _ ↦ D.not_firstCountable_at ⟨0, D.a₀⟩ inferInstance

end Data

end TopologyByExample.RigidCW

end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.RigidCellLabels
section _Consolidated_014

/-!
# Cardinal labels for cells

We choose an infinite set large enough to label all its elements by distinct cardinals
strictly between the cardinality of the power set of the reals and that of the set itself.
An ordinal fixed point supplies enough labels. At each level we can use the same index set
for the cells and for the points in their interiors, and partition the next level of cells
into families of the prescribed cardinalities.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Ordinal Cardinal Metric
open scoped Cardinal Ordinal

namespace TopologyByExample.RigidCellLabels

/-- The initial ordinal used to place all labels above the specified bound. -/
@[expose] def start : Ordinal.{0} := ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠)).ord

/-- A fixed point of the shifted enumeration of infinite initial ordinals. -/
@[expose] def bound : Ordinal.{0} := nfp (fun α ↦ omega (start + α)) 0

private theorem card_bound : bound.card = ℵ_ (start + bound) := by
  have h : omega (start + bound) = bound :=
    nfp_fp (isNormal_omega.comp (isNormal_add_right start)) 0
  exact (congrArg Ordinal.card h).symm.trans (card_omega _)

/-- The common index set of the levels. -/
def CellIndex := bound.ToType

private theorem large (α : Ordinal.{0}) : 2 ^ 𝔠 < ℵ_ (start + α) :=
  (cantor (2 ^ 𝔠)).trans_le <|
    (le_aleph_ord _).trans (aleph.monotone (le_add_right (le_refl start)))

/-- The set of indices has cardinality strictly greater than the power set of the reals. -/
theorem large_index : 2 ^ 𝔠 < #CellIndex := by
  unfold CellIndex
  rw [mk_toType, card_bound]
  exact large _

private theorem infinite_size : ℵ₀ ≤ #CellIndex :=
  aleph0_le_continuum.trans ((cantor _).trans large_index).le

/-- A distinguished index. -/
def a₀ : CellIndex := Classical.choice (mk_ne_zero_iff.mp (aleph0_pos.trans_le infinite_size).ne')

private def index : ℕ × CellIndex ≃ CellIndex := by
  refine Classical.choice (Cardinal.eq.mp ?_)
  rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_nat]
  exact mul_eq_right infinite_size infinite_size aleph0_pos.ne'

/-- The number of cells to attach at each point. -/
def label (p : ℕ × CellIndex) : Cardinal.{0} :=
  ℵ_ (start + typein (α := bound.ToType) (· < ·) (index p))

/-- The number of incident cells uniquely identifies a point. -/
theorem label_injective : Function.Injective label :=
  aleph.injective.comp ((isNormal_add_right start).strictMono.injective.comp
    ((typein_injective (α := bound.ToType) (· < ·)).comp index.injective))

/-- Each label is larger than the power set of the reals. -/
theorem large_label (p : ℕ × CellIndex) : 2 ^ 𝔠 < label p := large _

/-- Even the smallest label dominates the continuum. -/
theorem continuum_le_label (p : ℕ × CellIndex) : 𝔠 ≤ label p :=
  ((cantor 𝔠).trans (large_label p)).le

private theorem upper (p : ℕ × CellIndex) : label p < #CellIndex := by
  unfold CellIndex
  rw [mk_toType, card_bound]
  exact aleph.strictMono ((isNormal_add_right start).strictMono (typein_lt_self (index p)))

private theorem ball_size (n : ℕ) : #↥(ball (0 : Fin n → ℝ) 1) ≤ 𝔠 := by
  refine (mk_subtype_le _).trans ?_
  rw [mk_arrow, Cardinal.lift_id, Cardinal.lift_id, mk_real]
  exact (power_le_power_left continuum_pos.ne' (mk_le_aleph0_iff.mpr inferInstance)).trans
    continuum_power_aleph0.le

/-- The points of a level can be indexed by its cells and coordinates in the open ball. -/
def levelEquiv (n : ℕ) : (CellIndex × ↥(ball (0 : Fin n → ℝ) 1)) ≃ CellIndex := by
  refine Classical.choice (Cardinal.eq.mp ?_)
  rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id]
  apply mul_eq_left infinite_size ((ball_size n).trans ((cantor _).trans large_index).le)
  exact mk_ne_zero_iff.mpr ⟨⟨0, mem_ball_self zero_lt_one⟩⟩

/-- At each level the cells above a point can be enumerated by the point's label. -/
def fiberEquiv (n : ℕ) : CellIndex ≃ Σ a : CellIndex, (label (n, a)).out := by
  refine Classical.choice (Cardinal.eq.mp ?_)
  apply le_antisymm
  · have hn (a : CellIndex) : Nonempty (label (n, a)).out := by
      rw [← mk_ne_zero_iff, mk_out]
      exact (continuum_pos.trans_le (continuum_le_label _)).ne'
    exact mk_le_of_injective (f := fun a ↦ ⟨a, Classical.choice (hn a)⟩)
      (fun _ _ h ↦ congrArg Sigma.fst h)
  · rw [mk_sigma]
    simp only [mk_out]
    refine (sum_le_sum _ (fun _ ↦ #CellIndex) fun a ↦ (upper (n, a)).le).trans ?_
    rw [sum_const, Cardinal.lift_id, mul_eq_self infinite_size]

end TopologyByExample.RigidCellLabels

end

end _Consolidated_014

-- Source: TopologyByExample.Spaces.RigidEnvelope
section _Consolidated_015

/-!
# Embedding spaces in rigid spaces without adding convergent sequences

Give every point of the original space a separate continuum of markers
in a tree. A neighbourhood of that point must contain all but countably
many of its markers. The original points are exactly the points where a
set of size at most continuum can accumulate. Each tree point has its
own larger minimum size for such a set. Homeomorphisms therefore fix
the entire tree, and the markers then determine the original points.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Filter Function

namespace TopologyByExample.Spaces.RigidEnvelope

open RigidCellLabels

local instance : Infinite CellIndex := Cardinal.infinite_iff.mpr
  (aleph0_le_continuum.trans ((cantor _).trans large_index).le)

/-- An index for each finite word. -/
def wordCode : List CellIndex ≃ CellIndex :=
  Classical.choice (Cardinal.eq.mp (mk_list_eq_mk CellIndex))

/-- Each vertex has its own cardinal bound for pruning branches. -/
def k (x : List CellIndex) := label (0, wordCode x)

theorem large (x : List CellIndex) : 𝔠 < k x := (cantor _).trans (large_label _)

instance : Fact (∀ x, ℵ₀ < k x) := ⟨fun x ↦ aleph0_lt_continuum.trans (large x)⟩

theorem upper (x : List CellIndex) : k x ≤ #CellIndex := by
  let f : (k x).out → CellIndex := fun i ↦ (fiberEquiv 0).symm ⟨wordCode x, i⟩
  have hi : Injective f := fun _ _ h ↦
    eq_of_heq (Sigma.mk.inj ((fiberEquiv 0).symm.injective h)).2
  exact (mk_out _).symm.le.trans (mk_le_of_injective hi)

/-- The open part of the envelope. -/
abbrev Tree := Branch.X k

variable (Z : Type)

/-- The old points and the tree vertices are disjoint. -/
inductive Space
  /-- A point of the closed copy of the original space. -/
  | base (z : Z)
  /-- A vertex of the open tree. -/
  | node (x : Tree)

open Space

variable [Fact (#Z ≤ 2 ^ 𝔠)]

theorem enough : #((Z × ℝ) ⊕ ℝ) ≤ #CellIndex := by
  have h := aleph0_le_continuum.trans (cantor 𝔠).le
  rw [mk_sum, lift_id, lift_id, mk_real]
  refine (add_le_add ?_ (cantor 𝔠).le).trans ((Cardinal.add_eq_self h).le.trans large_index.le)
  rw [mk_prod, lift_id, lift_id, mk_real]
  exact (mul_le_mul' (Fact.out : #Z ≤ 2 ^ 𝔠) (cantor 𝔠).le).trans_eq (mul_eq_self h)

/-- Allocate a different letter to every marker. -/
def assign : ((Z × ℝ) ⊕ ℝ) ↪ CellIndex := Classical.choice (le_def _ _ |>.mp (enough Z))

variable {Z}

/-- Distinct points use disjoint sets of markers. -/
def mark (z : Z) (r : ℝ) : Tree := Branch.pt k [assign Z (.inl (z, r))]

theorem mark_inj {z w : Z} {r s : ℝ} (h : mark z r = mark w s) : z = w ∧ r = s := by
  have he := Sum.inl.inj ((assign Z).injective (List.cons.inj h).1)
  exact ⟨congrArg Prod.fst he, congrArg Prod.snd he⟩

variable [TopologicalSpace Z]

instance : TopologicalSpace (Space Z) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ IsOpen (node ⁻¹' U) ∧
    ∀ z, base z ∈ U → {r | node (mark z r) ∉ U}.Countable
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, hU.2.1.inter hV.2.1, fun z hz ↦ ?_⟩
    exact ((hU.2.2 z hz.1).union (hV.2.2 z hz.2)).mono fun _ h ↦ not_and_or.mp h
  isOpen_sUnion F hF := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U h ↦ (hF U h).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U h ↦ (hF U h).2.1
    · rintro z ⟨U, hU, hz⟩
      exact ((hF U hU).2.2 z hz).mono fun _ h ↦ fun hr ↦ h ⟨U, hU, hr⟩

theorem treeEmbedding : IsOpenEmbedding (node : Tree → Space Z) := by
  have hi : Injective (node : Tree → Space Z) := fun _ _ h ↦ node.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.2.1) hi ?_
  intro U ho
  refine ⟨?_, by rwa [preimage_image_eq _ hi], ?_⟩
  · have e : (base : Z → Space Z) ⁻¹' (node '' U) = ∅ := by ext; simp
    rw [e]
    exact isOpen_empty
  · rintro z ⟨x, _, h⟩
    cases h

theorem baseEmbedding : IsClosedEmbedding (base : Z → Space Z) := by
  have hi : Injective (base : Z → Space Z) := fun _ _ h ↦ base.inj h
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr fun _ h ↦ h.1) hi ?_
  intro U hc
  rw [← isOpen_compl_iff]
  refine ⟨by rw [preimage_compl, preimage_image_eq _ hi]; exact hc.isOpen_compl, ?_, ?_⟩
  · have e : (node : Tree → Space Z) ⁻¹' (base '' U)ᶜ = Set.univ := by ext; simp
    rw [e]
    exact isOpen_univ
  · simp

theorem treeLower (x : Tree) {A : Set (Space Z)}
    (hx : node x ∉ A) (hc : node x ∈ closure A) : k x ≤ #A := by
  have he := (treeEmbedding (Z := Z))
  have ht : x ∈ closure (node ⁻¹' A) :=
    he.isOpenMap.preimage_closure_subset_closure_preimage hc
  refine (Branch.lower k x (A := node ⁻¹' A) hx ht).trans ?_
  exact mk_le_of_injective (f := fun a : node ⁻¹' A ↦ (⟨node a.val, a.property⟩ : A))
    (fun _ _ h ↦ Subtype.ext (he.injective (congrArg Subtype.val h)))

theorem marked (z : Z) : base z ∈ closure (range (node ∘ mark z)) := by
  rw [mem_closure_iff]
  intro U ho hz
  by_contra h
  apply (not_countable_univ (α := ℝ))
  refine (ho.2.2 z hz).mono ?_
  intro r _ hr
  exact h ⟨_, hr, r, rfl⟩

theorem smallClosed (A : Set Tree) (ha : #A ≤ 𝔠) : IsClosed A := by
  refine isClosed_of_closure_subset fun x hx ↦ by_contra fun hn ↦ ?_
  exact (large x).not_ge ((Branch.lower k x hn hx).trans ha)

private theorem markerClosed (z : Z) [T1Space Z] :
    IsClosed (insert (base z) (range (node ∘ mark z))) := by
  rw [← isOpen_compl_iff]
  have hb : base ⁻¹' (insert (base z) (range (node ∘ mark z)))ᶜ = ({z} : Set Z)ᶜ := by
    ext; simp
  have ht : node ⁻¹' (insert (base z) (range (node ∘ mark z)))ᶜ = (range (mark z))ᶜ := by
    ext; simp [eq_comm]
  refine ⟨by rw [hb]; exact isClosed_singleton.isOpen_compl, ?_, ?_⟩
  · rw [ht]
    exact (smallClosed _ (mk_range_le.trans mk_real.le)).isOpen_compl
  · intro w hw
    refine countable_empty.mono ?_
    rintro r hr
    have hp := not_not.mp (show ¬ node (mark w r) ∉ insert (base z)
      (range (node ∘ mark z)) from hr)
    rcases hp with h | ⟨s, he⟩
    · cases h
    exact (hw (Or.inl (congrArg base (mark_inj (node.inj he)).1.symm))).elim

private theorem noSwap (e : Space Z ≃ₜ Space Z) (z : Z) (x : Tree) (he : e (base z) = node x) :
    False := by
  let A : Set (Space Z) := range (node ∘ mark z)
  have hn : node x ∉ e '' A := by
    rintro ⟨_, ⟨r, rfl⟩, h⟩
    cases e.injective (h.trans he.symm)
  have hc : node x ∈ closure (e '' A) := he ▸
    image_closure_subset_closure_image e.continuous (mem_image_of_mem _ (marked z))
  exact (large x).not_ge ((treeLower x hn hc).trans
    (mk_image_le.trans (mk_range_le.trans mk_real.le)))

private theorem transfer (e : Space Z ≃ₜ Space Z) (x y : Tree) (he : e (node x) = node y) :
    k y ≤ k x := by
  obtain ⟨A, hn, hc, ha⟩ := Branch.witness k upper x
  have hy : node y ∉ (e ∘ node) '' A := by
    rintro ⟨z, hz, he'⟩
    exact hn (node.inj (e.injective (he'.trans he.symm)) ▸ hz)
  refine (treeLower y hy ?_).trans (mk_image_le.trans ha)
  rw [← he]
  exact image_closure_subset_closure_image (e.continuous.comp treeEmbedding.continuous)
    (mem_image_of_mem _ hc)

theorem fixedNode (e : Space Z ≃ₜ Space Z) (x : Tree) : e (node x) = node x := by
  cases he : e (node x) with
  | base z => exact (noSwap e.symm z x (e.symm_apply_eq.mpr he.symm)).elim
  | node y =>
    have h := le_antisymm (transfer e x y he) (transfer e.symm y x (e.symm_apply_eq.mpr he.symm))
    exact congrArg node (wordCode.injective (congrArg Prod.snd (label_injective h)))

instance [T1Space Z] : RigidSpace (Space Z) where
  out e := by
    apply Homeomorph.ext
    rintro (z | x)
    · change e (base z) = base z
      have hc := image_closure_subset_closure_image e.continuous
        (mem_image_of_mem _ (marked z))
      have hs : e '' range (node ∘ mark z) ⊆ insert (base z) (range (node ∘ mark z)) := by
        rintro _ ⟨_, ⟨r, rfl⟩, rfl⟩
        exact Or.inr ⟨r, (fixedNode e _).symm⟩
      rcases closure_minimal hs (markerClosed z) hc with h | ⟨r, he⟩
      · exact h
      exact (noSwap e z _ he.symm).elim
    · exact fixedNode e x

/-- The topology at a base point permits the omission of any countable
set of tree vertices. -/
theorem closedNodes (A : Set Tree) (ha : A.Countable) :
    IsClosed ((node : Tree → Space Z) '' A) := by
  rw [← isOpen_compl_iff]
  have hi := (treeEmbedding (Z := Z)).injective
  have he : (base : Z → Space Z) ⁻¹' (node '' A)ᶜ = Set.univ := by ext; simp
  refine ⟨by rw [he]; exact isOpen_univ, ?_, fun z _ ↦ ?_⟩
  · rw [preimage_compl, preimage_image_eq _ hi]
    exact (Branch.closed_countable k A ha).isOpen_compl
  · have hm : Injective (mark z) := fun _ _ h ↦ (mark_inj h).2
    refine (ha.preimage hm).mono ?_
    intro r h
    have hr : node (mark z r) ∈ (node : Tree → Space Z) '' A := not_not.mp h
    obtain ⟨x, hx, heq⟩ := hr
    change mark z r ∈ A
    rwa [← hi heq]

instance [T1Space Z] : T1Space (Space Z) where
  t1 := by
    rintro (z | x)
    · simpa using (baseEmbedding (Z := Z)).isClosedMap _ (isClosed_singleton (x := z))
    · simpa using (closedNodes (Z := Z) _ (countable_singleton x))

instance [SequentiallyDiscreteSpace Z] : SequentiallyDiscreteSpace (Space Z) where
  eventually_eq_of_tendsto u p hu := by
    have hi := (treeEmbedding (Z := Z)).injective
    let A := (node : Tree → Space Z) ⁻¹' (range u \ {p})
    have hA : A.Countable := ((countable_range u).mono sdiff_subset).preimage hi
    have hn : p ∉ node '' A := by
      rintro ⟨x, hx, rfl⟩
      exact hx.2 rfl
    have hev := hu.eventually ((closedNodes A hA).isOpen_compl.eventually_mem hn)
    cases p with
    | node x =>
      filter_upwards [hev, hu.eventually (treeEmbedding.isOpen_range.eventually_mem
        (mem_range_self x))] with n h ⟨y, hy⟩
      exact by_contra fun hne ↦ h ⟨y, ⟨⟨n, hy.symm⟩, fun he ↦ hne (hy.symm.trans he)⟩, hy⟩
    | base z =>
      have : Nonempty Z := ⟨z⟩
      let v := invFun (base : Z → Space Z) ∘ u
      have he : u =ᶠ[atTop] (base ∘ v) := by
        filter_upwards [hev] with n h
        refine (invFun_eq ?_).symm
        cases he : u n with
        | base w => exact mem_range_self w
        | node y =>
          exact (h ⟨y, ⟨⟨n, he⟩, by simp⟩, he.symm⟩).elim
      have ht : Tendsto v atTop (𝓝 z) :=
        baseEmbedding.isInducing.tendsto_nhds_iff.mpr (hu.congr' he)
      filter_upwards [he, SequentiallyDiscreteSpace.eventually_eq_of_tendsto v z ht]
        with n hn hv
      exact hn.trans (congrArg base hv)

end TopologyByExample.Spaces.RigidEnvelope

end

end _Consolidated_015

-- Source: TopologyByExample.Spaces.SeparableRigidCW
section _Consolidated_016

/-!
# A separable rigid CW-complex

Start with countably many points. In the open cell of every `n`-cell choose a countable dense set
of marked points, and attach at each marked point `p` a number `κ(p)` of `(n + 1)`-cells, collapsing
each boundary sphere to `p`. The multiplicities are distinct positive multiples of four. Repeating
this at every level gives a countable CW-complex whose marked points are dense.

For a point `p`, count the pairwise disjoint open sets `U` that are not closed but become closed
when `p` is adjoined. Such a set is open and closed in the complement of `p` and has `p` in its
closure. The cells attached at `p`, each with everything attached to it, give `κ(p)` such sets.
Conversely, a small neighbourhood of `p` with `p` removed is covered by these `κ(p)` connected
branches and at most two more connected sets, built on a punctured ball, so there are at most
`κ(p) + 2` of them, and at most two at an unmarked point. Hence every autohomeomorphism fixes each
marked point, and as the marked points are dense it is the identity. A rigid space with a countable
dense set and uncountably many points is not countable dense homogeneous.

The declarations are in the namespace `TopologyByExample.SeparableRigidCW`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric

namespace TopologyByExample.SeparableRigidCW

/-! ### Cells, marked points and multiplicities -/

/-- The parameter space of an `n`-cell, with the maximum norm. -/
abbrev E (n : ℕ) := Fin n → ℝ

/-- The open unit ball of `E n`. -/
abbrev B (n : ℕ) : Set (E n) := ball 0 1

/-- There is a sequence of points of the ball with dense range in it. -/
theorem existsMark (k : ℕ) : ∃ f : ℕ → E k, (∀ j, f j ∈ B k) ∧ B k ⊆ closure (range f) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (B k)
  have hne : D.Nonempty := hDd.nonempty_iff.2 ⟨⟨0, mem_ball_self one_pos⟩⟩
  obtain ⟨g, hg⟩ := hDc.exists_eq_range hne
  refine ⟨fun j ↦ g j, fun j ↦ (g j).property, fun v hv ↦ ?_⟩
  have h1 : (⟨v, hv⟩ : B k) ∈ closure D := hDd.closure_eq ▸ mem_univ _
  rw [hg] at h1
  exact map_mem_closure continuous_subtypeVal h1 (by rintro _ ⟨j, rfl⟩; exact ⟨j, rfl⟩)

/-- The marked points of a cell of dimension `k`, in coordinates. -/
def mark (k : ℕ) : ℕ → E k := (existsMark k).choose

/-- Marked points lie in the open cell. -/
theorem markMem (k j : ℕ) : mark k j ∈ B k := (existsMark k).choose_spec.1 j

/-- Marked points are dense in the open cell. -/
theorem markDense (k : ℕ) : B k ⊆ closure (range (mark k)) := (existsMark k).choose_spec.2

/-- Number of spheres attached at marked point `j` of cell `c` of level `n`; zero unless `j` is
the first index of its marked point. -/
def mult (n c j : ℕ) : ℕ :=
  if ∃ j' < j, mark n j' = mark n j then 0 else 4 * (Nat.pair n (Nat.pair c j) + 1)

/-- A nonzero multiplicity has the closed form, at a first index. -/
theorem multSpec {n c j : ℕ} (h : mult n c j ≠ 0) :
    mult n c j = 4 * (Nat.pair n (Nat.pair c j) + 1) ∧
      ¬∃ j' < j, mark n j' = mark n j := by
  unfold mult at h ⊢
  by_cases hc : ∃ j' < j, mark n j' = mark n j
  · simp [hc] at h
  · simp [hc]

/-- A nonzero multiplicity determines the level, cell and index. -/
theorem multInj {n c j n' c' j' : ℕ} (h : mult n c j ≠ 0) (h' : mult n' c' j' ≠ 0)
    (he : mult n c j = mult n' c' j') : n = n' ∧ c = c' ∧ j = j' := by
  rw [(multSpec h).1, (multSpec h').1] at he
  have : Nat.pair n (Nat.pair c j) = Nat.pair n' (Nat.pair c' j') := by omega
  obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.1 this
  obtain ⟨h3, h4⟩ := Nat.pair_eq_pair.1 h2
  exact ⟨h1, h3, h4⟩

/-- Nonzero multiplicities are positive multiples of four. -/
theorem multFour {n c j : ℕ} (h : mult n c j ≠ 0) : ∃ m, mult n c j = 4 * (m + 1) :=
  ⟨_, (multSpec h).1⟩

/-- Two indices with nonzero multiplicity and the same marked point coincide. -/
theorem markUnique {n c j j' : ℕ} (h : mult n c j ≠ 0) (h' : mult n c j' ≠ 0)
    (he : mark n j = mark n j') : j = j' := by
  have h1 := (multSpec h).2
  have h2 := (multSpec h').2
  push Not at h1 h2
  rcases lt_trichotomy j j' with hl | rfl | hl
  · exact (h2 j hl he).elim
  · rfl
  · exact (h1 j' hl he.symm).elim

/-- Every marked point carries an index with nonzero multiplicity. -/
theorem existsFirst (n c j : ℕ) : ∃ j', mult n c j' ≠ 0 ∧ mark n j' = mark n j := by
  classical
  have hex : ∃ j', mark n j' = mark n j := ⟨j, rfl⟩
  refine ⟨Nat.find hex, ?_, Nat.find_spec hex⟩
  have hc : ¬∃ j' < Nat.find hex, mark n j' = mark n (Nat.find hex) := by
    rintro ⟨j', hj', he⟩
    exact Nat.find_min hex hj' (he.trans (Nat.find_spec hex))
  simp only [mult, hc, ↓reduceIte]
  positivity

/-- The attached spheres at level `n + 1`, indexed by cell, marked point and copy. -/
abbrev Att (n : ℕ) : Type := Σ c j : ℕ, Fin (mult n c j)

/-- There are infinitely many cells at each positive level. -/
theorem infiniteAtt (n : ℕ) : Infinite (Att n) := by
  have h (c : ℕ) : 0 < mult n c 0 := by
    simp [mult]
  exact Infinite.of_injective (fun c ↦ (⟨c, 0, ⟨0, h c⟩⟩ : Att n))
    fun _ _ he ↦ congrArg Sigma.fst he

/-- An enumeration of the cells of level `n + 1` by the natural numbers. -/
def att (n : ℕ) : ℕ ≃ Att n :=
  (@Denumerable.eqv _ (@Denumerable.ofEncodableOfInfinite (Att n) _ (infiniteAtt n))).symm

/-! ### Points -/

/-- Coordinates of a point of an `n`-cell, extended by zero. -/
def ext {n : ℕ} (v : E n) (k : ℕ) : ℝ := if h : k < n then v ⟨k, h⟩ else 0

/-- The first `n` coordinates. -/
def res (n : ℕ) (w : ℕ → ℝ) : E n := fun i ↦ w i

/-- Restricting an extension by zero recovers the coordinates. -/
@[simp] theorem resExt {n : ℕ} (v : E n) : res n (ext v) = v := by
  funext i
  simp [res, ext, i.isLt]

/-- A point: its level, the index of its cell, and its coordinates in that cell. -/
@[ext]
structure Pt where
  /-- The level of the cell containing the point. -/
  lvl : ℕ
  /-- The index of the cell among the cells of its level. -/
  cell : ℕ
  /-- The coordinates, extended by zero. -/
  coord : ℕ → ℝ
  /-- The coordinates vanish beyond the dimension. -/
  supp : ∀ k, lvl ≤ k → coord k = 0
  /-- The point lies in the open cell. -/
  mem : res (lvl) coord ∈ B (lvl)

/-- The position of a point in its open cell. -/
def Pt.pos (x : Pt) : E x.lvl := res x.lvl x.coord

/-- A point's coordinates are the extension by zero of its position. -/
theorem extPos (x : Pt) : ext x.pos = x.coord := by
  funext k
  by_cases h : k < x.lvl
  · simp [Pt.pos, ext, res, h]
  · simp [ext, h, x.supp k (not_lt.1 h)]

/-- An extension by zero vanishes beyond the dimension. -/
theorem extSupp {n : ℕ} (v : E n) (k : ℕ) (hk : n ≤ k) : ext v k = 0 := by
  simp [ext, not_lt.2 hk]

/-- The point of cell `a` of level `n` with coordinates `v`. -/
def mk (n a : ℕ) (v : E n) (hv : v ∈ B n) : Pt :=
  ⟨n, a, ext v, extSupp v, by rwa [resExt]⟩

/-- The position of a constructed point. -/
theorem mkPos {n a : ℕ} {v : E n} (hv : v ∈ B n) : (mk n a v hv).pos = v :=
  resExt v

/-- Every point is constructed from its level, cell and position. -/
theorem mkSelf (x : Pt) : mk x.lvl x.cell x.pos x.mem = x := by
  ext <;> simp [mk, extPos]

/-- When a constructed point equals a given point. -/
theorem mkEq {n a : ℕ} {v : E n} (hv : v ∈ B n) (x : Pt) :
    mk n a v hv = x ↔ x.lvl = n ∧ x.cell = a ∧ res n x.coord = v := by
  constructor
  · rintro rfl
    exact ⟨rfl, rfl, resExt v⟩
  · rintro ⟨rfl, rfl, h⟩
    refine Pt.ext rfl rfl ?_
    change ext v = x.coord
    rw [← h]
    exact extPos x

/-- The attaching point of the cell `a` of level `n + 1`. -/
def parentOf (n a : ℕ) : Pt := mk n (att n a).1 (mark n (att n a).2.1) (markMem _ _)

open Classical in
/-- The characteristic map of cell `a` of level `n`, constant outside the ball. -/
def chart (n a : ℕ) (v : E n) : Pt :=
  if h : v ∈ B n then mk n a v h else
    match n with
    | 0 => mk 0 a 0 (mem_ball_self one_pos)
    | n + 1 => parentOf n a

/-- On the open ball the characteristic map gives the point with those coordinates. -/
theorem chartIn {n a : ℕ} {v : E n} (hv : v ∈ B n) :
    chart n a v = mk n a v hv := by
  unfold chart
  exact dite_eq_left hv

/-- Outside the open ball the characteristic map is constant at the attaching point. -/
theorem chartOut {n a : ℕ} {v : E (n + 1)} (hv : v ∉ B (n + 1)) :
    chart (n + 1) a v = parentOf n a := by
  unfold chart
  exact dite_eq_right hv

/-- The ball of dimension zero is everything. -/
theorem memZeroBall (v : E 0) : v ∈ B 0 := by
  have h (w : Fin 0 → ℝ) : w ∈ ball (0 : Fin 0 → ℝ) 1 := by
    rw [Subsingleton.elim w 0]
    exact mem_ball_self one_pos
  exact h v

/-- The characteristic map of a cell lands at that level or below. -/
theorem chartLvl (n a : ℕ) (v : E n) : (chart n a v).lvl ≤ n := by
  by_cases h : v ∈ B n
  · rw [chartIn h]; exact le_rfl
  cases n with
  | zero => exact (h (memZeroBall v)).elim
  | succ n => rw [chartOut h]; exact Nat.le_succ n

/-- The final topology of the characteristic maps. -/
instance topo : TopologicalSpace Pt :=
  ⨆ n, ⨆ a, TopologicalSpace.coinduced (chart n a) inferInstance

/-- A set is open when its preimage under every characteristic map is open. -/
theorem openIff (U : Set Pt) : IsOpen U ↔ ∀ n a, IsOpen (chart n a ⁻¹' U) := by
  simp only [isOpen_iSup_iff, isOpen_coinduced]

/-- A set is closed when its preimage under every characteristic map is closed. -/
theorem closedIff (U : Set Pt) : IsClosed U ↔ ∀ n a, IsClosed (chart n a ⁻¹' U) := by
  simp only [← isOpen_compl_iff, openIff, preimage_compl]

/-- Characteristic maps are continuous. -/
theorem continuousChart (n a : ℕ) : Continuous (chart n a) :=
  continuous_def.mpr fun U hU ↦ (openIff U).mp hU n a

/-! ### Ancestors and sectors -/

/-- The attaching point of the cell of a point (a point of level zero is its own). -/
def up (x : Pt) : Pt :=
  match x.lvl with
  | 0 => x
  | n + 1 => parentOf n x.cell

/-- The attaching point of a point of positive level. -/
theorem upMk (n a : ℕ) (v : E (n + 1)) (hv : v ∈ B (n + 1)) :
    up (mk (n + 1) a v hv) = parentOf n a := rfl

/-- The attaching point of a cell of level `n + 1` has level `n`. -/
theorem lvlParentOf (n a : ℕ) : (parentOf n a).lvl = n := rfl

/-- Passing to the attaching point lowers the level by one. -/
theorem lvlUp (x : Pt) : (up x).lvl = x.lvl - 1 := by
  rcases x with ⟨_ | n, a, w, hs, hm⟩ <;> rfl

/-- The ancestor of a point at level `n`. -/
def anc (x : Pt) (n : ℕ) : Pt := up^[x.lvl - n] x

/-- The ancestor at level `n` has level `n`. -/
theorem lvlAnc (x : Pt) {n : ℕ} (h : n ≤ x.lvl) : (anc x n).lvl = n := by
  unfold anc
  generalize hk : x.lvl - n = k
  induction k generalizing x with
  | zero => simp; omega
  | succ k ih =>
    rw [iterate_succ_apply]
    exact ih (up x) (by rw [lvlUp]; omega) (by rw [lvlUp]; omega)

/-- A point is its own ancestor at its level. -/
theorem ancSelf (x : Pt) : anc x x.lvl = x := by simp [anc]

/-- A point of an open cell of level `m + 1` has the ancestors of its attaching point. -/
theorem ancMk (n m a : ℕ) (v : E (m + 1)) (hv : v ∈ B (m + 1)) (h : n ≤ m) :
    anc (mk (m + 1) a v hv) n = anc (parentOf m a) n := by
  unfold anc
  rw [show (mk (m + 1) a v hv).lvl - n = (m - n) + 1 by simp [mk]; omega, iterate_succ_apply,
    upMk, lvlParentOf]

/-- The points of cell `a` of level `n` with coordinates in `V`, with all their descendants. -/
def sector (n a : ℕ) (V : Set (E n)) : Set Pt :=
  {x | n ≤ x.lvl ∧ (anc x n).cell = a ∧ res n (anc x n).coord ∈ V}

/-- Sectors are monotone in the set of coordinates. -/
theorem sectorMono (n a : ℕ) {V W : Set (E n)} (h : V ⊆ W) :
    sector n a V ⊆ sector n a W := fun _ hx ↦ ⟨hx.1, hx.2.1, h hx.2.2⟩

/-- Membership of a point of level `n` in a sector of level `n`. -/
theorem mkMemSector (n a b : ℕ) (V : Set (E n)) (v : E n) (hv : v ∈ B n) :
    mk n b v hv ∈ sector n a V ↔ b = a ∧ v ∈ V := by
  have : anc (mk n b v hv) n = mk n b v hv := ancSelf _
  rw [sector, mem_ofPred_eq, this]
  simp [mk]

/-- Membership of a chart point of level `n` in a sector of level `n`. -/
theorem sectorChart (n a b : ℕ) (V : Set (E n)) (v : E n) :
    chart n b v ∈ sector n a V ↔ v ∈ B n ∧ b = a ∧ v ∈ V := by
  by_cases h : v ∈ B n
  · rw [chartIn h, mkMemSector]
    simp [h]
  cases n with
  | zero => exact (h (memZeroBall v)).elim
  | succ n =>
    rw [chartOut h]
    simp only [h, false_and, iff_false]
    intro hx
    have := hx.1
    simp [lvlParentOf] at this

/-- The preimage of a sector under its own characteristic map. -/
theorem preimageOwn (n a : ℕ) (V : Set (E n)) :
    chart n a ⁻¹' sector n a V = B n ∩ V := by
  ext v
  simp [sectorChart]

/-- A point of a higher cell lies in a sector when its attaching point does. -/
theorem sectorAbove (n m a b : ℕ) (V : Set (E n)) (h : n ≤ m) (v : E (m + 1)) :
    chart (m + 1) b v ∈ sector n a V ↔ parentOf m b ∈ sector n a V := by
  by_cases hv : v ∈ B (m + 1)
  · rw [chartIn hv]
    rw [sector, mem_ofPred_eq, mem_ofPred_eq, ancMk n m b v hv h]
    simp [mk, lvlParentOf, h, Nat.le_succ_of_le h]
  rw [chartOut hv]

/-- The preimage of a sector under another characteristic map is empty or everything. -/
theorem preimageOther (n a : ℕ) (V : Set (E n)) (m b : ℕ) (h : (m, b) ≠ (n, a)) :
    chart m b ⁻¹' sector n a V = ∅ ∨ chart m b ⁻¹' sector n a V = univ := by
  rcases lt_trichotomy m n with hlt | rfl | hgt
  · left
    exact eq_empty_of_forall_notMem fun v hv ↦
      (not_le.mpr hlt) (hv.1.trans (chartLvl m b v))
  · left
    exact eq_empty_of_forall_notMem fun v hv ↦
      h (congrArg (Prod.mk m) ((sectorChart m a b V v).mp hv).2.1)
  · cases m with
    | zero => omega
    | succ m =>
      have ha := sectorAbove n m a b V (Nat.le_of_lt_succ hgt)
      by_cases hp : parentOf m b ∈ sector n a V
      · exact Or.inr (eq_univ_of_forall fun v ↦ (ha v).mpr hp)
      exact Or.inl (eq_empty_of_forall_notMem fun v hv ↦ hp ((ha v).mp hv))

/-- A sector over an open set is open. -/
theorem sectorOpen (n a : ℕ) {V : Set (E n)} (ho : IsOpen V) : IsOpen (sector n a V) := by
  rw [openIff]
  intro m b
  by_cases h : (m, b) = (n, a)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    rw [preimageOwn]
    exact isOpen_ball.inter ho
  rcases preimageOther n a V m b h with e | e
  · rw [e]; exact isOpen_empty
  · rw [e]; exact isOpen_univ

/-- A sector over a closed subset of the open ball is closed. -/
theorem sectorClosed (n a : ℕ) {V : Set (E n)} (hc : IsClosed V) (hb : V ⊆ B n) :
    IsClosed (sector n a V) := by
  rw [closedIff]
  intro m b
  by_cases h : (m, b) = (n, a)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    rw [preimageOwn, inter_eq_self_of_subset_right hb]
    exact hc
  rcases preimageOther n a V m b h with e | e
  · rw [e]; exact isClosed_empty
  · rw [e]; exact isClosed_univ

/-- A point lies in a sector of its own cell when its position does. -/
theorem memSectorSelf (x : Pt) (V : Set (E x.lvl)) : x ∈ sector x.lvl x.cell V ↔ x.pos ∈ V := by
  have := mkMemSector x.lvl x.cell x.cell V x.pos x.mem
  rw [mkSelf] at this
  simpa using this

/-- Points with the same level, cell and position are equal. -/
theorem eqOfPos {x y : Pt} (hl : y.lvl = x.lvl) (hc : y.cell = x.cell)
    (hp : res x.lvl y.coord = x.pos) : y = x := by
  obtain ⟨l, a, w, hs, hm⟩ := y
  dsimp only at hl hc hp
  subst hl hc
  refine Pt.ext rfl rfl ?_
  dsimp only
  rw [← extPos x, ← hp]
  exact (extPos ⟨x.lvl, x.cell, w, hs, hm⟩).symm

/-- A point is separated from any point of the same or lower level. -/
theorem separate {x y : Pt} (h : y.lvl ≤ x.lvl) (hne : x ≠ y) : Disjoint (𝓝 x) (𝓝 y) := by
  have hex : ∃ V : Set (E x.lvl), IsOpen V ∧ x.pos ∈ V ∧ y ∉ sector x.lvl x.cell V := by
    by_cases hy : y ∈ sector x.lvl x.cell univ
    · have hl : y.lvl = x.lvl := le_antisymm h hy.1
      have ha : anc y x.lvl = y := by rw [← hl]; exact ancSelf y
      have hc : y.cell = x.cell := by rw [← ha]; exact hy.2.1
      refine ⟨{res x.lvl y.coord}ᶜ, isClosed_singleton.isOpen_compl, fun he ↦ hne ?_, ?_⟩
      · exact (eqOfPos hl hc he.symm).symm
      · intro hy'
        have := hy'.2.2
        rw [ha] at this
        exact this rfl
    exact ⟨univ, isOpen_univ, mem_univ _, hy⟩
  obtain ⟨V, ho, hvV, hV⟩ := hex
  obtain ⟨K, hK, hc, hs⟩ :=
    exists_mem_nhds_isClosed_subset ((isOpen_ball.inter ho).mem_nhds ⟨x.mem, hvV⟩)
  refine Filter.disjoint_iff.mpr ⟨sector x.lvl x.cell (interior K), ?_,
    (sector x.lvl x.cell K)ᶜ, ?_,
    disjoint_compl_right.mono_left (sectorMono _ _ interior_subset)⟩
  · exact (sectorOpen _ _ isOpen_interior).mem_nhds
      ((memSectorSelf x _).2 (mem_interior_iff_mem_nhds.mpr hK))
  · exact (sectorClosed _ _ hc (hs.trans inter_subset_left)).isOpen_compl.mem_nhds
      (fun hy ↦ hV (sectorMono _ _ (hs.trans inter_subset_right) hy))

/-- The complex is Hausdorff. -/
instance : T2Space Pt := by
  rw [t2Space_iff_disjoint_nhds]
  intro x y h
  rcases le_total y.lvl x.lvl with hl | hl
  · exact separate hl h
  exact (separate hl h.symm).symm

/-! ### The CW structure -/

/-- The coordinates of a chart point in the open ball. -/
theorem coordChart (n a : ℕ) {v : E n} (hv : v ∈ B n) : res n (chart n a v).coord = v := by
  rw [chartIn hv]
  exact resExt v

/-- The characteristic map as a partial equivalence. -/
def cellMap (n a : ℕ) : PartialEquiv (E n) Pt where
  toFun := chart n a
  invFun x := res n x.coord
  source := B n
  target := chart n a '' B n
  map_source' v hv := mem_image_of_mem _ hv
  map_target' x := by
    rintro ⟨v, hv, rfl⟩
    rw [coordChart n a hv]
    exact hv
  left_inv' _ hv := coordChart n a hv
  right_inv' := by
    rintro _ ⟨v, hv, rfl⟩
    rw [coordChart n a hv]

/-- The coordinates are continuous on an open cell. -/
theorem continuousOnCoord (n a : ℕ) :
    ContinuousOn (fun x : Pt ↦ res n x.coord) (chart n a '' B n) := by
  rw [_root_.continuousOn_iff']
  intro V hV
  refine ⟨sector n a V, sectorOpen n a hV, ?_⟩
  ext x
  by_cases hx : x ∈ chart n a '' B n
  · obtain ⟨v, hv, rfl⟩ := hx
    simp only [mem_inter_iff, mem_preimage, coordChart n a hv, sectorChart, hv, true_and]
  simp [hx]

/-- Distinct open cells are disjoint. -/
theorem chartDisjoint :
    (univ : Set (Σ _ : ℕ, ℕ)).PairwiseDisjoint (fun i ↦ chart i.1 i.2 '' B i.1) := by
  rintro ⟨n, c⟩ _ ⟨m, d⟩ _ hne
  apply Set.disjoint_left.mpr
  rintro _ ⟨v, hv, rfl⟩ ⟨u, hu, he⟩
  change chart m d u = chart n c v at he
  rw [chartIn hu, chartIn hv] at he
  have h1 : m = n := congrArg Pt.lvl he
  have h2 : d = c := congrArg Pt.cell he
  subst h1 h2
  exact hne rfl

/-- A point lies in the closed cell of its own cell. -/
theorem memOwn (x : Pt) : x ∈ chart x.lvl x.cell '' closedBall 0 1 :=
  ⟨x.pos, ball_subset_closedBall x.mem, (chartIn (v := x.pos) x.mem).trans (mkSelf x)⟩

/-- Every value of a characteristic map lies in the closed cell. -/
theorem chartMemClosed (n a : ℕ) (v : E n) : chart n a v ∈ chart n a '' closedBall 0 1 := by
  by_cases hv : v ∈ B n
  · exact mem_image_of_mem _ (ball_subset_closedBall hv)
  cases n with
  | zero => exact (hv (memZeroBall v)).elim
  | succ n =>
    obtain ⟨u, hu⟩ := (NormedSpace.sphere_nonempty (x := (0 : E (n + 1)))).mpr
      (show (0 : ℝ) ≤ 1 from zero_le_one)
    refine ⟨u, sphere_subset_closedBall hu, ?_⟩
    rw [chartOut (Set.disjoint_left.mp sphere_disjoint_ball hu), chartOut hv]

/-- The boundary of a cell lies in a cell of lower level. -/
theorem chartFrontier (n a : ℕ) :
    ∃ I : ℕ → Finset ℕ, MapsTo (chart n a) (sphere 0 1)
      (⋃ m < n, ⋃ j ∈ I m, chart m j '' closedBall 0 1) := by
  cases n with
  | zero =>
    exact ⟨fun _ ↦ ∅, fun v hv ↦
      (Set.disjoint_left.mp sphere_disjoint_ball hv (memZeroBall v)).elim⟩
  | succ n =>
    refine ⟨fun _ ↦ {(parentOf n a).cell}, fun v hv ↦ ?_⟩
    rw [chartOut (Set.disjoint_left.mp sphere_disjoint_ball hv)]
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨Nat.lt_succ_self n, mem_iUnion.mpr
      ⟨_, mem_iUnion.mpr ⟨Finset.mem_singleton_self _, memOwn (parentOf n a)⟩⟩⟩⟩

/-- All the attaching maps are constant on the boundary sphere. -/
instance : CWComplexSpace Pt := by
  refine ⟨inferInstance, ⟨Topology.CWComplex.mk (fun _ ↦ ℕ) cellMap (fun _ _ ↦ rfl)
    (fun n a ↦ (continuousChart n a).continuousOn) continuousOnCoord
    chartDisjoint chartFrontier ?_ ?_⟩⟩
  · intro H _ hh
    rw [closedIff]
    intro n a
    have hc := (hh n a).preimage (continuousChart n a)
    rw [preimage_inter, show chart n a ⁻¹' (cellMap n a '' closedBall 0 1) = univ from
      eq_univ_of_forall (chartMemClosed n a), inter_univ] at hc
    exact hc
  · apply eq_univ_of_forall
    intro x
    exact mem_iUnion.mpr ⟨x.lvl, mem_iUnion.mpr ⟨x.cell, memOwn x⟩⟩

/-! ### Connectedness of sectors -/

/-- The attaching point of a point of level `m + 1`. -/
theorem upSucc {y : Pt} {m : ℕ} (h : y.lvl = m + 1) : up y = parentOf m y.cell := by
  rcases y with ⟨l, a, w, hs, hm⟩
  dsimp only at h
  subst h
  rfl

/-- A point and its attaching point have the same ancestors below. -/
theorem ancUp {y : Pt} {n : ℕ} (h : n < y.lvl) : anc (up y) n = anc y n := by
  unfold anc
  rw [lvlUp, show y.lvl - n = (y.lvl - 1 - n) + 1 by omega, iterate_succ_apply]

/-- A point is its own ancestor at its level. -/
theorem ancEqSelf {y : Pt} {n : ℕ} (h : y.lvl = n) : anc y n = y := by
  simp [anc, h]

/-- Each point of a sector lies in a preconnected subset of the sector containing the base. -/
theorem chainStep (n a : ℕ) (W : Set (E n)) (hW : W ⊆ B n) (hc : IsPreconnected W) :
    ∀ k (y : Pt), y.lvl = n + k → y ∈ sector n a W →
      ∃ t ⊆ sector n a W, IsPreconnected t ∧ chart n a '' W ⊆ t ∧ y ∈ t := by
  have hsub : chart n a '' W ⊆ sector n a W := by
    rintro _ ⟨w, hw, rfl⟩
    exact (sectorChart n a a W w).2 ⟨hW hw, rfl, hw⟩
  intro k
  induction k with
  | zero =>
    intro y hy hs
    refine ⟨chart n a '' W, hsub, hc.image _ (continuousChart n a).continuousOn, le_rfl, ?_⟩
    have ha := ancEqSelf (n := n) hy
    have hs' := hs
    rw [sector, mem_ofPred_eq, ha] at hs'
    refine ⟨_, hs'.2.2, ?_⟩
    rw [chartIn (hW hs'.2.2), mkEq]
    exact ⟨hy, hs'.2.1, rfl⟩
  | succ k ih =>
    intro y hy hs
    have hup : up y = parentOf (n + k) y.cell := upSucc hy
    have hps : up y ∈ sector n a W := by
      refine ⟨by rw [lvlUp]; omega, ?_⟩
      rw [ancUp (by omega)]
      exact hs.2
    obtain ⟨t, hts, htc, hWt, hyt⟩ := ih (up y) (by rw [lvlUp]; omega) hps
    rcases y with ⟨l, b, w, hsp, hm⟩
    dsimp only at hy hup
    subst hy
    let T := chart (n + (k + 1)) b '' closedBall 0 1
    have hT : IsPreconnected T :=
      (convex_closedBall _ _).isPreconnected.image _ (continuousChart _ _).continuousOn
    obtain ⟨u, hu⟩ := (NormedSpace.sphere_nonempty (x := (0 : E (n + (k + 1))))).mpr
      (show (0 : ℝ) ≤ 1 from zero_le_one)
    have hpT : up ⟨n + k + 1, b, w, hsp, hm⟩ ∈ T := by
      refine ⟨u, sphere_subset_closedBall hu, ?_⟩
      exact (chartOut (n := n + k) (Set.disjoint_left.mp sphere_disjoint_ball hu)).trans hup.symm
    refine ⟨t ∪ T, union_subset hts ?_, htc.union _ hyt hpT hT, hWt.trans subset_union_left,
      Or.inr (memOwn ⟨n + (k + 1), b, w, hsp, hm⟩)⟩
    rintro _ ⟨v, -, rfl⟩
    exact (sectorAbove n (n + k) a b W (by omega) v).2 (hup ▸ hps)

/-- A sector over a preconnected subset of the ball is preconnected. -/
theorem sectorPreconnected (n a : ℕ) {W : Set (E n)} (hW : W ⊆ B n) (hc : IsPreconnected W) :
    IsPreconnected (sector n a W) := by
  rcases W.eq_empty_or_nonempty with rfl | ⟨w₀, hw₀⟩
  · convert isPreconnected_empty
    exact eq_empty_of_forall_notMem fun x hx ↦ hx.2.2
  refine isPreconnected_of_forall (chart n a w₀) fun y hy ↦ ?_
  obtain ⟨t, hts, htc, hWt, hyt⟩ :=
    chainStep n a W hW hc (y.lvl - n) y (by have := hy.1; omega) hy
  exact ⟨t, hts, hWt ⟨w₀, hw₀, rfl⟩, hyt, htc⟩

/-- A punctured ball is covered by two preconnected subsets avoiding the centre. -/
theorem punct (n : ℕ) (u : E n) (hu : u ∈ B n) :
    ∃ W₁ W₂ : Set (E n), W₁ ⊆ B n ∧ W₂ ⊆ B n ∧ IsPreconnected W₁ ∧ IsPreconnected W₂ ∧
      u ∉ W₁ ∧ u ∉ W₂ ∧ B n \ {u} ⊆ W₁ ∪ W₂ := by
  rcases Nat.lt_or_ge n 2 with hn | hn
  · interval_cases n
    · refine ⟨∅, ∅, empty_subset _, empty_subset _, isPreconnected_empty, isPreconnected_empty,
        notMem_empty _, notMem_empty _, fun w hw ↦ (hw.2 (Subsingleton.elim w u)).elim⟩
    · have hlin : IsLinearMap ℝ (fun w : E 1 ↦ w 0) := (LinearMap.proj (R := ℝ) 0).isLinear
      refine ⟨B 1 ∩ {w | w 0 < u 0}, B 1 ∩ {w | u 0 < w 0}, inter_subset_left,
        inter_subset_left, ((convex_ball _ _).inter (convex_halfSpace_lt hlin _)).isPreconnected,
        ((convex_ball _ _).inter (convex_halfSpace_gt hlin _)).isPreconnected,
        fun h ↦ lt_irrefl (u 0) h.2, fun h ↦ lt_irrefl (u 0) h.2, fun w hw ↦ ?_⟩
      have hne : w 0 ≠ u 0 := fun he ↦ hw.2 (funext fun i ↦ by
        rw [Subsingleton.elim i 0]; exact he)
      rcases hne.lt_or_gt with h | h
      · exact Or.inl ⟨hw.1, h⟩
      · exact Or.inr ⟨hw.1, h⟩
  · let e : E n ≃ₜ B n := Homeomorph.unitBall
    let u' := e.symm ⟨u, hu⟩
    have hr : 1 < Module.rank ℝ (E n) := by
      rw [rank_fin_fun]
      exact_mod_cast hn
    have hcon := (isConnected_compl_singleton_of_one_lt_rank hr u').isPreconnected.image
      (fun z ↦ (e z : E n)) (continuous_subtypeVal.comp e.continuous).continuousOn
    have heq : (fun z ↦ (e z : E n)) '' {u'}ᶜ = B n \ {u} := by
      ext w
      constructor
      · rintro ⟨z, hz, rfl⟩
        refine ⟨(e z).property, fun he ↦ hz ?_⟩
        rw [mem_singleton_iff] at he ⊢
        exact (e.symm_apply_eq.2 (Subtype.ext he).symm).symm
      · rintro ⟨hw, hwu⟩
        refine ⟨e.symm ⟨w, hw⟩, fun he ↦ hwu ?_, by simp⟩
        rw [mem_singleton_iff] at he ⊢
        have := congrArg (fun z ↦ (e z : E n)) he
        simpa [u'] using this
    rw [heq] at hcon
    exact ⟨B n \ {u}, B n \ {u}, sdiff_subset, sdiff_subset, hcon, hcon,
      fun h ↦ h.2 rfl, fun h ↦ h.2 rfl, subset_union_left⟩

/-! ### Counting branches at a point -/

/-- `x` is the marked point with index `j` of its cell. -/
def IsMarked (x : Pt) (j : ℕ) : Prop := mult x.lvl x.cell j ≠ 0 ∧ mark x.lvl j = x.pos

/-- There are `N` pairwise disjoint open sets, none closed, each made closed by adjoining `x`. -/
def Cnt (x : Pt) (N : ℕ) : Prop :=
  ∃ U : Fin N → Set Pt, Pairwise (fun i j ↦ Disjoint (U i) (U j)) ∧
    ∀ i, IsOpen (U i) ∧ ¬IsClosed (U i) ∧ IsClosed (insert x (U i))

/-- The count is preserved by homeomorphisms. -/
theorem cntHomeo (h : Pt ≃ₜ Pt) {x : Pt} {N : ℕ} (hx : Cnt x N) : Cnt (h x) N := by
  obtain ⟨U, hd, hU⟩ := hx
  refine ⟨fun i ↦ h '' U i, fun i j hij ↦ (disjoint_image_iff h.injective).2 (hd hij), fun i ↦
    ⟨h.isOpenMap _ (hU i).1, fun hc ↦ (hU i).2.1 (h.isClosed_image.1 hc), ?_⟩⟩
  rw [← image_insert_eq]
  exact h.isClosed_image.2 (hU i).2.2

/-- The cell of level `n + 1` attached as copy `i` at the marked point `j` of cell `c`. -/
def child (n c j : ℕ) (i : Fin (mult n c j)) : ℕ := (att n).symm ⟨c, j, i⟩

/-- A cell of the next level with everything attached to it. -/
def branch (n a : ℕ) : Set Pt := sector (n + 1) a (B (n + 1))

/-- The cells attached at a marked point are attached at that point. -/
theorem parentOfChild {x : Pt} {j : ℕ} (hj : IsMarked x j) (i : Fin (mult x.lvl x.cell j)) :
    parentOf x.lvl (child x.lvl x.cell j i) = x := by
  have hatt : att x.lvl (child x.lvl x.cell j i) = ⟨x.cell, j, i⟩ :=
    (att x.lvl).apply_symm_apply _
  unfold parentOf
  rw [mkEq]
  refine ⟨rfl, by rw [hatt], ?_⟩
  rw [hatt]
  exact hj.2.symm

/-- A branch is not closed. -/
theorem branchNotClosed (n a : ℕ) : ¬IsClosed (branch n a) := by
  intro h
  have hc := (closedIff _).mp h (n + 1) a
  rw [branch, preimageOwn, inter_self] at hc
  obtain ⟨u, hu⟩ := (NormedSpace.sphere_nonempty (x := (0 : E (n + 1)))).mpr
    (show (0 : ℝ) ≤ 1 from zero_le_one)
  apply Set.disjoint_left.mp sphere_disjoint_ball hu
  change u ∈ B (n + 1)
  rw [← hc.closure_eq, closure_ball _ one_ne_zero]
  exact sphere_subset_closedBall hu

/-- Adjoining the attaching point makes a branch closed. -/
theorem branchClosedInsert (n a : ℕ) : IsClosed (insert (parentOf n a) (branch n a)) := by
  rw [closedIff]
  intro m d
  by_cases h : (m, d) = (n + 1, a)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h.symm
    suffices chart (n + 1) a ⁻¹' insert (parentOf n a) (branch n a) = univ by
      rw [this]; exact isClosed_univ
    apply eq_univ_of_forall
    intro v
    by_cases hv : v ∈ B (n + 1)
    · exact Or.inr ((sectorChart _ _ _ _ _).mpr ⟨hv, rfl, hv⟩)
    exact Or.inl (chartOut hv)
  rw [insert_eq, preimage_union]
  refine (isClosed_singleton.preimage (continuousChart m d)).union ?_
  unfold branch
  rcases preimageOther _ _ _ _ _ h with e | e
  · rw [e]; exact isClosed_empty
  · rw [e]; exact isClosed_univ

/-- The branches at a marked point. -/
theorem cntLower {x : Pt} {j : ℕ} (hj : IsMarked x j) : Cnt x (mult x.lvl x.cell j) := by
  refine ⟨fun i ↦ branch x.lvl (child x.lvl x.cell j i), fun i i' hii ↦ ?_, fun i ↦
    ⟨sectorOpen _ _ isOpen_ball, branchNotClosed _ _, ?_⟩⟩
  · refine Set.disjoint_left.mpr fun y h1 h2 ↦ hii ?_
    have := (att _).symm.injective (h1.2.1.symm.trans h2.2.1)
    simpa using this
  · have := branchClosedInsert x.lvl (child x.lvl x.cell j i)
    rwa [parentOfChild hj] at this

/-- A cell attached at a point is attached at a marked index of that point. -/
theorem childMarked {x : Pt} {a : ℕ} (h : parentOf x.lvl a = x) :
    IsMarked x (att x.lvl a).2.1 ∧ (att x.lvl a).1 = x.cell := by
  unfold parentOf at h
  obtain ⟨-, hc, hp⟩ := (mkEq _ x).1 h
  revert hc hp
  generalize att x.lvl a = p
  rcases p with ⟨c, j, i⟩
  rintro hc hp
  exact ⟨⟨by rw [hc]; exact Nat.pos_iff_ne_zero.1 i.pos, hp.symm⟩, hc.symm⟩

/-- Cells of the next level are determined by cell, marked index and copy. -/
theorem attExt {n a a' : ℕ} (h1 : (att n a).1 = (att n a').1)
    (h2 : (att n a).2.1 = (att n a').2.1) (h3 : ((att n a).2.2 : ℕ) = (att n a').2.2) :
    a = a' := by
  apply (att n).injective
  revert h1 h2 h3
  generalize att n a = p
  generalize att n a' = q
  obtain ⟨c, j, i⟩ := p
  obtain ⟨c', j', i'⟩ := q
  rintro h1 h2 h3
  dsimp only at h1 h2 h3
  subst h1 h2
  rw [Fin.ext h3]

/-- The position of an ancestor lies in the open ball. -/
theorem ancMem (y : Pt) {n : ℕ} (h : n ≤ y.lvl) : res n (anc y n).coord ∈ B n := by
  have hl := lvlAnc y h
  revert hl
  generalize anc y n = z
  rintro rfl
  exact z.mem

/-- The ancestor one level lower is the attaching point of the ancestor. -/
theorem ancPred (y : Pt) {n : ℕ} (h : n + 1 ≤ y.lvl) : anc y n = up (anc y (n + 1)) := by
  unfold anc
  rw [show y.lvl - n = (y.lvl - (n + 1)) + 1 by omega, iterate_succ_apply']

/-- Counting an injection into two extra values and an initial segment. -/
theorem countBound {N m : ℕ} (ψ : Fin N → Fin 2 ⊕ ℕ) (hψ : Injective ψ)
    (hm : ∀ i a, ψ i = Sum.inr a → a < m) : N ≤ m + 2 := by
  classical
  let S : Finset (Fin 2 ⊕ ℕ) := (Finset.univ.map Embedding.inl) ∪
    ((Finset.range m).map Embedding.inr)
  have hS : Finset.univ.image ψ ⊆ S := by
    intro p hp
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hp
    rcases hi : ψ i with k | a
    · exact Finset.mem_union_left _ (Finset.mem_map_of_mem _ (Finset.mem_univ k))
    · exact Finset.mem_union_right _ (Finset.mem_map_of_mem _
        (Finset.mem_range.2 (hm i a hi)))
  have h1 := Finset.card_le_card hS
  rw [Finset.card_image_of_injective _ hψ, Finset.card_univ, Fintype.card_fin] at h1
  have h2 : S.card ≤ 2 + m := by
    refine (Finset.card_union_le _ _).trans ?_
    simp
  omega

/-- At most two more sets than branches. -/
theorem cntUpper {x : Pt} {N : ℕ} (hx : Cnt x N) :
    N ≤ 2 ∨ ∃ j, IsMarked x j ∧ N ≤ mult x.lvl x.cell j + 2 := by
  classical
  obtain ⟨U, hd, hU⟩ := hx
  obtain ⟨W₁, W₂, h1B, h2B, h1c, h2c, hu1, hu2, hcov⟩ := punct x.lvl x.pos x.mem
  let piece : Fin 2 ⊕ ℕ → Set Pt := Sum.elim
    (fun k ↦ if k = 0 then sector x.lvl x.cell W₁ else sector x.lvl x.cell W₂)
    (fun a ↦ branch x.lvl a)
  have hpc (p) : IsPreconnected (piece p) := by
    rcases p with k | a
    · by_cases hk : k = 0
      · simp only [piece, Sum.elim_inl, hk, ite_true]
        exact sectorPreconnected _ _ h1B h1c
      · simp only [piece, Sum.elim_inl, hk, ite_false]
        exact sectorPreconnected _ _ h2B h2c
    · exact sectorPreconnected _ _ subset_rfl (convex_ball _ _).isPreconnected
  have hpx (p) : x ∉ piece p := by
    rcases p with k | a
    · by_cases hk : k = 0
      · simp only [piece, Sum.elim_inl, hk, ite_true, memSectorSelf]
        exact hu1
      · simp only [piece, Sum.elim_inl, hk, ite_false, memSectorSelf]
        exact hu2
    · intro h
      have := h.1
      omega
  have hxU (i) : x ∉ U i := fun h ↦ (hU i).2.1 (by rw [← insert_eq_of_mem h]; exact (hU i).2.2)
  have hcl (i) : x ∈ closure (U i) := by
    by_contra hn
    apply (hU i).2.1
    have hs : closure (U i) ⊆ U i := fun z hz ↦
      ((closure_minimal (subset_insert x (U i)) (hU i).2.2) hz).resolve_left
        (fun he ↦ hn (he ▸ hz))
    rw [← closure_subset_iff_isClosed]
    exact hs
  have hN : sector x.lvl x.cell (B x.lvl) ∈ 𝓝 x :=
    (sectorOpen _ _ isOpen_ball).mem_nhds ((memSectorSelf x _).2 x.mem)
  have hmeet (i) : ∃ p, (piece p ∩ U i).Nonempty ∧
      ∀ a, p = Sum.inr a → parentOf x.lvl a = x := by
    obtain ⟨y, hyN, hyU⟩ := mem_closure_iff_nhds.1 (hcl i) _ hN
    have hyx : y ≠ x := fun h ↦ hxU i (h ▸ hyU)
    by_cases hz : res x.lvl (anc y x.lvl).coord = x.pos
    · have hzx : anc y x.lvl = x := eqOfPos (lvlAnc y hyN.1) hyN.2.1 hz
      have hlt : x.lvl + 1 ≤ y.lvl := by
        rcases (Nat.lt_or_eq_of_le hyN.1) with h | h
        · omega
        · exact absurd ((ancEqSelf h.symm).symm.trans hzx) hyx
      refine ⟨Sum.inr (anc y (x.lvl + 1)).cell, ⟨y, ⟨hlt, rfl, ancMem y hlt⟩, hyU⟩, ?_⟩
      rintro a ha
      cases ha
      rw [← upSucc (lvlAnc y hlt), ← ancPred y hlt, hzx]
    · have hw : res x.lvl (anc y x.lvl).coord ∈ W₁ ∪ W₂ := hcov ⟨hyN.2.2, hz⟩
      rcases hw with hw | hw
      · exact ⟨Sum.inl 0, ⟨y, by simpa [piece] using ⟨hyN.1, hyN.2.1, hw⟩, hyU⟩,
          fun _ h ↦ by cases h⟩
      · exact ⟨Sum.inl 1, ⟨y, by simpa [piece] using ⟨hyN.1, hyN.2.1, hw⟩, hyU⟩,
          fun _ h ↦ by cases h⟩
  choose φ hφ hφx using hmeet
  have hsub (i) : piece (φ i) ⊆ U i := by
    refine (hpc _).subset_left_of_subset_union (hU i).1 (hU i).2.2.isOpen_compl
      (disjoint_compl_right_iff_subset.2 (subset_insert _ _)) (fun z hz ↦ ?_) (hφ i)
    by_cases hzU : z ∈ U i
    · exact Or.inl hzU
    · refine Or.inr fun h ↦ ?_
      rcases h with h | h
      · exact hpx _ (h ▸ hz)
      · exact hzU h
  have hinj : Injective φ := by
    intro i i' he
    by_contra hne
    obtain ⟨y, hy, hyU⟩ := hφ i
    exact Set.disjoint_left.mp (hd hne) hyU (hsub i' (he ▸ hy))
  let ψ : Fin N → Fin 2 ⊕ ℕ := fun i ↦ Sum.map id (fun a ↦ ((att x.lvl a).2.2 : ℕ)) (φ i)
  have hψ : Injective ψ := by
    intro i i' he
    apply hinj
    rcases h1 : φ i with k | a <;> rcases h2 : φ i' with k' | a' <;>
      simp only [ψ, h1, h2, Sum.map_inl, Sum.map_inr, Sum.inl.injEq, Sum.inr.injEq, id,
        reduceCtorEq] at he
    · rw [he]
    · obtain ⟨m1, c1⟩ := childMarked (hφx i a h1)
      obtain ⟨m2, c2⟩ := childMarked (hφx i' a' h2)
      rw [attExt (c1.trans c2.symm) (markUnique m1.1 m2.1 (m1.2.trans m2.2.symm)) he]
  by_cases hm : ∃ i a, φ i = Sum.inr a
  · obtain ⟨i₀, a₀, h₀⟩ := hm
    obtain ⟨hmk, hc0⟩ := childMarked (hφx i₀ a₀ h₀)
    refine Or.inr ⟨_, hmk, countBound ψ hψ fun i b hb ↦ ?_⟩
    rcases h1 : φ i with k | a
    · simp [ψ, h1] at hb
    · simp only [ψ, h1, Sum.map_inr, Sum.inr.injEq] at hb
      obtain ⟨m1, c1⟩ := childMarked (hφx i a h1)
      have hj := markUnique m1.1 hmk.1 (m1.2.trans hmk.2.symm)
      rw [← hb]
      revert c1 hj
      generalize att x.lvl a = p
      rcases p with ⟨c, j, i⟩
      rintro rfl rfl
      exact i.isLt
  · push Not at hm
    have := countBound (m := 0) ψ hψ fun i a ha ↦ by
      rcases h1 : φ i with k | b
      · simp [ψ, h1] at ha
      · exact (hm i b h1).elim
    exact Or.inl (by simpa using this)

/-! ### Rigidity -/

/-- Every autohomeomorphism fixes every marked point. -/
theorem fixMarked (h : Pt ≃ₜ Pt) {x : Pt} {j : ℕ} (hj : IsMarked x j) : h x = x := by
  obtain ⟨m, hm⟩ := multFour hj.1
  rcases cntUpper (cntHomeo h (cntLower hj)) with hle | ⟨j', hj', hle⟩
  · omega
  obtain ⟨m', hm'⟩ := multFour hj'.1
  have hback := cntHomeo h.symm (cntLower hj')
  rw [h.symm_apply_apply] at hback
  rcases cntUpper hback with hle' | ⟨j'', hj'', hle'⟩
  · omega
  obtain rfl : j'' = j := markUnique hj''.1 hj.1 (hj''.2.trans hj.2.symm)
  have heq : mult (h x).lvl (h x).cell j' = mult x.lvl x.cell j'' := by omega
  obtain ⟨hl, hc, hjj⟩ := multInj hj'.1 hj''.1 heq
  have hp := hj'.2
  unfold Pt.pos at hp
  rw [hl] at hp
  exact eqOfPos hl hc (hp.symm.trans (hjj ▸ hj''.2))

/-- The marked points. -/
def marked : Set Pt := {x | ∃ j, IsMarked x j}

/-- The marked points are dense. -/
theorem markedDense : Dense marked := by
  refine dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_
  have hO : IsOpen (chart x.lvl x.cell ⁻¹' U ∩ B x.lvl) :=
    ((openIff U).1 hU _ _).inter isOpen_ball
  have hxO : x.pos ∈ chart x.lvl x.cell ⁻¹' U ∩ B x.lvl :=
    ⟨by rw [mem_preimage, chartIn (v := x.pos) x.mem, mkSelf]; exact hx, x.mem⟩
  obtain ⟨_, ⟨hjU, hjB⟩, j, rfl⟩ := mem_closure_iff.1 (markDense _ x.mem) _ hO hxO
  obtain ⟨j', hj', he⟩ := existsFirst x.lvl x.cell j
  refine ⟨chart x.lvl x.cell (mark x.lvl j), hjU, j', ?_⟩
  rw [chartIn hjB]
  exact ⟨hj', by rw [mkPos]; exact he⟩

/-- There are countably many marked points. -/
theorem markedCountable : marked.Countable := by
  refine (countable_range fun p : ℕ × ℕ × ℕ ↦ chart p.1 p.2.1 (mark p.1 p.2.2)).mono ?_
  rintro x ⟨j, hj⟩
  refine ⟨(x.lvl, x.cell, j), ?_⟩
  dsimp only
  rw [hj.2, chartIn (v := x.pos) x.mem, mkSelf]

/-- The complex is rigid. -/
theorem rigidSpace : RigidSpace Pt := by
  refine ⟨fun h ↦ ?_⟩
  have := Continuous.ext_on markedDense h.continuous continuous_id
    fun x ⟨_, hj⟩ ↦ fixMarked h hj
  exact Homeomorph.ext fun x ↦ congrFun this x

/-- The complex is uncountable. -/
theorem notCountable : ¬(univ : Set Pt).Countable := by
  intro hc
  have : Countable Pt := countable_univ_iff.1 hc
  have hmem (t : Ioo (-1 : ℝ) 1) : (fun _ ↦ (t : ℝ) : E 1) ∈ B 1 := by
    rw [mem_ball, dist_zero_right, pi_norm_lt_iff one_pos]
    intro
    rw [Real.norm_eq_abs, abs_lt]
    exact t.property
  let g : Ioo (-1 : ℝ) 1 → Pt := fun t ↦ mk 1 0 _ (hmem t)
  have hg : Injective g := by
    intro t t' he
    have := congrArg (fun x : Pt ↦ x.coord 0) he
    exact Subtype.ext (by simpa [g, mk, ext] using this)
  have : Countable (Ioo (-1 : ℝ) 1) := hg.countable
  have h := Cardinal.mk_le_aleph0 (α := Ioo (-1 : ℝ) 1)
  rw [Cardinal.mk_Ioo_real (by norm_num)] at h
  exact absurd h (not_le.2 Cardinal.aleph0_lt_continuum)

/-- The complex is not countable dense homogeneous. -/
theorem notCountableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace Pt := by
  rintro ⟨hc⟩
  obtain ⟨x, hx⟩ : ∃ x, x ∉ marked := by
    by_contra! h
    exact notCountable (markedCountable.mono fun x _ ↦ h x)
  obtain ⟨h, hh⟩ := hc marked (insert x marked) markedCountable markedDense
    (markedCountable.insert x) (markedDense.mono (subset_insert _ _))
  have hid : (Homeomorph.refl Pt : Pt → Pt) = id := rfl
  rw [rigidSpace.out h, hid, image_id] at hh
  exact hx (hh ▸ mem_insert x marked)

end TopologyByExample.SeparableRigidCW

end

end _Consolidated_016
