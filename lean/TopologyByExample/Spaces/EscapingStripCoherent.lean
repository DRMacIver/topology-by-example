/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingStripModel

/-!
# Compact coherence of the descending strip

Test openness on compact vertical segments and on horizontal sections
over compact neighbourhoods. A closed set of missing fibres is compact
by testing on additional sections over closed discrete subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Escaping.Base

variable (b : Base)

private theorem meets {K : Set I} (hk : @IsCompact I b.t K) (i : I) :
    (b.E i ∩ K).Finite := by
  obtain ⟨F, hf⟩ := b.finite_bound hk
  refine (F.finite_toSet.biUnion fun j _ ↦ b.finite i j).subset ?_
  rintro x ⟨hx, hm⟩
  obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp (hf hm)
  exact mem_iUnion₂.mpr ⟨j, hj, hx, hy⟩

/-- A closed set in the auxiliary topology is compact if it meets each
of the escaping sequences only finitely. -/
theorem compact_of_finite {A : Set I} (ha : @IsClosed I b.t A)
    (hf : ∀ i, (b.E i ∩ A).Finite) : @IsCompact I b.t A := by
  let := b.t
  have hc : A.Countable := by
    by_contra hn
    obtain ⟨i, hs, hi⟩ := b.escape A hn
    exact hi ((hf i).subset fun _ h ↦ ⟨h, hs h⟩)
  obtain ⟨F, hF⟩ := b.bound A ha hc
  have h : IsCompact (⋃ i ∈ F, b.D i ∪ (b.E i ∩ A)) :=
    F.finite_toSet.isCompact_biUnion fun i _ ↦ (b.cpt i).union (hf i).isCompact
  refine h.of_isClosed_subset ha fun x hx ↦ ?_
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (hF hx)
  exact mem_iUnion₂.mpr ⟨i, hi, he.imp id (fun h ↦ ⟨h, hx⟩)⟩

private def Test (A : Set b.Strip) : Prop :=
  ∀ K : Set b.Strip, IsCompact K → ∃ W, IsOpen W ∧ ∀ p ∈ K, p ∈ W ↔ p ∈ A

private theorem lower_compact (p : b.Strip) :
    IsCompact {q | b.proj q = b.proj p ∧ b.ht q ≤ b.ht p} := by
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc ⟨rfl, le_rfl⟩)
  refine ⟨{i}, fun q hq ↦ ?_⟩
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self _, b.down (ho i) hi hq.1 hq.2⟩

private theorem fibre {A : Set b.Strip} (ha : b.Test A) {p : b.Strip} (hp : p ∈ A) :
    ∃ v > b.ht p, v ≤ 1 ∧ ∀ q, b.proj q = b.proj p → b.ht q < v → q ∈ A := by
  obtain ⟨y, hy, hxy, hy'⟩ := b.between (b.proj p) p.val.2.val.property.1.le le_rfl
    p.val.2.val.property.2
  obtain ⟨W, hw, he⟩ := ha _ (b.lower_compact y)
  have hm : p ∈ W := (he p ⟨hy.symm, hxy.le⟩).mpr hp
  obtain ⟨C, v, _, hn, hv, _, hs⟩ := b.box hw hm
  refine ⟨min v (b.ht y), lt_min hv hxy, (min_le_right _ _).trans hy'.le, fun q h hq ↦ ?_⟩
  exact (he q ⟨h.trans hy.symm, (lt_min_iff.mp hq).2.le⟩).mp
    (hs q (h.symm ▸ hn) (lt_min_iff.mp hq).1)

private def missing (A : Set b.Strip) (t : ℝ) : Set I :=
  {x | ∀ p ∈ A, b.proj p = x → b.ht p ≤ t}

private theorem closed_missing {A : Set b.Strip} (ha : b.Test A) {t : ℝ} (ht : 0 ≤ t) :
    @IsClosed I b.t (b.missing A t) := by
  let := b.t
  have := b.t2
  rw [← isOpen_compl_iff]
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  change ¬∀ p ∈ A, b.proj p = x → b.ht p ≤ t at hx
  push Not at hx
  obtain ⟨p, hp, rfl, ht'⟩ := hx
  let i := b.proj p
  obtain ⟨s, hs, hs', he⟩ := b.common (b.cnt i) ht p.val.2.val.property.2.le ht'
  let q := b.pair i s (he i (b.mem i))
  obtain ⟨v, hv, _, sub⟩ := b.fibre ha hp
  obtain ⟨W, hw, hW⟩ := ha _ (b.compact_level (b.cpt i).isClosed he)
  have hq : q ∈ W := (hW q ⟨b.mem i, rfl⟩).mpr (sub q rfl (hs'.trans hv))
  obtain ⟨C, u, hc, hn, hu, _, hw'⟩ := b.box hw hq
  refine ⟨b.D i \ C, ?_, (b.op i).sdiff hc.isClosed, b.mem i, hn⟩
  intro j hj hm
  let z := b.pair j s (he j hj.1)
  have hz : z ∈ A := (hW z ⟨hj.1, rfl⟩).mp (hw' _ hj.2 hu)
  exact hs.not_ge (hm z hz rfl)

private theorem compact_missing {A : Set b.Strip} (ha : b.Test A) {p : b.Strip} (hp : p ∈ A)
    {t : ℝ} (ht : 0 ≤ t) (htp : t < b.ht p) : @IsCompact I b.t (b.missing A t) := by
  let := b.t
  have hc := b.closed_missing ha ht
  refine b.compact_of_finite hc fun i ↦ ?_
  let B := b.E i ∩ b.missing A t
  obtain ⟨s, hs, hs', he⟩ := b.common ((b.cntE i).mono (s₁ := B) inter_subset_left)
    ht p.val.2.val.property.2.le htp
  have hl := b.compact_level ((b.closedE i).inter hc) he
  obtain ⟨W, hw, hW⟩ := ha _ (hl.insert p)
  obtain ⟨C, v, hC, _, hv, _, hw'⟩ := b.box hw ((hW p (mem_insert _ _)).mpr hp)
  refine (b.meets hC i).subset ?_
  intro j hj
  refine ⟨hj.1, by_contra fun hn ↦ ?_⟩
  let z := b.pair j s (he j hj)
  have hz : z ∈ A := (hW z (mem_insert_of_mem _ ⟨hj, rfl⟩)).mp
    (hw' _ hn (hs'.trans hv))
  exact hs.not_ge (hj.2 z hz rfl)

/-- The compact subsets detect openness in the strip. -/
theorem kOne : CompactlyCoherentSpace b.Strip := by
  apply CompactlyCoherentSpace.of_isOpen
  intro A h
  have ha : b.Test A := by
    intro K hk
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (h K hk)
    exact ⟨W, hw, fun p hp ↦ Set.ext_iff.mp he ⟨p, hp⟩⟩
  refine isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
  obtain ⟨v, hv, hv', hs⟩ := b.fibre ha hp
  obtain ⟨q, hq, hpq, hq'⟩ := b.between (b.proj p) p.val.2.val.property.1.le hv' hv
  have hqa := hs q hq hq'
  obtain ⟨t, hpt, htq⟩ := exists_between hpq
  have hc := b.compact_missing ha hqa (p.val.2.val.property.1.trans hpt).le htq
  refine ⟨_, ?_, b.open_box hc t, fun hm ↦ htq.not_ge (hm q hqa hq), hpt⟩
  intro y hy
  by_contra hn
  apply hy.1
  intro z hz he
  by_contra! ht
  obtain ⟨_, hu, _, hs'⟩ := b.fibre ha hz
  exact hn (hs' _ he.symm (hy.2.trans (ht.trans hu)))

end TopologyByExample.Escaping.Base
