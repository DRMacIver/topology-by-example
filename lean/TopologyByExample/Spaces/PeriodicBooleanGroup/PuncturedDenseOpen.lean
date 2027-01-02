/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.DenseOpenTopology.Topology
public import TopologyByExample.Spaces.PeriodicBooleanGroup.Group
import all TopologyByExample.Spaces.PeriodicBooleanGroup.Matrix
import all TopologyByExample.Spaces.PeriodicBooleanGroup.Group
import TopologyByExample.Spaces.PeriodicBooleanGroup.Holes
import TopologyByExample.Spaces.DenseOpenTopology.Cube
import TopologyByExample.Spaces.DenseOpenTopology.Profile
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.TinyBundle039

/-!
# The dense open sets of a punctured periodic Boolean group

The library contains a dense Boolean subgroup of a power of the two-element group in which all
countable coordinate patterns occur and all homeomorphisms are periodic; the same holds after
finitely many points are removed. On the punctured groups we take the topology formed by the empty
set and the dense open sets. A function with two values that is continuous on all closed nowhere
dense sets is continuous, so the coarser topology has the same homeomorphisms. It is T₁, and any
two nonempty open sets intersect. With one point removed each homeomorphism has a fixed point; with
two points removed a translation exchanges them and has none.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.PeriodicBooleanGroup

open DenseOpen HomeoGroups

/-- The core of the group is the sum of countably many copies of the two-element field. -/
local instance : Setup ℕ := ⟨inferInstance, inferInstance⟩

/-- The group: pairs of an element of the countable core and an element of a subgroup of the second
summand. -/
abbrev PeriodicGroup : Type := X (bits := ℕ)

/-- The nonzero elements of the countable core. -/
abbrev Hole : Type := {d : D (bits := ℕ) // d ≠ 0}

/-- The group without the points of the finite set `F` of nonzero elements of the core. -/
def punctured (F : Finset Hole) : Set PeriodicGroup := {x | ∀ d ∈ F, x ≠ dPoint d.val}

/-- The punctured group, in which the nonempty open sets are the dense open sets of the group
topology. -/
def PuncturedDenseOpen (F : Finset Hole) : Type := Dop (punctured F)

variable {F : Finset Hole}

instance : TopologicalSpace (PuncturedDenseOpen F) :=
  inferInstanceAs (TopologicalSpace (Dop (punctured F)))

private theorem card_group : #PeriodicGroup ≤ 𝔠 := by
  refine (mk_subtype_le _).trans ?_
  have h := size_K (bits := ℕ)
  rw [h]
  exact (by rw [mk_nat, two_power_aleph0] : (2 : Cardinal.{0}) ^ #ℕ = 𝔠).le

private theorem uncountable_index : Uncountable (J (bits := ℕ)) := by
  rw [← aleph0_lt_mk_iff, size_J]
  exact large

private theorem punctured_patterns {Y : Set PeriodicGroup} (hy : ∀ r, rPoint r ∈ Y) :
    Patterns fun y : Y ↦ phi y.val where
  continuous j := (continuous_apply j).comp (emb.continuous.comp continuous_subtypeVal)
  cylinder {y U} hU := by
    rw [nhds_subtype, mem_comap] at hU
    obtain ⟨V, hV, hVU⟩ := hU
    obtain ⟨S, hS, hs⟩ := cylinder hV
    exact ⟨S, hS, fun z hz ↦ hVU (hs _ hz)⟩
  realize S hS p := by
    obtain ⟨r, hr⟩ := realize S (small_countable hS) p
    exact ⟨⟨rPoint r, hy r⟩, hr⟩

private theorem punctured_sequences {Y : Set PeriodicGroup} (A : Set Y)
    (hA : A.Infinite) : ∃ x : ℕ → Y, (∀ n, x n ∈ A) ∧
      ∀ b : ℕ → Prop, ∃ C : Set Y, IsClopen C ∧ ∀ n, x n ∈ C ↔ b n := by
  classical
  let v : Y → K (bits := ℕ) := fun y ↦ y.val.val
  have hv : Injective v := Subtype.val_injective.comp Subtype.val_injective
  obtain ⟨x, hx, hf⟩ := interpolation (hA.image hv.injOn)
  choose u hu hux using hx
  refine ⟨u, hu, fun b ↦ ?_⟩
  obtain ⟨f, hfc, hfb⟩ := hf fun n ↦ if b n then 1 else 0
  refine ⟨(f ∘ v) ⁻¹' {1}, (isClopen_discrete _).preimage
    (hfc.comp (continuous_subtypeVal.comp continuous_subtypeVal)), fun n ↦ ?_⟩
  change f (v (u n)) = 1 ↔ _
  rw [hux, hfb]
  by_cases h : b n <;> simp [h]

theorem compl_punctured (F : Finset Hole) :
    (punctured F)ᶜ = (fun d : Hole ↦ dPoint d.val) '' (F : Set Hole) := by
  ext x
  simp only [punctured, mem_compl_iff, mem_ofPred_eq, mem_image, Finset.mem_coe, not_forall,
    not_not, exists_prop, eq_comm]

private theorem dPoint_injective : Injective fun d : Hole ↦ dPoint d.val := fun _ _ h ↦
  Subtype.ext (congrArg (fun x : PeriodicGroup ↦ x.val.1) h)

private theorem isOpen_punctured : IsOpen (punctured F) := by
  rw [← isClosed_compl_iff, compl_punctured]
  exact (F.finite_toSet.image _).isClosed

private theorem rPoint_mem (r : cfg.H) : rPoint r ∈ punctured F := fun d _ h ↦
  d.property (congrArg (fun x : PeriodicGroup ↦ x.val.1) h.symm)

private theorem profile_punctured (hF : F.Nonempty) :
    PeriodicBooleanHoles.Profile (punctured F) := by
  refine puncture _ rPoint_mem ?_ ?_ <;> rw [compl_punctured]
  · exact F.finite_toSet.image _
  · exact hF.to_set.image _

private theorem isPatterns : Patterns fun y : punctured F ↦ phi y.val :=
  punctured_patterns rPoint_mem

private theorem punctured_crowded : Crowded (punctured F) :=
  have := uncountable_index
  isPatterns.crowded

private theorem punctured_generated : Generated (punctured F) :=
  have := uncountable_index
  isPatterns.generated

private theorem punctured_zeroDimensional : ZeroDimensionalSpace (punctured F) :=
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

private theorem punctured_homogeneous (hF : F.Nonempty) : HomogeneousSpace (punctured F) :=
  have := (profile_punctured hF).two
  have : BihomogeneousSpace (punctured F) := stronglyTwoHomogeneous_bihomogeneous
  PolishSpaces.bihomogeneous_homogeneous

private theorem punctured_nonempty : Nonempty (punctured F) := ⟨⟨rPoint 0, rPoint_mem 0⟩⟩

private theorem punctured_separable : SeparableSpace (punctured F) :=
  isOpen_punctured.isOpenEmbedding_subtypeVal.separableSpace

namespace PuncturedDenseOpen

instance : Nonempty (PuncturedDenseOpen F) := punctured_nonempty

instance t1Space : T1Space (PuncturedDenseOpen F) := DenseOpen.t1Space punctured_crowded

theorem not_t2Space : ¬T2Space (PuncturedDenseOpen F) :=
  have := punctured_nonempty (F := F)
  DenseOpen.not_t2Space punctured_crowded

instance separableSpace : SeparableSpace (PuncturedDenseOpen F) :=
  have := punctured_separable (F := F)
  DenseOpen.separableSpace

instance preirreducibleSpace : PreirreducibleSpace (PuncturedDenseOpen F) := by
  refine ⟨fun U V hU hV ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ?_⟩
  rw [univ_inter]
  have h1 := (DenseOpen.isOpen_iff.1 hU).resolve_left (Set.Nonempty.ne_empty ⟨x, hx⟩)
  have h2 := (DenseOpen.isOpen_iff.1 hV).resolve_left (Set.Nonempty.ne_empty ⟨y, hy⟩)
  obtain ⟨z, hz, hz'⟩ := h1.2.inter_open_nonempty _ h2.1 ⟨y, hy⟩
  exact ⟨z, hz', hz⟩

/-- The homeomorphisms are those of the subspace topology. -/
theorem homeomorphisms :
    (∀ e : PuncturedDenseOpen F ≃ₜ PuncturedDenseOpen F, ∃ e' : punctured F ≃ₜ punctured F,
      ∀ y, ofDop (e (toDop y)) = e' y) ∧
      ∀ e' : punctured F ≃ₜ punctured F, ∃ e : PuncturedDenseOpen F ≃ₜ PuncturedDenseOpen F,
        ∀ y, ofDop (e (toDop y)) = e' y := by
  have := punctured_zeroDimensional (F := F)
  refine ⟨fun e ↦ ?_, fun e' ↦ ⟨lift e', fun _ ↦ rfl⟩⟩
  obtain ⟨e', rfl⟩ := exists_lift punctured_generated e
  exact ⟨e', fun _ ↦ rfl⟩

/-- Homeomorphisms of the subspace add only finitely many different elements. -/
theorem finite_displacements (hF : F.Nonempty) (e : punctured F ≃ₜ punctured F) :
    (range fun y ↦ (e y).val - y.val).Finite :=
  (profile_punctured hF).disp e

theorem finite_of_isCompact (K : Set (PuncturedDenseOpen F)) (hK : IsCompact K) : K.Finite :=
  DenseOpen.finite_of_isCompact punctured_crowded ((mk_subtype_le _).trans card_group)
    punctured_sequences K hK

/-- Compact sets have nowhere dense closure in the subspace topology. -/
theorem compact_nowhereDense (K : Set (PuncturedDenseOpen F)) (hK : IsCompact K) :
    interior (closure (toDop ⁻¹' K)) = ∅ :=
  DenseOpen.compact_nowhereDense punctured_crowded ((mk_subtype_le _).trans card_group)
    punctured_sequences K hK

theorem stronglyTwoHomogeneousSpace (hF : F.Nonempty) :
    StronglyTwoHomogeneousSpace (PuncturedDenseOpen F) :=
  have := (profile_punctured hF).two
  stronglyTwoHomogeneous

theorem stronglyLocallyHomogeneousSpace (hF : F.Nonempty) :
    StronglyLocallyHomogeneousSpace (PuncturedDenseOpen F) :=
  have := punctured_homogeneous hF
  have := punctured_zeroDimensional (F := F)
  stronglyLocallyHomogeneous

theorem torsionHomeomorphismGroup (hF : F.Nonempty) :
    TorsionHomeomorphismGroup (PuncturedDenseOpen F) :=
  have := (profile_punctured hF).periodic
  have := punctured_zeroDimensional (F := F)
  DenseOpen.torsion punctured_generated

theorem not_countable (hF : F.Nonempty) : ¬Countable (PuncturedDenseOpen F) :=
  not_countable_iff.2 (profile_punctured hF).large

theorem not_countableHomeomorphismGroup (hF : F.Nonempty) :
    ¬CountableHomeomorphismGroup (PuncturedDenseOpen F) :=
  not_countableHomeo (profile_punctured hF).uncountable

theorem not_countableDenseHomogeneousSpace (hF : F.Nonempty) :
    ¬CountableDenseHomogeneousSpace (PuncturedDenseOpen F) :=
  have := punctured_nonempty (F := F)
  have := punctured_separable (F := F)
  have := punctured_zeroDimensional (F := F)
  have := (profile_punctured hF).periodic
  DenseOpen.not_cdh punctured_crowded punctured_generated

theorem not_compactOpenHomeoGroup (hF : F.Nonempty) :
    ¬CompactOpenHomeoGroup (PuncturedDenseOpen F) :=
  have := punctured_nonempty (F := F)
  have := punctured_zeroDimensional (F := F)
  have := punctured_homogeneous hF
  not_compactOpen punctured_crowded compact_nowhereDense

theorem not_compactSpace (hF : F.Nonempty) : ¬CompactSpace (PuncturedDenseOpen F) := by
  intro hcomp
  have hp := isPatterns (F := F)
  obtain ⟨p, hpY⟩ : ∃ p, p ∉ punctured F := by
    obtain ⟨d, hd⟩ := hF
    exact ⟨dPoint d.val, fun h ↦ h d hd rfl⟩
  have := uncountable_index
  let I := {S : Set (J (bits := ℕ)) // S.Countable ∧ S.Infinite}
  let C (S : I) : Set (PuncturedDenseOpen F) :=
    ofDop ⁻¹' {y : punctured F | EqOn (phi y.val) (phi p) S.val}
  obtain ⟨S₀, hS₀⟩ : ∃ S : Set (J (bits := ℕ)), S.Countable ∧ S.Infinite :=
    ⟨range (Infinite.natEmbedding _), countable_range _,
      infinite_range_of_injective (Infinite.natEmbedding _).injective⟩
  have : Nonempty I := ⟨⟨S₀, hS₀⟩⟩
  have hCc (S : I) : IsClosed (C S) := by
    obtain ⟨h1, h2⟩ := hp.nowhereDense S.property.2 (phi p)
    exact isClosed_of_nowhereDense h1 h2
  have hCn (S : I) : (C S).Nonempty := hp.realize S.val S.property.1 (phi p)
  have hCd : Directed (· ⊇ ·) C := fun S T ↦
    ⟨⟨S.val ∪ T.val, S.property.1.union T.property.1, S.property.2.mono subset_union_left⟩,
      fun _ hz ↦ EqOn.mono subset_union_left hz, fun _ hz ↦ EqOn.mono subset_union_right hz⟩
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed C hCd hCn
    (fun S ↦ (hCc S).isCompact) hCc
  rw [mem_iInter] at hz
  refine hpY ?_
  have h1 : phi (ofDop z).val = phi p := funext fun j ↦
    hz ⟨insert j S₀, hS₀.1.insert j, hS₀.2.mono (subset_insert _ _)⟩ (mem_insert j S₀)
  exact emb.injective h1 ▸ (ofDop z).property

/-- With one point removed every homeomorphism has a fixed point. -/
theorem homeomorphismFixedPointProperty (hF : F.card = 1) :
    HomeomorphismFixedPointProperty (PuncturedDenseOpen F) := by
  obtain ⟨d, rfl⟩ := Finset.card_eq_one.1 hF
  have := punctured_zeroDimensional (F := {d})
  exact (hfpp_iff punctured_generated).2 ((profile_punctured (Finset.singleton_nonempty d)).one
    (dPoint d.val) (by simp [compl_punctured]))

/-- With two points removed the translation exchanging them has no fixed point. -/
theorem not_homeomorphismFixedPointProperty (hF : F.card = 2) :
    ¬HomeomorphismFixedPointProperty (PuncturedDenseOpen F) := by
  classical
  obtain ⟨d, e, hde, rfl⟩ := Finset.card_eq_two.1 hF
  have := punctured_zeroDimensional (F := {d, e})
  exact fun h ↦ (profile_punctured (Finset.insert_nonempty d {e})).pair (dPoint d.val)
    (dPoint e.val) (dPoint_injective.ne hde) (by simp [compl_punctured])
    ((hfpp_iff punctured_generated).1 h)

end PuncturedDenseOpen

/-- There are finite sets of nonzero elements of the core of every size. -/
theorem exists_card (n : ℕ) : ∃ F : Finset Hole, F.card = n := by
  have h : Infinite (D (bits := ℕ)) :=
    aleph0_le_mk_iff.mp (size_D.ge.trans' (aleph0_le_mk (Index (ι := ℕ))))
  have h' : Infinite Hole := ((finite_singleton (0 : D (bits := ℕ))).infinite_compl).to_subtype
  exact Infinite.exists_subset_card_eq Hole n

end TopologyByExample.PeriodicBooleanGroup
