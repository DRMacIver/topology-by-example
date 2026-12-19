/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFilterTopology
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Spaces.Sphere
import Mathlib.Topology.Order.IntermediateValue

/-!
# Closed neighbourhoods and compact tests in the star with bands

Compact sets meet only finitely many spines outside any common radius.
Taking one point of positive radius on each spine gives an obstruction
to the compact test for closed sets. Open sets at positive height witness
failure of the weak Lindelöf property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.Bands

open Space WedgeAt

variable {X : Type} [TopologicalSpace X] {a : OmegaOne → Arm X} {s : Tag.S}

theorem t2 [CompactSpace X] [T2Space X] : T2Space (Space a) := by
  refine T2Space.of_injective_continuous (f := fun z : Space a ↦ fun i ↦ retract i z)
    ?_ (continuous_pi continuous_retract)
  rintro (_ | ⟨i, y⟩) (_ | ⟨j, z⟩) h
  · rfl
  · exact (z.prop (by simpa [retract] using (congrFun h j).symm)).elim
  · exact (y.prop (by simpa [retract] using congrFun h i)).elim
  by_cases e : i = j
  · subst j
    have hy : y = z := Subtype.ext (by simpa [retract] using congrFun h i)
    rw [hy]
  exact (y.prop (by simpa [retract, e] using congrFun h i)).elim

private def closedPatch (a : OmegaOne → Arm X) (d : ℝ) (b : OmegaOne)
    (E : Set OmegaOne) (i : OmegaOne) : Set X :=
  {x | (a i).r x ≤ d} ∪ ({x | (a i).h x ≤ d} ∩
    ({_x : X | i ∉ E} ∩ ({_x : X | b ≤ i} ∪ {x | 1 ≤ (rank b i : ℝ) * (a i).h x * d})))

private theorem regular_hub {U : Set (Space a)} (hu : U ∈ 𝓝 hub) :
    ∃ C ∈ 𝓝 hub, IsClosed C ∧ C ⊆ U := by
  obtain ⟨d, hd, b, E, he, hs⟩ := at_hub hu
  obtain ⟨e, he', hed⟩ := exists_between hd
  let C : Set (Space a) := {z | match z with
    | hub => True
    | pt i y => y.val ∈ closedPatch a e b E i}
  refine ⟨C, mem_of_superset ((ball_open he' b he).mem_nhds trivial) ?_, ?_, ?_⟩
  · rintro (_ | ⟨i, y⟩) hy
    · trivial
    rcases (show patch a e b E i y.val from hy) with hr | ⟨hh, hi, h⟩
    · exact .inl hr.le
    exact .inr ⟨hh.le, hi, h.imp_right LT.lt.le⟩
  · rw [← isOpen_compl_iff]
    refine ⟨fun i ↦ ?_, fun h ↦ (h trivial).elim⟩
    have h : arm i ⁻¹' C = closedPatch a e b E i := by
      ext x
      by_cases hx : x = (a i).o
      · subst x
        rw [mem_preimage, arm_root]
        exact iff_of_true trivial (.inl ((radius_root i).trans_le he'.le))
      rw [mem_preimage, arm_ne _ hx]
      rfl
    rw [preimage_compl, isOpen_compl_iff, h]
    refine (isClosed_le (a i).cr continuous_const).union
      ((isClosed_le (a i).ch continuous_const).inter (IsClosed.inter ?_ (IsClosed.union ?_
        (isClosed_le continuous_const ((continuous_const.mul (a i).ch).mul continuous_const)))))
    · by_cases h : i ∈ E <;> simp [h]
    by_cases h : b ≤ i <;> simp [h]
  rintro (_ | ⟨i, y⟩) hy
  · exact hs trivial
  apply hs
  rcases (show y.val ∈ closedPatch a e b E i from hy) with hr | ⟨hh, hi, h⟩
  · exact .inl (lt_of_le_of_lt hr hed)
  refine .inr ⟨lt_of_le_of_lt hh hed, hi, h.imp_right fun hle ↦ ?_⟩
  exact lt_of_le_of_lt hle (mul_lt_mul_of_pos_left hed (pos_of_mul_pos_left
    (zero_lt_one.trans_le hle) he'.le))

theorem regular [CompactSpace X] [T2Space X] : RegularSpace (Space a) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset ?_
  rintro (_ | ⟨i, y⟩) U hu
  · exact regular_hub hu
  rw [nhds_pt] at hu
  obtain ⟨B, hb, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    (inter_mem (mem_map.mp hu) (isOpen_compl_singleton.mem_nhds y.prop))
  refine ⟨_, (continuous_retract i).continuousAt.preimage_mem_nhds ?_,
    hc.preimage (continuous_retract i), ?_⟩
  · rwa [← arm_ne i y.prop, retract_arm]
  rintro (_ | ⟨j, z⟩) hz
  · exact ((hs hz).2 rfl).elim
  rw [← arm_ne j z.prop, mem_preimage] at hz
  by_cases he : i = j
  · subst j
    rw [retract_arm] at hz
    rw [← arm_ne i z.prop]
    exact (hs hz).1
  rw [retract_other he] at hz
  exact ((hs hz).2 rfl).elim

/-- Positive numbers on an uncountable set have a uniform positive lower
bound on an uncountable subset. -/
theorem uncountable_lower (r : OmegaOne → ℝ) (hr : ∀ i, 0 < r i) :
    ∃ d > 0, ¬ {i | d < r i}.Countable := by
  by_contra! h
  apply not_countable_univ (α := OmegaOne)
  refine (countable_iUnion fun n : ℕ ↦ h (1 / ((n : ℝ) + 1)) (by positivity)).mono ?_
  intro i _
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hr i)
  exact mem_iUnion.mpr ⟨n, hn⟩

variable [T1Space X]

/-- A compact set reaches only finitely many spines beyond radius c. -/
theorem finite_spines {K : Set (Space a)} (hk : IsCompact K) {c : ℝ} (hc : 0 < c) :
    {i | ∃ y, (pt i y : Space a) ∈ K ∧ (a i).h y.val = 0 ∧ c ≤ (a i).r y.val}.Finite := by
  classical
  let D := {i | ∃ y, (pt i y : Space a) ∈ K ∧ (a i).h y.val = 0 ∧ c ≤ (a i).r y.val}
  by_contra hn
  have hi : D.Infinite := hn
  let f := (Subtype.val : D → OmegaOne) ∘ hi.natEmbedding D
  have hf : Function.Injective f := Subtype.val_injective.comp (hi.natEmbedding D).injective
  obtain ⟨B, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  obtain ⟨b, hB⟩ := exists_gt B
  let U (i : OmegaOne) : Set (Space a) := ball c b ∅ ∪ range (pt i)
  have ho i : IsOpen (U i) := (ball_open hc b finite_empty).union (open_punctured_arm i)
  have hs : K ⊆ ⋃ i, U i := by
    rintro (_ | ⟨i, y⟩) _
    · exact mem_iUnion.mpr ⟨b, .inl trivial⟩
    exact mem_iUnion.mpr ⟨i, .inr (mem_range_self y)⟩
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover U ho hs
  apply (infinite_range_of_injective hf)
  refine t.finite_toSet.subset ?_
  rintro _ ⟨n, rfl⟩
  obtain ⟨y, hy, hyh, hyr⟩ := (show f n ∈ D from (hi.natEmbedding D n).prop)
  obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp (ht hy)
  rcases h with h | ⟨z, he⟩
  · have hlt := (hb (mem_range_self n)).trans_lt hB
    have hgt := ((Or.resolve_left h hyr.not_gt).2.2.resolve_left hlt.not_ge)
    simp only [hyh, mul_zero, zero_mul] at hgt
    exact (not_lt_of_ge zero_le_one hgt).elim
  rw [← (pt.inj he).1]
  exact hj

omit [T1Space X] in
private theorem small_spine (i : OmegaOne) {d : ℝ} (hd : 0 < d) :
    ∃ x, (a i).h x = 0 ∧ 0 < (a i).r x ∧ (a i).r x < d := by
  obtain ⟨y, hy, hr⟩ := (a i).tip
  let f (t : I) := (a i).H (t, y)
  have hf : Continuous f := (a i).H.continuous.comp (continuous_id.prodMk continuous_const)
  obtain ⟨e, he, he'⟩ := exists_between (lt_min hd hr)
  obtain ⟨t, ht⟩ := intermediate_value_univ (0 : I) 1 ((a i).cr.comp hf)
    (show e ∈ Icc _ _ from by simp [f, radius_root, he.le, (lt_min_iff.mp he').2.le])
  refine ⟨f t, le_antisymm (((a i).low _ _).trans_eq hy) ((a i).hn _), ?_, ?_⟩
  · exact he.trans_eq ht.symm
  exact ht.trans_lt (lt_min_iff.mp he').1

theorem no_compact_neighbourhood {K : Set (Space a)} (hk : IsCompact K) : K ∉ 𝓝 hub := by
  intro hn
  obtain ⟨d, hd, b, E, he, hs⟩ := at_hub hn
  choose y hy hr hlt using fun i ↦ small_spine (a := a) i hd
  obtain ⟨c, hc, h⟩ := uncountable_lower (fun i ↦ (a i).r (y i)) hr
  apply h
  refine (finite_spines hk hc).countable.mono fun i hi ↦ ?_
  have hne : y i ≠ (a i).o := fun e ↦ (hr i).ne' (((a i).zero _).mpr e)
  exact ⟨⟨y i, hne⟩, hs (.inl (hlt i)), hy i, le_of_lt hi⟩

local notation "W" => Tagged a s

theorem not_k [T1Space W] : ¬ CompactlyCoherentSpace W := by
  intro _
  choose y hy hr using fun i ↦ (a i).tip
  have hn (i : OmegaOne) : y i ≠ (a i).o := fun e ↦ (hr i).ne' (((a i).zero _).mpr e)
  obtain ⟨c, hc, h⟩ := uncountable_lower (fun i ↦ (a i).r (y i)) hr
  let D := {i | c < (a i).r (y i)}
  let g (i : OmegaOne) : W := inr (arm i (y i))
  let A := g '' D
  have ha : (inr hub : W) ∉ A := by
    rintro ⟨i, _, hi⟩
    have he : (arm i (y i) : Space a) = hub := inr_injective hi
    rw [arm_ne i (hn i)] at he
    contradiction
  have hcl : (inr hub : W) ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro U hu
    obtain ⟨d, hd, b, E, he, hs⟩ := at_hub
      (WedgeAt.continuous_inr.continuousAt.preimage_mem_nhds hu)
    obtain ⟨i, hi, hne⟩ := not_subset.mp (show ¬ D ⊆ Iio b ∪ E from
      fun hn ↦ h (((OmegaOne.countable_Iio b).union he.countable).mono hn))
    refine ⟨g i, hs ((arm_ball hd _ _ _ _).mpr (.inr ⟨?_, fun hi ↦ hne (.inr hi),
      .inl (le_of_not_gt fun h ↦ hne (.inl h))⟩)), mem_image_of_mem _ hi⟩
    rwa [hy i]
  apply ha
  refine closure_minimal (Subset.rfl (s := A)) ((CompactlyCoherentSpace.isClosed_iff A).mpr ?_) hcl
  intro K hK
  have hf := finite_spines (hK.image continuous_retractRight) hc
  have hk : (K ∩ A).Finite := by
    apply (hf.image g).subset
    rintro _ ⟨hz, i, hi, rfl⟩
    refine ⟨i, ⟨⟨y i, hn i⟩, ⟨_, hz, ?_⟩, hy i, le_of_lt hi⟩, rfl⟩
    simp [g, arm_ne _ (hn i)]
  exact ((hk.preimage Subtype.val_injective.injOn |>.subset
    (fun z hz ↦ ⟨z.prop, hz⟩))).isClosed

theorem not_weak : ¬ WeaklyLindelofSpace W := by
  intro _
  have pos (i : OmegaOne) : ∃ y, 0 < (a i).h y := by
    obtain ⟨y, hy⟩ := dense_iff_inter_open.mp (a i).dense univ isOpen_univ
      ⟨(a i).o, trivial⟩
    exact ⟨y, hy.2⟩
  choose y hy using pos
  obtain ⟨d, hd, h⟩ := uncountable_lower (fun i ↦ (a i).h (y i)) hy
  let b := Classical.arbitrary OmegaOne
  let B : Set (Space a) := ball d b ∅
  let U (i : OmegaOne) : Set W := retractRight ⁻¹' B ∪ inr '' range (pt i)
  have ho (i : OmegaOne) : IsOpen (U i) := by
    refine ((ball_open hd b finite_empty).preimage continuous_retractRight).union
      (isOpen_image_inr_of_notMem (open_punctured_arm i) ?_)
    rintro ⟨_, he⟩
    contradiction
  have hc (z : W) : ∃ i, z ∈ U i := by
    rcases Tag.parts z with ⟨x, rfl⟩ | ⟨x, rfl⟩
    · exact ⟨b, .inl (by rw [mem_preimage, retractRight_inl]; trivial)⟩
    cases x with
    | hub => exact ⟨b, .inl (by rw [mem_preimage, retractRight_inr]; trivial)⟩
    | pt i z => exact ⟨i, .inr (mem_image_of_mem _ (mem_range_self z))⟩
  obtain ⟨D, hD, hden⟩ := WeaklyLindelofSpace.elim U ho hc
  obtain ⟨i, hi, hne⟩ := not_subset.mp (show ¬ {i | d < (a i).h (y i)} ⊆ D from
    fun hn ↦ h (hD.mono hn))
  let V := {x | d < (a i).h x}
  have hne' {x : X} (hx : x ∈ V) : x ≠ (a i).o := by
    rintro rfl
    exact hd.not_gt (lt_of_lt_of_eq hx (height_root i))
  have hv : IsOpen ((inr : Space a → W) '' (arm i '' V)) := by
    refine isOpen_image_inr_of_notMem
      (open_arm i (isOpen_lt continuous_const (a i).ch) fun h ↦ hne' h rfl) ?_
    rintro ⟨x, hx, he⟩
    rw [arm_ne i (hne' hx)] at he
    contradiction
  obtain ⟨_, ⟨_, ⟨x, hx, rfl⟩, rfl⟩, hm⟩ := dense_iff_inter_open.mp hden _ hv
    ⟨_, mem_image_of_mem _ (mem_image_of_mem _ hi)⟩
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp hm
  rcases hj' with hB | ⟨_, ⟨z, rfl⟩, he⟩
  · rw [mem_preimage, retractRight_inr] at hB
    rcases (arm_ball hd b ∅ i x).mp hB with hr | hh
    · exact (not_lt_of_ge (le_trans (le_of_lt hx) ((a i).hr x))) hr
    exact (not_lt_of_ge (le_of_lt hx)) hh.1
  have eq := WedgeAt.inr_injective he
  rw [arm_ne i (hne' hx)] at eq
  exact hne ((pt.inj eq).1 ▸ hj)

end TopologyByExample.IndependentProjection.Bands
