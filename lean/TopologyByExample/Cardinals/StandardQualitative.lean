/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Cardinals.StandardCompact
public import TopologyByExample.Cardinals.StandardLimits
public import TopologyByExample.Cardinals.StandardOnePoint
public import TopologyByExample.Spaces.MengerNonSigmaCompactRealSet
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin009

/-!
# `TopologyByExample.Cardinals.StandardQualitative`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.StandardRules
section _Consolidated_001

/-!
# Scattered and almost discrete spaces

In scattered spaces the isolated points are dense in the space. Applying
the same argument in every subspace gives a bound on hereditary density.
If there is just one non-isolated point, every open set containing it has
closed discrete complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

variable (X : Type u) [TopologicalSpace X]

/-- All points but one supply a family of disjoint open singletons. -/
theorem card_le_cellularity_of_almostDiscrete [AlmostDiscreteSpace X] :
    card X ≤ cellularity X := by
  obtain ⟨p, _, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  let D := ({p} : Set X)ᶜ
  have hd : #D ≤ cellularity X :=
    mk_le_cellularity_of_isolated (f := (Subtype.val : D → X))
      Subtype.val_injective (fun d ↦ hp _ d.property)
  have he : (Set.univ : Set X) = insert p D := by ext; simp [D, or_not]
  rw [card_le_iff (aleph0_le_cellularity X), ← mk_univ, he]
  exact mk_insert_le.trans ((add_le_add hd le_rfl).trans_eq
    (add_one_eq (aleph0_le_cellularity X)))

/-- One member covering the unique non-isolated point and at most one
per point of the remaining closed discrete set form a subcover. -/
theorem lindelofDegree_le_extent_of_almostDiscrete [AlmostDiscreteSpace X] :
    lindelofDegree X ≤ extent X := by
  obtain ⟨p, _, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  rw [lindelofDegree_le_iff (aleph0_le_extent X)]
  intro U ho hu
  have hc (x : X) : ∃ V ∈ U, x ∈ V := mem_sUnion.mp (hu.symm ▸ mem_univ x)
  obtain ⟨V, hv, hm⟩ := hc p
  have hd : IsDiscrete Vᶜ := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    have hne : x ≠ p := fun h ↦ hx (h.symm ▸ hm)
    exact ⟨{x}, hp _ hne, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  choose g hg hs using fun x : (Vᶜ : Set X) ↦ hc x.val
  refine ⟨insert V (range g), insert_subset hv (range_subset_iff.mpr hg), ?_, ?_⟩
  · have hb := mk_le_extent (ho _ hv).isClosed_compl hd
    exact mk_insert_le.trans ((add_le_add (mk_range_le.trans hb) le_rfl).trans_eq
      (add_one_eq (aleph0_le_extent X)))
  apply eq_univ_of_forall
  intro x
  by_cases h : x ∈ V
  · exact mem_sUnion.mpr ⟨_, mem_insert _ _, h⟩
  exact mem_sUnion.mpr ⟨_, mem_insert_of_mem _ (mem_range_self _), hs ⟨x, h⟩⟩

private theorem dense_isolated [ScatteredSpace X] : Dense {x : X | IsOpen ({x} : Set X)} := by
  apply dense_iff_inter_open.mpr
  intro U ho hn
  obtain ⟨x, hx, V, hv, hs⟩ := ScatteredSpace.exists_isolated hn
  refine ⟨x, hx, isOpen_iff_mem_nhds.mpr ?_⟩
  rintro y (rfl : y = x)
  exact mem_of_superset (inter_mem hv (ho.mem_nhds hx)) hs

/-- Open singletons give a π-base in every scattered space. -/
theorem piWeight_le_cellularity_of_scattered [ScatteredSpace X] :
    piWeight X ≤ cellularity X := by
  let D := {x : X | IsOpen ({x} : Set X)}
  have hd : #D ≤ cellularity X :=
    mk_le_cellularity_of_isolated (f := (Subtype.val : D → X))
      Subtype.val_injective (fun d ↦ d.property)
  refine (piWeight_le_iff (aleph0_le_cellularity X)).mpr
    ⟨(fun x ↦ ({x} : Set X)) '' D, ⟨?_, ?_⟩, mk_image_le.trans hd⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨hx, singleton_nonempty _⟩
  intro U ho hn
  obtain ⟨x, hx, hd⟩ := dense_iff_inter_open.mp (dense_isolated X) _ ho hn
  exact ⟨_, mem_image_of_mem _ hd, singleton_subset_iff.mpr hx⟩

/-- Witness closure with a small set of isolated points at each point. -/
theorem piCharacter_le_tightness_of_scattered [ScatteredSpace X] :
    piCharacter X ≤ tightness X := by
  apply piCharacter_le_of_closure (aleph0_le_tightness X)
  intro x _
  obtain ⟨D, hs, hd, hx⟩ := (tightness_le_iff (X := X)
    (aleph0_le_tightness X)).mp le_rfl _ x (dense_isolated X x)
  exact ⟨D, hd, fun _ h ↦ hs h, hx⟩

/-- Each scattered subspace has a dense discrete set of isolated points. -/
theorem hereditaryDensity_le_spread_of_scattered [ScatteredSpace X] :
    hereditaryDensity X ≤ spread X := by
  rw [hereditaryDensity_le_iff (aleph0_le_spread X)]
  intro S
  let : ScatteredSpace S := ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  exact (density_le_piWeight S).trans ((piWeight_le_cellularity_of_scattered S).trans
    ((cellularity_le_spread S).trans (spread_le_of_isEmbedding IsEmbedding.subtypeVal)))

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardArens
section _Consolidated_002

/-!
# The dominating number as the character of Arens–Fort

A neighbourhood of the exceptional point contains a tail of every
sufficiently late column. The lengths of the deleted initial segments
can be chosen from a dominating family, after moving past finitely many
more columns. Conversely any local basis gives a dominating family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open ArensFort CardinalCharacteristics Filter

private def tailSet (i : ℕ) (f : ℕ → ℕ) : Set ArensFort :=
  {x | x = basePoint ∨ i ≤ (equivProd x).1 ∧ f (equivProd x).1 ≤ (equivProd x).2}

private theorem tailSet_open (i : ℕ) (f : ℕ → ℕ) : IsOpen (tailSet i f) := by
  apply ArensFort.isOpen_iff.mpr
  intro _
  rw [Nat.cofinite_eq_atTop]
  exact (eventually_ge_atTop i).mono fun m hm ↦
    (eventually_ge_atTop (f m)).mono fun _ hn ↦ Or.inr ⟨hm, hn⟩

private theorem tailSet_subset {U : Set ArensFort} (ho : IsOpen U) (hx : basePoint ∈ U) :
    ∃ (i : ℕ) (f : ℕ → ℕ), tailSet i f ⊆ U := by
  have hh := ArensFort.isOpen_iff.mp ho hx
  rw [Nat.cofinite_eq_atTop] at hh
  obtain ⟨i, hi⟩ := eventually_atTop.1 hh
  choose! f hf using fun m hm ↦ eventually_atTop.1 (hi m hm)
  refine ⟨i, f, fun x h ↦ ?_⟩
  rcases h with rfl | ⟨hm, hn⟩
  · exact hx
  exact hf _ hm _ hn

private theorem tailSet_mono {i j : ℕ} {f g : ℕ → ℕ} (hs : tailSet i f ⊆ tailSet j g) :
    g ≤ᶠ[atTop] f := by
  filter_upwards [eventually_ge_atTop i, eventually_gt_atTop 0] with m hm hp
  have h : equivProd.symm (m, f m) ∈ tailSet i f := Or.inr ⟨hm, le_rfl⟩
  rcases hs h with he | he
  · exact (hp.ne' (congrArg Prod.fst (equivProd.symm.injective he))).elim
  exact he.2

private theorem dominating_le_character : dominatingNumber ≤ character ArensFort := by
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (X := ArensFort)
    (aleph0_le_character _)).mp le_rfl basePoint
  choose i f hf using fun b : B ↦ tailSet_subset (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) (mk_range_le.trans hb)
  intro g
  obtain ⟨b, hB, hs⟩ := hr _ (tailSet_open 0 g) (Or.inl rfl)
  exact ⟨_, mem_range_self ⟨b, hB⟩, tailSet_mono ((hf ⟨b, hB⟩).trans hs)⟩

private theorem character_le_dominating : character ArensFort ≤ dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  rw [character_le_iff hk]
  intro x
  by_cases he : x = basePoint
  · subst x
    obtain ⟨F, hd, hm⟩ := exists_dominating_cardinal_eq
    let b (p : ℕ × F) := tailSet p.1 p.2.val
    refine ⟨range b, ?_, ?_, mk_range_le.trans ?_⟩
    · rintro _ ⟨p, rfl⟩
      exact ⟨tailSet_open _ _, Or.inl rfl⟩
    · intro U ho hx
      obtain ⟨i, f, hs⟩ := tailSet_subset ho hx
      obtain ⟨g, hg, h⟩ := hd f
      obtain ⟨j, hj⟩ := eventually_atTop.1 h
      refine ⟨_, mem_range_self (max i j, ⟨g, hg⟩), fun y hy ↦ hs ?_⟩
      rcases hy with rfl | ⟨hm, hn⟩
      · exact Or.inl rfl
      exact Or.inr ⟨(le_max_left i j).trans hm, (hj _ ((le_max_right i j).trans hm)).trans hn⟩
    rw [mk_prod, lift_id, lift_id, mk_nat, hm, aleph0_mul_eq hk]
  exact ⟨{{x}}, by simpa using isOpen_singleton_of_ne he,
    fun _ _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
    (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩

theorem arensFort_character : character ArensFort = dominatingNumber :=
  le_antisymm character_le_dominating dominating_le_character

theorem opc_arensFort_character : character (OnePoint ArensFort) = dominatingNumber :=
  (character_onePoint_of_finite_compacts fun _ ↦ ArensFort.finite_of_isCompact).trans
    arensFort_character

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.CountableSpread
section _Consolidated_003

/-!
# Countable spread as a cardinal bound

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- The floored spread is countable iff every discrete subspace is countable. -/
theorem spread_eq_aleph0_iff {X : Type*} [TopologicalSpace X] :
    spread X = ℵ₀ ↔ CountableSpread X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_spread X), spread_le_iff le_rfl]
  simp_rw [le_aleph0_iff_set_countable]
  exact ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

end TopologyByExample.Cardinals

end
end _Consolidated_003

-- Source: TopologyByExample.Cardinals.StandardQualitative
section _Consolidated_004

/-!
# Countability consequences of bounds on standard classes

In scattered spaces, countable tightness controls local π-bases and
countable spread controls hereditary separability. In compact Hausdorff
spaces, a countable network suffices for a countable base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal TopologicalSpace

universe u

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics

theorem aleph_one_le_dominating : ℵ₁ ≤ dominatingNumber :=
  aleph_one_le_iff.mpr (aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber)

variable {X : Type u} [TopologicalSpace X]

theorem countablePiCharacter_of_scattered [ScatteredSpace X] [CountablyTightSpace X] :
    CountablePiCharacter X :=
  piCharacter_eq_aleph0_iff.mp (le_antisymm
    ((piCharacter_le_tightness_of_scattered X).trans_eq
      (tightness_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_piCharacter X))

theorem hereditarilySeparable_of_scattered [ScatteredSpace X] [CountableSpread X] :
    HereditarilySeparableSpace X :=
  hereditaryDensity_countable_iff.mp (le_antisymm
    ((hereditaryDensity_le_spread_of_scattered X).trans_eq
      (spread_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_hereditaryDensity X))

theorem secondCountable_of_compact [CompactSpace X] [T2Space X] [CountableNetwork X] :
    SecondCountableTopology X :=
  weight_eq_aleph0_iff.mp ((weight_eq_networkWeight_of_compact X).trans
    (networkWeight_eq_aleph0_iff.mpr inferInstance))

theorem mk_le_continuum_of_almostDiscrete [AlmostDiscreteSpace X] (h : density X ≤ 𝔠) :
    #X ≤ (𝔠 : Cardinal.{u}) :=
  (mk_le_card X).trans ((card_le_cellularity_of_almostDiscrete X).trans
    ((cellularity_le_density X).trans h))

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_004
