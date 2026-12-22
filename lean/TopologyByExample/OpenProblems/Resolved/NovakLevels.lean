/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.TinyBundle019

/-!
# An anticompact countably compact space that is not Baire (TBE-OP-10547)

Novák's recursion selects a cluster point `p B` of every countably infinite `B ⊆ βℕ`. The points
`p B` are distinct and nonprincipal, and every compact set of them is finite. Give `p B` the level
`n` if `B` contains exactly `n` principal ultrafilters, and level zero if it contains infinitely
many. Refine the subspace topology by declaring open, for each `n`, the set of points of level at
least `n`.

* A basic clopen set containing a selected point contains countably infinite sets with any given
  finite number of principal ultrafilters, so every level is dense. The sets of points of level at
  least `n` are thus dense open sets with empty intersection.
* A countably infinite set `B` of selected points contains no principal ultrafilter, so `p B` has
  level zero. Its neighbourhoods are unchanged and it is an accumulation point of `B`.
* The new topology is finer, so its compact sets are finite.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.NovakLevels

open NovakSpace NovakAccumulation

/-- Indices for the points selected in Novák's recursion, one for each countably infinite
subset of `βℕ`. They carry the refined topology. -/
def Space : Type := NovakRecursion.Index κ

/-- The selected ultrafilter with a given index. -/
def point (x : Space) : Ultrafilter ℕ := chosen x

/-- The number of principal ultrafilters in the set indexed by a point, or zero if there are
infinitely many. -/
def level (x : Space) : ℕ := ((enumeration x).val ∩ principals).ncard

/-- The neighbourhoods of a point consist of the nearby points of at least the same level. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (Ultrafilter ℕ), IsOpen V ∧ point x ∈ V ∧
    ∀ y, point y ∈ V → level x ≤ level y → y ∈ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter := by
    rintro U W hU hW x ⟨hxU, hxW⟩
    obtain ⟨V, hV, hxV, h⟩ := hU x hxU
    obtain ⟨V', hV', hxV', h'⟩ := hW x hxW
    exact ⟨V ∩ V', hV.inter hV', ⟨hxV, hxV'⟩, fun y hy hl ↦ ⟨h y hy.1 hl, h' y hy.2 hl⟩⟩
  isOpen_sUnion := by
    rintro S hS x ⟨U, hU, hx⟩
    obtain ⟨V, hV, hxV, h⟩ := hS U hU x hx
    exact ⟨V, hV, hxV, fun y hy hl ↦ ⟨U, hU, h y hy hl⟩⟩

/-- The defining description of open sets. -/
theorem isOpen_iff {U : Set Space} : IsOpen U ↔ ∀ x ∈ U, ∃ V : Set (Ultrafilter ℕ),
    IsOpen V ∧ point x ∈ V ∧ ∀ y, point y ∈ V → level x ≤ level y → y ∈ U :=
  Iff.rfl

/-- Distinct indices give distinct ultrafilters. -/
theorem point_injective : Function.Injective point :=
  NovakRecursion.points_injective κ aleph0_lt_kappa.le NovakInvolution.extension
    (fun a ↦ eligible (enumeration a)) (fun a ↦ (cardinal_eligible (enumeration a)).ge)

/-- The topology is finer than the one induced from `βℕ`. -/
theorem continuous_point : Continuous point :=
  continuous_def.mpr fun V hV ↦ isOpen_iff.mpr fun _ hx ↦ ⟨V, hV, hx, fun _ hy _ ↦ hy⟩

/-- The space is Hausdorff. -/
instance : T2Space Space := T2Space.of_injective_continuous point_injective continuous_point

/-- The space is totally separated. -/
instance : TotallySeparatedSpace Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x y h ↦ ?_
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated (point_injective.ne h)
  exact ⟨point ⁻¹' U, hU.preimage continuous_point, hx, hy⟩

/-- Every compact subset is finite. -/
instance : AnticompactSpace Space where
  finite_of_isCompact K hK := by
    refine (finite_of_closed_subset (hK.image continuous_point).isClosed ?_).of_finite_image
      point_injective.injOn
    rintro _ ⟨x, _, rfl⟩
    exact Or.inr (mem_range_self x)

/-- Every infinite set accumulates at a point of level zero. -/
theorem exists_accPt {B : Set Space} (hB : B.Infinite) : ∃ x, AccPt x (𝓟 B) := by
  let f := hB.natEmbedding
  let S : Family := ⟨range fun n ↦ point (f n).val, countable_range _,
    infinite_range_of_injective
      (point_injective.comp (Subtype.val_injective.comp f.injective))⟩
  let x : Space := enumeration.symm S
  have hS : enumeration x = S := enumeration.apply_symm_apply S
  have hx : point x ∈ eligible S := hS ▸ chosen_mem x
  have hl : level x = 0 := by
    have he : S.val ∩ principals = ∅ := by
      refine disjoint_iff_inter_eq_empty.mp (selected_disjoint_principals.mono_left ?_)
      rintro _ ⟨n, rfl⟩
      exact mem_range_self _
    rw [level, hS, he, ncard_empty]
  refine ⟨x, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
  obtain ⟨W, hWU, hW, hxW⟩ := mem_nhds_iff.mp hU
  obtain ⟨V, hV, hxV, h⟩ := isOpen_iff.mp hW x hxW
  obtain ⟨_, hqV, n, rfl⟩ := mem_closure_iff.mp hx.1 V hV hxV
  exact ⟨(f n).val, ⟨hWU (h _ hqV (hl ▸ Nat.zero_le _)), (f n).property⟩,
    fun he ↦ hx.2 (Or.inl ⟨n, congrArg point he⟩)⟩

instance : CountablyCompactSpace Space :=
  isCountablyCompact_univ_iff.mp <| isCountablyCompact_iff_infinite_subset_has_accPt.mpr
    fun _ _ hB ↦ let ⟨x, hx⟩ := exists_accPt hB; ⟨x, mem_univ x, hx⟩

/-- Every basic clopen set given by an infinite set of naturals contains points of every level. -/
theorem exists_level_eq {A : Set ℕ} (hA : A.Infinite) (n : ℕ) :
    ∃ x, A ∈ point x ∧ level x = n := by
  let P : Family := ⟨pure '' A, A.to_countable.image _,
    hA.image Ultrafilter.pure_injective.injOn⟩
  have hPA : closure P.val ⊆ {u : Ultrafilter ℕ | A ∈ u} := by
    refine closure_minimal ?_ (ultrafilter_isClosed_basic A)
    rintro _ ⟨k, hk, rfl⟩
    exact hk
  have hE : (eligible P).Infinite := by
    rw [← infinite_coe_iff, infinite_iff, cardinal_eligible]
    exact aleph0_lt_kappa.le
  obtain ⟨T, hTA, hT⟩ := hA.exists_subset_card_eq n
  let e := hE.natEmbedding
  let N : Set (Ultrafilter ℕ) := range fun k ↦ (e k).val
  let M : Set (Ultrafilter ℕ) := pure '' (T : Set ℕ)
  let S : Family := ⟨M ∪ N, (T.countable_toSet.image _).union (countable_range _),
    (infinite_range_of_injective (Subtype.val_injective.comp e.injective)).mono
      subset_union_right⟩
  have hSP : S.val ∩ principals = M := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨hu | ⟨k, rfl⟩, hp⟩
      · exact hu
      · exact ((e k).property.2 (Or.inr hp)).elim
    · rintro _ ⟨k, hk, rfl⟩
      exact ⟨Or.inl ⟨k, hk, rfl⟩, mem_range_self k⟩
  have hSA : closure S.val ⊆ {u : Ultrafilter ℕ | A ∈ u} := by
    refine closure_minimal (union_subset ?_ ?_) (ultrafilter_isClosed_basic A)
    · rintro _ ⟨k, hk, rfl⟩
      exact hTA hk
    · rintro _ ⟨k, rfl⟩
      exact hPA (e k).property.1
  let x : Space := enumeration.symm S
  have hS : enumeration x = S := enumeration.apply_symm_apply S
  have hx : point x ∈ eligible S := hS ▸ chosen_mem x
  refine ⟨x, hSA hx.1, ?_⟩
  rw [level, hS, hSP, ncard_image_of_injective _ Ultrafilter.pure_injective, ncard_coe_finset, hT]

/-- The points of level at least `n`. -/
def tail (n : ℕ) : Set Space := {x | n ≤ level x}

/-- Each tail is open. -/
theorem isOpen_tail (n : ℕ) : IsOpen (tail n) :=
  isOpen_iff.mpr fun _ hx ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ hl ↦ le_trans hx hl⟩

/-- Each tail is dense. -/
theorem dense_tail (n : ℕ) : Dense (tail n) := by
  refine dense_iff_inter_open.mpr ?_
  rintro U hU ⟨x, hx⟩
  obtain ⟨V, hV, hxV, h⟩ := isOpen_iff.mp hU x hx
  obtain ⟨_, ⟨A, rfl⟩, hA, hAV⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hxV hV
  have hi : A.Infinite := fun hf ↦ selected_notMem_finite (mem_range_self x) hf hA
  obtain ⟨y, hy, hl⟩ := exists_level_eq hi (max n (level x))
  exact ⟨y, h y (hAV hy) ((le_max_right _ _).trans hl.ge), (le_max_left n (level x)).trans hl.ge⟩

/-- No point lies in every tail. -/
theorem iInter_tail : ⋂ n, tail n = ∅ :=
  eq_empty_of_forall_notMem fun x hx ↦ (level x).not_succ_le_self (mem_iInter.mp hx _)

/-- The space is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace Space := by
  intro _
  have hd := dense_iInter_of_isOpen_nat isOpen_tail dense_tail
  obtain ⟨x, -⟩ := exists_level_eq infinite_univ 0
  rw [iInter_tail] at hd
  exact not_nonempty_empty (hd.nonempty_iff.mpr ⟨x⟩)

/-- The space has cardinality `2 ^ 𝔠`. -/
theorem mk_space : #Space = 2 ^ continuum := by
  rw [← mk_range_eq point point_injective]
  exact cardinal_selected

/-- TBE-OP-10547: some anticompact countably compact space is not a Baire space. -/
theorem curated100Frontier10547 : FrontierMined.Curated100Frontier10547 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.NovakLevels
