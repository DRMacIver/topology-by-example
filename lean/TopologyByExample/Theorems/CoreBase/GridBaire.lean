/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.GridFibres
public import Mathlib.Topology.Baire.Lemmas
import TopologyByExample.Theorems.CoreBase.Branching
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Tactic.NormNum

/-!
# The category of the time and grid base

Where the grid is present, an open set can meet every fibre that it
already meets at arbitrarily low values of the first grid coordinate.
Only the optional final interval survives the intersection of the
corresponding dense open sets. The same argument applies through any
projection that lifts these specializations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace Topology.WithLowerSet

namespace TopologyByExample.CoreBase.Space

variable {F : Type} [TopologicalSpace F] {v : F × Grid} {P C Q : Bool}

private theorem whisker_residual {X : Type} [TopologicalSpace X] {p : X → Space v P C Q}
    (hp : Continuous p) (hl : ∀ x y, y ⤳ p x → ∃ z, z ⤳ x ∧ p z = y) :
    {x : X | Q = true ∧ 3 < (p x).time} ∈ residual X := by
  let low (n : ℕ) : Set Grid := {g | (ofLowerSet g).1 ≤ -(n : ℤ)}
  let U (n : ℕ) : Set X :=
    {x | (p x).vertex.2 ∈ low n} ∪ {x | Q = true ∧ 3 < (p x).time}
  have hu : ∀ n, U n ∈ residual X := by
    intro n
    have ho : IsOpen (low n) :=
      isOpen_iff_forall_specializes.mpr fun _ _ h hg ↦ (Grid.spec.mp h).1.trans hg
    refine residual_of_dense_open ((ho.preimage (continuous_vertex.snd.comp hp)).union
      (isOpen_const.inter (isOpen_Ioi.preimage (continuous_time.comp hp)))) ?_
    refine dense_iff_inter_open.mpr ?_
    rintro V hv ⟨x, hx⟩
    let b := p x
    by_cases h : Q = true ∧ 3 < b.time
    · exact ⟨x, hx, Or.inr h⟩
    let g := toLowerSet (min (ofLowerSet b.vertex.2).1 (-(n : ℤ)), (ofLowerSet b.vertex.2).2)
    let y : Space v P C Q := ⟨(b.time, (b.vertex.1, g), b.tag), b.allowed,
      fun hQ h3 ↦ (h ⟨hQ, h3⟩).elim, b.extra⟩
    have hy : y ⤳ b :=
      spec.mpr ⟨rfl, specializes_rfl.prod (Grid.spec.mpr ⟨min_le_left _ _, le_rfl⟩), id⟩
    obtain ⟨z, hz, he⟩ := hl x y hy
    refine ⟨z, hz.mem_open hv hx, Or.inl ?_⟩
    change (p z).vertex.2 ∈ low n
    rw [he]
    exact min_le_right (ofLowerSet b.vertex.2).1 (-(n : ℤ))
  refine mem_of_superset (countable_iInter_mem.mpr hu) ?_
  intro x hx
  obtain ⟨n, hn⟩ := exists_nat_gt (-(ofLowerSet (p x).vertex.2).1)
  refine (mem_iInter.mp hx n).resolve_left ?_
  change ¬(ofLowerSet (p x).vertex.2).1 ≤ -(n : ℤ)
  omega

/-- On the optional final interval the distinguished axis is open. -/
theorem whisker_embedding (hQ : Q = true) :
    IsOpenEmbedding (fun t : Ioo (3 : ℝ) 4 ↦ line v P C Q t) := by
  have ha : ∀ t ∈ Ioo (3 : ℝ) 4, Allowed P t :=
    fun _ ht ↦ ⟨le_trans (by norm_num) ht.1.le, fun _ ↦ ht.2.le⟩
  refine ⟨axis_embedding ha, ?_⟩
  have e : range (fun t : Ioo (3 : ℝ) 4 ↦ line v P C Q t) = time ⁻¹' Ioo 3 4 := by
    ext x
    constructor
    · rintro ⟨t, rfl⟩
      rw [mem_preimage, line_time (ha _ t.property)]
      exact t.property
    · intro hx
      exact ⟨⟨x.time, hx⟩, (whisker_unique hQ hx.1 (line_time x.allowed).symm).symm⟩
  rw [e]
  exact isOpen_Ioo.preimage continuous_time

/-- Category is unchanged under a split projection that lifts specializations
and is one-to-one above the final interval. -/
theorem category_of_projection {X : Type} [TopologicalSpace X] {p : X → Space v P C Q}
    {i : Space v P C Q → X} (hp : Continuous p) (hi : Continuous i) (he : LeftInverse p i)
    (hl : ∀ x y, y ⤳ p x → ∃ z, z ⤳ x ∧ p z = y)
    (hw : ∀ x, Q = true → 3 < (p x).time → i (p x) = x) :
    ¬BaireSpace X ∧ (¬IsMeagre (univ : Set X) ↔ Q = true) := by
  have hr := whisker_residual hp hl
  constructor
  · intro h
    have ha : (p (i (axis v C Q 0 zero_allowed))).time < 1 := by
      rw [he _]
      exact zero_lt_one
    obtain ⟨x, hx, _, ht⟩ := (dense_of_mem_residual hr).inter_open_nonempty _
      (isOpen_Iio.preimage (continuous_time.comp hp)) ⟨_, ha⟩
    exact (lt_trans ht (show (p x).time < 1 from hx)).not_ge (by norm_num)
  constructor
  · intro h
    by_contra hn
    exact h (mem_of_superset hr fun _ hx ↦ (hn hx.1).elim)
  · intro hQ hm
    let f := fun t : Ioo (3 : ℝ) 4 ↦ line v P C Q t
    have hf : IsOpenEmbedding f := whisker_embedding hQ
    have ho : IsOpenEmbedding (i ∘ f) := by
      refine ⟨(he.isEmbedding hp hi).comp hf.isEmbedding, ?_⟩
      have h : range (i ∘ f) = p ⁻¹' range f := by
        ext x
        constructor
        · rintro ⟨t, rfl⟩
          exact ⟨t, (he _).symm⟩
        · rintro ⟨t, ht⟩
          refine ⟨t, (congrArg i ht).trans (hw x hQ ?_)⟩
          rw [← ht]
          have ha : Allowed P t := ⟨le_trans (by norm_num) t.property.1.le,
            fun _ ↦ t.property.2.le⟩
          exact t.property.1.trans_eq (line_time ha).symm
      rw [h]
      exact hf.isOpen_range.preimage hp
    have : BaireSpace (Ioo (3 : ℝ) 4) := isOpen_Ioo.baireSpace
    have : Nonempty (Ioo (3 : ℝ) 4) := (nonempty_Ioo.mpr (by norm_num)).to_subtype
    exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty
      (hm.preimage_of_isOpenMap ho.continuous ho.isOpenMap)

private theorem category :
    ¬BaireSpace (Space v P C Q) ∧ (¬IsMeagre (univ : Set (Space v P C Q)) ↔ Q = true) :=
  category_of_projection (p := @id (Space v P C Q)) continuous_id continuous_id (fun _ ↦ rfl)
    (fun _ y hy ↦ ⟨y, hy, rfl⟩) (fun _ _ _ ↦ rfl)

/-- The open part below time one misses a residual set. -/
theorem not_baire : ¬BaireSpace (Space v P C Q) :=
  category.1

/-- The final interval is present exactly for bases of second category. -/
theorem second_category_iff : ¬IsMeagre (univ : Set (Space v P C Q)) ↔ Q = true :=
  category.2

end TopologyByExample.CoreBase.Space
