/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HittingFilter
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.DeltaPytkeev
public import TopologyByExample.Theorems.ReznichenkoBasic
public import TopologyByExample.Theorems.SmallClasses

/-!
# An almost discrete Reznichenko space without the Pytkeev property

At the nonisolated point, positive selections give countable strong fan
tightness. Their blocks witness the Reznichenko property. The hitting
condition rules out both Pytkeev witnesses and infinite compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.HittingFilter

/-- The point zero has neighbourhoods given by the filter. Other points
are isolated. -/
@[instance_reducible] def topology (F : Filter ℕ) : TopologicalSpace ℕ where
  IsOpen U := 0 ∈ U → U ∈ F
  isOpen_univ := fun _ ↦ univ_mem
  isOpen_inter a b ha hb h := inter_mem (ha h.1) (hb h.2)
  isOpen_sUnion s hs h := by
    obtain ⟨U, hu, h0⟩ := h
    exact mem_of_superset (hs U hu h0) (subset_sUnion_of_mem hu)

variable {F : Filter ℕ}

private theorem closure_zero (h : Good F) : 0 ∈ @closure ℕ (topology F) {0}ᶜ := by
  let := topology F
  apply mem_closure_iff.mpr
  intro U ho h0
  exact h.proper.nonempty_of_mem (inter_mem (ho h0)
    (h.cof (finite_singleton 0).compl_mem_cofinite))

private theorem external {x : ℕ} {A : Set ℕ} (hx : x ∈ @closure ℕ (topology F) A)
    (hn : x ∉ A) : x = 0 ∧ Positive F A := by
  let := topology F
  have he : x = 0 := by
    by_contra hne
    have ho : IsOpen ({x} : Set ℕ) := fun h ↦ (hne (mem_singleton_iff.mp h).symm).elim
    obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp hx _ ho rfl
    exact hn hm
  subst x
  refine ⟨rfl, fun U hu ↦ ?_⟩
  have ho : IsOpen (insert 0 U) := fun _ ↦ mem_of_superset hu (subset_insert _ _)
  obtain ⟨y, hy, hm⟩ := mem_closure_iff.mp hx _ ho (mem_insert _ _)
  exact ⟨y, hm, hy.resolve_left (fun h ↦ hn (h ▸ hm))⟩

private theorem meet_blocks {e : ℕ → ℕ} (he : Protected F e) (U : Set ℕ) (hu : U ∈ F) :
    ∀ᶠ n in atTop, (block e n ∩ U).Nonempty := by
  filter_upwards [he.2 U hu 1] with n hn
  exact (ncard_pos ((block_finite _ n).inter_of_left _)).mp hn

/-- The point zero is the only nonisolated point. -/
theorem Good.almostDiscrete (h : Good F) : @AlmostDiscreteSpace ℕ (topology F) := by
  let := topology F
  refine ⟨0, ?_, fun x hx h ↦ (hx (mem_singleton_iff.mp h).symm).elim⟩
  intro ho
  obtain ⟨_, rfl, hn⟩ := mem_closure_iff.mp (closure_zero h) _ ho rfl
  exact hn rfl

/-- Selectors from positive sets meet every neighbourhood of zero. -/
theorem Good.strongFan (h : Good F) : @FanTightness .one ℕ (topology F) := by
  let := topology F
  constructor
  intro x A ha
  suffices ∃ e : ℕ → ℕ, (∀ i, e i ∈ A i) ∧ x ∈ closure (range e) by
    obtain ⟨e, he, hx⟩ := this
    exact ⟨fun i ↦ {e i}, fun i ↦ singleton_subset_iff.mpr (he i),
      fun i ↦ CoverGames.Size.allows_singleton _ _, closure_mono
        (range_subset_iff.mpr fun i ↦ mem_iUnion.mpr ⟨i, rfl⟩) hx⟩
  by_cases hx : ∃ i, x ∈ A i
  · obtain ⟨i, hi⟩ := hx
    have hne (n) : (A n).Nonempty := by
      obtain ⟨y, _, hy⟩ := mem_closure_iff.mp (ha n) _ isOpen_univ (mem_univ _)
      exact ⟨y, hy⟩
    choose f hf using hne
    refine ⟨fun j ↦ if i = j then x else f j, fun j ↦ ?_, subset_closure ⟨i, ite_eq_left rfl⟩⟩
    dsimp only
    split
    · subst j
      exact hi
    exact hf j
  have hp (i) := external (ha i) (fun h ↦ hx ⟨i, h⟩)
  obtain ⟨e, he, hq⟩ := h.select A fun i ↦ (hp i).2
  refine ⟨e, he, mem_closure_iff.mpr fun U ho hxu ↦ ?_⟩
  obtain ⟨_, _, ⟨j, _, rfl⟩, hy⟩ := (meet_blocks hq U (ho ((hp 0).1 ▸ hxu))).exists
  exact ⟨_, hy, mem_range_self _⟩

/-- A selector for the constant sequence gives the required disjoint blocks. -/
theorem Good.reznichenko (h : Good F) : @ReznichenkoSpace ℕ (topology F) := by
  let := topology F
  refine ReznichenkoSpace.iff_sets.mpr fun A x hx hn ↦ ?_
  obtain ⟨rfl, hp⟩ := external hx hn
  obtain ⟨e, he, hq⟩ := h.select (fun _ ↦ A) (fun _ ↦ hp)
  refine ⟨block e, fun n ↦ ⟨block_finite _ _, ?_⟩, block_disjoint hq.1.injective,
    fun U ho h0 ↦ meet_blocks hq U (ho h0)⟩
  rintro _ ⟨i, _, rfl⟩
  exact he _

/-- The nonzero points cannot have a Pytkeev family at zero. -/
theorem Good.not_pytkeev (h : Good F) : ¬ @PytkeevSpace ℕ (topology F) := by
  let := topology F
  intro hp
  obtain ⟨B, hb, href⟩ := hp.out _ _ (closure_zero h) (fun hn ↦ hn rfl)
  obtain ⟨U, hu, hm⟩ := h.hit B fun n ↦ (hb n).2
  have ho : IsOpen (insert 0 U) := fun _ ↦ mem_of_superset hu (subset_insert _ _)
  obtain ⟨n, hn⟩ := href _ ho (mem_insert _ _)
  exact hm n fun _ hx ↦ (hn hx).resolve_left ((hb n).1 hx)

/-- Every infinite set contains an infinite closed discrete subspace. -/
theorem Good.anticompact (h : Good F) : @AnticompactSpace ℕ (topology F) := by
  let := topology F
  constructor
  intro K hk
  by_contra hi
  obtain ⟨U, hu, hm⟩ := h.hit (fun n ↦ K \ Iic n) fun n ↦
    (show K.Infinite from hi).sdiff (finite_Iic n)
  let D := K \ insert 0 U
  have hcl : IsClosed D := by
    apply isOpen_compl_iff.mp
    exact fun _ ↦ mem_of_superset hu fun _ hx hd ↦ hd.2 (mem_insert_of_mem _ hx)
  have hd : IsDiscrete D := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro y hy
    refine ⟨{y}, ?_, inter_eq_left.mpr (singleton_subset_iff.mpr hy)⟩
    exact fun he ↦ (hy.2 (Or.inl (mem_singleton_iff.mp he).symm)).elim
  obtain ⟨n, hn⟩ := ((hk.of_isClosed_subset hcl sdiff_subset).finite hd).bddAbove
  apply hm n
  rintro y ⟨hy, hl⟩
  by_contra hnot
  have h0 : y ≠ 0 := fun he ↦ hl (he.symm ▸ Nat.zero_le n)
  exact hl (hn ⟨hy, fun he ↦ hnot (he.resolve_left h0)⟩)

variable (h : Cardinal.continuum.{0} = Cardinal.aleph 1)

/-- The almost discrete space associated to the filter constructed under CH. -/
def Space (_h : Cardinal.continuum.{0} = Cardinal.aleph 1) := ℕ

instance : TopologicalSpace (Space h) := topology (exists_good h).choose

instance : Nonempty (Space h) := inferInstanceAs (Nonempty ℕ)

instance : Nontrivial (Space h) := inferInstanceAs (Nontrivial ℕ)

instance : Countable (Space h) := inferInstanceAs (Countable ℕ)

end TopologyByExample.HittingFilter
