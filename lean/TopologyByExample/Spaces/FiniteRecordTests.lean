/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteRecords
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Cardinals.Basic
import Mathlib.Analysis.Real.Cardinality

/-!
# Large closed discrete levels in the space of finite records

Arbitrarily high records with a prescribed set of requirements witness
large disjoint families of open sets inside any neighbourhood. The
rank-zero points obstruct star-Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.FiniteRecords

open Point

private def level (n : ℕ) := {x : Point | rank x = n}

private theorem level_closed (n : ℕ) : IsClosed (level n) := by
  refine isOpen_compl_iff.mp fun x hx ↦ ⟨n, fun y hy he ↦ hx ?_⟩
  exact (equal_of_basic hy (le_of_eq he)) ▸ he

private theorem level_discrete (n : ℕ) : IsDiscrete (level n) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨_, basic_open x n, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨self_basic _ _, hx⟩)⟩
  exact fun _ hy ↦ equal_of_basic hy.1 (le_of_eq hy.2)

instance : SigmaClosedDiscreteSpace Point :=
  ⟨level, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨rank x, rfl⟩,
    fun _ ↦ ⟨level_closed _, level_discrete _⟩⟩

private theorem large : 2 ^ 𝔠 < #Label := by
  unfold Label
  rw [mk_set, mk_set, mk_real]
  exact cantor _

private theorem large' : 𝔠 < #Label := (cantor _).trans large

private theorem uncountable_label : ¬ (Set.univ : Set Label).Countable := by
  intro h
  have hle := mk_le_aleph0_iff.mpr (countable_univ_iff.mp h)
  exact large'.not_ge (hle.trans aleph0_le_continuum)

private def zero (i : Label) := node 0 i [] []

private theorem zero_injective : Function.Injective zero :=
  fun _ _ h ↦ congrArg label h

/-- The rank-zero points form a large closed discrete set. -/
theorem closedDiscrete : ∃ s : Set Point, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨level 0, level_closed _, level_discrete _, large'.le.trans ?_⟩
  exact mk_le_of_injective (f := fun i ↦ (⟨zero i, rfl⟩ : level 0))
    fun _ _ h ↦ zero_injective (congrArg Subtype.val h)

/-- The labels alone give more than two to the continuum many points. -/
theorem not_small : ¬ #Point ≤ 2 ^ 𝔠 :=
  fun h ↦ large.not_ge ((mk_le_of_injective zero_injective).trans h)

/-- A dense set must meet the disjoint open sets at rank zero. -/
theorem not_smallDensity : ¬ Cardinals.density Point ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hn⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  choose z hz hm using fun i ↦ hd.inter_open_nonempty _ (basic_open (zero i) 0)
    ⟨_, self_basic _ _⟩
  let f : Label → D := fun i ↦ ⟨z i, hm i⟩
  have hi : Function.Injective f := by
    intro i j he
    have he' : z i = z j := congrArg Subtype.val he
    exact zero_injective (equal_of_inter (n := 0) le_rfl le_rfl ⟨z i, hz i, he'.symm ▸ hz j⟩)
  exact large'.not_ge ((mk_le_of_injective hi).trans hn)

private theorem large_level {x : Point} {U : Set Point} (hu : U ∈ 𝓝 x) :
    ∃ n, ∀ i : Label, ∃ y ∈ U ∩ level n, label y = i := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨m, hs⟩ := ho _ hx
  obtain ⟨k, hk, he⟩ := realize subset_rfl (required_finite x) m
  refine ⟨k, fun i ↦ ?_⟩
  obtain ⟨y, hy, hi, hr, ha⟩ := he i
  refine ⟨y, ⟨hv (hs ⟨?_, ?_⟩), hy⟩, hi⟩
  · rw [hr]
    exact subset_insert _ _
  intro z hz hle
  rw [ha] at hz
  rcases hz with rfl | hz
  · exact (hk.not_ge (hy ▸ hle)).elim
  exact required_allowed _ hz

/-- Every neighbourhood contains uncountably many points on one closed discrete level. -/
theorem not_locallyLindelof : ¬ LocallyLindelofSpace Point := by
  intro h
  obtain ⟨U, hu, hl⟩ := h.out (zero ∅)
  obtain ⟨n, hn⟩ := large_level hu
  have hc := (hl.inter_right (level_closed n)).countable_of_isDiscrete
    ((level_discrete n).mono inter_subset_right)
  exact uncountable_label ((hc.image label).mono fun i _ ↦ hn i)

/-- Equal-rank basic open sets give uncountable cellularity in every neighbourhood. -/
theorem not_locallyCCC : ¬ LocallyCCCSpace Point := by
  intro h
  obtain ⟨U, hu, hc⟩ := h.out (zero ∅)
  obtain ⟨n, hn⟩ := large_level hu
  choose z hz he using hn
  let P (i : Label) : Set U := Subtype.val ⁻¹' basic (z i) n
  have hp {i j : Label} {x : U} (hi : x ∈ P i) (hj : x ∈ P j) : i = j := by
    have h' := equal_of_inter (n := n) (le_of_eq (hz i).2) (le_of_eq (hz j).2)
      ⟨x.val, hi, hj⟩
    exact (he i).symm.trans ((congrArg label h').trans (he j))
  have hm (i : Label) : (P i).Nonempty := ⟨⟨z i, (hz i).1⟩, self_basic _ _⟩
  have hi : Function.Injective P := by
    intro i j he'
    obtain ⟨x, hx⟩ := hm i
    exact hp hx (he' ▸ hx)
  have hd : (range P).PairwiseDisjoint id := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    exact disjoint_left.mpr fun _ h₁ h₂ ↦ hne (congrArg P (hp h₁ h₂))
  have hl := hc (range P) (forall_mem_range.mpr fun i ↦
    ⟨(basic_open _ _).preimage continuous_subtypeVal, hm i⟩) hd
  exact uncountable_label (by simpa only [preimage_range] using hl.preimage hi)

/-- A member of the basic cover can meet only finitely many rank-zero members. -/
theorem not_starLindelof : ¬ StarCover.StarLindelof Point := by
  intro h
  let U (x : Point) := basic x (rank x)
  obtain ⟨A, ha, hm⟩ := StarCover.FamilyStar.elim (b := .countable) h U
    (fun _ ↦ basic_open _ _) (fun x ↦ ⟨x, self_basic _ _⟩)
  have hc := (show A.Countable from ha).biUnion
    (fun x _ ↦ (allowed_finite x).countable)
  apply uncountable_label
  apply (hc.image label).mono
  intro i _
  obtain ⟨x, hx, y, hy, z, hz, hz'⟩ := hm (zero i)
  have he := equal_of_basic hx (Nat.zero_le _)
  refine ⟨zero i, mem_iUnion₂.mpr ⟨y, hy, ?_⟩, rfl⟩
  rw [← he] at hz
  exact allowed_of_inter ⟨z, hz, hz'⟩ (Nat.zero_le _)

end TopologyByExample.FiniteRecords
