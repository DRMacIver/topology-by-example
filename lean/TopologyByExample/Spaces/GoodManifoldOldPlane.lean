/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldOld
public import TopologyByExample.Theorems.BrownMonotoneUnion

/-!
# Plane charts on old stages

Stretching the unoccupied right-hand collar extends each earlier plane stage
over the whole bounded native strip. The resulting open planes exhaust the old
part. Brown's monotone-union theorem then supplies an actual plane chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold.EarlierStages

variable {a : Index} (D : EarlierStages a) (b : Iio a)

/-- Extend a strip homeomorphism by keeping every earlier attached point fixed. -/
def expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) : D.Stage b → D.Old
  | ⟨Sum.inl p, hp⟩ => D.piece none (e (⟨p.1.val, p.1.property, hp⟩, p.2))
  | ⟨Sum.inr p, hp⟩ => D.piece (some b) ⟨Sum.inr p, hp⟩

/-- On the standard strip the expansion is precisely the prescribed chart. -/
theorem expand_strip (e : BoundedStrip b.val ≃ₜ BoundedStrip a) (p : BoundedStrip b.val) :
    D.expand b e (D.strip b p) = D.piece none (e p) := rfl

/-- A strip chart fixed below a collar makes the expansion fixed there as well. -/
theorem expand_eq_of_longitude_le (e : BoundedStrip b.val ≃ₜ BoundedStrip a) (c : LongRay)
    (he : ∀ p : BoundedStrip b.val, p.1.val ≤ c →
      (e p).1.val = p.1.val ∧ (e p).2 = p.2) (p : D.Stage b) (hp : longitude p.val ≤ c) :
    D.expand b e p = D.piece (some b) p := by
  obtain ⟨p, hpstage⟩ := p
  cases p with
  | inl p =>
    obtain ⟨hx, hy⟩ := he (⟨p.1.val, p.1.property, hpstage⟩, p.2) hp
    exact Subtype.ext (congrArg stripPoint (Prod.ext (Subtype.ext hx) hy))
  | inr p => rfl

/-- Expansion remains injective because its strip map is a homeomorphism. -/
theorem injective_expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) :
    Function.Injective (D.expand b e) := by
  rintro ⟨p, hp⟩ ⟨q, hq⟩ he
  cases p with
  | inl p =>
    cases q with
    | inl q =>
      have h := Sum.inl.inj (congrArg (fun p : D.Old ↦ p.val) he)
      have hcoord : e (⟨p.1.val, p.1.property, hp⟩, p.2) =
          e (⟨q.1.val, q.1.property, hq⟩, q.2) :=
        Prod.ext (Subtype.ext (congrArg (fun p : Strip ↦ p.1.val) h))
          (congrArg (fun p : Strip ↦ p.2) h)
      have hcoord' := e.injective hcoord
      exact Subtype.ext (congrArg stripPoint
        (Prod.ext (Subtype.ext (congrArg (fun p : BoundedStrip b.val ↦ p.1.val) hcoord'))
          (congrArg (fun p : BoundedStrip b.val ↦ p.2) hcoord')))
    | inr q =>
      have h := congrArg (fun p : D.Old ↦ p.val) he
      change Sum.inl _ = Sum.inr _ at h
      cases h
  | inr p =>
    cases q with
    | inl q =>
      have h := congrArg (fun p : D.Old ↦ p.val) he
      change Sum.inr _ = Sum.inl _ at h
      cases h
    | inr q => exact Subtype.ext (congrArg (fun p : D.Old ↦ p.val) he)

/-- Every point lies in the strip or strictly before any collar beyond its last fibre. -/
theorem strip_or_longitude_lt (c : LongRay) (hc : cut b.val < c) (p : D.Stage b) :
    (∃ q : BoundedStrip b.val, D.strip b q = p) ∨ longitude p.val < c := by
  obtain ⟨p, hp⟩ := p
  cases p with
  | inl p => exact Or.inl ⟨(⟨p.1.val, p.1.property, hp⟩, p.2), rfl⟩
  | inr p => exact Or.inr ((strictMono_cut.monotone hp).trans_lt hc)

/-- A collar-fixed strip chart defines a continuous expansion of the whole stage. -/
theorem continuous_expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) (c : LongRay)
    (hc : cut b.val < c) (he : ∀ p : BoundedStrip b.val, p.1.val ≤ c →
      (e p).1.val = p.1.val ∧ (e p).2 = p.2) : Continuous (D.expand b e) := by
  rw [continuous_iff_continuousAt]
  intro p
  rcases D.strip_or_longitude_lt b c hc p with ⟨q, rfl⟩ | hp
  · apply (D.isOpenEmbedding_strip b).continuousAt_iff.1
    exact ((D.continuous_piece none).comp e.continuous).continuousAt
  · have hopen : IsOpen {q : D.Stage b | longitude q.val < c} :=
      isOpen_lt (D.longitudeContinuous b) continuous_const
    apply (D.continuous_piece (some b)).continuousAt.congr
    filter_upwards [hopen.mem_nhds hp] with q hq
    exact (D.expand_eq_of_longitude_le b e c he q hq.le).symm

/-- A collar-fixed expansion is open, using the same two open pieces. -/
theorem isOpenMap_expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) (c : LongRay)
    (hc : cut b.val < c) (he : ∀ p : BoundedStrip b.val, p.1.val ≤ c →
      (e p).1.val = p.1.val ∧ (e p).2 = p.2) : IsOpenMap (D.expand b e) := by
  intro U hU
  rw [isOpen_iff_forall_mem_open]
  rintro y ⟨p, hp, rfl⟩
  rcases D.strip_or_longitude_lt b c hc p with ⟨q, rfl⟩ | hpcl
  · let V := D.strip b ⁻¹' U
    refine ⟨D.piece none '' (e '' V), ?_,
      (D.isOpenEmbedding_piece none).isOpenMap _
        (e.isOpenMap V (hU.preimage (D.isOpenEmbedding_strip b).continuous)), ?_⟩
    · rintro _ ⟨_, ⟨r, hr, rfl⟩, rfl⟩
      exact ⟨D.strip b r, hr, rfl⟩
    · exact ⟨e q, ⟨q, hp, rfl⟩, rfl⟩
  · let V : Set (D.Stage b) := U ∩ {q | longitude q.val < c}
    have hV : IsOpen V := hU.inter (isOpen_lt (D.longitudeContinuous b) continuous_const)
    refine ⟨D.piece (some b) '' V, ?_, (D.isOpenEmbedding_piece (some b)).isOpenMap V hV, ?_⟩
    · rintro _ ⟨q, hq, rfl⟩
      exact ⟨q, hq.1, D.expand_eq_of_longitude_le b e c he q hq.2.le⟩
    · exact ⟨p, ⟨hp, hpcl⟩, (D.expand_eq_of_longitude_le b e c he p hpcl.le).symm⟩

/-- Expanding only the unused collar gives an actual open embedding of the earlier plane. -/
theorem isOpenEmbedding_expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) (c : LongRay)
    (hc : cut b.val < c) (he : ∀ p : BoundedStrip b.val, p.1.val ≤ c →
      (e p).1.val = p.1.val ∧ (e p).2 = p.2) : IsOpenEmbedding (D.expand b e) :=
  .of_continuous_injective_isOpenMap (D.continuous_expand b e c hc he)
    (D.injective_expand b e) (D.isOpenMap_expand b e c hc he)

/-- One earlier stage enlarged by the full bounded native strip. -/
def enlarged : Set D.Old := {p | p.val ∈ stage b.val ∨ p.val ∈ range stripPoint}

/-- The expansion has exactly the enlarged-stage carrier. -/
theorem range_expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) :
    range (D.expand b e) = D.enlarged b := by
  ext p
  constructor
  · rintro ⟨⟨q, hq⟩, rfl⟩
    cases q with
    | inl q => exact Or.inr ⟨_, rfl⟩
    | inr q => exact Or.inl hq
  · intro hp
    obtain ⟨p, hpold⟩ := p
    cases p with
    | inl p =>
      let q : BoundedStrip a := (⟨p.1.val, p.1.property, hpold⟩, p.2)
      refine ⟨D.strip b (e.symm q), ?_⟩
      rw [D.expand_strip, e.apply_symm_apply]
      rfl
    | inr p =>
      have hpstage : fibrePoint p.1 p.2 ∈ stage b.val := by
        rcases hp with h | ⟨q, hq⟩
        · exact h
        · cases hq
      exact ⟨⟨fibrePoint p.1 p.2, hpstage⟩, rfl⟩

/-- An actual collar stretch gives the enlarged stage as an open copy of the earlier plane. -/
theorem exists_open_expansion : ∃ e : BoundedStrip b.val ≃ₜ BoundedStrip a,
    IsOpenEmbedding (D.expand b e) := by
  obtain ⟨c, hbc, hcb⟩ := exists_between (strictMono_cut (lt_next b.val))
  have hc : (⊥ : LongRay) < c := bot_le.trans_lt hbc
  have hca : c < cut (next a) := hcb.trans_le
    (strictMono_cut.monotone (monotone_next b.property.le))
  obtain ⟨f⟩ := nonempty_orderIso_longRay_Icc hcb hca
  let e : BoundedStrip b.val ≃ₜ BoundedStrip a :=
    (collarOrderIso hc hcb hca f).toHomeomorph.prodCongr (Homeomorph.refl _)
  refine ⟨e, D.isOpenEmbedding_expand b e c hbc ?_⟩
  intro p hp
  exact ⟨collarMap_of_le hc hcb hca f p.1 hp, rfl⟩

/-- The enlarged plane stages are open in the actual old topology. -/
theorem isOpen_enlarged : IsOpen (D.enlarged b) := by
  obtain ⟨e, he⟩ := D.exists_open_expansion b
  rw [← D.range_expand b e]
  exact he.isOpen_range

/-- Each enlarged stage has a plane chart, with no compatibility assumption on that chart. -/
theorem nonempty_homeomorph_enlarged : Nonempty (D.enlarged b ≃ₜ (ℝ × ℝ)) := by
  obtain ⟨e, he⟩ := D.exists_open_expansion b
  let r : range (D.expand b e) ≃ₜ D.enlarged b := Homeomorph.setCongr (D.range_expand b e)
  exact ⟨r.symm.trans (he.isEmbedding.toHomeomorph.symm.trans (D.chart b))⟩

/-- Enlarged stages form an increasing family. -/
theorem monotone_enlarged : Monotone D.enlarged := by
  intro b c hbc p hp
  rcases hp with hp | hp
  · exact Or.inl (monotone_stage hbc hp)
  · exact Or.inr hp

/-- At a positive stage, the earlier enlarged stages cover the old carrier. -/
theorem cover_enlarged (ha : zero < a) : ⋃ b : Iio a, D.enlarged b = univ := by
  apply eq_univ_of_forall
  rintro ⟨p, hp⟩
  cases p with
  | inl p => exact mem_iUnion.2 ⟨⟨zero, ha⟩, Or.inr ⟨p, rfl⟩⟩
  | inr p =>
    exact mem_iUnion.2 ⟨⟨p.1.val, hp⟩, Or.inl (show p.1.val ≤ p.1.val from le_rfl)⟩

/-- The actual old-stage topology is a plane at every positive countable stage. -/
theorem nonempty_homeomorph_old (ha : zero < a) : Nonempty (D.Old ≃ₜ (ℝ × ℝ)) := by
  let : Nonempty (Iio a) := ⟨⟨zero, ha⟩⟩
  obtain ⟨c, hc, hct⟩ := exists_seq_monotone_tendsto_atTop_atTop (Iio a)
  have hcofinal : ∀ b : Iio a, ∃ n, b ≤ c n := fun b ↦
    (hct.eventually (eventually_ge_atTop b)).exists
  let U : ℕ → Set D.Old := fun n ↦ D.enlarged (c n)
  have hcover : ⋃ n, U n = univ := by
    apply eq_univ_of_forall
    intro p
    obtain ⟨b, hb⟩ := mem_iUnion.1 ((D.cover_enlarged ha).symm ▸ mem_univ p)
    obtain ⟨n, hn⟩ := hcofinal b
    exact mem_iUnion.2 ⟨n, D.monotone_enlarged hn hb⟩
  exact BrownMonotone.nonempty_homeomorph_of_open_exhaustion
    (fun n ↦ D.isOpen_enlarged (c n)) (D.monotone_enlarged.comp hc) hcover
    (fun n ↦ Classical.choice (D.nonempty_homeomorph_enlarged (c n)))

end TopologyByExample.GoodManifold.EarlierStages
