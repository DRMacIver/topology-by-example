/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingStripCocompact
public import TopologyByExample.Spaces.EscapeBase
public import TopologyByExample.Spaces.LeafBundle021

/-!
# A strip with one height removed in each fibre

Equip the horizontal factor with the cocompact topology and the heights
with the lower-ray topology. Deleting a single height from each fibre
reflects inclusions of open sets, giving core compactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Escaping.Base

variable (b : Base)

/-- The horizontal factor with the cocompact topology. -/
abbrev Horizontal := @Dual I b.t b.t2

/-- Identification of the original index set with the horizontal factor. -/
def encode : I ≃ b.Horizontal := @Dual.wrap I b.t b.t2

/-- The lower-ray strip omitting one point in each fibre. -/
abbrev Strip := {p : b.Horizontal × LowerOpenUnit // p.2.val ≠ b.d (b.encode.symm p.1)}

/-- The ordinal coordinate of a point. -/
def proj (p : b.Strip) : I := b.encode.symm p.val.1

/-- The real height of a point. -/
def ht (p : b.Strip) : ℝ := p.val.2.val.val

/-- An ordinal paired with an allowed height. -/
def pair (x : I) (s : Height) (h : s ≠ b.d x) : b.Strip := ⟨(b.encode x, ⟨s⟩), h⟩

/-- The original topology is locally compact. -/
theorem locallyCompact : @LocallyCompactSpace I b.t := by
  let := b.t
  have := b.t2
  have : WeaklyLocallyCompactSpace I :=
    ⟨fun x ↦ ⟨_, b.cpt x, (b.op x).mem_nhds (b.mem x)⟩⟩
  infer_instance

/-- Every original compact set is covered by finitely many of the fixed neighbourhoods. -/
theorem finite_bound {S : Set I} (hs : @IsCompact I b.t S) :
    ∃ F : Finset I, S ⊆ ⋃ i ∈ F, b.D i := by
  let := b.t
  exact hs.elim_finite_subcover b.D b.op (fun i _ ↦ mem_iUnion.mpr ⟨i, b.mem i⟩)

/-- All original compact subsets are countable. -/
theorem countable {S : Set I} (hs : @IsCompact I b.t S) : S.Countable := by
  obtain ⟨F, hf⟩ := b.finite_bound hs
  exact (F.countable_toSet.biUnion fun i _ ↦ b.cnt i).mono hf

/-- Each interval of heights contains a common allowed height for any countable set. -/
theorem common {S : Set I} (hs : S.Countable) {u v : ℝ} (hu : 0 ≤ u) (hv : v ≤ 1)
    (huv : u < v) : ∃ s : Height, u < s.val ∧ s.val < v ∧ ∀ x ∈ S, s ≠ b.d x := by
  have h : ¬Ioo u v ⊆ (fun i ↦ (b.d i).val) '' S := by
    intro h
    have small := (hs.image _).mono h
    exact Cardinal.aleph0_lt_continuum.not_ge ((Cardinal.mk_Ioo_real huv).symm.trans_le
      (Cardinal.mk_le_aleph0_iff.mpr small))
  obtain ⟨r, hr, hn⟩ := not_subset.mp h
  refine ⟨⟨r, hu.trans_lt hr.1, hr.2.trans_le hv⟩, hr.1, hr.2, fun x hx he ↦ ?_⟩
  exact hn ⟨x, hx, (congrArg Subtype.val he).symm⟩

/-- Each fibre meets every interval of heights. -/
theorem between (x : I) {u v : ℝ} (hu : 0 ≤ u) (hv : v ≤ 1) (huv : u < v) :
    ∃ p : b.Strip, b.proj p = x ∧ u < b.ht p ∧ b.ht p < v := by
  obtain ⟨s, hs, hs', he⟩ := b.common (countable_singleton x) hu hv huv
  exact ⟨b.pair x s (he x rfl), rfl, hs, hs'⟩

/-- Each fibre contains at least two surviving heights. -/
instance : Nontrivial b.Strip := by
  have : Function.Surjective b.proj := by
    intro x
    obtain ⟨p, hp, _⟩ := b.between x le_rfl le_rfl zero_lt_one
    exact ⟨p, hp⟩
  exact this.nontrivial

/-- A basic neighbourhood admits all sufficiently low heights outside a compact set
of the original horizontal topology. -/
theorem box {U : Set b.Strip} (ho : IsOpen U) {p : b.Strip} (hp : p ∈ U) :
    ∃ (C : Set I) (v : ℝ), @IsCompact I b.t C ∧ b.proj p ∉ C ∧ b.ht p < v ∧ v ≤ 1 ∧
      ∀ q : b.Strip, b.proj q ∉ C → b.ht q < v → q ∈ U := by
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨G, H, hg, hh, hx, hy, hs⟩ := isOpen_prod_iff.mp hw _ _ hp
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hh
  refine ⟨b.encode ⁻¹' Gᶜ, a, hg.resolve_left (ne_empty_iff_nonempty.mpr ⟨_, hx⟩),
    not_not.mpr hx, hy, ha.2, fun q h hq ↦ ?_⟩
  exact hs ⟨not_not.mp h, hq⟩

/-- A horizontal cocompact open set times a lower ray, restricted to the strip. -/
theorem open_box {C : Set I} (hc : @IsCompact I b.t C) (v : ℝ) :
    IsOpen {p : b.Strip | b.proj p ∉ C ∧ b.ht p < v} := by
  let := b.t
  have := b.t2
  exact ((Dual.closed hc).isOpen_compl.preimage (continuous_fst.comp continuous_subtypeVal)).inter
    ((LowerOpenUnit.isOpen_lt v).preimage (continuous_snd.comp continuous_subtypeVal))

/-- Membership in an open set persists at all lower heights in the same fibre. -/
theorem down {U : Set b.Strip} (ho : IsOpen U) {p q : b.Strip} (hp : p ∈ U)
    (he : b.proj q = b.proj p) (hle : b.ht q ≤ b.ht p) : q ∈ U := by
  obtain ⟨C, v, _, hn, hv, _, hs⟩ := b.box ho hp
  exact hs _ (he.symm ▸ hn) (hle.trans_lt hv)

/-- The ambient open sets are distinguished by their traces. -/
theorem core : CoreCompactSpace b.Strip := by
  let := b.t
  have := b.t2
  have := b.locallyCompact
  have : CoreCompactSpace (b.Horizontal × LowerOpenUnit) :=
    coreCompactSpace_of_locallyCompactSpace
  apply UltraHeights.core_of_reflects IsEmbedding.subtypeVal
  rintro U V hu hv hs ⟨x, y⟩ h
  obtain ⟨G, H, _, hh, hx, hy, hg⟩ := isOpen_prod_iff.mp hu x y h
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hh
  obtain ⟨s, hys, hsa, he⟩ := b.common (countable_singleton (b.encode.symm x))
    y.val.property.1.le ha.2 hy
  have hm : (x, (⟨s⟩ : LowerOpenUnit)) ∈ V :=
    hs (a := b.pair _ _ (he _ rfl)) (hg ⟨hx, hsa⟩)
  obtain ⟨P, Q, _, hq, hp, hz, ht⟩ := isOpen_prod_iff.mp hv _ _ hm
  obtain ⟨c, _, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hq
  exact ht ⟨hp, hys.trans hz⟩

/-- Horizontal section at a fixed height. -/
def level (A : Set I) (s : Height) : Set b.Strip := {p | b.proj p ∈ A ∧ p.val.2.val = s}

/-- At an allowed height a horizontal section over an original closed set is compact. -/
theorem compact_level {A : Set I} (ha : @IsClosed I b.t A) {s : Height}
    (he : ∀ x ∈ A, s ≠ b.d x) : IsCompact (b.level A s) := by
  let := b.t
  have := b.t2
  have h : Subtype.val '' b.level A s = (b.encode.symm ⁻¹' A) ×ˢ {⟨s⟩} := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨p, ⟨hp, hs⟩, rfl⟩
      exact ⟨hp, LowerOpenUnit.ext hs⟩
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    obtain rfl : y = ⟨s⟩ := hy
    exact ⟨b.pair (b.encode.symm x) s (he _ hx), ⟨hx, rfl⟩, rfl⟩
  rw [Subtype.isCompact_iff, h]
  exact (Dual.compact ha).prod isCompact_singleton

/-- The ordinal projection of a compact subset is closed in the original topology. -/
theorem closed_proj {K : Set b.Strip} (hk : IsCompact K) : @IsClosed I b.t (b.proj '' K) := by
  let := b.t
  have := b.t2
  have := b.locallyCompact
  have hp : IsCompact ((fun p : b.Strip ↦ p.val.1) '' K) :=
    hk.image (continuous_fst.comp continuous_subtypeVal)
  rw [show b.proj = b.encode.symm ∘ (fun p : b.Strip ↦ p.val.1) from rfl,
    image_comp, Equiv.image_eq_preimage_symm]
  exact Dual.of_compact hp

/-- Every nonempty compact subset attains its largest height. -/
theorem maximum {K : Set b.Strip} (hk : IsCompact K) (he : K.Nonempty) :
    ∃ p ∈ K, ∀ y ∈ K, b.ht y ≤ b.ht p := by
  have hc : Continuous (fun p : b.Strip ↦ p.val.2) := continuous_snd.comp continuous_subtypeVal
  obtain ⟨_, ⟨p, hp, rfl⟩, hm⟩ := LowerOpenUnit.exists_max_of_isCompact
    (hk.image hc) (he.image _)
  exact ⟨p, hp, fun y hy ↦ hm _ (mem_image_of_mem _ hy)⟩

/-- The portion of a compact subset at heights at least a given threshold is compact. -/
theorem upper_compact {K : Set b.Strip} (hk : IsCompact K) (r : ℝ) :
    IsCompact (K ∩ {p | r ≤ b.ht p}) := by
  have h : IsOpen {p : b.Strip | b.ht p < r} :=
    (LowerOpenUnit.isOpen_lt r).preimage (continuous_snd.comp continuous_subtypeVal)
  exact hk.inter_right (by simpa only [compl_ofPred, not_lt] using h.isClosed_compl)

end TopologyByExample.Escaping.Base
