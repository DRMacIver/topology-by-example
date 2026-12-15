/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneCube
public import TopologyByExample.Cardinals.StandardLimits
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cardinal functions on the Stone–Čech compactification of a discrete space

The principal ultrafilters form a dense set of isolated points. At a uniform
ultrafilter any local π-base must see as many of these points as there are.
The lower bounds on spread and tightness follow by mapping onto a Cantor cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable (X : Type u) [Infinite X]

/-- Existence of an ultrafilter avoiding all sets of smaller cardinality. -/
theorem exists_uniform_ultrafilter :
    ∃ p : Ultrafilter X, ∀ A : Set X, #A < #X → Aᶜ ∈ p := by
  let F : Filter X := {
    sets := {A : Set X | #↥(Aᶜ) < #X}
    univ_sets := by simpa using aleph0_pos.trans_le (aleph0_le_mk X)
    sets_of_superset := fun hs hst ↦
      (mk_le_mk_of_subset (compl_subset_compl.mpr hst)).trans_lt hs
    inter_sets := by
      intro A B hA hB
      change #↥((A ∩ B)ᶜ) < #X
      rw [compl_inter]
      exact (mk_union_le _ _).trans_lt (add_lt_of_lt (aleph0_le_mk X) hA hB) }
  have : F.NeBot := by
    rw [Filter.neBot_iff]
    intro h
    have hem : (∅ : Set X) ∈ F := h.symm ▸ Filter.mem_bot
    exact (lt_irrefl #X) (by simpa using (show #↥((∅ : Set X)ᶜ) < #X from hem))
  refine ⟨Ultrafilter.of F, fun A hA ↦ Ultrafilter.of_le F ?_⟩
  change #↥(Aᶜᶜ) < #X
  rwa [compl_compl]

omit [Infinite X] in
/-- Each principal ultrafilter is isolated. -/
theorem isOpen_singleton_pure (x : X) : IsOpen ({pure x} : Set (Ultrafilter X)) := by
  convert ultrafilter_isOpen_basic ({x} : Set X) using 1
  ext p
  refine ⟨fun h ↦ by rw [mem_singleton_iff.mp h]; simp, fun h ↦ ?_⟩
  obtain ⟨y, hy, hp⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton x) h
  exact hp.trans (congrArg pure (mem_singleton_iff.mp hy))

omit [Infinite X] in
/-- Cellularity of a discrete space's Stone–Čech compactification is at least
the size of the original space. -/
theorem mk_le_cellularity_ultrafilter : #X ≤ cellularity (Ultrafilter X) :=
  mk_le_cellularity_of_isolated Ultrafilter.pure_injective (isOpen_singleton_pure X)

/-- Principal singletons suffice for a π-base. -/
theorem piWeight_ultrafilter_le : piWeight (Ultrafilter X) ≤ #X := by
  rw [piWeight_le_iff (aleph0_le_mk X)]
  refine ⟨range fun x : X ↦ ({pure x} : Set (Ultrafilter X)), ⟨?_, ?_⟩, mk_range_le⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨isOpen_singleton_pure X x, singleton_nonempty _⟩
  intro U ho hn
  obtain ⟨_, hm, x, rfl⟩ := dense_iff_inter_open.mp denseRange_pure _ ho hn
  exact ⟨_, mem_range_self x, singleton_subset_iff.mpr hm⟩

/-- A local π-base at a uniform ultrafilter has size at least that of
the original discrete space. -/
theorem mk_le_piCharacter_ultrafilter : #X ≤ piCharacter (Ultrafilter X) := by
  obtain ⟨p, hp⟩ := exists_uniform_ultrafilter X
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff
    (X := Ultrafilter X) (aleph0_le_piCharacter _)).mp le_rfl p
  have hex (b : B) : ∃ x : X, pure x ∈ b.val := by
    obtain ⟨h, hn⟩ := ho b.val b.property
    obtain ⟨_, hm, x, rfl⟩ := dense_iff_inter_open.mp denseRange_pure _ h hn
    exact ⟨x, hm⟩
  choose x hx using hex
  by_contra! h
  have ha := hp (range x) (mk_range_le.trans_lt (hb.trans_lt h))
  obtain ⟨b, hB, hs⟩ := hr _ (ultrafilter_isOpen_basic _) ha
  have he : x ⟨b, hB⟩ ∈ (range x)ᶜ := hs (hx ⟨b, hB⟩)
  exact he (mem_range_self _)

/-- The usual clopen base has size at most the power set of the discrete space. -/
theorem weight_ultrafilter_le : weight (Ultrafilter X) ≤ 2 ^ #X := by
  rw [weight_le_iff ((aleph0_le_mk X).trans (cantor _).le)]
  exact ⟨_, ultrafilterBasis_is_basis, mk_range_le.trans_eq mk_set⟩

private theorem exists_cube_surjection :
    ∃ f : Ultrafilter X → CantorCube (2 ^ #X), Continuous f ∧ Function.Surjective f := by
  have : Nonempty (CantorCube (2 ^ #X)) := ⟨fun _ ↦ false⟩
  exact exists_surjection_ultrafilter
    (CantorCube.density_le_of_le_two_pow (aleph0_le_mk X) le_rfl)

/-- The Stone–Čech compactification has spread at least the cardinality
of the power set of the discrete space. -/
theorem power_le_spread_ultrafilter : 2 ^ #X ≤ spread (Ultrafilter X) := by
  obtain ⟨f, hf, hs⟩ := exists_cube_surjection X
  refine le_trans ?_ (spread_le_of_continuous_surjective hf hs)
  simpa only [mk_out] using! le_spread_cube ((2 ^ #X : Cardinal.{u}).out)

/-- Tightness is at least the cardinality of the power set of the discrete space. -/
theorem power_le_tightness_ultrafilter : 2 ^ #X ≤ tightness (Ultrafilter X) := by
  obtain ⟨f, hf, hs⟩ := exists_cube_surjection X
  refine le_trans ?_ (tightness_le_of_closed_surjection hf hf.isClosedMap hs)
  simpa only [mk_out] using! le_tightness_cube ((2 ^ #X : Cardinal.{u}).out)

assert_standard_axioms mk_le_piCharacter_ultrafilter
assert_standard_axioms power_le_spread_ultrafilter
assert_standard_axioms power_le_tightness_ultrafilter

end TopologyByExample.Cardinals.Standard
