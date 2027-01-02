/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Preparation

/-!
# Failure of the preparation corollary

The mark a itself is strong and d lies below it in the previous window.
Every refinement nevertheless has a further refinement which has no
strong anchor compatible with d in that window.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.WAnchors

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

open PacketScott FirstCountableScott

namespace Prep

theorem anchor : P.Anchor a := by
  refine ⟨mem_insert _ _, ?_⟩
  intro U hu ha
  have hs : core ⊆ j ⁻¹' U :=
    fun x hx ↦ specLE_iff_forall_isOpen.mp (aj.mpr ⟨x, hx, specLE_refl _⟩) _ hu ha
  have hd : Disjoint (piece.carrier ∩ (j ⁻¹' U)ᶜ) (⋂ n, good n) :=
    disjoint_left.mpr fun x hx h ↦ hx.2 (hs ⟨hx.1, h⟩)
  obtain ⟨J, hJ⟩ := (piece.compact.inter_right
    (hu.preimage jc).isClosed_compl).elim_finite_subfamily_closed good good_closed hd
  obtain ⟨y, hy, he, h⟩ := finite_good J
  obtain ⟨r, hr, hr'⟩ := P.restrict_bound (z := j y) (mem_image_of_mem _ hy) (jj.mpr he)
  refine ⟨r, hr, fun z hz ↦ ?_⟩
  rcases hr.subset hz with rfl | ⟨w, hw, rfl⟩
  · exact ha
  have hyw : SpecLE w y := jj.mp (hr' ▸ r.below _ hz)
  exact by_contra fun hn ↦ disjoint_left.mp hJ ⟨hw, hn⟩ (h _ hw hyw)

variable {r : Piece WW}

/-- When the added point has been discarded the remaining piece can
be pulled back to the old window. -/
theorem pull (hr : r.Refines P) (ha : a ∉ r.carrier) :
    ∃ q : Piece W, q.Refines piece ∧ q.carrier = j ⁻¹' r.carrier := by
  obtain ⟨x, hx, he⟩ := r.mem
  have sub : ∀ z ∈ r.carrier, ∃ y ∈ piece.carrier, j y = z := by
    intro z hz
    exact Or.resolve_left (hr.subset hz) (fun h ↦ ha (h ▸ hz))
  have cl : Restricts (j ⁻¹' r.carrier) piece.carrier := by
    obtain ⟨C, hc, h⟩ := hr.closed
    refine ⟨j ⁻¹' C, hc.preimage jc, Set.ext fun y ↦ ?_⟩
    constructor
    · intro hy
      obtain ⟨w, hw, e⟩ := sub _ hy
      obtain rfl := ji e
      exact ⟨hw, (show j w ∈ P.carrier ∩ C from h ▸ (show j w ∈ r.carrier from hy)).2⟩
    intro hy
    change j y ∈ r.carrier
    rw [h]
    exact ⟨Or.inr (mem_image_of_mem _ hy.1), hy.2⟩
  have hk : IsCompact (j ⁻¹' r.carrier) := by
    obtain ⟨C, hc, h⟩ := cl
    rw [h]
    exact piece.compact.inter_right hc
  have he' : SpecLE x piece.bound := jj.mp (he.symm ▸ hr.le : SpecLE (j x) (j piece.bound))
  refine ⟨⟨_, hk, x, hx, ?_, ?_⟩, ⟨cl, he'⟩, rfl⟩
  · exact fun y hy ↦ jj.mp (he.symm ▸ r.below (j y) hy)
  intro y hy h
  obtain ⟨z, hz, hzy⟩ :=
    r.covers (j y) (mem_image_of_mem _ hy) (he ▸ jj.mpr h)
  obtain ⟨w, _, rfl⟩ := sub z hz
  exact ⟨w, hz, jj.mp hzy⟩

theorem request_persists {S : Set Z} (hd : d ∈ S) : P.Persists (compatible S d) := by
  intro r hr
  by_cases ha : a ∈ r.carrier
  · exact ⟨a, ha, d, hd, specLE_refl _, da⟩
  obtain ⟨q, hq, he⟩ := pull hr ha
  obtain ⟨x, hx, _, hx', _, h⟩ := persists q hq
  obtain rfl := mem_singleton_iff.mp hx'
  exact ⟨j x, (show x ∈ j ⁻¹' r.carrier from he ▸ hx), d, hd, specLE_refl _, dj.mpr h⟩

theorem strong : P.Strong VV a := by
  refine ⟨anchor, ?_⟩
  intro n x _ hx U hu ha
  obtain ⟨r, hr, hs⟩ := anchor.2 U hu ha
  refine ⟨r, hr, hs, ?_⟩
  intro s hs'
  obtain ⟨y, hy, z, hz, he, hz'⟩ :=
    request_persists (d_mem (n + 1)) s (hs'.trans hr)
  have hdx : SpecLE d x := by
    rcases below_a hx with rfl | rfl
    · exact da
    exact specLE_refl _
  exact ⟨y, hy, z, hz, he.trans hdx, hz'⟩

/-- A late last token eliminates the start and all the marks
above the indicated level point. -/
theorem remove (hr : r.Refines P) (N : ℕ) :
    ∃ s : Piece WW, s.Refines r ∧ a ∉ s.carrier ∧
      ∀ y ∈ s.carrier, ¬SpecLE (j (point (some N))) y := by
  obtain ⟨_, ⟨x, hx, rfl⟩, he⟩ := r.mem
  obtain ⟨n, hn, hq, hq'⟩ := ((eventually_ge_atTop N).and
    ((small hx).and (small (show 0 < topPoint.ht from zero_lt_one)))).exists
  obtain ⟨w, hw, hwx, hmw⟩ := force x hx (fun m ↦ {(sw m).last}) (fun m ↦ possible_one _ _)
    {n} (fun m h ↦ (Finset.mem_singleton.mp h).symm ▸ hq)
  have hle : SpecLE (j (up w)) r.bound := he ▸ jj.mpr (Add.old_old.mpr (spec_iff.mpr hwx))
  obtain ⟨s, hs, hse⟩ := r.restrict_bound (z := j (up w))
    (mem_image_of_mem _ (mem_image_of_mem _ hw)) hle
  have key {u : Datum} (h : SpecLE (up (copy u True)) (up w)) :
      (cell n, (sw n).last) ∈ u.val :=
    (above_mem u _ n _).mp ((spec_iff.mp (Add.old_old.mp h))
      (hmw n (Finset.mem_singleton_self _) _ (Finset.mem_singleton_self _)))
  have ha : a ∉ s.carrier := by
    intro ha
    obtain ⟨y, hy, he'⟩ := aj.mp (hse ▸ s.below _ ha)
    obtain ⟨u, rfl⟩ := in_piece hy.1
    have hm := low_demand hy n hq'
    exact u.property.2.1.omit n (fun z hz ↦
      (above_mem _ _ n z).mp ((demand_iff _ n).mp hm z hz)) (key he')
  refine ⟨s, hs, ha, ?_⟩
  intro y hy h
  rcases (hs.trans hr).subset hy with rfl | ⟨t, ht, rfl⟩
  · exact ha hy
  obtain ⟨u, rfl⟩ := in_piece ht
  have hmiss : tail N u := (point_iff _ _).mp (jj.mp h)
  exact hmiss.omit n hn (key (jj.mp (hse ▸ s.below _ hy)))

/-- In every refinement the only possible strong mark above the request
is the added point itself. -/
theorem unique_mark (hr : r.Refines P) {y : Z} (hzy : SpecLE d y) (h : r.Strong VV y) :
    y = a := by
  rcases hr.subset h.1.1 with h' | ⟨t, ht, rfl⟩
  · exact h'
  obtain ⟨u, rfl⟩ := in_piece ht
  obtain ⟨N, hN⟩ := (point_iff _ _).mp (dj.mp hzy)
  obtain ⟨t, ht, _, hp⟩ := h.2 N _ (level_point N)
    (jj.mpr ((point_iff _ _).mpr hN)) univ isOpen_univ (mem_univ _)
  obtain ⟨v, hv, _, hm⟩ := remove (ht.trans hr) N
  obtain ⟨y, hy, z, _, hz, hzy⟩ := hp v hv
  obtain rfl := min_level hz
  exact (hm _ hy hzy).elim

theorem no_preparation (r : Piece WW) (hr : r.Refines P) :
    ∃ s : Piece WW, s.Refines r ∧ ¬∃ y ∈ compatible VV.region d, s.Strong VV y := by
  obtain ⟨s, hs, ha, _⟩ := remove hr 0
  refine ⟨s, hs, ?_⟩
  rintro ⟨y, ⟨z, _, hz, hzy⟩, h⟩
  obtain rfl := Add.minimal hz
  exact ha ((unique_mark (hs.trans hr) hzy h) ▸ h.1.1)

/-- Even preparation in the whole space is impossible for this legal request. -/
theorem failure :
    DSpace Z ∧ ScottTopologySpace Z ∧ LocallyCompactSpace Z ∧ FrechetUrysohnSpace Z ∧
    SequentialSpace Z ∧ P.Strong VV a ∧ d ∈ VV.region ∧ SpecLE d a ∧
    Request VV a (compatible VV.region d) ∧
    ¬∃ q : Piece WW, q.Refines P ∧
      ∀ r : Piece WW, r.Refines q → ∃ y ∈ compatible VV.region d, r.Strong VV y := by
  refine ⟨inferInstance, inferInstance, lc, inferInstance, inferInstance, strong, d_in,
    da, Or.inr ⟨_, d_in, da, rfl⟩, ?_⟩
  rintro ⟨q, hq, h⟩
  obtain ⟨s, hs, hn⟩ := no_preparation q hq
  exact hn (h _ hs)

end Prep

end TopologyByExample.WAnchors
