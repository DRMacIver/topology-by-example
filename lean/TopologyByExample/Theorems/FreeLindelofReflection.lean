/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkovFreeSeparation
public import TopologyByExample.Theorems.CpTightness
import all TopologyByExample.Theorems.CoverGames

/-!
# Reflecting ω-Lindelöfness through real characters

Given an ω-cover of the generators, consider the continuous real-valued
homomorphisms nonnegative on the generators and equal to one outside a
member. The inverse images of the open half-line below one cover the
group. Positive words turn a countable subcover into a countable ω-cover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Multiplicative

namespace TopologyByExample.MarkovFree

open CoverGames

variable {X G : Type*} [Group G] {ι : X → G}

/-- A positive word containing a prescribed finite set of letters dominates
every one of them under each character nonnegative on the generators. -/
public theorem exists_positive_word (ι : X → G) {s : Set X} (hs : s.Finite) :
    ∃ g : G, ∀ φ : G →* Multiplicative ℝ, (∀ x, 0 ≤ (φ (ι x)).toAdd) →
      0 ≤ (φ g).toAdd ∧ ∀ x ∈ s, (φ (ι x)).toAdd ≤ (φ g).toAdd := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨1, by simp⟩
  | @insert x s _ _ ih =>
    obtain ⟨g, hg⟩ := ih
    refine ⟨ι x * g, fun φ hp ↦ ?_⟩
    obtain ⟨hz, h⟩ := hg φ hp
    rw [map_mul, toAdd_mul]
    refine ⟨add_nonneg (hp x) hz, fun y hy ↦ ?_⟩
    rcases hy with rfl | hy
    · exact le_add_of_nonneg_right hz
    exact (h y hy).trans (le_add_of_nonneg_left (hp x))

variable [TopologicalSpace X] [TopologicalSpace G]

/-- A cover member paired with a test for membership using a real character. -/
private structure Test (ι : X → G) (U : Set (Set X)) where
  member : Set X
  mem : member ∈ U
  hom : G →* Multiplicative ℝ
  cont : Continuous hom
  nonneg : ∀ x, 0 ≤ (hom (ι x)).toAdd
  outside : ∀ x ∉ member, (hom (ι x)).toAdd = 1

variable [CompletelyRegularSpace X]

private theorem exists_test (hgen : Subgroup.closure (range ι) = ⊤)
    (hl : ∀ f : X → ℝ, Continuous f → ∃ φ : G →* Multiplicative ℝ,
      Continuous φ ∧ ∀ x, (φ (ι x)).toAdd = f x)
    {U : Set (Set X)} (hu : Legal .omega U) (g : G) :
    ∃ t : Test ι U, t.hom g = 1 := by
  obtain ⟨s, hs, hg⟩ := exists_finite_letters hgen g
  obtain ⟨V, hv, hsV⟩ := hu.2.2.2 s hs
  obtain ⟨f, hf, he⟩ :=
    PointwiseFunctionSpace.exists_path_interpolant Path.id hs (hu.2.1 V hv) hsV
  obtain ⟨φ, hc, hφ⟩ := hl (fun x ↦ (f.toFun x : ℝ))
    (continuous_subtypeVal.comp f.toContinuousMap.continuous)
  refine ⟨⟨V, hv, φ, hc, fun x ↦ ?_, fun x hx ↦ ?_⟩, ?_⟩
  · rw [hφ]
    exact (f.toFun x).property.1
  · rw [hφ, he x hx]
    rfl
  have h : EqOn φ (1 : G →* Multiplicative ℝ) (ι '' s) := by
    rintro _ ⟨x, hx, rfl⟩
    apply toAdd.injective
    rw [hφ, hf x hx]
    rfl
  exact MonoidHom.eqOn_closure h hg


/-- If every continuous real-valued function on the generators extends to
a continuous homomorphism, Lindelöfness of the group implies ω-Lindelöfness
of the completely regular generator space. -/
public theorem omega_of_lindelof (hgen : Subgroup.closure (range ι) = ⊤)
    (hl : ∀ f : X → ℝ, Continuous f → ∃ φ : G →* Multiplicative ℝ,
      Continuous φ ∧ ∀ x, (φ (ι x)).toAdd = f x)
    (h : LindelofSpace G) : CountableSubcover .omega X := by
  constructor
  intro U hu
  let W (t : Test ι U) := {g | (t.hom g).toAdd < 1}
  have ho (t : Test ι U) : IsOpen (W t) :=
    isOpen_lt (continuous_toAdd.comp t.cont) continuous_const
  have hc : univ ⊆ ⋃ t, W t := by
    intro g _
    obtain ⟨t, ht⟩ := exists_test hgen hl hu g
    exact mem_iUnion.mpr ⟨t, show (t.hom g).toAdd < 1 by rw [ht, toAdd_one]; exact zero_lt_one⟩
  obtain ⟨T, ht, hT⟩ := isLindelof_univ.elim_countable_subcover W ho hc
  refine ⟨Test.member '' T, image_subset_iff.mpr (fun t _ ↦ t.mem), ht.image _, ?_⟩
  intro s hs
  obtain ⟨g, hg⟩ := exists_positive_word ι (s := s) hs
  obtain ⟨t, htm, htg⟩ := mem_iUnion₂.mp (hT (mem_univ g))
  refine ⟨_, mem_image_of_mem _ htm, fun x hx ↦ ?_⟩
  by_contra hxm
  have he := (hg t.hom t.nonneg).2 x hx
  rw [t.outside x hxm] at he
  exact he.not_gt htg

end TopologyByExample.MarkovFree
