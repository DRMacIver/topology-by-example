/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WindowCone.Block
public import TopologyByExample.Theorems.SparseTwin059

/-!
# The cone with open windows is not countably paracompact

In the cone over a compact space with uncountably many disjoint open windows retained at height
one, consider the points outside the windows of height at least `1 - 1 / (n + 1)`. These sets are
closed and decrease to the empty set, but the closures of open sets containing them always have a
common point at the top of some window.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WindowCone

open UniformCone

variable {L : Type} [TopologicalSpace L] {W : Set L}

/-- The points outside the windows of height at least `1 - 1 / (n + 1)`. -/
private def outside (W : Set L) (n : ℕ) : Set (Space W) :=
  {z | 1 - 1 / ((n : ℝ) + 1) ≤ height z.val} \ Subtype.val ⁻¹' (of '' (W ×ˢ univ))

private theorem isClosed_outside (hW : IsOpen W) (n : ℕ) : IsClosed (outside W n) :=
  (isClosed_le continuous_const (continuous_height.comp continuous_subtypeVal)).sdiff
    ((isOpenEmbedding_of.isOpenMap _ (hW.prod isOpen_univ)).preimage continuous_subtypeVal)

omit [TopologicalSpace L] in
private theorem antitone_outside : Antitone (outside W) := fun m n hmn z hz ↦
  ⟨(sub_le_sub_left (one_div_le_one_div_of_le (by positivity : (0 : ℝ) < m + 1)
    (by exact_mod_cast Nat.succ_le_succ hmn : (m : ℝ) + 1 ≤ n + 1)) 1).trans hz.1, hz.2⟩

omit [TopologicalSpace L] in
private theorem iInter_outside : ⋂ n, outside W n = ∅ := by
  refine eq_empty_of_forall_notMem fun z hz ↦ ?_
  rw [mem_iInter] at hz
  rcases z.property with h | h
  · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 (show height z.val < 1 from h))
    have h1 : 1 - 1 / ((n : ℝ) + 1) ≤ height z.val := (hz n).1
    linarith
  · exact (hz 0).2 h

/-- The cone over a compact `T₁` space with uncountably many windows is not countably
paracompact. -/
theorem not_countablyParacompactSpace [CompactSpace L] [T1Space L] (w : Windows W) :
    ¬ CountablyParacompactSpace (Space W) := fun h ↦ by
  obtain ⟨G, hG, hFG, he⟩ := countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty.1 h
    (outside W) (isClosed_outside w.open_union) antitone_outside iInter_outside
  choose x hx using w.nonempty
  have hw (i : OmegaOne) : x i ∈ W := w.cover ▸ mem_iUnion.mpr ⟨i, hx i⟩
  have hi {i j : OmegaOne} (h : x i ∈ w.piece j) : i = j := by
    by_contra hne
    exact disjoint_left.mp (w.disjoint hne) (hx i) h
  let v (i : OmegaOne) (t : ConeHeight) : Space W :=
    ⟨of (x i, t), Or.inr ⟨(x i, t), ⟨hw i, trivial⟩, rfl⟩⟩
  have hv (i : OmegaOne) : Continuous (v i) :=
    (continuous_of.comp (by fun_prop : Continuous fun t : ConeHeight ↦ (x i, t))).subtype_mk _
  let one : ConeHeight := ⟨1, zero_lt_one, le_rfl⟩
  have hex (i : OmegaOne) : ∃ n k : ℕ, ∀ t : ConeHeight, 1 - 1 / ((k : ℝ) + 1) < t.val →
      v i t ∉ G n := by
    have h1 : v i one ∉ ⋂ n, closure (G n) := he ▸ notMem_empty _
    rw [mem_iInter, not_forall] at h1
    obtain ⟨n, hn⟩ := h1
    have h2 : v i ⁻¹' (closure (G n))ᶜ ∈ 𝓝 one :=
      (isClosed_closure.isOpen_compl.preimage (hv i)).mem_nhds hn
    obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.1 h2
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
    refine ⟨n, k, fun t ht h3 ↦ hb (show t ∈ Metric.ball one ε from ?_) (subset_closure h3)⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    constructor <;> linarith [t.property.2, show one.val = 1 from rfl]
  choose n k hnk using hex
  obtain ⟨⟨m, l⟩, hinf⟩ : ∃ p : ℕ × ℕ, {i | (n i, k i) = p}.Infinite := by
    by_contra! hf
    refine not_countable_univ (α := OmegaOne) ?_
    refine (countable_iUnion fun p ↦ (hf p).countable).mono fun i _ ↦
      mem_iUnion.2 ⟨(n i, k i), rfl⟩
  obtain ⟨y, hy⟩ := (hinf.image (f := x) fun i _ j _ hij ↦
    hi (hij ▸ hx j)).exists_accPt_principal
  rw [accPt_iff_nhds] at hy
  have hyW : y ∉ W := fun hyW ↦ by
    rw [← w.cover] at hyW
    obtain ⟨j, hj⟩ := mem_iUnion.1 hyW
    obtain ⟨_, ⟨hz, ⟨i, -, rfl⟩⟩, hne⟩ := hy _ ((w.isOpen j).mem_nhds hj)
    obtain rfl := hi hz
    obtain ⟨_, ⟨⟨hz, hz'⟩, ⟨i', -, rfl⟩⟩, -⟩ := hy (w.piece i ∩ {x i}ᶜ)
      (((w.isOpen i).inter isOpen_compl_singleton).mem_nhds ⟨hj, hne.symm⟩)
    exact hz' (congrArg x (hi hz))
  let t : ConeHeight := ⟨1 - 1 / ((max m l : ℕ) + 2 : ℝ), by
    rw [sub_pos, div_lt_one (by positivity)]
    linarith [Nat.cast_nonneg (α := ℝ) (max m l)], by
    linarith [show 0 < 1 / ((max m l : ℕ) + 2 : ℝ) by positivity]⟩
  have ht1 : t.val < 1 := by
    change 1 - 1 / ((max m l : ℕ) + 2 : ℝ) < 1
    linarith [show 0 < 1 / ((max m l : ℕ) + 2 : ℝ) by positivity]
  have ht (r : ℕ) (hr : r ≤ max m l) : 1 - 1 / ((r : ℝ) + 1) < t.val := by
    refine sub_lt_sub_left (one_div_lt_one_div_of_lt (by positivity) ?_) 1
    have : (r : ℝ) ≤ (max m l : ℕ) := by exact_mod_cast hr
    linarith
  let s (z : L) : Space W := ⟨of (z, t), Or.inl ht1⟩
  have hs : Continuous s :=
    (continuous_of.comp (by fun_prop : Continuous fun z : L ↦ (z, t))).subtype_mk _
  have hyG : s y ∈ G m := by
    refine hFG m ⟨(ht m (le_max_left _ _)).le, ?_⟩
    rintro ⟨p, hp, hpy⟩
    obtain rfl : p = (y, t) := of_injective hpy
    exact hyW hp.1
  obtain ⟨_, ⟨hz, ⟨i, hip, rfl⟩⟩, -⟩ := hy _ (((hG m).preimage hs).mem_nhds hyG)
  obtain ⟨h1, h2⟩ := Prod.mk.inj (hip : (n i, k i) = (m, l))
  exact hnk i t (h2 ▸ ht l (le_max_right _ _)) (h1 ▸ hz)

namespace Concrete

/-- The cone with open windows over the Aronszajn continuum is not countably paracompact. -/
theorem not_countablyParacompactSpace :
    ¬ CountablyParacompactSpace (Space TopologyByExample.WindowCone.W) :=
  WindowCone.not_countablyParacompactSpace windows

end Concrete

end TopologyByExample.WindowCone
