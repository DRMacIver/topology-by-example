/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedDisk.Data
import Mathlib.Analysis.Real.Cardinality

/-!
# Choosing centres and countable families of tests under CH

Order the requested paths and closed sets by their ranks below the first uncountable
ordinal. Each path gets its own interior point by recursion. At that point we test
all earlier closed sets accumulating there. The isolated points omitted from any one
closed set account for only countably many exceptions by second countability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal TopologicalSpace

namespace TopologyByExample.TwistedDisk

private theorem rank_closed {X : Type} [TopologicalSpace X] [SecondCountableTopology X]
    (hCH : continuum.{0} = aleph 1) :
    Nonempty ({s : Set X // IsClosed s} ↪ OmegaOne) := by
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis X
  let : Countable B := hBc.to_subtype
  let code (s : {s : Set X // IsClosed s}) := {b : B | b.val ⊆ s.valᶜ}
  have hinj : Function.Injective code := by
    intro s t he
    apply Subtype.ext
    apply compl_injective
    apply hB.eq_of_forall_subset_iff s.property.isOpen_compl t.property.isOpen_compl
    exact fun U hU ↦ Set.ext_iff.mp he ⟨U, hU⟩
  apply (Cardinal.le_def _ _).mp
  calc
    #{s : Set X // IsClosed s} ≤ #(Set B) := mk_le_of_injective hinj
    _ = 2 ^ #B := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = #OmegaOne := by rw [two_power_aleph0, hCH, OrdinalCardinalities.omegaOne]

private theorem rank_requests (hCH : continuum.{0} = aleph 1) :
    Nonempty (Request ↪ OmegaOne) := by
  obtain ⟨e⟩ := rank_closed (X := unitInterval × ℂ) hCH
  let graph (i : Request) : {s : Set (unitInterval × ℂ) // IsClosed s} :=
    ⟨{z | i.val z.1 = z.2}, isClosed_eq (i.val.continuous.comp continuous_fst) continuous_snd⟩
  refine ⟨⟨fun i ↦ e (graph i), fun i j h ↦ ?_⟩⟩
  apply Subtype.ext
  ext t
  have he := congrArg Subtype.val (e.injective h)
  exact (Set.ext_iff.mp he (t, j.val t)).mpr rfl

private theorem countable_isolated (s : Set ℂ) :
    {p | p ∈ s ∧ p ∉ closure (s \ {p})}.Countable := by
  let T := {p | p ∈ s ∧ p ∉ closure (s \ {p})}
  have : DiscreteTopology T := by
    apply discreteTopology_subtype_iff'.mpr
    rintro p ⟨hp, hn⟩
    refine ⟨(closure (s \ {p}))ᶜ, isClosed_closure.isOpen_compl, ?_⟩
    ext q
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · by_contra hq
      exact h.1 (subset_closure ⟨h.2.1, hq⟩)
    · obtain rfl := mem_singleton_iff.mp h
      exact ⟨hn, hp, hn⟩
  exact countable_coe_iff.mp (countable_of_Lindelof_of_discrete (X := T))

private theorem fresh_point (i : Request) {s : Set ℂ} (hs : s.Countable) :
    ∃ p ∈ range i.val, ‖p‖ < 1 ∧ p ∉ s := by
  obtain ⟨a, b, ha, hab⟩ := i.property
  let f (z : ℂ) := dist z (i.val a)
  have hr : 0 < min (1 - ‖i.val a‖) (f (i.val b)) :=
    lt_min (sub_pos.mpr ha) (dist_pos.mpr hab.symm)
  obtain ⟨r, hr', hn⟩ := not_subset.mp (show ¬ Ioo 0 _ ⊆ f '' s from fun h ↦
    hr.not_ge (Real.Ioo_countable_iff.mp ((hs.image f).mono h)))
  have hc : Continuous (fun t ↦ f (i.val t)) := i.val.continuous.dist continuous_const
  obtain ⟨t, ht⟩ := intermediate_value_univ a b hc
    (show r ∈ Icc (f (i.val a)) (f (i.val b)) from
      ⟨by simpa [f] using hr'.1.le, (lt_min_iff.mp hr'.2).2.le⟩)
  refine ⟨i.val t, ⟨t, rfl⟩, ?_, fun h ↦ hn ⟨_, h, ht⟩⟩
  have hlt : dist (i.val t) (i.val a) < 1 - ‖i.val a‖ :=
    ht.trans_lt (lt_min_iff.mp hr'.2).1
  rw [dist_eq_norm] at hlt
  linarith [norm_sub_norm_le (i.val t) (i.val a)]

private theorem distinct_centres (r : Request ↪ OmegaOne) :
    ∃ p : Request → ℂ, Function.Injective p ∧ ∀ i, p i ∈ range i.val ∧ ‖p i‖ < 1 := by
  have fresh (i : Request) (f : ∀ j, r j < r i → ℂ) :
      ∃ p ∈ range i.val, ‖p‖ < 1 ∧ ∀ j hj, p ≠ f j hj := by
    have : Countable {j : Request | r j < r i} :=
      ((OmegaOne.countable_Iio (r i)).preimage r.injective).to_subtype
    let F (j : {j : Request | r j < r i}) := f j j.property
    obtain ⟨p, hp, hlt, hn⟩ := fresh_point i (countable_range F)
    exact ⟨p, hp, hlt, fun j hj he ↦ hn ⟨⟨j, hj⟩, he.symm⟩⟩
  have wf : WellFounded (fun i j ↦ r i < r j) := InvImage.wf r wellFounded_lt
  let p : Request → ℂ := wf.fix fun i f ↦ (fresh i f).choose
  have hp (i : Request) : p i ∈ range i.val ∧ ‖p i‖ < 1 ∧ ∀ j, r j < r i → p i ≠ p j := by
    have he : p i = (fresh i (fun j _ ↦ p j)).choose := WellFounded.fix_eq _ _ _
    rw [he]
    exact (fresh i (fun j _ ↦ p j)).choose_spec
  refine ⟨p, ?_, fun i ↦ ⟨(hp i).1, (hp i).2.1⟩⟩
  intro i j hij
  rcases lt_trichotomy (r i) (r j) with h | h | h
  · exact ((hp j).2.2 i h hij.symm).elim
  · exact r.injective h
  · exact ((hp i).2.2 j h hij).elim

/-- Under CH, the centres can be chosen distinct, testing every closed subset
of the plane at all but countably many of the centres that lie in it. -/
public theorem exists_selection (hCH : continuum.{0} = aleph 1) : Nonempty Selection := by
  obtain ⟨r⟩ := rank_requests hCH
  obtain ⟨e⟩ := rank_closed (X := ℂ) hCH
  obtain ⟨p, hinj, hp⟩ := distinct_centres r
  let earlier (i : Request) := Subtype.val '' (e ⁻¹' Iic (r i))
  let tests (i : Request) := {s ∈ earlier i | p i ∈ closure (s \ {p i})}
  refine ⟨⟨p, hinj, fun i ↦ (hp i).2, fun i ↦ (hp i).1, tests, ?_,
    fun _ _ h ↦ h.2, ?_⟩⟩
  · intro i
    exact (((OmegaOne.countable_Iic (r i)).preimage e.injective).image
      Subtype.val).mono fun _ h ↦ h.1
  intro s hs
  let j : {t : Set ℂ // IsClosed t} := ⟨s, hs⟩
  refine (((OmegaOne.countable_Iio (e j)).preimage r.injective).union
    ((countable_isolated s).preimage hinj)).mono ?_
  rintro i ⟨hi, hn⟩
  by_cases h : r i < e j
  · exact Or.inl h
  · exact Or.inr ⟨hi, fun hacc ↦ hn ⟨⟨j, le_of_not_gt h, rfl⟩, hacc⟩⟩

end TopologyByExample.TwistedDisk
