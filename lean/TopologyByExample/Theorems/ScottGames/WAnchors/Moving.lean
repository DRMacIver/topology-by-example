/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Earlier

/-!
# Strong anchors that can avoid any fixed part of the request

Use the pair of incomparable predecessors to make every anchor above d
strong in the previous window. Every refinement has one. Refinements
can also discard the first n parts of the trace of the request.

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

open FirstCountableScott

namespace Passage

theorem lift_open {U : Set Y} (h : IsOpen U) : IsOpen (insert top (j '' U)) := by
  rw [show j = Cap.old ∘ (Add.old : Y → Mid) from rfl, image_comp]
  exact Cap.open_old (Add.open_old h)

/-- The window of the child, enlarged by the greatest point. -/
def W₁ : Window Space where
  region := insert top (j '' W.region)
  isOpen := lift_open W.isOpen
  level n := insert top (j '' W.level n)
  compact n := ((W.compact n).image jc).insert _
  inside n := subset_trans (insert_subset_insert (image_mono (W.inside n)))
    (interior_maximal (insert_subset_insert (image_mono interior_subset))
      (lift_open isOpen_interior))
  sub n := insert_subset_insert (image_mono (W.sub n))
  exhausts := by
    rintro _ (rfl | ⟨x, hx, rfl⟩)
    · exact ⟨0, mem_insert _ _⟩
    obtain ⟨n, hn⟩ := W.exhausts _ hx
    exact ⟨n, Or.inr (mem_image_of_mem _ hn)⟩

/-- Transport an old piece to the window of the child. -/
def push (p : Piece W) : Piece W₁ where
  carrier := j '' p.carrier
  compact := p.compact.image jc
  bound := j p.bound
  mem := Or.inr (mem_image_of_mem _ p.mem)
  below := by
    rintro _ ⟨x, hx, rfl⟩
    exact jj.mpr (p.below _ hx)
  covers := by
    rintro _ (rfl | ⟨x, hx, rfl⟩) h
    · cases Cap.maximal h
    obtain ⟨y, hy, he⟩ := p.covers _ hx (jj.mp h)
    exact ⟨j y, mem_image_of_mem _ hy, jj.mpr he⟩

variable {p q : Piece W}

theorem push_refines (h : q.Refines p) : (push q).Refines (push p) := by
  obtain ⟨C, hc, he⟩ := h.closed
  refine ⟨⟨_, (lift_open hc.isOpen_compl).isClosed_compl, ?_⟩, jj.mpr h.le⟩
  change j '' q.carrier = (j '' p.carrier) ∩ (insert top (j '' Cᶜ))ᶜ
  rw [he]
  ext z
  constructor
  · rintro ⟨x, ⟨hx, h'⟩, rfl⟩
    refine ⟨mem_image_of_mem _ hx, ?_⟩
    rintro (h | ⟨y, hy, e⟩)
    · cases h
    exact hy (ji e ▸ h')
  rintro ⟨⟨x, hx, rfl⟩, he⟩
  exact ⟨x, ⟨hx, by_contra fun h ↦ he (Or.inr (mem_image_of_mem _ h))⟩, rfl⟩

/-- Every refinement projects to a refinement in the old space. -/
theorem pull {r : Piece W₁} (hr : r.Refines (push piece)) :
    ∃ p : Piece W, p.Refines piece ∧ p.carrier = j ⁻¹' r.carrier := by
  rcases r.mem with h | ⟨x, hx, he⟩
  · have ht : SpecLE top (push piece).bound := h ▸ hr.le
    cases Cap.maximal ht
  have cl : Restricts (j ⁻¹' r.carrier) piece.carrier := by
    obtain ⟨C, hc, h⟩ := hr.closed
    refine ⟨j ⁻¹' C, hc.preimage jc, ?_⟩
    rw [h, preimage_inter]
    exact congrArg (· ∩ j ⁻¹' C) (preimage_image_eq _ ji)
  have hk : IsCompact (j ⁻¹' r.carrier) := by
    obtain ⟨C, hc, h⟩ := cl
    rw [h]
    exact piece.compact.inter_right hc
  have le : SpecLE x piece.bound := jj.mp (he.symm ▸ hr.le)
  refine ⟨⟨_, hk, x, hx, ?_, ?_⟩, ⟨cl, le⟩, rfl⟩
  · exact fun y hy ↦ jj.mp (he.symm ▸ r.below (j y) hy)
  intro y hy h
  obtain ⟨z, hz, hzy⟩ :=
    r.covers (j y) (Or.inr (mem_image_of_mem _ hy)) (he ▸ jj.mpr h)
  obtain ⟨w, _, rfl⟩ := hr.subset hz
  exact ⟨w, hz, jj.mp hzy⟩

theorem above_d {r : Piece W₁} (hr : r.Refines (push piece)) :
    ∃ z ∈ r.carrier, SpecLE d z := by
  obtain ⟨p, hp, he⟩ := pull hr
  obtain ⟨x, hx, _, hx', _, h⟩ := persists p hp
  obtain rfl := mem_singleton_iff.mp hx'
  exact ⟨j x, (show x ∈ j ⁻¹' r.carrier from he ▸ hx), jj.mpr h⟩

theorem above_u {r : Piece W₁} (hr : r.Refines (push piece)) {z} (hz : z ∈ r.carrier) :
    SpecLE u z := by
  obtain ⟨y, hy, rfl⟩ := hr.subset hz
  obtain ⟨v, rfl⟩ := in_piece hy
  exact ju _

theorem push_strong (hp : p.Refines piece) {y : Y} (hy : p.Anchor y) :
    (push p).Strong V₀ (j y) := by
  have h : (push p).Anchor (j y) := by
    refine ⟨mem_image_of_mem _ hy.1, fun U hu hx ↦ ?_⟩
    obtain ⟨q, hq, hs⟩ := hy.2 _ (hu.preimage jc) hx
    exact ⟨push q, push_refines hq, image_subset_iff.mpr hs⟩
  refine ⟨h, ?_⟩
  intro n x hx _ U hu hm
  obtain ⟨q, hq, hs⟩ := h.2 _ hu hm
  refine ⟨q, hq, hs, ?_⟩
  intro r hr
  have hr' := (hr.trans hq).trans (push_refines hp)
  obtain ⟨z, hz, hd⟩ := above_d hr'
  refine ⟨z, hz, ?_⟩
  rcases (region_iff x).mp hx with he | he
  · exact ⟨d, (region_iff _).mpr (Or.inl (specLE_refl _)), he, hd⟩
  exact ⟨u, (region_iff _).mpr (Or.inr (specLE_refl _)), he, above_u hr' hz⟩

theorem mark (hp : p.Refines piece) : ∃ y, p.Anchor y ∧ SpecLE d (j y) := by
  obtain ⟨r, hr, ha⟩ := p.refine_to_anchors
  obtain ⟨x, hx, _, hx', _, h⟩ := persists r (hr.trans hp)
  obtain rfl := mem_singleton_iff.mp hx'
  exact ⟨x, ha x hx, jj.mpr h⟩

/-- The carrier is disjoint from the upper cone of the nth tail point. -/
def Miss (p : Piece W) (n : ℕ) :=
  ∀ y ∈ p.carrier, ¬SpecLE (point (some n)) y

theorem discard (hp : p.Refines piece) (n : ℕ) :
    ∃ q : Piece W, q.Refines p ∧ Miss q n := by
  by_contra! hn
  apply avoid hp n (univ : Set Y)
  intro r hr
  have h := hn r hr
  unfold Miss at h
  push Not at h
  obtain ⟨y, hy, he⟩ := h
  exact ⟨y, hy, _, mem_univ _, specLE_refl _, he⟩

/-- After discarding part n, every remaining label above d needs
a later part of the trace. -/
theorem misses {n : ℕ} (hn : Miss p n) {m : ℕ} (h : m ≤ n) {v : Datum}
    (hv : tail m v) : j (up (copy v True)) ∉ (push p).carrier := by
  rintro ⟨x, hx, e⟩
  obtain rfl := ji e
  exact hn _ hx ((point_iff _ _).mpr (hv.mono h))

end Passage

end TopologyByExample.WAnchors
