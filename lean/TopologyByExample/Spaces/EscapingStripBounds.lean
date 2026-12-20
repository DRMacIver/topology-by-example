/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingStripModel
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Compact projections in the descending strip

Each rational height cut has closed projection in the auxiliary topology.
If the projection of the compact set were uncountable, the same pattern
of cuts would occur in fibres with any prescribed forbidden height. But
the pattern determines the maximum of a nonempty compact fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Escaping.Base

variable (b : Base)

private theorem simultaneous (P : ℚ → Set I) (hc : ∀ q, @IsClosed I b.t (P q))
    (hu : ¬(P 0).Countable) (s : Height) :
    ∃ i, b.d i = s ∧ ∀ q, i ∈ P q ↔ ¬(P q).Countable := by
  let := b.t
  let S := {q | ¬(P q).Countable}
  obtain ⟨f, hf⟩ := (to_countable S).exists_eq_range (show S.Nonempty from ⟨0, hu⟩)
  have hn (n : ℕ) : ¬(P (f n)).Countable := by
    change f n ∈ S
    rw [hf]
    exact mem_range_self n
  have hsmall := (to_countable Sᶜ).biUnion fun q h ↦
    not_not.mp (show ¬¬(P q).Countable from h)
  obtain ⟨a, ha⟩ := OrdinalCombinatorics.exists_bound_of_countable hsmall
  obtain ⟨i, hi, he, hm⟩ := b.high s (P ∘ f) hn a
  refine ⟨i, he, fun q ↦ ⟨fun h hq ↦ ?_, fun h ↦ ?_⟩⟩
  · exact hi.not_ge (le_of_lt (ha (mem_iUnion₂.mpr ⟨q, not_not.mpr hq, h⟩)))
  obtain ⟨n, rfl⟩ := (Set.ext_iff.mp hf q).mp h
  exact (hc _).closure_eq ▸ hm n

private def cut (K : Set b.Strip) (q : ℚ) : Set I :=
  b.proj '' (K ∩ {p | (q : ℝ) ≤ b.ht p})

private theorem realised {K : Set b.Strip} (hk : IsCompact K)
    (hu : ¬(b.cut K 0).Countable) (s : Height) :
    ∃ p ∈ K, b.d (b.proj p) = s ∧ ∀ q : ℚ, (q : ℝ) ≤ b.ht p ↔ ¬(b.cut K q).Countable := by
  obtain ⟨i, he, hm⟩ := b.simultaneous (b.cut K)
    (fun q ↦ b.closed_proj (b.upper_compact hk q)) hu s
  have hf : IsClosed {p : b.Strip | b.proj p = i} := by
    have ho : Continuous (fun p : b.Strip ↦ p.val.1) := continuous_fst.comp continuous_subtypeVal
    have he : {p : b.Strip | b.proj p = i} = (fun p : b.Strip ↦ p.val.1) ⁻¹' {b.encode i} := by
      ext p
      exact b.encode.symm_apply_eq
    rw [he]
    exact (isClosed_singleton (x := b.encode i)).preimage ho
  obtain ⟨x, hx, hi⟩ := (hm 0).mpr hu
  obtain ⟨p, hp, hmax⟩ := b.maximum (hk.inter_right hf) ⟨x, hx.1, hi⟩
  have hpi : b.proj p = i := hp.2
  refine ⟨p, hp.1, hpi.symm ▸ he, fun q ↦ (iff_of_eq ?_).trans (hm q)⟩
  apply propext
  constructor
  · exact fun h ↦ ⟨p, ⟨hp.1, h⟩, hpi⟩
  rintro ⟨y, hy, hyi⟩
  exact hy.2.trans (hmax y ⟨hy.1, hyi⟩)

/-- The projection of a compact set is countable. -/
theorem countable_projection {K : Set b.Strip} (hk : IsCompact K) :
    (b.proj '' K).Countable := by
  by_contra h
  have hu : ¬(b.cut K 0).Countable := by
    apply mt (Set.Countable.mono (show b.proj '' K ⊆ b.cut K 0 from image_mono ?_)) h
    exact fun p hp ↦ ⟨hp, by simpa [ht] using p.val.2.val.property.1.le⟩
  obtain ⟨p, _, _, hp⟩ := b.realised hk hu ⟨1 / 2, by norm_num, by norm_num⟩
  obtain ⟨y, _, he, hy⟩ := b.realised hk hu p.val.2.val
  have heq : b.ht y = b.ht p := by
    rcases lt_trichotomy (b.ht y) (b.ht p) with h | h | h
    · obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
      exact (hq.not_ge ((hy q).mpr ((hp q).mp hq'.le))).elim
    · exact h
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
    exact (hq.not_ge ((hp q).mpr ((hy q).mp hq'.le))).elim
  exact y.property ((Subtype.ext heq).trans he.symm)

/-- A compact subset of the strip has empty interior. -/
theorem nowhere : NowhereLocallyCompactSpace b.Strip := by
  constructor
  intro K hk
  apply eq_empty_iff_forall_notMem.mpr
  intro p hp
  obtain ⟨C, v, hc, _, hv, hv', hs⟩ := b.box isOpen_interior hp
  have hu : (univ : Set I).Countable := by
    refine ((b.countable hc).union (b.countable_projection hk)).mono fun x _ ↦ ?_
    by_cases hx : x ∈ C
    · exact Or.inl hx
    obtain ⟨q, he, _, hq⟩ := b.between x p.val.2.val.property.1.le hv' hv
    exact Or.inr ⟨q, interior_subset (hs q (he.symm ▸ hx) hq), he⟩
  obtain ⟨a, ha⟩ := OrdinalCombinatorics.exists_bound_of_countable hu
  exact lt_irrefl a (ha (mem_univ a))

/-- There is no compact neighbourhood of any point. -/
theorem not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace b.Strip := by
  intro h
  obtain ⟨K, hk, hm⟩ := exists_compact_mem_nhds (Classical.arbitrary b.Strip)
  exact ((b.nowhere.out K hk) ▸ mem_interior_iff_mem_nhds.mpr hm : _ ∈ (∅ : Set b.Strip))

end TopologyByExample.Escaping.Base
