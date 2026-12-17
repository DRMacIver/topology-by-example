/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Cardinals.SpacesCore
public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Cardinals.StandardLimits
public import TopologyByExample.Cardinals.TinyBundle005
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.TinyBundle006`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.Qualitative
section _Consolidated_001

/-!
# Qualitative consequences of cardinal computations

The inequalities here connect bounds on cardinal functions to properties
of spaces, including the equality case of the power-set bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal TopologicalSpace

universe u

namespace TopologyByExample.Cardinals

variable {X : Type u}

theorem power_le_of_eq (h : #X = 2 ^ (𝔠 : Cardinal.{u})) : #X ≤ 2 ^ (𝔠 : Cardinal.{u}) := h.le

theorem power_le_of_lt (h : #X < 2 ^ (𝔠 : Cardinal.{u})) : #X ≤ 2 ^ (𝔠 : Cardinal.{u}) := h.le

theorem power_not_lt_of_eq (h : #X = 2 ^ (𝔠 : Cardinal.{u})) :
    ¬ #X < 2 ^ (𝔠 : Cardinal.{u}) := h.ge.not_gt

theorem power_eq_of_le_not_lt (h : #X ≤ 2 ^ (𝔠 : Cardinal.{u}))
    (hn : ¬ #X < 2 ^ (𝔠 : Cardinal.{u})) : #X = 2 ^ (𝔠 : Cardinal.{u}) :=
  h.antisymm (le_of_not_gt hn)

/-- Lift CH from the universe of the catalogue axioms. -/
theorem continuum_eq_aleph_one_of_ch (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    (𝔠 : Cardinal.{u}) = ℵ₁ := by
  simpa using congrArg Cardinal.lift.{u, 0} ch

/-- Lift the strict inequality given by the failure of CH. -/
theorem aleph_one_lt_continuum_of_not_ch (h : ¬ (𝔠 : Cardinal.{0}) = ℵ₁) :
    (ℵ₁ : Cardinal.{u}) < 𝔠 := by
  have hl : (ℵ₁ : Cardinal.{0}) < 𝔠 := lt_of_le_of_ne aleph_one_le_continuum (Ne.symm h)
  simpa using Cardinal.lift_lt.{0, u}.mpr hl

theorem mk_eq_continuum_of_ch (ch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (h : #X = ℵ₁) : #X = 𝔠 :=
  h.trans (continuum_eq_aleph_one_of_ch ch).symm

theorem mk_eq_aleph_one_of_ch (ch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (h : #X = 𝔠) : #X = ℵ₁ :=
  h.trans (continuum_eq_aleph_one_of_ch ch)

theorem mk_lt_continuum_of_not_ch (hc : ¬ (𝔠 : Cardinal.{0}) = ℵ₁)
    (h : #X = ℵ₁) : #X < 𝔠 :=
  h.trans_lt (aleph_one_lt_continuum_of_not_ch hc)

variable [TopologicalSpace X]

theorem countablePiWeight_of_separable [SeparableSpace X] [CountablePiCharacter X] :
    CountablePiWeight X := by
  rw [← piWeight_eq_aleph0_iff, piWeight_eq_max_density_piCharacter,
    density_eq_aleph0_iff.mpr inferInstance, piCharacter_eq_aleph0_iff.mpr inferInstance,
    max_self]

theorem gdelta_points_of_hereditarilyLindelof [T2Space X] [HereditarilyLindelofSpace X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
  pseudocharacter_eq_aleph0_iff.mp
    (le_antisymm ((pseudocharacter_le_hereditaryLindelof X).trans_eq
      (hereditaryLindelof_countable_iff.mpr inferInstance)) (aleph0_le_pseudocharacter X))

theorem mk_le_continuum_of_smallDensity [T2Space X] [FirstCountableTopology X]
    (hd : density X ≤ (𝔠 : Cardinal.{u})) : #X ≤ (𝔠 : Cardinal.{u}) :=
  (mk_le_card X).trans (card_le_continuum_of_density_le_continuum_of_character_le_aleph0 hd
    (character_eq_aleph0_iff.mpr inferInstance).le)

theorem density_le_continuum_of_smallWeight [WeightAtMostContinuum X] :
    density X ≤ (𝔠 : Cardinal.{u}) :=
  (density_le_weight X).trans (weight_le_continuum_iff.mpr inferInstance)

end TopologyByExample.Cardinals
end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardStoneBeta
section _Consolidated_002

/-!
# `TopologyByExample.Cardinals.StandardStoneBeta`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.StandardStoneCube
section _Consolidated_001

/-!
# Quotients of a Stone–Čech compactification and Cantor cube lower bounds

A dense map into a compact Hausdorff space extends to a surjection.
In the Cantor cube, finite supports witness the lower bound for tightness
and singleton supports give a discrete subspace of full weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Spread does not increase under a continuous surjection. -/
theorem spread_le_of_continuous_surjective {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : spread Y ≤ spread X := by
  choose g hg using hs
  have hinj : Function.Injective g := Function.RightInverse.injective hg
  rw [spread_le_iff (aleph0_le_spread X)]
  intro D hd
  rw [← mk_image_eq (s := D) hinj]
  refine mk_le_spread (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨U, ho, hu⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  refine ⟨f ⁻¹' U, ho.preimage hf, Subset.antisymm ?_ (singleton_subset_iff.mpr
    ⟨?_, mem_image_of_mem _ hx⟩)⟩
  · rintro _ ⟨hy, y, hyD, rfl⟩
    apply congrArg g
    apply mem_singleton_iff.mp
    rw [← hu]
    exact ⟨by simpa [hg] using hy, hyD⟩
  · have h : x ∈ U ∩ D := hu.symm ▸ mem_singleton x
    simpa [hg] using h.1

/-- Tightness does not increase under a closed continuous surjection. -/
theorem tightness_le_of_closed_surjection {f : X → Y} (hf : Continuous f)
    (hc : IsClosedMap f) (hs : Function.Surjective f) : tightness Y ≤ tightness X := by
  rw [tightness_le_iff (aleph0_le_tightness X)]
  intro A y hy
  have hsub : closure A ⊆ f '' closure (f ⁻¹' A) := by
    refine closure_minimal ?_ (hc _ isClosed_closure)
    intro a ha
    obtain ⟨x, rfl⟩ := hs a
    exact ⟨x, subset_closure ha, rfl⟩
  obtain ⟨x, hx, rfl⟩ := hsub hy
  obtain ⟨B, hB, hb, hxB⟩ := (tightness_le_iff
    (X := X) (aleph0_le_tightness X)).mp le_rfl _ _ hx
  exact ⟨f '' B, image_subset_iff.mpr hB, mk_image_le.trans hb,
    image_closure_subset_closure_image hf (mem_image_of_mem _ hxB)⟩

omit [TopologicalSpace X] in
/-- The Stone–Čech compactification maps onto every nonempty compact Hausdorff
space with a dense set of size at most that of the discrete space. -/
theorem exists_surjection_ultrafilter [Nonempty Y] [CompactSpace Y] [T2Space Y]
    (h : density Y ≤ #X) :
    ∃ f : Ultrafilter X → Y, Continuous f ∧ Function.Surjective f := by
  obtain ⟨D, hd, hb⟩ := exists_dense_mk_le_density Y
  have : Nonempty D := hd.nonempty.to_subtype
  obtain ⟨e⟩ := Cardinal.lift_mk_le.{u, u}.mp (Cardinal.lift_le.mpr (hb.trans h))
  let g := Subtype.val ∘ Function.invFun e
  refine ⟨Ultrafilter.extend g, continuous_ultrafilter_extend _, fun y ↦ ?_⟩
  change y ∈ range (Ultrafilter.extend g)
  refine closure_minimal ?_ (isCompact_range (continuous_ultrafilter_extend g)).isClosed (hd y)
  intro d hdD
  obtain ⟨x, hx⟩ := Function.invFun_surjective e.injective (⟨d, hdD⟩ : D)
  refine ⟨pure x, (congrFun (ultrafilter_extend_extends g) x).trans ?_⟩
  exact congrArg Subtype.val hx

/-- All the unit vectors in a Cantor cube form a discrete subspace. -/
theorem le_spread_cube (I : Type u) : #I ≤ spread (I → Bool) := by
  classical
  let g : I → I → Bool := fun i j ↦ decide (i = j)
  have hg : Function.Injective g := by
    intro i j h
    simpa [g] using (congrFun h j)
  rw [← mk_range_eq _ hg]
  refine mk_le_spread (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
  rintro _ ⟨i, rfl⟩
  refine ⟨{x | x i = true},
    (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (A := fun _ : I ↦ Bool) i),
    Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨by simp [g], mem_range_self i⟩)⟩
  rintro _ ⟨h, j, rfl⟩
  exact congrArg g (by simpa [g] using h)

/-- Approximating the all-ones point requires enough finite supports to
cover the index set. -/
theorem le_tightness_cube (I : Type u) : #I ≤ tightness (I → Bool) := by
  classical
  let A : Set (I → Bool) := {x | {i | x i = true}.Finite}
  have hx : (fun _ ↦ true) ∈ closure A := by
    rw [mem_closure_iff]
    intro U ho hm
    obtain ⟨F, t, ht, hs⟩ := isOpen_pi_iff.mp ho _ hm
    refine ⟨fun i ↦ decide (i ∈ F), hs fun i hi ↦ ?_, F.finite_toSet.subset ?_⟩
    · rw [show decide (i ∈ F) = true from decide_eq_true hi]
      exact (ht i hi).2
    · intro i hi
      simpa using hi
  have hk := aleph0_le_tightness (I → Bool)
  obtain ⟨B, hB, hb, hxB⟩ := (tightness_le_iff
    (X := I → Bool) hk).mp le_rfl _ _ hx
  have hcov : Set.univ ⊆ ⋃ b : B, {i | b.val i = true} := by
    intro i _
    obtain ⟨b, ht, hm⟩ := mem_closure_iff.mp hxB _
      ((isOpen_discrete ({true} : Set Bool)).preimage
        (continuous_apply (A := fun _ : I ↦ Bool) i)) rfl
    exact mem_iUnion.mpr ⟨⟨b, hm⟩, ht⟩
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hcov).trans ((mk_iUnion_le _).trans ((mul_le_mul' hb
    (ciSup_le' fun b ↦ (le_aleph0_iff_set_countable.mpr
      (Set.Finite.countable (hB b.property))).trans hk)).trans_eq (mul_eq_self hk)))

assert_standard_axioms le_tightness_cube
assert_standard_axioms le_spread_cube
assert_standard_axioms exists_surjection_ultrafilter
assert_standard_axioms tightness_le_of_closed_surjection
assert_standard_axioms spread_le_of_continuous_surjective

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardStoneBeta
section _Consolidated_002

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

end
end _Consolidated_002

end _Consolidated_002
