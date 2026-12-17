/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.MonotoneContinuity
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.WheelWithoutHub
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.SparseTwin003

/-!
# `TopologyByExample.Spaces.TinyBundle009`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.LongLexicographicOrder
section _Consolidated_001

/-!
# A long lexicographic sum of pathless continua

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open Prod.Lex

namespace TopologyByExample

/-- The lexicographic Hilbert cube with its greatest point removed. -/
def LongLexicographicBlock : Type := Iio (⊤ : LexicographicHilbertCube)

namespace LongLexicographicBlock

instance : Coe LongLexicographicBlock LexicographicHilbertCube := ⟨Subtype.val⟩

noncomputable instance : LinearOrder LongLexicographicBlock :=
  inferInstanceAs (LinearOrder (Iio (⊤ : LexicographicHilbertCube)))

/-- The least point of a block. -/
noncomputable instance : OrderBot LongLexicographicBlock where
  bot := ⟨(⊥ : LexicographicHilbertCube),
    show (⊥ : LexicographicHilbertCube) < ⊤ from bot_lt_top⟩
  bot_le _ := show (⊥ : LexicographicHilbertCube) ≤ _ from bot_le

instance : DenselyOrdered LongLexicographicBlock :=
  inferInstanceAs (DenselyOrdered (Iio (⊤ : LexicographicHilbertCube)))

instance : NoMaxOrder LongLexicographicBlock :=
  inferInstanceAs (NoMaxOrder (Iio (⊤ : LexicographicHilbertCube)))

end LongLexicographicBlock

/-- The long lexicographic sum, including its first point. -/
def LongLexicographicRay := OmegaOne ×ₗ LongLexicographicBlock

namespace LongLexicographicRay

noncomputable instance : LinearOrder LongLexicographicRay :=
  inferInstanceAs (LinearOrder (OmegaOne ×ₗ LongLexicographicBlock))

/-- The topology of the long sum is its order topology. -/
noncomputable instance instTopologicalSpace : TopologicalSpace LongLexicographicRay :=
  Preorder.topology _

instance : OrderTopology LongLexicographicRay := ⟨rfl⟩

/-- The minimum of the half-open block. -/
noncomputable def blockMin : LongLexicographicBlock := ⊥

/-- The minimum of a block is below every point of that block. -/
theorem blockMin_le (t : LongLexicographicBlock) : blockMin ≤ t := bot_le

noncomputable instance : OrderBot LongLexicographicRay where
  bot := toLex (⊥, blockMin)
  bot_le _ := toLex_le_toLex'.2 ⟨bot_le, fun _ => blockMin_le _⟩

instance : NoMaxOrder LongLexicographicRay :=
  inferInstanceAs (NoMaxOrder (OmegaOne ×ₗ LongLexicographicBlock))

instance : DenselyOrdered LongLexicographicRay :=
  inferInstanceAs (DenselyOrdered (OmegaOne ×ₗ LongLexicographicBlock))

/-- Every nonempty bounded subset has a least upper bound. -/
theorem exists_isLUB (s : Set LongLexicographicRay) (hs : s.Nonempty) (hb : BddAbove s) :
    ∃ x, IsLUB s x := by
  set A : Set OmegaOne := (fun p : LongLexicographicRay ↦ (ofLex p).1) '' s
  have hAne : A.Nonempty := hs.image _
  have hAb : BddAbove A := by
    obtain ⟨u, hu⟩ := hb
    exact ⟨(ofLex u).1, by rintro _ ⟨p, hp, rfl⟩; exact monotone_fst _ _ (hu hp)⟩
  set a := sSup A
  have hle (p) (hp : p ∈ s) : (ofLex p).1 ≤ a := le_csSup hAb ⟨p, hp, rfl⟩
  have hge (v : LongLexicographicRay) (hv : v ∈ upperBounds s) : a ≤ (ofLex v).1 :=
    csSup_le hAne (by rintro _ ⟨p, hp, rfl⟩; exact monotone_fst _ _ (hv hp))
  by_cases haA : a ∈ A
  · set T : Set LexicographicHilbertCube :=
      {r | ∃ p ∈ s, (ofLex p).1 = a ∧ ((ofLex p).2 : LexicographicHilbertCube) = r}
    obtain ⟨p₀, hp₀, hp₀a⟩ := haA
    have hTne : T.Nonempty := ⟨_, p₀, hp₀, hp₀a, rfl⟩
    have hTb : BddAbove T := ⟨⊤, by rintro _ ⟨p, -, -, rfl⟩; exact (ofLex p).2.property.le⟩
    have hτ1 : sSup T ≤ ⊤ :=
      csSup_le hTne (by rintro _ ⟨p, -, -, rfl⟩; exact (ofLex p).2.property.le)
    -- an upper bound with first coordinate `a` has second coordinate at least `sup T`
    have hτv (w : LongLexicographicBlock) (hv : toLex (a, w) ∈ upperBounds s) : sSup T ≤ w := by
      refine csSup_le hTne ?_
      rintro _ ⟨p, hp, hpa, rfl⟩
      obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
      rcases toLex_le_toLex.1 (hv hp) with h | ⟨-, h⟩
      · exact absurd hpa h.ne
      · exact h
    rcases hτ1.lt_or_eq with hτ1 | hτ1
    · refine ⟨toLex (a, ⟨sSup T, hτ1⟩), fun p hp ↦ ?_, fun v hv ↦ ?_⟩
      · obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
        rcases (hle _ hp).lt_or_eq with h | h
        · exact toLex_le_toLex.2 (Or.inl h)
        · exact toLex_le_toLex.2 (Or.inr ⟨h, le_csSup hTb ⟨_, hp, h, rfl⟩⟩)
      · obtain ⟨⟨y, w⟩, rfl⟩ := toLex.surjective v
        rcases (hge _ hv).lt_or_eq with h | h
        · exact toLex_le_toLex.2 (Or.inl h)
        · change a = y at h
          subst h
          exact toLex_le_toLex.2 (Or.inr ⟨rfl, hτv w hv⟩)
    · refine ⟨toLex (Order.succ a, blockMin), fun p hp ↦ ?_, fun v hv ↦ ?_⟩
      · obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
        exact toLex_le_toLex.2 (Or.inl ((hle _ hp).trans_lt (Order.lt_succ a)))
      · obtain ⟨⟨y, w⟩, rfl⟩ := toLex.surjective v
        rcases (hge _ hv).lt_or_eq with h | h
        · exact toLex_le_toLex'.2 ⟨Order.succ_le_of_lt h, fun _ ↦ blockMin_le w⟩
        · change a = y at h
          subst h
          exact absurd (hτv w hv) (not_le.2 (by rw [hτ1]; exact w.property))
  · refine ⟨toLex (a, blockMin), fun p hp ↦ ?_, fun v hv ↦ ?_⟩
    · obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
      refine toLex_le_toLex.2 (Or.inl ((hle _ hp).lt_of_ne ?_))
      rintro rfl
      exact haA ⟨_, hp, rfl⟩
    · obtain ⟨⟨y, w⟩, rfl⟩ := toLex.surjective v
      exact toLex_le_toLex'.2 ⟨hge _ hv, fun _ ↦ blockMin_le w⟩

/-- The long ray is a conditionally complete linear order with a least element. -/
noncomputable instance instConditionallyCompleteLinearOrderBot :
    ConditionallyCompleteLinearOrderBot LongLexicographicRay :=
  conditionallyCompleteLinearOrderBotOfExistsIsLUB LongLexicographicRay exists_isLUB


/-- Every countable subset of the long sum is bounded above. -/
theorem bddAbove_of_countable {s : Set LongLexicographicRay} (hs : s.Countable) : BddAbove s := by
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable
    (hs.image fun p : LongLexicographicRay => (ofLex p).1)
  refine ⟨toLex (Order.succ c, blockMin), fun p hp => ?_⟩
  exact toLex_le_toLex.2 (Or.inl ((hc ⟨_, hp, rfl⟩).trans_lt (Order.lt_succ c)))

/-- The closure of each countable subset of the long sum is compact. -/
theorem omegaBounded : ∀ s : Set LongLexicographicRay, s.Countable → IsCompact (closure s) :=
  omegaBounded_of_countable_bddAbove fun _ => bddAbove_of_countable

instance : ConnectedSpace LongLexicographicRay where
  toNonempty := inferInstance

instance : LocallyConnectedSpace LongLexicographicRay := locallyConnectedSpace_of_orderTopology

/-- The long sum is weakly locally compact: its closed intervals are compact. -/
instance instWeaklyLocallyCompactSpace : WeaklyLocallyCompactSpace LongLexicographicRay :=
  weaklyLocallyCompactSpace_of_compactIccSpace

/-- The long sum is countably compact, since the closure of each countable set is compact. -/
instance instCountablyCompactSpace : CountablyCompactSpace LongLexicographicRay :=
  countablyCompactSpace_of_omegaBounded omegaBounded

/-- The long sum is sequentially compact, being countably compact and linearly ordered. -/
instance instSeqCompactSpace : SeqCompactSpace LongLexicographicRay :=
  seqCompactSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩

end LongLexicographicRay

/-- The long sum with a final endpoint adjoined. -/
def LongLexicographicClosedRay := WithTop LongLexicographicRay

namespace LongLexicographicClosedRay

noncomputable instance : CompleteLinearOrder LongLexicographicClosedRay :=
  inferInstanceAs (CompleteLinearOrder (WithTop LongLexicographicRay))

noncomputable instance : TopologicalSpace LongLexicographicClosedRay := Preorder.topology _

instance : OrderTopology LongLexicographicClosedRay := ⟨rfl⟩

instance : DenselyOrdered LongLexicographicClosedRay :=
  inferInstanceAs (DenselyOrdered (WithTop LongLexicographicRay))

instance : CompactSpace LongLexicographicClosedRay := inferInstance

instance : ConnectedSpace LongLexicographicClosedRay where
  toNonempty := inferInstance

instance : LocallyConnectedSpace LongLexicographicClosedRay :=
  locallyConnectedSpace_of_orderTopology

/-- The extended sum is sequentially compact, being compact and linearly ordered. -/
instance instSeqCompactSpace : SeqCompactSpace LongLexicographicClosedRay :=
  seqCompactSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩

/-- The final point `⊤` of the extended sum has no countable neighbourhood base. Otherwise some
sequence would tend to `⊤` from below, so it would eventually lie in the long sum. The countably
many terms in the long sum have an upper bound `b` there, yet the sequence would eventually enter
the neighbourhood `(b, ⊤]` of `⊤`. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology LongLexicographicClosedRay := by
  intro _
  have : (𝓝[<] (⊤ : LongLexicographicClosedRay)).NeBot :=
    nhdsLT_neBot_of_exists_lt ⟨((⊥ : LongLexicographicRay) : WithTop _), WithTop.coe_lt_top _⟩
  obtain ⟨x, hx⟩ := exists_seq_tendsto (𝓝[<] (⊤ : LongLexicographicClosedRay))
  obtain ⟨b, hb⟩ := LongLexicographicRay.bddAbove_of_countable
    ((countable_range x).preimage (WithTop.coe_injective (α := LongLexicographicRay)))
  have hb' : Ioi ((b : WithTop LongLexicographicRay) : LongLexicographicClosedRay) ∈
      𝓝[<] (⊤ : LongLexicographicClosedRay) :=
    mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds (WithTop.coe_lt_top b))
  obtain ⟨n, h₁, h₂⟩ :=
    ((hx.eventually_mem hb').and (hx.eventually_mem self_mem_nhdsWithin)).exists
  obtain ⟨p, hp⟩ := WithTop.ne_top_iff_exists.1 (ne_of_lt (mem_Iio.1 h₂))
  have hpb : p ≤ b := hb (show (p : WithTop LongLexicographicRay) ∈ range x from ⟨n, hp.symm⟩)
  have hbp : (b : WithTop LongLexicographicRay) < p := hp ▸ h₁
  exact (WithTop.coe_lt_coe.1 hbp).not_ge hpb

end LongLexicographicClosedRay
end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.WheelAdditionalProperties
section _Consolidated_002

/-!
# Additional properties of the wheel without its hub

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.WheelWithoutHub

/-- An inner segment of the positive real spoke. -/
noncomputable def innerSpoke : Set WheelWithoutHub := radialInterval 1 0 (1 / 2)

/-- The inner spoke is path connected. -/
theorem isPathConnected_innerSpoke : IsPathConnected innerSpoke := by
  let f : Ioo (0 : ℝ) (1 / 2) → WheelWithoutHub := fun r ↦
    radius (1 : Circle) ⟨r, r.property.1, by linarith [r.property.2]⟩
  have hf : Continuous f := (continuous_radius 1).comp (continuous_subtypeVal.subtype_mk _)
  have he : f '' Set.univ = innerSpoke := by
    ext z
    constructor
    · rintro ⟨r, _, rfl⟩
      exact ⟨r, r.property.1, r.property.2, rfl⟩
    · rintro ⟨r, hr, hrh, he⟩
      refine ⟨⟨r, hr, hrh⟩, mem_univ _, ?_⟩
      exact val_injective he.symm
  let : PathConnectedSpace (Ioo (0 : ℝ) (1 / 2)) :=
    isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Ioo (0 : ℝ) (1 / 2)).isPathConnected ⟨1 / 4, by norm_num⟩)
  rw [← he]
  exact isPathConnected_univ.image hf

/-- The rim is disjoint from the inner spoke. -/
theorem rim_mem_compl_innerSpoke (u : Circle) : rim u ∈ innerSpokeᶜ := by
  rintro ⟨r, hr, hrh, he⟩
  have hn := congrArg norm he
  have h1 : ‖val (rim u)‖ = 1 := by simp [rim, radius, val]
  rw [h1, norm_smul, Real.norm_eq_abs, abs_of_pos hr, norm_one, mul_one] at hn
  linarith

/-- Moving outward along a radius stays outside the inner spoke if it starts outside. -/
theorem joinedIn_compl_innerSpoke_rim {z : WheelWithoutHub} (hz : z ∈ innerSpokeᶜ) :
    JoinedIn innerSpokeᶜ z (rim (direction z)) := by
  let J := Icc ‖val z‖ (1 : ℝ)
  let f : J → WheelWithoutHub := fun r ↦
    radius (direction z) ⟨r, lt_of_lt_of_le z.property.1 r.property.1, r.property.2⟩
  have hf : Continuous f := (continuous_radius _).comp (continuous_subtypeVal.subtype_mk _)
  let : PathConnectedSpace J := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc ‖val z‖ (1 : ℝ)).isPathConnected ⟨1, z.property.2, le_rfl⟩)
  let p : J := ⟨‖val z‖, le_rfl, z.property.2⟩
  let q : J := ⟨1, z.property.2, le_rfl⟩
  have hj := (joinedIn_univ.mpr (PathConnectedSpace.joined p q)).map hf.continuousOn
  have hsub : f '' Set.univ ⊆ innerSpokeᶜ := by
    rintro _ ⟨r, _, rfl⟩ ⟨s, hs, hsh, he⟩
    have hEq : (r : ℝ) • (direction z : ℂ) = s • (1 : ℂ) := he
    obtain ⟨hrs, hdir⟩ := radial_unique (by simp) (by simp)
      (lt_of_lt_of_le z.property.1 r.property.1) hs hEq
    apply hz
    refine ⟨‖val z‖, z.property.1, ?_, ?_⟩
    · linarith [r.property.1]
    · have hrec := congrArg val (radius_direction z)
      change ‖val z‖ • (direction z : ℂ) = val z at hrec
      rw [hdir] at hrec
      exact hrec.symm
  have h := hj.mono hsub
  simpa only [f, p, q, radius_direction, rim] using h

/-- The complement of the inner spoke is path connected through the rim. -/
theorem isPathConnected_compl_innerSpoke : IsPathConnected innerSpokeᶜ := by
  refine ⟨rim 1, rim_mem_compl_innerSpoke 1, fun z hz ↦ ?_⟩
  have hj := (joinedIn_univ.mpr (PathConnectedSpace.joined (1 : Circle) (direction z))).map
    continuous_rim.continuousOn
  have hsub : rim '' Set.univ ⊆ innerSpokeᶜ := by
    rintro _ ⟨u, _, rfl⟩; exact rim_mem_compl_innerSpoke u
  exact (hj.mono hsub).trans (joinedIn_compl_innerSpoke_rim hz).symm

/-- The wheel partitions into two nondegenerate connected sets, so it is not biconnected. -/
theorem not_biconnectedSpace : ¬ BiconnectedSpace WheelWithoutHub := by
  apply not_biconnectedSpace_of_partition
    isPathConnected_innerSpoke.isConnected.isPreconnected
    isPathConnected_compl_innerSpoke.isConnected.isPreconnected
    disjoint_compl_right (union_compl_self _)
  · intro h
    let x := ofInterval ⟨1 / 4, by norm_num⟩
    let y := ofInterval ⟨1 / 3, by norm_num⟩
    have hx : x ∈ innerSpoke := ⟨1 / 4, by norm_num, by norm_num, by simp [x, ofInterval, val]⟩
    have hy : y ∈ innerSpoke := ⟨1 / 3, by norm_num, by norm_num, by simp [y, ofInterval, val]⟩
    have he := congrArg (fun z ↦ (val z).re) (h hx hy)
    norm_num [x, y, ofInterval, val] at he
  · intro h
    have he := congrArg val (h (rim_mem_compl_innerSpoke 1) (rim_mem_compl_innerSpoke (-1)))
    norm_num [rim, radius, val] at he

/-- The wheel has no dispersion point. -/
theorem not_hasDispersionPoint : ¬ HasDispersionPoint WheelWithoutHub := by
  intro h
  exact not_biconnectedSpace inferInstance

/-- Radial parametrisations are injective. -/
theorem radius_injective (u : Circle) : Function.Injective (radius u) := by
  intro r s he
  have hn := congrArg (fun z ↦ ‖val z‖) he
  apply Subtype.ext
  simpa only [radius, val, norm_smul, Real.norm_eq_abs, abs_of_pos r.property.1,
    abs_of_pos s.property.1, Circle.norm_coe, mul_one] using hn

/-- A point of norm one is its own rim point. -/
theorem eq_rim_of_norm_eq_one {z : WheelWithoutHub} (hz : ‖val z‖ = 1) :
    z = rim (direction z) := by
  apply val_injective
  have he := congrArg val (radius_direction z)
  change ‖val z‖ • (direction z : ℂ) = val z at he
  rw [hz, one_smul] at he
  change val z = (1 : ℝ) • (direction z : ℂ)
  rw [one_smul]
  exact he.symm

/-- The direction of a rim point is its circle coordinate. -/
theorem direction_rim (u : Circle) : direction (rim u) = u := direction_radius u _

/-- The rim inclusion is injective. -/
theorem rim_injective : Function.Injective rim := by
  intro u v he
  simpa only [direction_rim] using congrArg direction he

/-- Distinct points on the same radius can be joined by an injective radial path. -/
theorem exists_injective_radial_path {x y : WheelWithoutHub}
    (hdir : direction x = direction y) (hxy : x ≠ y) :
    ∃ p : Path x y, Function.Injective p ∧ ∀ t, direction (p t) = direction x := by
  let r : Ioc (0 : ℝ) 1 := ⟨‖val x‖, x.property⟩
  let s : Ioc (0 : ℝ) 1 := ⟨‖val y‖, y.property⟩
  have hrx : radius (direction x) r = x := radius_direction x
  have hsy : radius (direction x) s = y := by rw [hdir]; exact radius_direction y
  have hrs : r ≠ s := fun he ↦ hxy (by rw [← hrx, ← hsy, he])
  let : InjectivelyPathConnectedSpace (Ioc (0 : ℝ) 1) := injectivelyPathConnectedSpace_of_convex
      (convex_Ioc (0 : ℝ) 1)
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path r s hrs
  let q : Path x y := (p.map (continuous_radius (direction x))).cast hrx.symm hsy.symm
  refine ⟨q, (radius_injective _).comp hp, fun t ↦ ?_⟩
  exact direction_radius _ _

/-- Every pair of distinct wheel points can be joined by an injective path. -/
instance : InjectivelyPathConnectedSpace WheelWithoutHub := by
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hdir : direction x = direction y
  · obtain ⟨p, hp, _⟩ := exists_injective_radial_path hdir hxy
    exact ⟨p, hp⟩
  obtain ⟨c, hc⟩ := InjectivelyPathConnectedSpace.exists_injective_path (direction x)
      (direction y) hdir
  let q : Path (rim (direction x)) (rim (direction y)) := c.map continuous_rim
  have hq : Function.Injective q := rim_injective.comp hc
  have hqrim : ∀ t, ‖val (q t)‖ = 1 := by
    intro t
    change ‖val (rim (c t))‖ = 1
    simp [rim, radius, val]
  have hk : ∃ k : Path x (rim (direction y)), Function.Injective k ∧
      ∀ t, direction (k t) = direction x ∨ ‖val (k t)‖ = 1 := by
    by_cases hx : ‖val x‖ = 1
    · refine ⟨q.cast (eq_rim_of_norm_eq_one hx) rfl, hq, fun t ↦ Or.inr (hqrim t)⟩
    · have hxne : x ≠ rim (direction x) := by
        intro he
        apply hx
        rw [he]
        simp [rim, radius, val]
      obtain ⟨p, hp, hpdir⟩ := exists_injective_radial_path (direction_rim _).symm hxne
      have hmeet : ∀ s t, p s = q t → s = 1 ∧ t = 0 := by
        intro s t he
        have hnorm : ‖val (p s)‖ = 1 := he ▸ hqrim t
        have hps : p s = rim (direction x) := by
          rw [eq_rim_of_norm_eq_one hnorm, hpdir s]
        exact ⟨hp (hps.trans p.target.symm), hq (he.symm.trans (hps.trans q.source.symm))⟩
      refine ⟨p.trans q, injective_path_trans p q hp hq hmeet, fun t ↦ ?_⟩
      rw [Path.trans_apply]
      split_ifs
      · exact Or.inl (hpdir _)
      · exact Or.inr (hqrim _)
  obtain ⟨k, hk, hkind⟩ := hk
  by_cases hy : ‖val y‖ = 1
  · exact ⟨k.cast rfl (eq_rim_of_norm_eq_one hy), hk⟩
  have hyne : rim (direction y) ≠ y := by
    intro he
    apply hy
    rw [← he]
    simp [rim, radius, val]
  obtain ⟨p, hp, hpdir⟩ := exists_injective_radial_path (direction_rim _) hyne
  have hpdir' : ∀ t, direction (p t) = direction y := by
    intro t
    rw [hpdir t, direction_rim]
  have hmeet : ∀ s t, k s = p t → s = 1 ∧ t = 0 := by
    intro s t he
    have hnorm : ‖val (k s)‖ = 1 := by
      rcases hkind s with hd | hn
      · exact (hdir (hd.symm.trans ((congrArg direction he).trans (hpdir' t)))).elim
      · exact hn
    have hpt : p t = rim (direction y) := by
      have hn : ‖val (p t)‖ = 1 := he ▸ hnorm
      rw [eq_rim_of_norm_eq_one hn, hpdir' t]
    exact ⟨hk (he.trans (hpt.trans k.target.symm)), hp (hpt.trans p.source.symm)⟩
  exact ⟨k.trans p, injective_path_trans k p hk hp hmeet⟩

/-- Collars over arc-connected parts of the rim are arc connected. -/
theorem injectivelyPathConnectedSpace_collar {a : ℝ} (ha : 0 ≤ a) (ha1 : a < 1)
    {V : Set Circle} [InjectivelyPathConnectedSpace V] : InjectivelyPathConnectedSpace (collar a V)
        := by
  let d : collar a V → V := fun x ↦ ⟨direction x.val, x.property.2⟩
  have hmem : ∀ u ∈ V, rim u ∈ collar a V := by
    intro u hu
    exact ⟨by simpa [rim, radius, val] using ha1, by simpa [direction_rim] using hu⟩
  let e : V → collar a V := fun u ↦ ⟨rim u, hmem u u.property⟩
  apply injectivelyPathConnectedSpace_of_section d e
    ((continuous_rim.comp continuous_subtypeVal).subtype_mk _)
  · intro u
    exact Subtype.ext (direction_rim u)
  · intro x y hdir hxy
    have hd : direction x.val = direction y.val := congrArg Subtype.val hdir
    let f : Ioc a (1 : ℝ) → collar a V := fun r ↦
      ⟨radiusTail (direction x.val) a ha r, by
        constructor
        · change a < ‖(r : ℝ) • (direction x.val : ℂ)‖
          simpa only [norm_smul, Real.norm_eq_abs,
            abs_of_pos (lt_of_le_of_lt ha r.property.1), Circle.norm_coe, mul_one]
            using r.property.1
        · change direction (radius (direction x.val) _) ∈ V
          rw [direction_radius]
          exact x.property.2⟩
    have hf : Continuous f := (continuous_radiusTail _ a ha).subtype_mk _
    have hfi : Function.Injective f := by
      intro r s h
      have he := radius_injective (direction x.val) (congrArg Subtype.val h)
      exact Subtype.ext (congrArg (fun r : Ioc (0 : ℝ) 1 ↦ (r : ℝ)) he)
    let r : Ioc a (1 : ℝ) := ⟨‖val x.val‖, x.property.1, x.val.property.2⟩
    let s : Ioc a (1 : ℝ) := ⟨‖val y.val‖, y.property.1, y.val.property.2⟩
    have hfr : f r = x := Subtype.ext (radius_direction x.val)
    have hfs : f s = y := by
      apply Subtype.ext
      change radius (direction x.val) _ = y.val
      rw [hd]
      exact radius_direction y.val
    let : InjectivelyPathConnectedSpace (Ioc a (1 : ℝ)) := injectivelyPathConnectedSpace_of_convex
        (convex_Ioc a 1)
    obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path r s
      (fun h ↦ hxy (hfr.symm.trans ((congrArg f h).trans hfs)))
    let q : Path x y := (p.map hf).cast hfr.symm hfs.symm
    refine ⟨q, hfi.comp hp, fun t ↦ ?_⟩
    apply Subtype.ext
    change direction (radius (direction x.val) _) = direction x.val
    exact direction_radius _ _

/-- Interior points have arbitrarily small open arc-connected radial neighborhoods. -/
theorem exists_injectivelyPathConnected_nhds_interior {z : WheelWithoutHub} (hz : ‖val z‖ < 1)
    {U : Set WheelWithoutHub} (hU : IsOpen U) (hzU : z ∈ U) :
    ∃ W : Set WheelWithoutHub, IsOpen W ∧ z ∈ W ∧ W ⊆ U ∧ InjectivelyPathConnectedSpace W := by
  let r : Ioo (0 : ℝ) 1 := ⟨‖val z‖, z.property.1, hz⟩
  have he : radiusOpen (direction z) r = z := radius_direction z
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  let : LocallyInjectivelyPathConnectedSpace (Ioo (0 : ℝ) 1)
      := locallyInjectivelyPathConnectedSpace_open isOpen_Ioo
  obtain ⟨W, hWo, hrW, hWU, hWa⟩ := LocallyInjectivelyPathConnectedSpace.exists_open r
    (radiusOpen (direction z) ⁻¹' U) (hU.preimage (continuous_radiusOpen _))
    (by change radiusOpen (direction z) r ∈ U; rw [he]; exact hzU)
  let : InjectivelyPathConnectedSpace W := hWa
  have hinj : Function.Injective (radiusOpen (direction z)) := by
    intro x y h
    exact Subtype.ext (congrArg (fun r : Ioc (0 : ℝ) 1 ↦ (r : ℝ)) (radius_injective _ h))
  exact ⟨radiusOpen (direction z) '' W, isOpenMap_radiusOpen _ W hWo, ⟨r, hrW, he⟩,
    image_subset_iff.mpr hWU, injectivelyPathConnectedSpace_image (continuous_radiusOpen _) hinj W⟩

/-- Rim points have arbitrarily small open arc-connected collars. -/
theorem exists_injectivelyPathConnected_nhds_rim {z : WheelWithoutHub} (hz : ‖val z‖ = 1)
    {U : Set WheelWithoutHub} (hU : IsOpen U) (hzU : z ∈ U) :
    ∃ W : Set WheelWithoutHub, IsOpen W ∧ z ∈ W ∧ W ⊆ U ∧ InjectivelyPathConnectedSpace W := by
  obtain ⟨O, hO, hzO, hOU⟩ := exists_euclidean_nhds_of_rim hU z hz hzU
  obtain ⟨ε, hε, hεO⟩ := Metric.isOpen_iff.mp hO (val z) hzO
  obtain ⟨V, hVo, hzV, hVB, hVa⟩ := LocallyInjectivelyPathConnectedSpace.exists_open (direction z)
    (Metric.ball (direction z) (ε / 2)) Metric.isOpen_ball
    (Metric.mem_ball_self (by positivity))
  let : InjectivelyPathConnectedSpace V := hVa
  let a : ℝ := max 0 (1 - ε / 2)
  have ha : 0 ≤ a := le_max_left _ _
  have ha1 : a < 1 := max_lt_iff.mpr ⟨by norm_num, by linarith⟩
  have haε : 1 - ε / 2 ≤ a := le_max_right _ _
  refine ⟨collar a V, isOpen_collar hVo, ⟨by rw [hz]; exact ha1, hzV⟩,
    ?_, injectivelyPathConnectedSpace_collar ha ha1⟩
  intro w hw
  apply hOU
  apply hεO
  have hwε : 1 - ‖val w‖ < ε / 2 := by linarith [hw.1]
  have hd : dist (direction w : ℂ) (direction z : ℂ) < ε / 2 := hVB hw.2
  have hzw : val z = (direction z : ℂ) := by
    have he := congrArg val (radius_direction z)
    change ‖val z‖ • (direction z : ℂ) = val z at he
    simpa only [hz, one_smul] using he.symm
  have hwd : dist (val w) (direction w : ℂ) = 1 - ‖val w‖ := by
    rw [dist_eq_norm]
    have he := congrArg val (radius_direction w)
    change ‖val w‖ • (direction w : ℂ) = val w at he
    have hsub : val w - (direction w : ℂ) = (‖val w‖ - 1) • (direction w : ℂ) := by
      rw [sub_smul, one_smul, he]
    rw [hsub, norm_smul, Real.norm_eq_abs, Circle.norm_coe, mul_one,
      abs_of_nonpos (sub_nonpos.mpr (show ‖val w‖ ≤ 1 from w.property.2))]
    ring
  change dist (val w) (val z) < ε
  rw [hzw]
  have ht := dist_triangle (val w) (direction w : ℂ) (direction z : ℂ)
  rw [hwd] at ht
  linarith

/-- Radial intervals and arc-connected collars give local arc connectedness. -/
instance : LocallyInjectivelyPathConnectedSpace WheelWithoutHub := by
  refine ⟨fun z U hU hzU ↦ ?_⟩
  by_cases hz : ‖val z‖ = 1
  · exact exists_injectivelyPathConnected_nhds_rim hz hU hzU
  · exact exists_injectivelyPathConnected_nhds_interior (lt_of_le_of_ne z.property.2 hz) hU hzU

end TopologyByExample.WheelWithoutHub
end

end _Consolidated_002
