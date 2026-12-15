/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneValues
public import TopologyByExample.Cardinals.StandardStoneDiscrete
public import TopologyByExample.Spaces.StrongUltrafilter
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A countable discrete core with ultrafilter limits

If all free ultrafilters occur among the traces, the characters of the
added points cannot be bounded below the continuum. Such a bound would
also apply throughout the Stone–Čech compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter StrongUltrafilter

theorem mk_free : #Free = 2 ^ 𝔠 := by
  have h (u : StoneCechRemainder) : (u.val : Filter ℕ) ≤ cofinite := by
    rcases u.val.le_cofinite_or_eq_pure with he | ⟨n, hn⟩
    · exact he
    exact (u.property ⟨n, hn.symm⟩).elim
  let f := fun u : StoneCechRemainder ↦ (⟨u.val, h u⟩ : Free)
  have hi : Function.Injective f := fun _ _ he ↦ Subtype.ext (congrArg (fun v : Free ↦ v.val) he)
  refine le_antisymm ?_ (StoneCechRemainder.cardinality.ge.trans (mk_le_of_injective hi))
  exact (mk_subtype_le _).trans_eq (by rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0])

/-- A common infinite bound for the bases of all free ultrafilters
on ℕ bounds the character of βℕ, so it is at least the continuum. -/
theorem continuum_le_of_free {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    (h : ∀ p : Free, ultraCharacter p.val ≤ κ) : 𝔠 ≤ κ := by
  refine beta_nat_tightness.trans ((tightness_le_character _).trans ?_)
  rw [character_le_iff hk]
  intro u
  rcases u.le_cofinite_or_eq_pure with hu | ⟨n, rfl⟩
  · obtain ⟨B, hb, hs, hc⟩ := (ultraCharacter_le_iff u).mp (h ⟨u, hu⟩)
    let W (A : Set ℕ) := {v : Ultrafilter ℕ | A ∈ v}
    refine ⟨W '' B, ?_, ?_, mk_image_le.trans hc⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨ultrafilter_isOpen_basic b, hb b hB⟩
    intro V ho hx
    obtain ⟨_, ⟨A, rfl⟩, hA, hsub⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hx ho
    obtain ⟨b, hB, hbA⟩ := hs A hA
    exact ⟨W b, mem_image_of_mem _ hB, fun v hv ↦ hsub (mem_of_superset hv hbA)⟩
  exact ⟨{{pure n}}, by simpa using isOpen_singleton_pure ℕ n,
    fun _ _ h ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr h⟩,
    (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩

/-- Countable open neighbourhoods yield local bases of size at most continuum. -/
theorem character_le_of_countable_neighbourhoods {X : Type} [TopologicalSpace X]
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable) :
    character X ≤ 𝔠 := by
  rw [character_le_iff aleph0_le_continuum]
  intro x
  obtain ⟨V, ho, hx, hc⟩ := h x
  let B := {b : Set X | IsOpen b ∧ x ∈ b ∧ b ⊆ V}
  refine ⟨B, fun _ hb ↦ ⟨hb.1, hb.2.1⟩, fun U hU hxU ↦
    ⟨V ∩ U, ⟨ho.inter hU, ⟨hx, hxU⟩, inter_subset_left⟩, inter_subset_right⟩, ?_⟩
  have hs : B ⊆ 𝒫 V := fun _ hb ↦ hb.2.2
  refine (mk_le_mk_of_subset hs).trans ?_
  rw [mk_powerset, ← two_power_aleph0]
  exact power_le_power_left (by norm_num) (le_aleph0_iff_set_countable.mpr hc)

/-- A countable discrete core and labelled points with prescribed trace filters. -/
structure Tips (X A : Type) [TopologicalSpace X] where
  /-- Natural points. -/
  n : ℕ → X
  /-- Labelled points. -/
  t : A → X
  /-- Trace filters. -/
  F : A → Filter ℕ
  n_inj : Function.Injective n
  t_inj : Function.Injective t
  ne : ∀ i a, n i ≠ t a
  cover : ∀ x : X, (∃ i, x = n i) ∨ ∃ a, x = t a
  opens : ∀ U : Set X, IsOpen U ↔ ∀ a, t a ∈ U → n ⁻¹' U ∈ F a

namespace Tips

variable {X A : Type} [TopologicalSpace X] (s : Tips X A)

theorem open_tip (a : A) {B : Set ℕ} (hb : B ∈ s.F a) :
    IsOpen (insert (s.t a) (s.n '' B)) := by
  apply (s.opens _).mpr
  intro b h
  have he : b = a := s.t_inj (h.resolve_right (by
    rintro ⟨i, _, hi⟩
    exact s.ne i b hi))
  subst b
  exact mem_of_superset hb fun _ hi ↦ mem_insert_of_mem _ (mem_image_of_mem _ hi)

include s in
theorem neighbourhoods (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable := by
  rcases s.cover x with ⟨i, rfl⟩ | ⟨a, rfl⟩
  · exact ⟨{s.n i}, (s.opens _).mpr fun a h ↦ ((s.ne i a) (mem_singleton_iff.mp h).symm).elim,
      mem_singleton _, countable_singleton _⟩
  exact ⟨_, s.open_tip a univ_mem, mem_insert _ _, (countable_univ.image s.n).insert _⟩

theorem closed : IsClosed (range s.t) :=
  isOpen_compl_iff.mp ((s.opens _).mpr fun a h ↦ (h (mem_range_self a)).elim)

theorem discrete : IsDiscrete (range s.t) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨a, rfl⟩
  refine ⟨_, s.open_tip a univ_mem, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨mem_insert _ _, mem_range_self _⟩)⟩
  rintro _ ⟨h, b, rfl⟩
  exact h.resolve_right (by rintro ⟨i, _, he⟩; exact s.ne i b he)

include s in
theorem extent : #A ≤ Cardinals.extent X := by
  rw [← mk_range_eq _ s.t_inj]
  exact mk_le_extent s.closed s.discrete

theorem character (h : ∀ p : Free, ∃ a, s.F a = p.val.toFilter) :
    Cardinals.character X = 𝔠 := by
  refine le_antisymm (character_le_of_countable_neighbourhoods s.neighbourhoods)
    (continuum_le_of_free (aleph0_le_character _) ?_)
  intro p
  obtain ⟨a, ha⟩ := h p
  refine ultraCharacter_le_character_of_trace p.val s.n (s.t a)
    (fun V ho hx ↦ by
      change s.n ⁻¹' V ∈ p.val.toFilter
      rw [← ha]
      exact (s.opens _).mp ho a hx) ?_
  intro B hB
  refine ⟨_, s.open_tip a (B := B) (ha.symm ▸ (show B ∈ p.val.toFilter from hB)),
    mem_insert _ _, fun i hi ↦ ?_⟩
  obtain ⟨j, hj, he⟩ := hi.resolve_left (s.ne i a)
  exact s.n_inj he ▸ hj

end Tips

assert_standard_axioms Tips.character
assert_standard_axioms mk_free

end TopologyByExample.Cardinals.Standard
