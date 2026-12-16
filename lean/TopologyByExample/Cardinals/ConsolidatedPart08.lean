/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Cardinals.ClassicSixWitnesses
public import TopologyByExample.Cardinals.ConsolidatedPart01
public import TopologyByExample.Cardinals.ConsolidatedPart02
public import TopologyByExample.Cardinals.ConsolidatedPart04
public import TopologyByExample.Cardinals.ConsolidatedPart06
public import TopologyByExample.Cardinals.ConsolidatedPart07
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Spaces.General.Bundle31
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.PiBase.Bundle01

/-!
# `TopologyByExample.Cardinals.ConsolidatedPart08`

Consolidated from 17 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Cardinals.Bases
section _Consolidated_001

/-!
# Networks, π-bases and pseudocharacter

Networks pass to continuous images. For π-bases and local π-bases we also
require the map to be open. The resulting inequalities give invariance
under homeomorphisms.

Every point admits an isolating family of open sets exactly when the space
is T₁. We use that hypothesis for the characterization of pseudocharacter by
bounds on the size of such families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Networks -/

/-- A continuous surjection cannot increase network weight. -/
theorem networkWeight_le_of_surjective {f : X → Y} (hc : Continuous f)
    (hs : Function.Surjective f) : networkWeight Y ≤ networkWeight X := by
  rw [networkWeight_le_iff (aleph0_le_networkWeight X)]
  obtain ⟨N, hN, hcard⟩ := exists_network_mk_le_networkWeight X
  refine ⟨Set.image f '' N, ?_, mk_image_le.trans hcard⟩
  intro y V hV hy
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨U, hU, hx, hsub⟩ := hN x _ (hV.preimage hc) hy
  exact ⟨_, mem_image_of_mem _ hU, mem_image_of_mem _ hx, image_subset_iff.mpr hsub⟩

/-- Network weight is invariant under homeomorphisms. -/
theorem networkWeight_homeomorph (e : X ≃ₜ Y) : networkWeight X = networkWeight Y :=
  le_antisymm (networkWeight_le_of_surjective e.symm.continuous e.symm.surjective)
    (networkWeight_le_of_surjective e.continuous e.surjective)

/-- The floored network weight is ℵ₀ exactly when there is a countable network. -/
theorem networkWeight_eq_aleph0_iff : networkWeight X = ℵ₀ ↔ CountableNetwork X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_networkWeight X)]
  refine ⟨fun h ↦ ?_, fun _ ↦ CountableNetwork.weight⟩
  obtain ⟨N, hN, hc⟩ := (networkWeight_le_iff le_rfl).mp h
  exact ⟨N, le_aleph0_iff_set_countable.mp hc, hN⟩

/-! ### π-bases -/

/-- An open continuous surjection cannot increase π-weight. -/
theorem piWeight_le_of_isOpenMap {f : X → Y} (ho : IsOpenMap f) (hc : Continuous f)
    (hs : Function.Surjective f) : piWeight Y ≤ piWeight X := by
  rw [piWeight_le_iff (aleph0_le_piWeight X)]
  obtain ⟨B, ⟨hb, hr⟩, hcard⟩ := exists_piBase_mk_le_piWeight X
  refine ⟨Set.image f '' B, ⟨?_, ?_⟩, mk_image_le.trans hcard⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨ho _ (hb U hU).1, (hb U hU).2.image f⟩
  · rintro V hV ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨U, hU, hsub⟩ := hr _ (hV.preimage hc) ⟨x, hy⟩
    exact ⟨_, mem_image_of_mem _ hU, image_subset_iff.mpr hsub⟩

/-- π-weight is invariant under homeomorphisms. -/
theorem piWeight_homeomorph (e : X ≃ₜ Y) : piWeight X = piWeight Y :=
  le_antisymm (piWeight_le_of_isOpenMap e.symm.isOpenMap e.symm.continuous e.symm.surjective)
    (piWeight_le_of_isOpenMap e.isOpenMap e.continuous e.surjective)

/-- The floored π-weight is ℵ₀ exactly when there is a countable π-base. -/
theorem piWeight_eq_aleph0_iff : piWeight X = ℵ₀ ↔ CountablePiWeight X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_piWeight X), CountablePiWeight.iff]

/-! ### Local π-bases -/

open Sapirovskii

/-- An open continuous map cannot increase the π-character at a point. -/
theorem localPiCharacter_le_of_isOpenMap {f : X → Y} (ho : IsOpenMap f) (hc : Continuous f)
    (x : X) : localPiCharacter Y (f x) ≤ localPiCharacter X x := by
  rw [localPiCharacter_eq_topPiCharacterAt, topPiCharacterAt_le_iff]
  obtain ⟨B, ⟨hb, hr⟩, hcard⟩ := exists_isLocalPiBase_mk_eq x
  refine ⟨Set.image f '' B, ⟨?_, ?_⟩, mk_image_le.trans_eq hcard⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨ho _ (hb U hU).1, (hb U hU).2.image f⟩
  · intro V hV hx
    obtain ⟨U, hU, hsub⟩ := hr _ (hV.preimage hc) hx
    exact ⟨_, mem_image_of_mem _ hU, image_subset_iff.mpr hsub⟩

/-- Local π-character is invariant under homeomorphisms. -/
theorem localPiCharacter_homeomorph (e : X ≃ₜ Y) (x : X) :
    localPiCharacter X x = localPiCharacter Y (e x) := by
  refine le_antisymm ?_ (localPiCharacter_le_of_isOpenMap e.isOpenMap e.continuous x)
  simpa using localPiCharacter_le_of_isOpenMap e.symm.isOpenMap e.symm.continuous (e x)

/-- An open continuous surjection cannot increase π-character. -/
theorem piCharacter_le_of_isOpenMap {f : X → Y} (ho : IsOpenMap f) (hc : Continuous f)
    (hs : Function.Surjective f) : piCharacter Y ≤ piCharacter X := by
  unfold piCharacter
  rw [← hs.iSup_comp (localPiCharacter Y)]
  exact max_le_max_left _ (ciSup_mono bddAbove_of_small
    (localPiCharacter_le_of_isOpenMap ho hc))

/-- π-character is invariant under homeomorphisms. -/
theorem piCharacter_homeomorph (e : X ≃ₜ Y) : piCharacter X = piCharacter Y :=
  congrArg (max ℵ₀) ((iSup_congr (localPiCharacter_homeomorph e)).trans
    (e.surjective.iSup_comp (localPiCharacter Y)))

/-- Bounding π-character by an infinite cardinal amounts to bounding the size
of a local π-base at every point. -/
theorem piCharacter_le_iff {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    piCharacter X ≤ κ ↔ ∀ x : X, ∃ B : Set (Set X), IsLocalPiBase x B ∧ #B ≤ κ := by
  simp only [piCharacter, max_le_iff, and_iff_right hκ, ciSup_le_iff' bddAbove_of_small,
    localPiCharacter_eq_topPiCharacterAt, topPiCharacterAt_le_iff]

/-- The floored π-character is ℵ₀ exactly when every point has a countable local π-base. -/
theorem piCharacter_eq_aleph0_iff : piCharacter X = ℵ₀ ↔ CountablePiCharacter X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_piCharacter X), piCharacter_le_iff le_rfl]
  simp only [le_aleph0_iff_set_countable]
  exact ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

/-! ### Pseudocharacter -/

/-- Every singleton is an intersection of open sets exactly in T₁ spaces. -/
theorem t1Space_iff_exists_sInter_eq_singleton :
    T1Space X ↔ ∀ x : X, ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {x} := by
  constructor
  · intro h x
    refine ⟨{u | IsOpen u ∧ x ∈ u}, fun _ hu ↦ hu.1, ?_⟩
    ext y
    rw [mem_sInter, mem_singleton_iff]
    constructor
    · intro hy
      by_contra hne
      exact hy {y}ᶜ ⟨isClosed_singleton.isOpen_compl, Ne.symm hne⟩ rfl
    · rintro rfl _ hu
      exact hu.2
  · intro h
    refine t1Space_iff_exists_open.mpr fun x y hxy ↦ ?_
    obtain ⟨U, ho, hi⟩ := h x
    have hx : x ∈ ⋂₀ U := hi.symm ▸ mem_singleton x
    have hy : y ∉ ⋂₀ U := by rw [hi]; exact Ne.symm hxy
    simp only [mem_sInter, not_forall] at hy
    obtain ⟨u, hu, hu'⟩ := hy
    exact ⟨u, ho u hu, mem_sInter.mp hx u hu, hu'⟩

private theorem pullback_isolating_family (e : X ≃ₜ Y) (x : X) (κ : Cardinal.{u})
    (h : ∃ U : Set (Set Y), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {e x} ∧ #U = κ) :
    ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {x} ∧ #U = κ := by
  obtain ⟨U, ho, hi, rfl⟩ := h
  refine ⟨Set.preimage e '' U, ?_, ?_, mk_image_eq (preimage_injective.mpr e.surjective)⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (ho u hu).preimage e.continuous
  · rw [sInter_image, ← preimage_sInter, hi]
    ext y
    exact e.injective.eq_iff

/-- Local pseudocharacter is invariant under homeomorphisms. Transporting
the full set of possible sizes also covers the case of no isolating family. -/
theorem localPseudocharacter_homeomorph (e : X ≃ₜ Y) (x : X) :
    localPseudocharacter X x = localPseudocharacter Y (e x) := by
  apply congrArg sInf
  ext κ
  refine ⟨fun h ↦ pullback_isolating_family e.symm (e x) κ ?_,
    pullback_isolating_family e x κ⟩
  simpa only [mem_ofPred_eq, e.symm_apply_apply] using h

/-- Pseudocharacter is invariant under homeomorphisms. -/
theorem pseudocharacter_homeomorph (e : X ≃ₜ Y) :
    pseudocharacter X = pseudocharacter Y :=
  congrArg (max ℵ₀) ((iSup_congr (localPseudocharacter_homeomorph e)).trans
    (e.surjective.iSup_comp (localPseudocharacter Y)))

/-- A least-size family of open sets isolating a given point in a T₁ space. -/
theorem exists_sInter_eq_singleton_mk_eq_localPseudocharacter [T1Space X] (x : X) :
    ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {x} ∧ #U = localPseudocharacter X x := by
  obtain ⟨U, ho, hi⟩ := t1Space_iff_exists_sInter_eq_singleton.mp (inferInstanceAs (T1Space X)) x
  exact csInf_mem (s := {κ : Cardinal.{u} | ∃ V : Set (Set X),
    (∀ v ∈ V, IsOpen v) ∧ ⋂₀ V = {x} ∧ #V = κ}) ⟨#U, U, ho, hi, rfl⟩

/-- Bounding pseudocharacter by an infinite cardinal amounts to isolating
each point by an intersection of at most that many opens. -/
theorem pseudocharacter_le_iff [T1Space X] {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    pseudocharacter X ≤ κ ↔
      ∀ x : X, ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {x} ∧ #U ≤ κ := by
  rw [pseudocharacter, max_le_iff, and_iff_right hκ, ciSup_le_iff' bddAbove_of_small]
  refine forall_congr' fun x ↦ ⟨fun h ↦ ?_, ?_⟩
  · obtain ⟨U, ho, hi, hcard⟩ := exists_sInter_eq_singleton_mk_eq_localPseudocharacter x
    exact ⟨U, ho, hi, hcard.trans_le h⟩
  · rintro ⟨U, ho, hi, hcard⟩
    exact le_trans (b := #U) (csInf_le (OrderBot.bddBelow _) ⟨U, ho, hi, rfl⟩) hcard

/-- A T₁ space has countable pseudocharacter exactly when its points are Gδ sets. -/
theorem pseudocharacter_eq_aleph0_iff [T1Space X] :
    pseudocharacter X = ℵ₀ ↔ ∀ x : X, IsGδ ({x} : Set X) := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_pseudocharacter X), pseudocharacter_le_iff le_rfl]
  refine forall_congr' fun x ↦ ?_
  simp only [le_aleph0_iff_set_countable]
  exact ⟨fun ⟨U, ho, hi, hc⟩ ↦ ⟨U, ho, hc, hi.symm⟩,
    fun ⟨U, ho, hc, hi⟩ ↦ ⟨U, ho, hi.symm, hc⟩⟩

end TopologyByExample.Cardinals

end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.BranchCubeRank
section _Consolidated_002

/-!
# The branch cube at the first power of two above the density

For infinite κ use the least λ with κ < 2^λ. Every proper level of the tree
of height λ with κ labels has cardinality at most κ. The top level has
cardinality 2^λ. At κ = 𝔠, adjoining the independent-tail apex gives a ccc
Lindelöf Hausdorff space with density 𝔠 and character strictly above its size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.BranchCube

/-- Height of the first full binary tree with more than κ branches. -/
noncomputable def height (κ : Cardinal.{0}) := sInf {μ : Cardinal.{0} | κ < 2 ^ μ}

theorem lt_power_height (κ : Cardinal.{0}) : κ < 2 ^ height κ :=
  show height κ ∈ {μ : Cardinal.{0} | κ < 2 ^ μ} from csInf_mem ⟨κ, cantor κ⟩

theorem height_le (κ : Cardinal.{0}) : height κ ≤ κ :=
  csInf_le' (show κ ∈ {μ : Cardinal.{0} | κ < 2 ^ μ} from cantor κ)

theorem aleph0_le_height {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) : ℵ₀ ≤ height κ := by
  by_contra! h
  exact (lt_power_height κ).not_ge ((power_lt_aleph0 ofNat_lt_aleph0 h).le.trans hκ)

/-- Proper levels use at most κ nodes, even at singular height. -/
theorem mk_node_le {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (i : (height κ).ord.ToType) :
    #(Node κ.out (i : WithTop (height κ).ord.ToType)) ≤ #κ.out := by
  have hlt : #(Iio i) < height κ := by
    have h := Cardinal.mk_Iio_lt i (by rw [mk_toType, Cardinal.card_ord, Ordinal.type_toType])
    rwa [mk_toType, Cardinal.card_ord] at h
  have hpow : (2 : Cardinal.{0}) ^ #(Iio i) ≤ κ := by
    by_contra! h
    exact hlt.not_ge (csInf_le' (show #(Iio i) ∈ {μ : Cardinal.{0} | κ < 2 ^ μ} from h))
  unfold Node
  simp only [WithTop.coe_lt_coe, mk_prod, lift_id, mk_arrow, mk_bool, mk_out]
  exact (mul_le_mul' le_rfl hpow).trans (Cardinal.mul_eq_self hκ).le

private noncomputable def chain (μ : Cardinal.{0}) : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => 𝔠
  | 2 => μ
  | n + 3 => 2 ^ chain μ (n + 2)

private theorem chain_mono {μ : Cardinal.{0}} (h : 𝔠 < μ) : StrictMono (chain μ) := by
  apply strictMono_nat_of_lt_succ
  rintro (_ | _ | n)
  · exact aleph0_lt_continuum
  · exact h
  · exact cantor _

/-- The rank does not require identifying the cardinal strictly above the continuum. -/
theorem rank_of_vec {X : Type} [TopologicalSpace X] {μ : Cardinal.{0}} (h : 𝔠 < μ)
    (hv : classicSixVec X = ![ℵ₀, 𝔠, 2 ^ μ, ℵ₀, 2 ^ μ, μ]) :
    denseRank8 (classicEightVec X) = ⟨0, 1, 0, 1, 3, 0, 3, 2⟩ := by
  have h8 : classicEightVec X =
      fun i ↦ chain μ ((![0, 1, 0, 1, 3, 0, 3, 2] : Fin 8 → ℕ) i) := by
    ext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [h8, denseRank8_comp_strictMono (chain_mono h)]
  decide

end TopologyByExample.Cardinals.BranchCube

end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.BranchCubeWitness
section _Consolidated_003

/-!
# A ccc Lindelöf space with density the continuum and character above its cardinality

The labels control density, the branches supply a large discrete subspace,
and the independent-tail construction raises the character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.BranchCube

/-- At every infinite density κ one can have cardinality strictly larger than κ
and character strictly larger still, while preserving ccc and Lindelöfness. -/
theorem exists_vec {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, κ, 2 ^ ((2 : Cardinal.{0}) ^ height κ), ℵ₀,
        2 ^ ((2 : Cardinal.{0}) ^ height κ), 2 ^ height κ] := by
  let I := (height κ).ord.ToType
  have hI : #I = height κ := by rw [mk_toType, card_ord]
  have : NoMaxOrder I := Cardinal.noMaxOrder (aleph0_le_height hκ)
  have : Infinite I := aleph0_le_mk_iff.mp (hI.symm ▸ aleph0_le_height hκ)
  have hk : ℵ₀ ≤ #κ.out := by rwa [mk_out]
  have hi : #I ≤ #κ.out := by rw [hI, mk_out]; exact height_le κ
  have hbig : #κ.out < 2 ^ #I := by rw [mk_out, hI]; exact lt_power_height κ
  let w := discreteWitness κ.out I hk hi hbig
  have hL : lindelofDegree (carrier κ.out I) = ℵ₀ :=
    lindelofDegree_eq_aleph0_iff.mpr (isLindelof_iff_lindelofSpace.mp (lindelof κ.out I))
  refine ⟨IndepTailApex (carrier κ.out I) w, inferInstance, inferInstance, inferInstance, ?_⟩
  rw [classicSixVec_indepTailApex, cellularity_eq, density_eq κ.out I hk hi (mk_node_le hκ),
    hL, card_eq κ.out I hk hi hbig, mk_out, hI]

/-- The rank of the branch construction at density continuum. -/
def apexRank : Rank8 := ⟨0, 1, 0, 1, 3, 0, 3, 2⟩

/-- The branch construction is outside the previous finite-sum list. -/
theorem apexRank_not_mem : apexRank ∉ zfcWitnessRanks := by
  decide +kernel

/-- An unconditional witness of the rank previously called Bucket C. -/
theorem apexRank_realised :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = apexRank := by
  obtain ⟨X, t, h, h₂, hv⟩ := exists_vec aleph0_le_continuum
  exact ⟨X, t, h, h₂, rank_of_vec (lt_power_height 𝔠) hv⟩

/-- All unconditional ranks from the original lists and the branch construction. -/
def unconditionalRanks : List Rank8 := apexRank :: zfcWitnessRanks

theorem unconditionalRanks_nodup : unconditionalRanks.Nodup :=
  List.nodup_cons.mpr ⟨apexRank_not_mem, zfcWitnessRanks_nodup⟩

theorem unconditionalRanks_length : unconditionalRanks.length = 278 := by
  rw [unconditionalRanks, List.length_cons, zfcWitnessRanks_length]

theorem unconditionalRanks_realised {r : Rank8} (hr : r ∈ unconditionalRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  rcases List.mem_cons.mp hr with rfl | h
  · exact apexRank_realised
  · exact zfcWitnessRanks_realised h

/-- At least 278 distinct profiles occur in ZFC. -/
theorem realisedRows_ncard_ge : 278 ≤ realisedRows.ncard := by
  rw [← unconditionalRanks_length]
  exact length_le_realisedRows_ncard unconditionalRanks unconditionalRanks_nodup
    (fun _ hr ↦ unconditionalRanks_realised hr)

assert_standard_axioms exists_vec
assert_standard_axioms apexRank_realised
assert_standard_axioms realisedRows_ncard_ge

end TopologyByExample.Cardinals.BranchCube

end

end _Consolidated_003

-- Source: TopologyByExample.Cardinals.BranchSums
section _Consolidated_004

/-!
# Adjusting cellularity and Lindelöf degree for branch cubes with an apex

At any infinite density ρ the branch construction gives cardinality μ above
ρ, weight and character 2^μ, and countable cellularity and Lindelöf degree.
Disjoint sums with Fort and Katětov spaces allow the cellularity to range
up to ρ and the Lindelöf degree to range up to μ independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

namespace BranchCube

/-- Independently prescribe cellularity up to the density and Lindelöf degree
up to the cardinality in the branch construction. -/
theorem exists_sum_vec {ρ κ ν : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (hkd : κ ≤ ρ)
    (hn : ℵ₀ ≤ ν) (hnm : ν ≤ 2 ^ height ρ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, ρ, 2 ^ ((2 : Cardinal.{0}) ^ height ρ), ν,
        2 ^ ((2 : Cardinal.{0}) ^ height ρ), 2 ^ height ρ] := by
  obtain ⟨X, t, hX, ht, hv⟩ := exists_vec (hk.trans hkd)
  have : Infinite (FortCard κ) := FortCard.infinite hk
  have hf : classicSixVec (FortCard κ) = ![κ, κ, κ, ℵ₀, κ, κ] := by
    ext i
    fin_cases i <;> simp [classicSixVec, FortCard.cellularity_eq hk, FortCard.density_eq hk,
      FortCard.weight_eq hk, FortCard.lindelofDegree_eq, FortCard.character_eq hk,
      FortCard.card_eq hk]
  have hmin := le_min hn (hk.trans hkd)
  have hpow : ν ≤ 2 ^ min ν ρ := by
    rcases le_total ν ρ with h | h
    · rw [min_eq_left h]
      exact (cantor ν).le
    · rw [min_eq_right h]
      exact hnm.trans (power_le_power_left two_ne_zero (height_le ρ))
  have : Infinite (KatetovDenseSub (min ν ρ) ν) :=
    KatetovDenseSub.infinite hmin (min_le_left _ _) hpow
  have hu := classicSixVec_katetovDenseSub hmin (min_le_left _ _) hpow
  have hm := (lt_power_height ρ).le
  have hw := (cantor ((2 : Cardinal.{0}) ^ height ρ)).le
  refine ⟨(X ⊕ FortCard κ) ⊕ KatetovDenseSub (min ν ρ) ν, inferInstance,
    inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_sum, hv, hf, hu]
  fin_cases i <;>
    simp [hk, hkd, hn, hnm, hkd.trans hm, (hkd.trans hm).trans hw,
      hnm.trans hw, (min_le_right ν ρ).trans (hm.trans hw)]

private noncomputable def extend (f : ℕ → Cardinal.{0}) (k : ℕ) (μ : Cardinal.{0}) :
    ℕ → Cardinal.{0}
  | 0 => f 0
  | n + 1 => if n < k then f (n + 1) else if n = k then μ else 2 ^ extend f k μ n

private theorem extend_le {f : ℕ → Cardinal.{0}} {k i : ℕ} {μ : Cardinal.{0}} (hi : i ≤ k) :
    extend f k μ i = f i := by
  cases i with
  | zero => rfl
  | succ i => rw [extend, ite_eq_left (by omega)]

private theorem extend_mono {f : ℕ → Cardinal.{0}} {k : ℕ} {μ : Cardinal.{0}}
    (hf : StrictMono f) (hm : f k < μ) : StrictMono (extend f k μ) := by
  apply strictMono_nat_of_lt_succ
  intro n
  rcases lt_trichotomy n k with h | rfl | h
  · rw [extend_le h.le, extend_le (show n + 1 ≤ k from h)]
    exact hf (Nat.lt_succ_self _)
  · rw [extend_le le_rfl, extend, ite_eq_right (lt_irrefl _), ite_eq_left rfl]
    exact hm
  · rw [extend, ite_eq_right h.not_gt, ite_eq_right h.ne']
    exact cantor _

/-- Extend the chain ending at the density by the size of the branch
construction and then its character. -/
theorem sum_realised {f : ℕ → Cardinal.{0}} {p : ℕ} (hf : StrictMono f)
    (h₀ : f 0 = ℵ₀) (hp : f p = 𝔠) {k i j : ℕ} (hk : p ≤ k) (hi : i ≤ k) (hj : j ≤ k) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) =
        denseRankNat8 ![0, p, i, k, k + 2, j, k + 2, k + 1] := by
  let μ : Cardinal.{0} := 2 ^ height (f k)
  have hm : f k < μ := lt_power_height (f k)
  have h₁ : extend f k μ (k + 1) = μ := by
    rw [extend, ite_eq_right (lt_irrefl _), ite_eq_left rfl]
  have h₂ : extend f k μ (k + 2) = 2 ^ μ := by
    rw [extend, ite_eq_right (by omega), ite_eq_right (by omega), h₁]
  obtain ⟨X, t, hX, ht, hv⟩ := exists_sum_vec
    (h₀.ge.trans (hf.monotone (Nat.zero_le i))) (hf.monotone hi)
    (h₀.ge.trans (hf.monotone (Nat.zero_le j))) ((hf.monotone hj).trans hm.le)
  refine ⟨X, t, hX, ht, ?_⟩
  rw [← denseRank8_comp_strictMono (extend_mono hf hm)]
  congr 1
  funext a
  fin_cases a
  · exact h₀.symm
  · exact hp.symm.trans (extend_le hk).symm
  · exact (congrFun hv 0).trans (extend_le hi).symm
  · exact (congrFun hv 1).trans (extend_le le_rfl).symm
  · exact (congrFun hv 2).trans h₂.symm
  · exact (congrFun hv 3).trans (extend_le hj).symm
  · exact (congrFun hv 4).trans h₂.symm
  · exact (congrFun hv 5).trans h₁.symm

end BranchCube

/-- Cellularity and density both equal to the continuum, with countable Lindelöf degree. -/
def branchFortRank : Rank8 := ⟨0, 1, 1, 1, 3, 0, 3, 2⟩

/-- The Fort sum is unconditional. -/
theorem branchFortRank_realised :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = branchFortRank := by
  exact BranchCube.sum_realised bethChain_strictMono bethChain_zero bethChain_one
    (k := 1) (i := 1) (j := 0) le_rfl le_rfl (Nat.zero_le _)

/-- Triples of density, cellularity and Lindelöf degree indices in the conditional chain. -/
def branchCodes : List (ℕ × ℕ × ℕ) := [
  (7, 0, 1), (9, 0, 1), (7, 1, 0), (7, 1, 1),
  (9, 1, 0), (9, 1, 1), (9, 1, 7), (9, 1, 8),
  (7, 7, 1), (9, 7, 1), (9, 9, 1), (9, 8, 1),
  (7, 1, 2), (9, 1, 2), (7, 2, 1), (9, 2, 1)
]

/-- Six profiles at density continuum and ten at density ℶ₃. -/
def branchGaps : List Rank8 := branchCodes.map fun ⟨k, i, j⟩ ↦
  denseRankNat8 ![0, 7, i, k, k + 2, j, k + 2, k + 1]

theorem branchGaps_length : branchGaps.length = 16 := by decide

theorem branchGaps_sorted : isStrictlySorted (branchGaps.map Rank8.key) = true := by
  decide +kernel

theorem branchGaps_nodup : branchGaps.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key branchGaps branchGaps_sorted

theorem branchGaps_not_ch {r : Rank8} (hr : r ∈ branchGaps) : r.isChRule = false := by
  have h : branchGaps.all (fun r ↦ !r.isChRule) = true := by decide +kernel
  simpa using List.all_eq_true.mp h r hr

/-- Each of the sixteen profiles occurs when the continuum is sufficiently large. -/
theorem branchGaps_realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ branchGaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have good : ∀ c ∈ branchCodes, 7 ≤ c.1 ∧ c.2.1 ≤ c.1 ∧ c.2.2 ≤ c.1 := by decide
  obtain ⟨⟨k, i, j⟩, hc, rfl⟩ := List.mem_map.mp hr
  obtain ⟨hk, hi, hj⟩ := good _ hc
  exact BranchCube.sum_realised (condChain_strictMono h) condChain_zero condChain_seven hk hi hj

/-- The two consistent hypotheses give opposite answers for each listed profile. -/
theorem strict_independence_branchGaps {r : Rank8} (hr : r ∈ branchGaps) :
    (aleph.{0} 6 < (𝔠 : Cardinal.{0}) →
      ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
        denseRank8 (classicEightVec X) = r) ∧
    ((𝔠 : Cardinal.{0}) = aleph 1 →
      ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
        denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ branchGaps_realised h hr,
    fun hCH X _ _ _ ↦ gapProfile_not_realised_of_ch hCH (branchGaps_not_ch hr) X⟩

assert_standard_axioms BranchCube.exists_sum_vec
assert_standard_axioms branchFortRank_realised
assert_standard_axioms strict_independence_branchGaps

end TopologyByExample.Cardinals

end

end _Consolidated_004

-- Source: TopologyByExample.Cardinals.Density
section _Consolidated_005

/-!
# Density and local π-bases

Local π-bases at the points of a dense set give a π-base. Together with the
reverse inequalities this computes π-weight from density and π-character.

The Sorgenfrey line illustrates the difference between π-weight and network
weight. It is hereditarily separable but each network has at least as many
members as the line has points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

/-- Local π-bases at points of a dense set give a π-base of the same infinite bound. -/
theorem piWeight_le_of_density_piCharacter {X : Type u} [TopologicalSpace X]
    {κ : Cardinal.{u}} (hd : density X ≤ κ) (hp : piCharacter X ≤ κ) : piWeight X ≤ κ := by
  have hκ := (aleph0_le_density X).trans hd
  obtain ⟨D, hD, hcard⟩ := (density_le_iff hκ).mp hd
  choose B hB hBcard using (piCharacter_le_iff hκ).mp hp
  rw [piWeight_le_iff hκ]
  refine ⟨⋃ x : D, B x, ⟨?_, ?_⟩, ?_⟩
  · intro b hb
    obtain ⟨x, hx⟩ := mem_iUnion.mp hb
    exact (hB x).1 b hx
  · intro U hU hne
    obtain ⟨x, hxU, hxD⟩ := hD.inter_open_nonempty U hU hne
    obtain ⟨b, hb, hsub⟩ := (hB x).2 U hU hxU
    exact ⟨b, mem_iUnion.mpr ⟨⟨x, hxD⟩, hb⟩, hsub⟩
  · calc
      #(⋃ x : D, B x) ≤ #D * ⨆ x : D, #(B x) := mk_iUnion_le _
      _ ≤ κ * κ := mul_le_mul' hcard (ciSup_le' fun x ↦ hBcard x)
      _ = κ := Cardinal.mul_eq_self hκ

/-- π-weight is the maximum of density and π-character. -/
theorem piWeight_eq_max_density_piCharacter (X : Type u) [TopologicalSpace X] :
    piWeight X = max (density X) (piCharacter X) :=
  le_antisymm (piWeight_le_of_density_piCharacter (le_max_left _ _) (le_max_right _ _))
    (max_le (density_le_piWeight X) (piCharacter_le_piWeight X))

/-- Density and character together bound π-weight. -/
theorem piWeight_le_max_density_character (X : Type u) [TopologicalSpace X] :
    piWeight X ≤ max (density X) (character X) :=
  (piWeight_eq_max_density_piCharacter X).trans_le
    (max_le_max le_rfl (piCharacter_le_character X))

/-- If every principal upper set of a partial order is open, each point
requires a distinct network member for that set. -/
theorem card_le_networkWeight_of_isOpen_Ici {X : Type u} [TopologicalSpace X] [PartialOrder X]
    (ho : ∀ x : X, IsOpen (Ici x)) : card X ≤ networkWeight X := by
  refine max_le (aleph0_le_networkWeight X) ?_
  obtain ⟨N, hN, hcard⟩ := exists_network_mk_le_networkWeight X
  choose f hf hx hsub using fun x : X ↦ hN x (Ici x) (ho x) self_mem_Ici
  have hinj : Function.Injective f := by
    intro x y hxy
    exact le_antisymm (hsub x (hxy.symm ▸ hx y)) (hsub y (hxy ▸ hx x))
  exact (mk_le_of_injective (hinj.codRestrict hf)).trans hcard

/-! ## The Sorgenfrey line -/

open scoped SorgenfreyLine

/-- The initial points of the open upper rays require distinct network members. -/
theorem sorgenfrey_card_le_networkWeight : card ℝₗ ≤ networkWeight ℝₗ :=
  card_le_networkWeight_of_isOpen_Ici SorgenfreyLine.isOpen_Ici

/-- The network weight of the Sorgenfrey line is the continuum. -/
theorem sorgenfrey_networkWeight : networkWeight ℝₗ = 𝔠 := by
  rw [le_antisymm (networkWeight_le_card ℝₗ) sorgenfrey_card_le_networkWeight]
  change max ℵ₀ (#ℝ) = 𝔠
  rw [Cardinal.mk_real, max_eq_right Cardinal.aleph0_lt_continuum.le]

/-- Every subspace of the Sorgenfrey line is separable. Choose a point in
each nonempty trace of a rational interval, and add the greatest element of
each rational initial cut that has one. -/
theorem sorgenfrey_hereditarilySeparableSpace : HereditarilySeparableSpace ℝₗ := by
  refine ⟨fun Y ↦ ?_⟩
  let A (p : ℚ × ℚ) := {x : Y | (p.1 : ℝₗ) < x.val ∧ x.val < (p.2 : ℝₗ)}
  let I := {p : ℚ × ℚ // (A p).Nonempty}
  choose f hf using fun i : I ↦ i.property
  let C (q : ℚ) := {x : Y | x.val < (q : ℝₗ)}
  let E (q : ℚ) := {x : Y | IsGreatest (C q) x}
  have hE (q : ℚ) : (E q).Countable := by
    apply Set.Subsingleton.countable
    intro x hx y hy
    exact IsGreatest.unique hx hy
  refine ⟨⟨range f ∪ ⋃ q, E q, (countable_range f).union (countable_iUnion hE),
    dense_iff_inter_open.2 ?_⟩⟩
  intro U hU ⟨x, hx⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨y, hxy, hsub⟩ := SorgenfreyLine.isOpen_iff.mp hV x.val hx
  obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hxy
  by_cases h : ∃ z : Y, x.val < z.val ∧ z.val < (q : ℝₗ)
  · obtain ⟨z, hxz, hzq⟩ := h
    obtain ⟨p, hxp, hpz⟩ := exists_rat_btwn hxz
    let i : I := ⟨(p, q), z, hpz, hzq⟩
    exact ⟨f i, hsub ⟨(hxp.trans (hf i).1).le, (hf i).2.trans hqy⟩,
      Or.inl (mem_range_self i)⟩
  · refine ⟨x, hx, Or.inr (mem_iUnion.2 ⟨q, hxq, ?_⟩)⟩
    intro z hz
    exact le_of_not_gt fun hxz ↦ h ⟨z, hxz, hz⟩

/-- The hereditary density of the Sorgenfrey line is countable. -/
theorem sorgenfrey_hereditaryDensity : hereditaryDensity ℝₗ = ℵ₀ :=
  hereditaryDensity_countable_iff.mpr sorgenfrey_hereditarilySeparableSpace

end TopologyByExample.Cardinals

end

end _Consolidated_005

-- Source: TopologyByExample.Cardinals.FiniteProfileSigns
section _Consolidated_006

/-!
# Finite profiles of sign spaces

Rotate the coordinates cyclically, exposing first one sign, then two,
then three. Each resulting flag is a chain. Averaging over these flags
with the level weights counts every point equally. The same averaging in
each coordinate of the cube reduces the width bound to a weighted grid.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored.SignRanks

open SignTriples (Sign Sheet)
open SignTriples.Sign
open SignSymmetries (Total)
open Topology
open scoped SignTriples SignSymmetries

private def bit : Sign → ℕ
  | zero => 0
  | mark _ => 1

private def level (x : Sheet) := bit x.val.1 + bit x.val.2.1 + bit x.val.2.2

private abbrev Flag := Fin 3 × Bool × Bool × Bool

private def line (u : Flag) (i : Fin 3) : Sheet :=
  let a := mark u.2.1
  let b := if i.val = 0 then zero else mark u.2.2.1
  let c := if i.val = 2 then mark u.2.2.2 else zero
  match u.1 with
  | 0 => ⟨(a, b, c), Or.inl (by simp [a])⟩
  | 1 => ⟨(c, a, b), Or.inr (.inl (by simp [a]))⟩
  | 2 => ⟨(b, c, a), Or.inr (.inr (by simp [a]))⟩

/-- Comparing signs amounts to testing for zero or equality. -/
local instance : DecidableLE Sign :=
  fun a b ↦ inferInstanceAs (Decidable (a = zero ∨ a = b))

private theorem aligned : ∀ u i, level (line u i) = i.val + 1 := by decide

private theorem rises : ∀ u i j, i < j → line u i ≤ line u j := by decide

private theorem proper : ∀ x y : Sheet, y ≤ x → x ≠ y → level y < level x := by decide

private theorem reaches : ∀ x : Sheet,
    (∃ y : Sheet, level y = 3 ∧ x ≤ y) ∧ (∃ y : Sheet, level y = 1 ∧ y ≤ x) := by decide

private theorem frequency : ∀ x : Sheet,
    (∑ u : Flag, weigh fun i ↦ if line u i = x then 1 else 0) = 12 := by decide

private theorem exchange {ι : Type} [Fintype ι] (f : ι → Fin 3 → ℕ) :
    (∑ k, weigh (f k)) = weigh (fun i ↦ ∑ k, f k i) := by
  simp only [weigh, Finset.sum_add_distrib, Finset.mul_sum]

private theorem average (f : Sheet → ℕ) :
    (∑ u : Flag, weigh fun i ↦ f (line u i)) = 12 * ∑ x, f x := by
  have basis (x : Sheet) : (∑ u : Flag, weigh fun i ↦ if line u i = x then f x else 0) =
      12 * f x := by
    rw [← frequency x, Finset.sum_mul]
    refine Finset.sum_congr rfl fun u _ ↦ ?_
    simp only [weigh, add_mul, mul_assoc, ite_mul, one_mul, zero_mul]
  rw [Finset.mul_sum]
  simp_rw [← basis]
  rw [Finset.sum_comm]
  simp_rw [exchange]
  simp

private theorem sum_bound (f : Sheet → ℕ) {m : ℕ}
    (h : ∀ u, (weigh fun i ↦ f (line u i)) ≤ m) : ∑ x, f x ≤ 2 * m := by
  have hh := Finset.sum_le_sum (s := Finset.univ) fun u _ ↦ h u
  rw [average, Finset.sum_const, Finset.card_univ, show Fintype.card Flag = 24 by decide,
    smul_eq_mul] at hh
  omega

private theorem sum_exact (f : Sheet → ℕ) {m : ℕ}
    (h : ∀ u, (weigh fun i ↦ f (line u i)) = m) : ∑ x, f x = 2 * m := by
  have hh := average f
  simp_rw [h] at hh
  rw [Finset.sum_const, Finset.card_univ, show Fintype.card Flag = 24 by decide, smul_eq_mul] at hh
  omega

open Classical in
private def up {X : Type} [TopologicalSpace X] (p : X → Prop) (x : X) : ℕ :=
  if ∃ y, p y ∧ x ⤳ y then 1 else 0

open Classical in
private theorem start {X : Type} [TopologicalSpace X] (p : X → Prop) (x : X) :
    (if p x then 1 else 0) ≤ up p x := by
  unfold up
  split
  next h => rw [ite_eq_left ⟨x, h, specializes_refl x⟩]
  exact Nat.zero_le _

private theorem finish {X : Type} [TopologicalSpace X] (p : X → Prop) (x : X) :
    up p x ≤ 1 := by unfold up; split <;> decide

open Classical in
private theorem step {X : Type} [TopologicalSpace X] [T0Space X] (p : X → Prop)
    (hp : ∀ x y, p x → p y → x ⤳ y → x = y)
    (x y : X) (hxy : y ⤳ x) (hne : x ≠ y) :
    up p x + (if p y then 1 else 0) ≤ up p y := by
  unfold up
  split
  next h =>
    obtain ⟨z, hz, hxz⟩ := h
    have hy : ¬ p y := by
      intro hy
      have e := hp y z hy hz (hxy.trans hxz)
      subst z
      exact hne ((inseparable_iff_specializes_and.mpr ⟨hxz, hxy⟩).eq)
    rw [ite_eq_right hy, ite_eq_left ⟨z, hz, hxy.trans hxz⟩]
  rw [zero_add]
  exact start p y

private theorem goes (u : Flag) (i j : Fin 3) (h : i < j) : line u j ⤳ line u i :=
  Topology.IsUpperSet.specializes_iff_le.mpr (rises u i j h)

private theorem diff (u : Flag) (i j : Fin 3) (h : i < j) : line u i ≠ line u j := by
  intro he
  have ht := congrArg level he
  rw [aligned, aligned] at ht
  omega

private theorem levels : Ranked level 1 2 3 8 6 12 := by
  classical
  refine ⟨fun x y h ↦ proper _ _ (Topology.IsUpperSet.specializes_iff_le.mp h),
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [Topology.IsUpperSet.specializes_iff_le]
    exact fun x ↦ (reaches x).1
  · simp only [Topology.IsUpperSet.specializes_iff_le]
    exact fun x ↦ (reaches x).2
  · exact sum_exact _ (m := 4) fun u ↦ by simp [weigh, aligned]
  · exact sum_exact _ (m := 3) fun u ↦ by simp [weigh, aligned]
  · exact sum_exact _ (m := 6) fun u ↦ by simp [weigh, aligned]
  intro p hp
  refine sum_bound _ (m := 6) fun u ↦ ?_
  have a := start p (line u 0)
  have b := step p hp _ _ (goes u 0 1 (by decide)) (diff u _ _ (by decide))
  have c := step p hp _ _ (goes u 1 2 (by decide)) (diff u _ _ (by decide))
  have d := finish p (line u 2)
  simp only [weigh]
  omega

private def depth (x : Total) := level x.1.1 + level x.1.2 + level x.2

private theorem triple_bound (f : Total → ℕ) {m : ℕ}
    (h : ∀ u v w, (weigh fun i ↦ weigh fun j ↦ weigh fun k ↦
      f ((line u k, line v j), line w i)) ≤ m) : ∑ x, f x ≤ 8 * m := by
  simp only [Fintype.sum_prod_type]
  rw [show 8 * m = 2 * (2 * (2 * m)) by omega]
  refine sum_bound _ fun u ↦ ?_
  rw [← exchange]
  refine sum_bound _ fun v ↦ ?_
  simp_rw [← exchange]
  refine sum_bound _ fun w ↦ ?_
  exact h u v w

private theorem triple_count (n : ℕ) (m : ℕ)
    (hn : (weigh fun i ↦ weigh fun j ↦ weigh fun k ↦
      if k.val + 1 + (j.val + 1) + (i.val + 1) = n then 1 else 0) = m) :
    tally (fun x ↦ depth x = n) = 8 * m := by
  simp only [tally, Fintype.sum_prod_type]
  rw [show 8 * m = 2 * (2 * (2 * m)) by omega]
  refine sum_exact _ fun u ↦ ?_
  rw [← exchange]
  refine sum_exact _ fun v ↦ ?_
  simp_rw [← exchange]
  refine sum_exact _ fun w ↦ ?_
  simpa only [depth, aligned] using hn

private theorem mono (x y : Sheet) (h : x ⤳ y) :
    level y ≤ level x ∧ (level y = level x → x = y) := by
  by_cases he : x = y
  · simp [he]
  have ht := levels.strict _ _ h he
  exact ⟨ht.le, fun e ↦ (ht.ne e).elim⟩

private theorem cube : Ranked depth 3 6 9 512 216 5184 := by
  classical
  refine ⟨?_, ?_, ?_, triple_count 9 64 (by decide), triple_count 3 27 (by decide),
    triple_count 6 648 (by decide), ?_⟩
  · intro x y h hne
    obtain ⟨ha, ea⟩ := mono _ _ h.fst.fst
    obtain ⟨hb, eb⟩ := mono _ _ h.fst.snd
    obtain ⟨hc, ec⟩ := mono _ _ h.snd
    unfold depth
    by_contra! h
    exact hne (Prod.ext (Prod.ext (ea (by omega)) (eb (by omega))) (ec (by omega)))
  · rintro ⟨⟨a, b⟩, c⟩
    obtain ⟨x, ex, hx⟩ := levels.above a
    obtain ⟨y, ey, hy⟩ := levels.above b
    obtain ⟨z, ez, hz⟩ := levels.above c
    exact ⟨((x, y), z), by simp [depth, ex, ey, ez], (hx.prod hy).prod hz⟩
  · rintro ⟨⟨a, b⟩, c⟩
    obtain ⟨x, ex, hx⟩ := levels.below a
    obtain ⟨y, ey, hy⟩ := levels.below b
    obtain ⟨z, ez, hz⟩ := levels.below c
    exact ⟨((x, y), z), by simp [depth, ex, ey, ez], (hx.prod hy).prod hz⟩
  intro p hp
  refine triple_bound _ (m := 648) fun u v w ↦ ?_
  let pt := fun i j k ↦ ((line u k, line v j), line w i)
  refine grid _ (fun i j k ↦ up p (pt i j k)) (fun _ _ _ ↦ start p _)
    (fun _ _ _ ↦ finish p _) ?_ ?_ ?_
  · intro i j k x h
    exact step p hp _ _ ((specializes_refl _).prod (goes w _ _ h))
      (fun he ↦ diff w _ _ h (congrArg Prod.snd he))
  · intro i j k y h
    exact step p hp _ _ (((specializes_refl _).prod (goes v _ _ h)).prod (specializes_refl _))
      (fun he ↦ diff v _ _ h (congrArg (fun t : Total ↦ t.1.2) he))
  · intro i j k z h
    exact step p hp _ _ (((goes u _ _ h).prod (specializes_refl _)).prod (specializes_refl _))
      (fun he ↦ diff u _ _ h (congrArg (fun t : Total ↦ t.1.1) he))

private theorem same (g : SignSymmetries.Bit) (x : Sheet) : level (g • x) = level x := by
  change level (if g.toAdd = 0 then x else SignTriples.opposite x) = _
  split
  · rfl
  have hf (s : Sign) : bit (SignTriples.flip s) = bit s := by cases s <;> rfl
  simp only [level, SignTriples.opposite, hf]

private theorem pair : Nat.card SignSymmetries.Bit = 2 := by
  rw [Nat.card_congr Multiplicative.toAdd, Nat.card_eq_fintype_card, ZMod.card]

/-- The axis, edge and corner counts give all the finite invariants. -/
theorem sheet : Profile Sheet 26 26 8 6 12 6 := levels.profile_t0 (by decide)

/-- The antipodal quotient halves all the level counts. -/
theorem antipodal : Profile SignTriples.Space 13 13 4 3 6 3 := by
  have := SignTriples.t0
  exact levels.quotient SignTriples.quotient_covering same pair
    (by decide) rfl rfl rfl

/-- The group of order eight divides the three extremal counts in the product. -/
theorem dihedral : Profile SignSymmetries.Space 2197 2197 64 27 648 27 := by
  have := SignSymmetries.t0
  have hk : Nat.card SignSymmetries.Symmetry = 8 := by
    rw [Nat.card_congr SemidirectProduct.equivProd, Nat.card_prod, Nat.card_prod, pair]
  have hn : Fintype.card Total = 8 * 2197 := by
    rw [Fintype.card_prod, Fintype.card_prod, show Fintype.card Sheet = 26 by decide]
  have : Finite SignSymmetries.Symmetry := Finite.of_equiv _ SemidirectProduct.equivProd.symm
  refine cube.quotient SignSymmetries.covering ?_ hk hn rfl rfl rfl
  intro g x
  change depth (SignSymmetries.act g x) = _
  unfold SignSymmetries.act
  split <;> simp only [depth, same]
  rw [add_comm (level x.1.2)]

open Cardinal

/-- Removing the all-zero triple leaves 26 points. -/
theorem sheet_size : #Sheet = 26 := by simpa using sheet.size

/-- The 26 points form 13 antipodal pairs. -/
theorem antipodal_size : #SignTriples.Space = 13 := by simpa using antipodal.size

/-- Each of the 2197 orbits consists of eight points. -/
theorem dihedral_size : #SignSymmetries.Space = 2197 := by simpa using dihedral.size

end TopologyByExample.Cardinals.Unfloored.SignRanks

end

end _Consolidated_006

-- Source: TopologyByExample.Cardinals.GapSums
section _Consolidated_007

/-!
# Additional Classic Six profiles with a gap below the continuum

An injection of a successor cardinal into the Cantor set gives a
first-countable Lindelöf space of that density by taking the final-segment
topology. No cofinal density condition on the injection is needed.

Of the 277 sums, 182 use this construction and 95 start with a space on
the beth chain. The common chain for comparison is strictly increasing
whenever the continuum exceeds ℵ₆. In each profile some cardinal lies
strictly between ℵ₀ and the continuum, so CH rules it out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- Two final segments meeting the same basic open set at their respective
initial points already overlap at the later of the points. -/
theorem FinalSegTop.cellularity_le_weight {κ : Cardinal.{0}} {Y : Type} [TopologicalSpace Y]
    {φ : SuccOrdIdx κ → Y} : cellularity (FinalSegTop κ φ) ≤ weight Y := by
  rw [cellularity_le_iff (aleph0_le_weight Y)]
  intro S ho hd
  obtain ⟨B, hb, hcard⟩ := exists_basis_mk_le_weight Y
  have h (U : S) : ∃ (x : FinalSegTop κ φ) (b : B), φ x.idx ∈ b.val ∧
      ∀ y : FinalSegTop κ φ, x.idx ≤ y.idx → φ y.idx ∈ b.val → y ∈ U.val := by
    obtain ⟨x, hx⟩ := (ho _ U.property).2
    obtain ⟨V, hv, hxv, hsub⟩ := FinalSegTop.isOpen_iff.mp (ho _ U.property).1 x hx
    obtain ⟨b, hB, hxb, hbv⟩ := hb.exists_subset_of_mem_open hxv hv
    exact ⟨x, ⟨b, hB⟩, hxb, fun y hy hyb ↦ hsub y hy (hbv hyb)⟩
  choose x b hx hsub using h
  refine le_trans (mk_le_of_injective (f := b) ?_) hcard
  intro U V he
  by_contra hne
  have hdisj := Set.disjoint_left.mp (hd U.property V.property (fun h ↦ hne (Subtype.ext h)))
  rcases le_total (x U).idx (x V).idx with hle | hle
  · exact hdisj (hsub U (x V) hle (he.symm ▸ hx V)) (hsub V (x V) le_rfl (hx V))
  · exact hdisj (hsub U (x U) le_rfl (hx U)) (hsub V (x U) hle (he ▸ hx U))

/-- A ccc first-countable Lindelöf Hausdorff space with density, weight and
cardinality any prescribed uncountable successor cardinal at most the continuum. -/
theorem exists_finalSegTop_small {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    (hs : Order.succ κ ≤ 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ κ, Order.succ κ, ℵ₀, ℵ₀, Order.succ κ] := by
  have hm : #(SuccOrdIdx κ) ≤ #(CantorCube (ℵ₀ : Cardinal.{0})) := by
    rw [mk_succOrdIdx]
    exact le_mk_cantorCube_aleph0 hs
  obtain ⟨f⟩ := (Cardinal.le_def _ _).mp hm
  have hw := (CantorCube.weight_eq (le_rfl : (ℵ₀ : Cardinal.{0}) ≤ ℵ₀)).le
  have hc := (CantorCube.character_eq (le_rfl : (ℵ₀ : Cardinal.{0}) ≤ ℵ₀)).le
  refine ⟨FinalSegTop κ f, inferInstance, FinalSegTop.infinite hk,
    FinalSegTop.t2Space_of_injective f.injective, ?_⟩
  funext i
  fin_cases i
  · exact le_antisymm (FinalSegTop.cellularity_le_weight.trans hw) (aleph0_le_cellularity _)
  · exact FinalSegTop.density_eq hk
  · exact FinalSegTop.weight_eq hk (hc.trans (hk.trans (Order.le_succ κ)))
  · exact le_antisymm (FinalSegTop.lindelofDegree_le_weight.trans hw) (aleph0_le_lindelofDegree _)
  · exact le_antisymm (FinalSegTop.character_le.trans hc) (aleph0_le_character _)
  · exact FinalSegTop.card_eq hk

namespace GapSum

/-- First summand of a gap recipe. -/
inductive First where
  | beth (a : ZfcAtom)
  | tail (k : Fin 6)

/-- Levels of the first summand in the conditional chain. -/
def First.vec : First → Fin 6 → Nat
  | .beth a => fun j ↦ condBethIdx (a.vec j)
  | .tail k => ![0, k.val + 1, k.val + 1, 0, 0, k.val + 1]

private theorem succ_condChain (k : Fin 6) :
    Order.succ (condChain k.val) = condChain (k.val + 1) := by
  fin_cases k
  · exact Cardinal.succ_aleph0
  · change Order.succ (aleph.{0} 1) = aleph 2
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 2) = aleph 3
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 3) = aleph 4
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 4) = aleph 5
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 5) = aleph 6
    rw [Cardinal.succ_aleph]
    norm_num

/-- Each first summand has the prescribed six cardinal functions. -/
theorem First.realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0})) (a : First) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ condChain (a.vec j) := by
  cases a with
  | beth a =>
    refine ⟨a.space, a.instTop, a.instInf, a.instT2, ?_⟩
    rw [a.sound]
    exact funext fun j ↦ (condChain_condBethIdx (a.vec j)).symm
  | tail k =>
    have hs : Order.succ (condChain k.val) ≤ 𝔠 := by
      rw [succ_condChain k]
      exact condChain_le_continuum h (by omega)
    obtain ⟨X, t, hX, ht, hv⟩ := exists_finalSegTop_small (aleph0_le_condChain h k.val) hs
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv, succ_condChain k]
    funext j
    fin_cases j <;> rfl

/-- The first summand followed by a nonempty conditional sum. -/
abbrev Recipe := First × CondAtom × List CondAtom

/-- Take coordinatewise maxima in the common chain. -/
def vec (p : Recipe) (i : Fin 6) : Nat := max (p.1.vec i) (condRecipeVec p.2.1 p.2.2 i)

/-- Convert the levels to dense ranks, putting the continuum at level seven. -/
def rank (p : Recipe) : Rank8 :=
  denseRankNat8 ![0, 7, vec p 0, vec p 1, vec p 2, vec p 3, vec p 4, vec p 5]

/-- The rank calculation is sound for disjoint sums. -/
theorem rank_realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0})) (p : Recipe) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = rank p := by
  obtain ⟨X, t, hX, ht, hv⟩ := First.realised h p.1
  let Y := evalCondSpace h p.2.1 p.2.2
  have : Infinite Y := instInfEvalCond h p.2.1 p.2.2
  have : T2Space Y := instT2EvalCond h p.2.1 p.2.2
  refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_⟩
  have hvec (j : Fin 6) : classicSixVec (X ⊕ Y) j = condChain (vec p j) := by
    rw [classicSixVec_sum, congrFun hv j, congrFun (evalCondSpace_sound h p.2.1 p.2.2) j]
    exact ((condChain_strictMono h).monotone.map_max).symm
  have he : classicEightVec (X ⊕ Y) = fun i ↦ condChain
      ((![0, 7, vec p 0, vec p 1, vec p 2, vec p 3, vec p 4, vec p 5] : Fin 8 → Nat) i) := by
    funext i
    fin_cases i
    · exact condChain_zero.symm
    · exact condChain_seven.symm
    · exact hvec 0
    · exact hvec 1
    · exact hvec 2
    · exact hvec 3
    · exact hvec 4
    · exact hvec 5
  rw [he, denseRank8_comp_strictMono (condChain_strictMono h)]
  rfl

/-- Sums with one or two levels strictly between ℵ₀ and the continuum. -/
def shortRecipes : List Recipe := [
  (.beth (.punctNext 0), .niem 1, []),
  (.beth (.apexDenseOnePtKat 0), .niem 1, []),
  (.tail 0, .disc 0, []),
  (.tail 0, .sub 7, []),
  (.tail 0, .sorg 7, []),
  (.beth (.punctNext 0), .sig0 1, []),
  (.beth (.apexDenseOnePtKat 0), .sig0 1, []),
  (.beth (.punctNext 0), .prSub 1, []),
  (.beth (.apexDenseOnePtKat 0), .prSub 1, []),
  (.beth (.punctNext 0), .sig0 1, [.niem 7]),
  (.beth .bernBetaN, .sig0 1, []),
  (.beth (.apexKatDenseSig 0), .sig0 1, []),
  (.beth (.punctEq 1), .niem 1, []),
  (.beth (.apexSig0 1), .niem 1, []),
  (.beth (.punctNext 1), .niem 1, []),
  (.beth (.punctEq 2), .niem 1, []),
  (.beth (.apexSig0 2), .niem 1, []),
  (.beth (.punctNext 2), .niem 1, []),
  (.beth (.punctNext 0), .fort 1, []),
  (.beth (.apexDenseOnePtKat 0), .fort 1, []),
  (.beth (.punctNext 0), .disc 1, []),
  (.beth (.apexDenseOnePtKat 0), .disc 1, []),
  (.beth (.punctNext 0), .disc 1, [.niem 7]),
  (.beth .bernBetaN, .disc 1, []),
  (.beth (.apexKatDenseSig 0), .disc 1, []),
  (.beth (.punctEq 1), .fort 1, []),
  (.beth (.apexSig0 1), .fort 1, []),
  (.beth (.punctEq 1), .disc 1, []),
  (.beth (.apexSig0 1), .disc 1, []),
  (.beth (.punctNext 0), .disc 1, [.prSub 7]),
  (.beth (.punctNext 1), .fort 1, []),
  (.beth (.punctNext 1), .disc 1, []),
  (.beth (.punctNext 1), .disc 1, [.niem 7]),
  (.beth (.apexDenseOnePtKat 1), .disc 1, []),
  (.beth (.punctNext 1), .disc 1, [.katFilter 0]),
  (.beth (.punctEq 2), .fort 1, []),
  (.beth (.apexSig0 2), .fort 1, []),
  (.beth (.punctEq 2), .disc 1, []),
  (.beth (.apexSig0 2), .disc 1, []),
  (.beth (.punctEq 2), .disc 1, [.niem 7]),
  (.beth (.apexSig0 3), .disc 1, [.niem 7]),
  (.beth (.punctEq 3), .disc 1, [.katDenseSig 1]),
  (.beth (.punctNext 2), .fort 1, []),
  (.beth (.punctNext 2), .disc 1, []),
  (.beth (.punctNext 2), .disc 1, [.niem 7]),
  (.beth (.punctNext 3), .disc 1, [.katDenseSig 1]),
  (.beth (.apexDenseOnePtKat 2), .disc 1, []),
  (.beth (.punctNext 2), .disc 1, [.katDenseSig 1]),
  (.beth (.punctEq 4), .disc 1, [.katDenseSig 1]),
  (.beth (.apexSig0 5), .disc 1, [.katDenseSig 1]),
  (.beth (.punctNext 4), .disc 1, [.katDenseSig 1]),
  (.beth (.punctNext 0), .disc 1, [.fort 7]),
  (.beth (.apexFort 1), .disc 1, []),
  (.beth (.punctNext 1), .disc 1, [.fort 7]),
  (.beth (.punctEq 2), .disc 1, [.fort 7]),
  (.beth (.apexSig0 2), .disc 1, [.fort 7]),
  (.beth (.punctNext 2), .disc 1, [.fort 7]),
  (.beth (.punctNext 3), .disc 1, [.fort 10]),
  (.beth (.apexFort 2), .disc 1, []),
  (.beth (.punctNext 4), .disc 1, [.fort 10]),
  (.beth (.punctEq 5), .disc 1, [.fort 10]),
  (.beth (.apexSig0 5), .disc 1, [.fort 10]),
  (.beth (.punctNext 5), .disc 1, [.fort 10]),
  (.tail 0, .sub 2, []),
  (.tail 0, .sorg 2, []),
  (.tail 0, .sorg 2, [.sub 7]),
  (.beth (.punctNext 0), .sig0 1, [.niem 2]),
  (.beth (.apexDenseOnePtKat 0), .sig0 1, [.niem 2]),
  (.tail 1, .sig0 1, []),
  (.tail 1, .sig0 1, [.sub 7]),
  (.tail 1, .niem 1, []),
  (.tail 1, .niem 1, [.sub 7]),
  (.tail 1, .sig0 1, [.niem 1]),
  (.tail 1, .sig0 1, [.niem 1, .sub 7]),
  (.tail 1, .sig0 1, [.sorg 7]),
  (.tail 1, .niem 1, [.sorg 7]),
  (.tail 1, .sig0 1, [.niem 1, .sorg 7]),
  (.beth (.punctNext 0), .sig0 2, [.niem 1]),
  (.beth (.apexDenseOnePtKat 0), .sig0 2, [.niem 1]),
  (.beth (.punctNext 0), .disc 1, [.niem 2]),
  (.beth (.apexDenseOnePtKat 0), .disc 1, [.niem 2]),
  (.tail 1, .adSub 1, []),
  (.tail 1, .adSub 1, [.sub 7]),
  (.tail 1, .fort 1, []),
  (.tail 1, .fort 1, [.sub 7]),
  (.tail 1, .disc 1, []),
  (.tail 1, .disc 1, [.sub 7]),
  (.tail 1, .disc 1, [.fort 1]),
  (.tail 1, .disc 1, [.fort 1, .sub 7]),
  (.tail 1, .adSub 1, [.sorg 7]),
  (.tail 1, .fort 1, [.sorg 7]),
  (.tail 1, .disc 1, [.sorg 7]),
  (.tail 1, .disc 1, [.fort 1, .sorg 7]),
  (.beth (.punctNext 0), .fort 1, [.sig0 2]),
  (.beth (.apexDenseOnePtKat 0), .fort 1, [.sig0 2]),
  (.beth (.punctNext 0), .disc 1, [.sig0 2]),
  (.beth (.apexDenseOnePtKat 0), .disc 1, [.sig0 2]),
  (.beth (.punctNext 0), .disc 1, [.prSub 2]),
  (.beth (.apexDenseOnePtKat 0), .disc 1, [.prSub 2]),
  (.beth (.punctNext 0), .disc 1, [.sig0 2, .niem 7]),
  (.beth .bernBetaN, .disc 1, [.sig0 2]),
  (.beth (.apexKatDenseSig 0), .disc 1, [.sig0 2]),
  (.beth (.punctEq 1), .disc 1, [.niem 2]),
  (.beth (.apexSig0 1), .disc 1, [.niem 2]),
  (.beth (.punctNext 1), .disc 1, [.niem 2]),
  (.beth (.punctEq 2), .disc 1, [.niem 2]),
  (.beth (.apexSig0 2), .disc 1, [.niem 2]),
  (.beth (.punctNext 2), .disc 1, [.niem 2]),
  (.beth (.punctNext 0), .disc 1, [.fort 2]),
  (.beth (.apexDenseOnePtKat 0), .disc 1, [.fort 2]),
  (.beth (.punctEq 1), .disc 1, [.fort 2]),
  (.beth (.apexSig0 1), .disc 1, [.fort 2]),
  (.beth (.punctNext 1), .disc 1, [.fort 2]),
  (.beth (.punctEq 2), .disc 1, [.fort 2]),
  (.beth (.apexSig0 2), .disc 1, [.fort 2]),
  (.beth (.punctNext 2), .disc 1, [.fort 2])
]

/-- Sums with three to six levels strictly between ℵ₀ and the continuum. -/
def longRecipes : List Recipe := [
  (.tail 0, .sorg 2, [.sub 3]),
  (.tail 1, .sig0 1, [.sub 3]),
  (.tail 1, .niem 1, [.sub 3]),
  (.tail 1, .sig0 1, [.niem 1, .sub 3]),
  (.tail 1, .sig0 1, [.sorg 3]),
  (.tail 1, .sig0 1, [.sorg 3, .sub 7]),
  (.tail 1, .niem 1, [.sorg 3]),
  (.tail 1, .niem 1, [.sorg 3, .sub 7]),
  (.tail 1, .sig0 1, [.niem 1, .sorg 3]),
  (.tail 1, .sig0 1, [.niem 1, .sorg 3, .sub 7]),
  (.tail 2, .sig0 2, [.niem 1]),
  (.tail 2, .sig0 2, [.niem 1, .sub 7]),
  (.tail 2, .sig0 1, [.niem 2]),
  (.tail 2, .sig0 1, [.niem 2, .sub 7]),
  (.tail 2, .sig0 2, [.niem 1, .sorg 7]),
  (.tail 2, .sig0 1, [.niem 2, .sorg 7]),
  (.tail 1, .adSub 1, [.sub 3]),
  (.tail 1, .fort 1, [.sub 3]),
  (.tail 1, .disc 1, [.sub 3]),
  (.tail 1, .disc 1, [.fort 1, .sub 3]),
  (.tail 1, .adSub 1, [.sorg 3]),
  (.tail 1, .adSub 1, [.sorg 3, .sub 7]),
  (.tail 1, .fort 1, [.sorg 3]),
  (.tail 1, .fort 1, [.sorg 3, .sub 7]),
  (.tail 1, .disc 1, [.sorg 3]),
  (.tail 1, .disc 1, [.sorg 3, .sub 7]),
  (.tail 1, .disc 1, [.fort 1, .sorg 3]),
  (.tail 1, .disc 1, [.fort 1, .sorg 3, .sub 7]),
  (.beth (.punctNext 0), .disc 1, [.sig0 2, .niem 3]),
  (.beth (.apexDenseOnePtKat 0), .disc 1, [.sig0 2, .niem 3]),
  (.tail 2, .fort 1, [.sig0 2]),
  (.tail 2, .fort 1, [.sig0 2, .sub 7]),
  (.tail 2, .disc 1, [.sig0 2]),
  (.tail 2, .disc 1, [.sig0 2, .sub 7]),
  (.tail 2, .disc 1, [.niem 2]),
  (.tail 2, .disc 1, [.niem 2, .sub 7]),
  (.tail 2, .fort 1, [.niem 2]),
  (.tail 2, .fort 1, [.niem 2, .sub 7]),
  (.tail 2, .disc 1, [.sig0 2, .niem 2]),
  (.tail 2, .disc 1, [.sig0 2, .niem 2, .sub 7]),
  (.tail 2, .fort 1, [.sig0 2, .sorg 7]),
  (.tail 2, .disc 1, [.sig0 2, .sorg 7]),
  (.tail 2, .disc 1, [.niem 2, .sorg 7]),
  (.tail 2, .fort 1, [.niem 2, .sorg 7]),
  (.tail 2, .disc 1, [.sig0 2, .niem 2, .sorg 7]),
  (.beth (.punctNext 0), .disc 1, [.sig0 3, .niem 2]),
  (.beth (.apexDenseOnePtKat 0), .disc 1, [.sig0 3, .niem 2]),
  (.tail 2, .fort 1, [.adSub 2]),
  (.tail 2, .fort 1, [.adSub 2, .sub 7]),
  (.tail 2, .disc 1, [.adSub 2]),
  (.tail 2, .disc 1, [.adSub 2, .sub 7]),
  (.tail 2, .disc 1, [.fort 1, .adSub 2]),
  (.tail 2, .disc 1, [.fort 1, .adSub 2, .sub 7]),
  (.tail 2, .disc 1, [.fort 2]),
  (.tail 2, .disc 1, [.fort 2, .sub 7]),
  (.tail 2, .fort 1, [.disc 2]),
  (.tail 2, .fort 1, [.disc 2, .sub 7]),
  (.tail 2, .fort 1, [.adSub 2, .sorg 7]),
  (.tail 2, .disc 1, [.adSub 2, .sorg 7]),
  (.tail 2, .disc 1, [.fort 1, .adSub 2, .sorg 7]),
  (.tail 2, .disc 1, [.fort 2, .sorg 7]),
  (.tail 2, .fort 1, [.disc 2, .sorg 7]),
  (.beth (.punctNext 0), .disc 1, [.fort 2, .sig0 3]),
  (.beth (.apexDenseOnePtKat 0), .disc 1, [.fort 2, .sig0 3]),
  (.tail 1, .sig0 1, [.sorg 3, .sub 4]),
  (.tail 1, .niem 1, [.sorg 3, .sub 4]),
  (.tail 1, .sig0 1, [.niem 1, .sorg 3, .sub 4]),
  (.tail 2, .sig0 2, [.niem 1, .sub 4]),
  (.tail 2, .sig0 1, [.niem 2, .sub 4]),
  (.tail 2, .sig0 2, [.niem 1, .sorg 4]),
  (.tail 2, .sig0 2, [.niem 1, .sorg 4, .sub 7]),
  (.tail 2, .sig0 1, [.niem 2, .sorg 4]),
  (.tail 2, .sig0 1, [.niem 2, .sorg 4, .sub 7]),
  (.tail 1, .adSub 1, [.sorg 3, .sub 4]),
  (.tail 1, .fort 1, [.sorg 3, .sub 4]),
  (.tail 1, .disc 1, [.sorg 3, .sub 4]),
  (.tail 1, .disc 1, [.fort 1, .sorg 3, .sub 4]),
  (.tail 2, .fort 1, [.sig0 2, .sub 4]),
  (.tail 2, .disc 1, [.sig0 2, .sub 4]),
  (.tail 2, .disc 1, [.niem 2, .sub 4]),
  (.tail 2, .fort 1, [.niem 2, .sub 4]),
  (.tail 2, .disc 1, [.sig0 2, .niem 2, .sub 4]),
  (.tail 2, .fort 1, [.sig0 2, .sorg 4]),
  (.tail 2, .fort 1, [.sig0 2, .sorg 4, .sub 7]),
  (.tail 2, .disc 1, [.sig0 2, .sorg 4]),
  (.tail 2, .disc 1, [.sig0 2, .sorg 4, .sub 7]),
  (.tail 2, .disc 1, [.niem 2, .sorg 4]),
  (.tail 2, .disc 1, [.niem 2, .sorg 4, .sub 7]),
  (.tail 2, .fort 1, [.niem 2, .sorg 4]),
  (.tail 2, .fort 1, [.niem 2, .sorg 4, .sub 7]),
  (.tail 2, .disc 1, [.sig0 2, .niem 2, .sorg 4]),
  (.tail 2, .disc 1, [.sig0 2, .niem 2, .sorg 4, .sub 7]),
  (.tail 3, .disc 1, [.sig0 3, .niem 2]),
  (.tail 3, .disc 1, [.sig0 3, .niem 2, .sub 7]),
  (.tail 3, .disc 1, [.sig0 2, .niem 3]),
  (.tail 3, .disc 1, [.sig0 2, .niem 3, .sub 7]),
  (.tail 3, .disc 1, [.sig0 3, .niem 2, .sorg 7]),
  (.tail 3, .disc 1, [.sig0 2, .niem 3, .sorg 7]),
  (.tail 2, .fort 1, [.adSub 2, .sub 4]),
  (.tail 2, .disc 1, [.adSub 2, .sub 4]),
  (.tail 2, .disc 1, [.fort 1, .adSub 2, .sub 4]),
  (.tail 2, .disc 1, [.fort 2, .sub 4]),
  (.tail 2, .fort 1, [.disc 2, .sub 4]),
  (.tail 2, .fort 1, [.adSub 2, .sorg 4]),
  (.tail 2, .fort 1, [.adSub 2, .sorg 4, .sub 7]),
  (.tail 2, .disc 1, [.adSub 2, .sorg 4]),
  (.tail 2, .disc 1, [.adSub 2, .sorg 4, .sub 7]),
  (.tail 2, .disc 1, [.fort 1, .adSub 2, .sorg 4]),
  (.tail 2, .disc 1, [.fort 1, .adSub 2, .sorg 4, .sub 7]),
  (.tail 2, .disc 1, [.fort 2, .sorg 4]),
  (.tail 2, .disc 1, [.fort 2, .sorg 4, .sub 7]),
  (.tail 2, .fort 1, [.disc 2, .sorg 4]),
  (.tail 2, .fort 1, [.disc 2, .sorg 4, .sub 7]),
  (.tail 3, .disc 1, [.fort 2, .sig0 3]),
  (.tail 3, .disc 1, [.fort 2, .sig0 3, .sub 7]),
  (.tail 3, .fort 1, [.disc 2, .niem 3]),
  (.tail 3, .fort 1, [.disc 2, .niem 3, .sub 7]),
  (.tail 3, .disc 1, [.fort 2, .sig0 3, .sorg 7]),
  (.tail 3, .fort 1, [.disc 2, .niem 3, .sorg 7]),
  (.tail 3, .disc 1, [.fort 2, .adSub 3]),
  (.tail 3, .disc 1, [.fort 2, .adSub 3, .sub 7]),
  (.tail 3, .fort 1, [.disc 2, .adSub 3]),
  (.tail 3, .fort 1, [.disc 2, .adSub 3, .sub 7]),
  (.tail 3, .disc 1, [.fort 2, .adSub 3, .sorg 7]),
  (.tail 3, .fort 1, [.disc 2, .adSub 3, .sorg 7]),
  (.tail 2, .sig0 2, [.niem 1, .sorg 4, .sub 5]),
  (.tail 2, .sig0 1, [.niem 2, .sorg 4, .sub 5]),
  (.tail 2, .fort 1, [.sig0 2, .sorg 4, .sub 5]),
  (.tail 2, .disc 1, [.sig0 2, .sorg 4, .sub 5]),
  (.tail 2, .disc 1, [.niem 2, .sorg 4, .sub 5]),
  (.tail 2, .fort 1, [.niem 2, .sorg 4, .sub 5]),
  (.tail 2, .disc 1, [.sig0 2, .niem 2, .sorg 4, .sub 5]),
  (.tail 3, .disc 1, [.sig0 3, .niem 2, .sub 5]),
  (.tail 3, .disc 1, [.sig0 2, .niem 3, .sub 5]),
  (.tail 3, .disc 1, [.sig0 3, .niem 2, .sorg 5]),
  (.tail 3, .disc 1, [.sig0 3, .niem 2, .sorg 5, .sub 7]),
  (.tail 3, .disc 1, [.sig0 2, .niem 3, .sorg 5]),
  (.tail 3, .disc 1, [.sig0 2, .niem 3, .sorg 5, .sub 7]),
  (.tail 2, .fort 1, [.adSub 2, .sorg 4, .sub 5]),
  (.tail 2, .disc 1, [.adSub 2, .sorg 4, .sub 5]),
  (.tail 2, .disc 1, [.fort 1, .adSub 2, .sorg 4, .sub 5]),
  (.tail 2, .disc 1, [.fort 2, .sorg 4, .sub 5]),
  (.tail 2, .fort 1, [.disc 2, .sorg 4, .sub 5]),
  (.tail 3, .disc 1, [.fort 2, .sig0 3, .sub 5]),
  (.tail 3, .fort 1, [.disc 2, .niem 3, .sub 5]),
  (.tail 3, .disc 1, [.fort 2, .sig0 3, .sorg 5]),
  (.tail 3, .disc 1, [.fort 2, .sig0 3, .sorg 5, .sub 7]),
  (.tail 3, .fort 1, [.disc 2, .niem 3, .sorg 5]),
  (.tail 3, .fort 1, [.disc 2, .niem 3, .sorg 5, .sub 7]),
  (.tail 3, .disc 1, [.fort 2, .adSub 3, .sub 5]),
  (.tail 3, .fort 1, [.disc 2, .adSub 3, .sub 5]),
  (.tail 3, .disc 1, [.fort 2, .adSub 3, .sorg 5]),
  (.tail 3, .disc 1, [.fort 2, .adSub 3, .sorg 5, .sub 7]),
  (.tail 3, .fort 1, [.disc 2, .adSub 3, .sorg 5]),
  (.tail 3, .fort 1, [.disc 2, .adSub 3, .sorg 5, .sub 7]),
  (.tail 3, .disc 1, [.sig0 3, .niem 2, .sorg 5, .sub 6]),
  (.tail 3, .disc 1, [.sig0 2, .niem 3, .sorg 5, .sub 6]),
  (.tail 3, .disc 1, [.fort 2, .sig0 3, .sorg 5, .sub 6]),
  (.tail 3, .fort 1, [.disc 2, .niem 3, .sorg 5, .sub 6]),
  (.tail 3, .disc 1, [.fort 2, .adSub 3, .sorg 5, .sub 6]),
  (.tail 3, .fort 1, [.disc 2, .adSub 3, .sorg 5, .sub 6])
]

/-- Recipes ordered by the key of their resulting rank. -/
def recipes : List Recipe := shortRecipes ++ longRecipes

end GapSum

/-- Additional profiles realised by sums under ℵ₆ < 𝔠. -/
def gapSums : List Rank8 := GapSum.recipes.map GapSum.rank

/-- The 277 profiles have strictly increasing keys and all violate the CH rule. -/
theorem gapSums_summary :
    gapSums.length = 277 ∧ isStrictlySorted (gapSums.map Rank8.key) = true ∧
      gapSums.all (fun r ↦ !r.isChRule) = true := by
  decide +kernel

/-- There are 277 sums in the list. -/
theorem gapSums_length : gapSums.length = 277 := gapSums_summary.1

/-- The profiles of the sums are distinct. -/
theorem gapSums_nodup : gapSums.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key gapSums gapSums_summary.2.1

/-- The continuum is above the first uncountable level in every profile of the list. -/
theorem gapSums_not_ch {r : Rank8} (hr : r ∈ gapSums) : r.isChRule = false := by
  simpa using List.all_eq_true.mp gapSums_summary.2.2 r hr

/-- Every listed sum is realised under ℵ₆ < 𝔠. -/
theorem gapSums_realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ gapSums) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨p, _, rfl⟩ := List.mem_map.mp hr
  exact GapSum.rank_realised h p

/-- The two consistent hypotheses give opposite answers for every listed profile. -/
theorem strict_independence_gapSums {r : Rank8} (hr : r ∈ gapSums) :
    (aleph.{0} 6 < (𝔠 : Cardinal.{0}) →
      ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
        denseRank8 (classicEightVec X) = r) ∧
    ((𝔠 : Cardinal.{0}) = aleph 1 →
      ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
        denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ gapSums_realised h hr,
    fun hCH X _ _ _ ↦ gapProfile_not_realised_of_ch hCH (gapSums_not_ch hr) X⟩

assert_standard_axioms gapSums_realised
assert_standard_axioms strict_independence_gapSums

end TopologyByExample.Cardinals

end

end _Consolidated_007

-- Source: TopologyByExample.Cardinals.IndependentSums
section _Consolidated_008

/-!
# Profiles from the independent family in a cube

The refined cube with an apex and a Katětov summand gives a witness at
every infinite density. A Fort summand allows a choice of cellularity.
In six cases this eliminates the GCH hypothesis in the earlier recipes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.IndependentCube

/-- Index the chosen cellularity and density in a chain with continuum at index p. -/
def rank (p : ℕ) (kj : ℕ × ℕ) : Rank8 :=
  let k := kj.1
  denseRankNat8 ![0, p, kj.2, k, k + 3, k + 1, k + 3, k + 2]

theorem rank_realised {f : ℕ → Cardinal.{0}} (hf : StrictMono f) (h₀ : f 0 = ℵ₀)
    {p : ℕ} (hp : f p = 𝔠) (hpow : ∀ i, p ≤ i → f (i + 1) = 2 ^ f i)
    {k j : ℕ} (hk : p ≤ k) (hj : j ≤ k) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = rank p (k, j) := by
  have hμ := h₀.ge.trans (hf.monotone (Nat.zero_le j))
  have hle := hf.monotone hj
  have hκ := hμ.trans hle
  let X := IndepTailApex (BernsteinSigCant hκ)
    (BernsteinSigCant.discreteWitness (hκ := hκ)) ⊕ KatetovDenseSub (f k) (2 ^ f k)
  have : Infinite (KatetovDenseSub (f k) (2 ^ f k)) :=
    KatetovDenseSub.infinite hκ (cantor _).le le_rfl
  have hv : classicSixVec X =
      ![ℵ₀, f k, f (k + 3), f (k + 1), f (k + 3), f (k + 2)] := by
    rw [hpow (k + 2) (by omega), hpow (k + 1) (by omega), hpow k hk]
    exact classicSixVec_bernsteinSigCant_apex_sum_katetov hκ
  have hm : classicSixVec (FortCard (f j)) = ![f j, f j, f j, ℵ₀, f j, f j] := by
    ext i
    fin_cases i <;> simp [classicSixVec, FortCard.cellularity_eq hμ, FortCard.density_eq hμ,
      FortCard.weight_eq hμ, FortCard.lindelofDegree_eq, FortCard.character_eq hμ,
      FortCard.card_eq hμ]
  have hs : classicSixVec (X ⊕ FortCard (f j)) =
      ![f j, f k, f (k + 3), f (k + 1), f (k + 3), f (k + 2)] := by
    funext i
    rw [classicSixVec_sum, hv, hm]
    fin_cases i <;> simp [hμ, hle, hf.monotone (show j ≤ k + 3 by omega),
      hf.monotone (show j ≤ k + 2 by omega), h₀.ge.trans (hf.monotone (Nat.zero_le (k + 1)))]
  refine ⟨X ⊕ FortCard (f j), inferInstance, inferInstance, inferInstance, ?_⟩
  unfold rank
  rw [← denseRank8_comp_strictMono hf]
  congr 1
  funext i
  fin_cases i
  · exact h₀.symm
  · exact hp.symm
  · exact congrFun hs 0
  · exact congrFun hs 1
  · exact congrFun hs 2
  · exact congrFun hs 3
  · exact congrFun hs 4
  · exact congrFun hs 5

/-- Six unconditional profiles. -/
def ranks : List Rank8 := [(1, 0), (2, 0), (1, 1), (2, 1), (2, 2), (3, 2)].map (rank 1)

theorem ranks_realised {r : Rank8} (hr : r ∈ ranks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨⟨k, j⟩, h, rfl⟩ := List.mem_map.mp hr
  simp at h
  apply rank_realised bethChain_strictMono bethChain_zero bethChain_one
    (fun i _ ↦ bethChain_succ i) <;> omega

/-- Two conditional profiles using a Fort space of size ℵ₁ strictly below the continuum. -/
def gaps : List Rank8 := [(7, 1), (8, 1)].map (rank 7)

theorem gaps_realised (h : aleph 6 < (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ gaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have hp : ∀ i, 7 ≤ i → condChain (i + 1) = 2 ^ condChain i := by
    intro i hi
    obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hi
    rw [Nat.add_comm 7]
    exact bethChain_succ (n + 1)
  obtain ⟨⟨k, j⟩, hk, rfl⟩ := List.mem_map.mp hr
  simp at hk
  apply rank_realised (condChain_strictMono h) condChain_zero condChain_seven hp <;> omega

assert_standard_axioms ranks_realised
assert_standard_axioms gaps_realised

end TopologyByExample.Cardinals.IndependentCube

end

end _Consolidated_008

-- Source: TopologyByExample.Cardinals.LargeContinuumWitness
section _Consolidated_009

/-!
# Profiles at density, weight and cardinality continuum

Starting from the first-countable ccc Lindelöf refinement of the real line
by finite labels, three disjoint summands allow cellularity, Lindelöf degree and
character to vary independently up to the continuum. For the profiles
where all three are strictly below the continuum, we only need enough
intermediate levels to represent the prescribed order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- The Alexandroff duplicate, a Niemytzki subspace and a countable dense
cube adjust cellularity, Lindelöf degree and character respectively. -/
theorem exists_vec_of_continuum_witness
    (hw : ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, 𝔠, 𝔠, ℵ₀, ℵ₀, 𝔠])
    {κ ν τ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (hkc : κ ≤ 𝔠) (hn : ℵ₀ ≤ ν) (hnc : ν ≤ 𝔠)
    (ht : ℵ₀ ≤ τ) (htc : τ ≤ 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, 𝔠, 𝔠, ν, τ, 𝔠] := by
  obtain ⟨X, t, hX, hT, hv⟩ := hw
  have : Infinite (SubspaceCantor κ hkc) := SubspaceCantor.infinite hk hkc
  have : Infinite (AlexandroffDup (SubspaceCantor κ hkc)) := AlexandroffDup.infinite
  have : Infinite (NiemytzkiSub ν hnc) := NiemytzkiSub.infinite hnc
  have : Infinite (CountableDenseCube τ htc) := CountableDenseCube.infinite ht htc
  have hA := classicSixVec_alexandroffDup_subspaceCantor hk hkc
  have hN : classicSixVec (NiemytzkiSub ν hnc) = ![ℵ₀, ℵ₀, ν, ν, ℵ₀, ν] := by
    ext i
    fin_cases i <;> simp [classicSixVec, NiemytzkiSub.cellularity_eq hnc,
      NiemytzkiSub.density_eq hnc, NiemytzkiSub.weight_eq hn hnc,
      NiemytzkiSub.lindelofDegree_eq hn hnc, NiemytzkiSub.character_eq hnc,
      NiemytzkiSub.card_eq hn hnc]
  have hC : classicSixVec (CountableDenseCube τ htc) = ![ℵ₀, ℵ₀, τ, ℵ₀, τ, ℵ₀] := by
    ext i
    fin_cases i <;> simp [classicSixVec, CountableDenseCube.cellularity_eq htc,
      CountableDenseCube.density_eq htc, CountableDenseCube.weight_eq ht htc,
      CountableDenseCube.lindelofDegree_eq htc, CountableDenseCube.character_eq ht htc,
      CountableDenseCube.card_eq htc]
  refine ⟨((X ⊕ AlexandroffDup (SubspaceCantor κ hkc)) ⊕ NiemytzkiSub ν hnc) ⊕
    CountableDenseCube τ htc, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_sum, classicSixVec_sum, hv, hA, hN, hC]
  fin_cases i <;> simp [hk, hkc, hn, hnc, ht, htc, aleph0_le_continuum]

/-- At density, weight and cardinality continuum, the other three invariants
can be arbitrary infinite cardinals at most the continuum, independently. -/
theorem exists_vec_at_continuum {κ ν τ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (hkc : κ ≤ 𝔠)
    (hn : ℵ₀ ≤ ν) (hnc : ν ≤ 𝔠) (ht : ℵ₀ ≤ τ) (htc : τ ≤ 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, 𝔠, 𝔠, ν, τ, 𝔠] :=
  exists_vec_of_continuum_witness BernsteinLabels.exists_vec hk hkc hn hnc ht htc

namespace TopGap

/-- The three index positions are cellularity, Lindelöf degree and character.
Only the levels from zero through the greatest index used occur. -/
def triples : List (Fin 4 × Fin 4 × Fin 4) := [
  (0, 0, 1), (0, 1, 0), (0, 1, 1), (1, 0, 0), (1, 0, 1), (1, 1, 0), (1, 1, 1),
  (0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 1, 2), (1, 2, 0), (1, 2, 1), (1, 2, 2),
  (2, 0, 1), (2, 1, 0), (2, 1, 1), (2, 1, 2), (2, 2, 1),
  (1, 2, 3), (1, 3, 2), (2, 1, 3), (2, 3, 1), (3, 1, 2), (3, 2, 1)
]

/-- Place the continuum above the three indices and compress the resulting order. -/
def rank (p : Fin 4 × Fin 4 × Fin 4) : Rank8 :=
  denseRankNat8 ![0, 7, p.1.val, 7, 7, p.2.1.val, p.2.2.val, 7]

end TopGap

/-- Profiles with all three adjustable invariants strictly below density
continuum and at least one of them uncountable. -/
def topGaps : List Rank8 := TopGap.triples.map TopGap.rank

theorem topGaps_length : topGaps.length = 25 := by decide

theorem topGaps_sorted : isStrictlySorted (topGaps.map Rank8.key) = true := by decide +kernel

theorem topGaps_nodup : topGaps.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key topGaps topGaps_sorted

theorem topGaps_not_ch {r : Rank8} (hr : r ∈ topGaps) : r.isChRule = false := by
  have he : topGaps.all (fun r ↦ !r.isChRule) = true := by decide +kernel
  simpa using List.all_eq_true.mp he r hr

/-- A single first-countable ccc Lindelöf witness of density and size
continuum suffices for all the listed profiles under ℵ₆ < 𝔠. -/
theorem topGaps_realised_of_vec (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    (hw : ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, 𝔠, 𝔠, ℵ₀, ℵ₀, 𝔠]) {r : Rank8} (hr : r ∈ topGaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨⟨i, j, k⟩, _, rfl⟩ := List.mem_map.mp hr
  have lo (a : Fin 4) := aleph0_le_condChain h a.val
  have hi (a : Fin 4) : condChain a.val ≤ 𝔠 := condChain_le_continuum h (by omega)
  obtain ⟨X, t, hX, hT, hv⟩ :=
    exists_vec_of_continuum_witness hw (lo i) (hi i) (lo j) (hi j) (lo k) (hi k)
  refine ⟨X, t, hX, hT, ?_⟩
  have he : classicEightVec X = fun a ↦
      condChain ((![0, 7, i.val, 7, 7, j.val, k.val, 7] : Fin 8 → ℕ) a) := by
    funext a
    fin_cases a
    · exact condChain_zero.symm
    · exact condChain_seven.symm
    · exact congrFun hv 0
    · exact (congrFun hv 1).trans condChain_seven.symm
    · exact (congrFun hv 2).trans condChain_seven.symm
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact (congrFun hv 5).trans condChain_seven.symm
  rw [he, denseRank8_comp_strictMono (condChain_strictMono h)]
  rfl

/-- All 25 profiles occur whenever the continuum is sufficiently large. -/
theorem topGaps_realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ topGaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r :=
  topGaps_realised_of_vec h BernsteinLabels.exists_vec hr

assert_standard_axioms exists_vec_at_continuum
assert_standard_axioms topGaps_realised

end TopologyByExample.Cardinals

end

end _Consolidated_009

-- Source: TopologyByExample.Cardinals.LargePowerChain
section _Consolidated_010

/-!
# Disjoint sums when the power set of the continuum is large

Insert five successor levels between the continuum and its power set.
The remaining levels are the original Beth chain. A nonempty finite list
of spaces gives an exact profile by taking maxima in this common order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.LargePower

/-- Enough room for five successive cardinals strictly between the
continuum and its power set. -/
abbrev Hyp : Prop :=
  (Order.succ^[5]) (𝔠 : Cardinal.{0}) < 2 ^ (𝔠 : Cardinal.{0})

/-- CH with a power set of the continuum at least ℵ_ω supplies the gap. -/
theorem of_ch_and_large_power (h : (𝔠 : Cardinal.{0}) = aleph 1 ∧
    aleph.{0} Ordinal.omega0 ≤ 2 ^ (𝔠 : Cardinal.{0})) : Hyp := by
  refine lt_of_lt_of_le ?_ h.2
  rw [h.1]
  have he (n : ℕ) : (Order.succ^[n]) (aleph.{0} 1) = aleph (n + 1 : ℕ) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih, Cardinal.succ_aleph]
      simp
  rw [he]
  exact aleph_lt_aleph.mpr (Ordinal.natCast_lt_omega0 _)

/-- Level zero is countable, followed by the continuum and its first
five successors, then the Beth chain from `ℶ₂` onwards. -/
noncomputable def chain : Nat → Cardinal.{0}
  | 0 => ℵ₀
  | n + 1 => if n < 6 then (Order.succ^[n]) 𝔠 else bethChain (n - 4)

theorem chain_zero : chain 0 = ℵ₀ := rfl

theorem chain_one : chain 1 = 𝔠 := rfl

theorem chain_seven : chain 7 = 2 ^ (𝔠 : Cardinal.{0}) := by
  change bethChain 2 = _
  rw [bethChain_succ, bethChain_one]

theorem chain_strictMono (h : Hyp) : StrictMono chain := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  cases n with
  | zero => exact aleph0_lt_continuum
  | succ n =>
    rcases lt_trichotomy n 5 with hn | rfl | hn
    · rw [chain, chain, ite_eq_left (by omega), ite_eq_left (by omega),
        Function.iterate_succ_apply']
      exact Order.lt_succ _
    · rw [show 5 + 1 + 1 = 7 by rfl, chain_seven]
      exact h
    · rw [chain, chain, ite_eq_right (by omega), ite_eq_right (by omega)]
      exact bethChain_strictMono (by omega)

theorem chain_succ (i : Fin 5) :
    Order.succ (chain (i.val + 1)) = chain (i.val + 2) := by
  rw [chain, chain, ite_eq_left (by omega), ite_eq_left (by omega),
    Function.iterate_succ_apply']

theorem chain_above (h : Hyp) (i : Fin 5) : (𝔠 : Cardinal.{0}) < chain (i.val + 2) :=
  chain_strictMono h (show 1 < i.val + 2 by omega)

theorem chain_below (h : Hyp) (i : Fin 5) : chain (i.val + 2) < 2 ^ (𝔠 : Cardinal.{0}) := by
  rw [← chain_seven]
  exact chain_strictMono h (by omega)

/-- Index of a Beth level after the five insertions. -/
def bethIdx : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => n + 7

theorem chain_bethIdx (n : Nat) : chain (bethIdx n) = bethChain n := by
  match n with
  | 0 => exact chain_zero
  | 1 => exact (chain_one).trans bethChain_one.symm
  | n + 2 => rw [bethIdx, chain, ite_eq_right (by omega), show n + 6 - 4 = n + 2 by omega]

/-- Basic summands at the new levels and all existing Beth summands.
The index `i : Fin 5` selects the level `i + 2`. -/
inductive Atom where
  | beth (a : ZfcAtom)
  | disc (i : Fin 5)
  | fort (i : Fin 5)
  | sig (i : Fin 5)
  | tail (i : Fin 5)
  | kat (i : Fin 5)
  | wide (i : Fin 5)
  | ad (i : Fin 5)
  | part (i : Fin 5)
  | dense (i : Fin 5)
  | apex (i : Fin 5)

/-- Exact levels of the six cardinal functions. -/
def Atom.vec : Atom → Fin 6 → Nat
  | .beth a => fun j ↦ bethIdx (a.vec j)
  | .disc i => let k := i.val + 2; ![k, k, k, k, 0, k]
  | .fort i => let k := i.val + 2; ![k, k, k, 0, k, k]
  | .sig i => let k := i.val + 2; ![0, k, k, 0, k, k]
  | .tail i => let k := i.val + 2; ![0, k, k, i.val + 1, i.val + 1, k]
  | .kat i => let k := i.val + 2; ![0, 1, k, k, 1, k]
  | .wide i => let k := i.val + 2; ![0, k, k, 1, 1, k]
  | .ad i => let k := i.val + 2; ![k, k, k, 1, 1, k]
  | .part i => ![0, 0, i.val + 2, 0, 1, 7]
  | .dense i => let k := i.val + 2; ![0, 0, k, k, 1, k]
  | .apex i => let k := i.val + 2; ![0, 0, k, 0, k, 1]

/-- Every atomic vector comes from an infinite Hausdorff space. -/
theorem Atom.realised (h : Hyp) (a : Atom) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ chain (a.vec j) := by
  have lo (n : Nat) : ℵ₀ ≤ chain n := by
    rw [← chain_zero]
    exact (chain_strictMono h).monotone (Nat.zero_le n)
  cases a with
  | beth b =>
    refine ⟨b.space, b.instTop, b.instInf, b.instT2, ?_⟩
    rw [b.sound]
    exact funext fun j ↦ (chain_bethIdx (b.vec j)).symm
  | disc i =>
    have hk := lo (i.val + 2)
    refine ⟨DiscreteCard (chain (i.val + 2)), inferInstance, DiscreteCard.infinite hk,
      inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Atom.vec, classicSixVec, chain_zero, DiscreteCard.cellularity_eq hk,
      DiscreteCard.density_eq hk, DiscreteCard.weight_eq hk, DiscreteCard.lindelofDegree_eq hk,
      DiscreteCard.character_eq, DiscreteCard.card_eq hk]
  | fort i =>
    have hk := lo (i.val + 2)
    refine ⟨FortCard (chain (i.val + 2)), inferInstance, FortCard.infinite hk, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Atom.vec, classicSixVec, chain_zero, FortCard.cellularity_eq hk,
      FortCard.density_eq hk, FortCard.weight_eq hk, FortCard.lindelofDegree_eq,
      FortCard.character_eq hk, FortCard.card_eq hk]
  | sig i =>
    have hk := lo (i.val + 2)
    refine ⟨SigmaZero (chain (i.val + 2)), inferInstance, SigmaZero.infinite hk, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Atom.vec, classicSixVec, chain_zero, SigmaZero.cellularity_eq,
      SigmaZero.density_eq hk, SigmaZero.weight_eq hk, SigmaZero.lindelofDegree_eq,
      SigmaZero.character_eq hk, SigmaZero.card_eq hk]
  | tail i =>
    have hk := lo (i.val + 1)
    refine ⟨FinalSegCantor _ hk, inferInstance, FinalSegTop.infinite hk,
      FinalSegCantor.t2Space hk, ?_⟩
    rw [classicSixVec_finalSegCantor hk, chain_succ i]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero]
  | kat i =>
    have hk := (chain_above h i).le
    have hs := (chain_below h i).le
    refine ⟨KatetovDenseSub 𝔠 (chain (i.val + 2)), inferInstance,
      KatetovDenseSub.infinite aleph0_le_continuum hk hs, inferInstance, ?_⟩
    rw [classicSixVec_katetovDenseSub aleph0_le_continuum hk hs]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero, chain_one]
  | wide i =>
    have hk : 𝔠 ≤ chain (i.val + 1) := by
      rw [← chain_one]
      exact (chain_strictMono h).monotone (by omega)
    have hs : Order.succ (chain (i.val + 1)) ≤ 2 ^ (𝔠 : Cardinal.{0}) := by
      rw [chain_succ i]
      exact (chain_below h i).le
    obtain ⟨X, t, hX, ht, hv⟩ := exists_wideTail hk hs
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv, chain_succ i]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero, chain_one]
  | ad i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_wideDuplicate (chain_above h i).le (chain_below h i).le
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_one]
  | part i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_partialPuncture (chain_above h i) (chain_below h i).le
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero, chain_one, chain_seven]
  | dense i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_wideDense (chain_above h i) (chain_below h i).le
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero, chain_one]
  | apex i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_partialApex (chain_above h i).le (chain_below h i).le
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero, chain_one]

/-- One initial summand and any finite number of further summands. -/
abbrev Recipe := Atom × List Atom

/-- Take maxima over all summands. -/
def levels (a : Atom) : List Atom → Fin 6 → Nat
  | [] => a.vec
  | b :: bs => fun j ↦ max (b.vec j) (levels a bs j)

theorem levels_realised (h : Hyp) (a : Atom) (l : List Atom) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ chain (levels a l j) := by
  induction l with
  | nil => exact a.realised h
  | cons b bs ih =>
    obtain ⟨X, t, hX, ht, hv⟩ := b.realised h
    obtain ⟨Y, s, hY, hs, hw⟩ := ih
    refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_⟩
    funext j
    rw [classicSixVec_sum, congrFun hv j, congrFun hw j]
    exact ((chain_strictMono h).monotone.map_max).symm

/-- Compress the cardinal levels of a sum to a dense rank. -/
def rank (p : Recipe) : Rank8 :=
  let v := levels p.1 p.2
  denseRankNat8 ![0, 1, v 0, v 1, v 2, v 3, v 4, v 5]

/-- Rank evaluation of the disjoint sums is sound. -/
theorem rank_realised (h : Hyp) (p : Recipe) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = rank p := by
  obtain ⟨X, t, hX, ht, hv⟩ := levels_realised h p.1 p.2
  refine ⟨X, t, hX, ht, ?_⟩
  let v := levels p.1 p.2
  have he : classicEightVec X = fun i ↦ chain
      ((![0, 1, v 0, v 1, v 2, v 3, v 4, v 5] : Fin 8 → Nat) i) := by
    funext i
    fin_cases i
    · exact chain_zero.symm
    · exact (chain_one).symm
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono (chain_strictMono h)]
  rfl

end TopologyByExample.Cardinals.LargePower

end

end _Consolidated_010

-- Source: TopologyByExample.Cardinals.LargePowerCore
section _Consolidated_011

/-!
# Five orders from marked sets and walks on ordinals

The four profiles previously obtained using higher Souslin trees all have
examples in ZFC, using marked finite subsets of binary cubes. A colouring
on the successor of the continuum removes another consistency hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- Adjust the Lindelöf degree without changing the other five values. -/
theorem MarkedCube.exists_sum {κ μ ν : Cardinal.{0}} (hν : ℵ₀ ≤ ν) (hle : ν ≤ κ)
    (hk : κ ≤ μ) (hμ : μ ≤ 2 ^ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, μ, μ, ν, κ, 2 ^ κ] := by
  obtain ⟨X, t, hi, ht, hv⟩ := exists_vec_of_le (hν.trans hle) hk hμ
  have : Infinite (DiscreteCard ν) := DiscreteCard.infinite hν
  have hd : classicSixVec (DiscreteCard ν) = ![ν, ν, ν, ν, ℵ₀, ν] := by
    funext i
    fin_cases i <;> simp [classicSixVec, DiscreteCard.cellularity_eq hν,
      DiscreteCard.density_eq hν, DiscreteCard.weight_eq hν, DiscreteCard.lindelofDegree_eq hν,
      DiscreteCard.character_eq, DiscreteCard.card_eq hν]
  refine ⟨X ⊕ DiscreteCard ν, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, hv, hd]
  fin_cases i <;> simp [hle, hν, hν.trans hle, hle.trans hk, (hle.trans hk).trans hμ]

private theorem marked_rank (i j : ℕ) (hle : j ≤ i) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = denseRankNat8 ![0, 1, i, i+1, i+1, j, i, i+1] := by
  obtain ⟨X, t, hi, ht, hv⟩ := MarkedCube.exists_sum (aleph0_le_bethChain j)
    (bethChain_strictMono.monotone hle) (cantor _).le le_rfl
  refine ⟨X, t, hi, ht, ?_⟩
  rw [← denseRank8_comp_strictMono bethChain_strictMono]
  congr 1
  funext a
  fin_cases a
  · exact bethChain_zero.symm
  · exact bethChain_one.symm
  · exact congrFun hv 0
  · exact congrFun hv 1
  · exact congrFun hv 2
  · exact congrFun hv 3
  · exact congrFun hv 4
  · exact congrFun hv 5

/-- All four orders have examples without the tree hypothesis. -/
theorem markedRanks_realised {r : Rank8} (hr : r ∈ bucketBRanksLit) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  simp only [bucketBRanksLit, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl | rfl
  · exact marked_rank 1 0 (by decide)
  · exact marked_rank 2 0 (by decide)
  · exact marked_rank 2 1 (by decide)
  · exact marked_rank 3 2 (by decide)

/-- The larger Lindelöf degree of the two first-countable orders. -/
def walkRank : Rank8 := ⟨0, 1, 1, 2, 2, 2, 0, 2⟩

theorem walkRank_realised :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = walkRank := by
  obtain ⟨X, t, hi, ht, hv⟩ := exists_walk_space aleph0_le_continuum
  refine ⟨X, t, hi, ht, ?_⟩
  have he : classicEightVec X = fun i ↦
      succChain ((![0, 1, 1, 2, 2, 2, 0, 2] : Fin 8 → ℕ) i) := by
    funext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono succChain_strictMono]
  rfl

assert_standard_axioms MarkedCube.exists_sum
assert_standard_axioms markedRanks_realised
assert_standard_axioms walkRank_realised

end TopologyByExample.Cardinals

end

end _Consolidated_011

-- Source: TopologyByExample.Cardinals.LargePowerMixed
section _Consolidated_012

/-!
# Disjoint sums with gaps on both sides of the continuum

Use small examples to prescribe intermediate values below the continuum
and the large power set construction for values above it. All summands
are evaluated in a single strictly increasing cardinal sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.LargePower

/-- Room for three lower and five upper intermediate cardinals. -/
abbrev MixedHyp : Prop := aleph.{0} 3 < (𝔠 : Cardinal.{0}) ∧ Hyp

namespace Mixed

/-- Insert the three lower levels into the upper chain. -/
noncomputable def value (n : Nat) : Cardinal.{0} :=
  if n ≤ 3 then aleph n else chain (n - 3)

theorem value_zero : value 0 = ℵ₀ := by simp [value]

theorem value_four : value 4 = 𝔠 := rfl

theorem value_strictMono (h : MixedHyp) : StrictMono value := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  rcases lt_trichotomy n 3 with hn | rfl | hn
  · rw [value, value, ite_eq_left (by omega), ite_eq_left (by omega)]
    exact aleph_lt_aleph.mpr (by exact_mod_cast Nat.lt_succ_self n)
  · rw [value_four, value, ite_eq_left (by decide)]
    simpa using h.1
  · rw [value, value, ite_eq_right (by omega), ite_eq_right (by omega)]
    exact chain_strictMono h.2 (by omega)

/-- Indices of levels in the upper chain. -/
def idx : Nat → Nat
  | 0 => 0
  | n + 1 => n + 4

theorem value_idx (n : Nat) : value (idx n) = chain n := by
  cases n with
  | zero => exact value_zero
  | succ n => rw [idx, value, ite_eq_right (by omega), show n + 4 - 3 = n + 1 by omega]

/-- Summands whose parameters are smaller than the continuum. -/
inductive Small where
  | disc (i : Fin 3)
  | fort (i : Fin 3)
  | sig (i : Fin 3)
  | niem (i : Fin 3)
  | pr (i : Fin 3)

/-- Six levels of a lower summand. -/
def Small.vec : Small → Fin 6 → Nat
  | .disc i => let k := i.val + 1; ![k, k, k, k, 0, k]
  | .fort i => let k := i.val + 1; ![k, k, k, 0, k, k]
  | .sig i => let k := i.val + 1; ![0, k, k, 0, k, k]
  | .niem i => let k := i.val + 1; ![0, 0, k, k, 0, k]
  | .pr i => let k := i.val + 1; ![0, k, k, k, 0, k]

/-- Each lower summand has its claimed cardinal levels. -/
theorem Small.realised (h : MixedHyp) (a : Small) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ value (a.vec j) := by
  have lo (i : Fin 3) : ℵ₀ ≤ value (i.val + 1) := by
    rw [← value_zero]
    exact (value_strictMono h).monotone (Nat.zero_le _)
  have hi (i : Fin 3) : value (i.val + 1) ≤ 𝔠 := by
    rw [← value_four]
    exact (value_strictMono h).monotone (by omega)
  cases a with
  | disc i =>
    have hk := lo i
    refine ⟨DiscreteCard (value (i.val + 1)), inferInstance, DiscreteCard.infinite hk,
      inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Small.vec, classicSixVec, value_zero, DiscreteCard.cellularity_eq hk,
      DiscreteCard.density_eq hk, DiscreteCard.weight_eq hk, DiscreteCard.lindelofDegree_eq hk,
      DiscreteCard.character_eq, DiscreteCard.card_eq hk]
  | fort i =>
    have hk := lo i
    refine ⟨FortCard (value (i.val + 1)), inferInstance, FortCard.infinite hk, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Small.vec, classicSixVec, value_zero, FortCard.cellularity_eq hk,
      FortCard.density_eq hk, FortCard.weight_eq hk, FortCard.lindelofDegree_eq,
      FortCard.character_eq hk, FortCard.card_eq hk]
  | sig i =>
    have hk := lo i
    refine ⟨SigmaZero (value (i.val + 1)), inferInstance, SigmaZero.infinite hk, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Small.vec, classicSixVec, value_zero, SigmaZero.cellularity_eq,
      SigmaZero.density_eq hk, SigmaZero.weight_eq hk, SigmaZero.lindelofDegree_eq,
      SigmaZero.character_eq hk, SigmaZero.card_eq hk]
  | niem i =>
    have hk := lo i
    have hs := hi i
    refine ⟨NiemytzkiSub _ hs, inferInstance, NiemytzkiSub.infinite hs, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Small.vec, classicSixVec, value_zero, NiemytzkiSub.cellularity_eq hs,
      NiemytzkiSub.density_eq hs, NiemytzkiSub.weight_eq hk hs,
      NiemytzkiSub.lindelofDegree_eq hk hs, NiemytzkiSub.character_eq hs,
      NiemytzkiSub.card_eq hk hs]
  | pr i =>
    have hk := lo i
    have hs := hi i
    have : Infinite (SubspaceCantor _ hs) := SubspaceCantor.infinite hk hs
    refine ⟨PixleyRoy (SubspaceCantor _ hs), inferInstance, PixleyRoy.infinite, inferInstance, ?_⟩
    rw [classicSixVec_pixleyRoy_subspaceCantor hk hs]
    funext j
    fin_cases j <;> simp [Small.vec, value_zero]

/-- An upper recipe extended by any finite collection of lower summands. -/
abbrev SumRecipe := Recipe × List Small

/-- The maximum in the joint chain for each cardinal function. -/
def vec (p : Recipe) : List Small → Fin 6 → Nat
  | [] => fun j ↦ idx (levels p.1 p.2 j)
  | a :: bs => fun j ↦ max (a.vec j) (vec p bs j)

theorem vec_realised (h : MixedHyp) (p : Recipe) (l : List Small) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ value (vec p l j) := by
  induction l with
  | nil =>
    obtain ⟨X, t, hX, ht, hv⟩ := levels_realised h.2 p.1 p.2
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    exact funext fun j ↦ (value_idx (levels p.1 p.2 j)).symm
  | cons a bs ih =>
    obtain ⟨X, t, hX, ht, hv⟩ := a.realised h
    obtain ⟨Y, s, hY, hs, hw⟩ := ih
    refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_⟩
    funext j
    rw [classicSixVec_sum, congrFun hv j, congrFun hw j]
    exact ((value_strictMono h).monotone.map_max).symm

/-- The joint rank includes the continuum at level four. -/
def rank (p : SumRecipe) : Rank8 :=
  let v := vec p.1 p.2
  denseRankNat8 ![0, 4, v 0, v 1, v 2, v 3, v 4, v 5]

theorem rank_realised (h : MixedHyp) (p : SumRecipe) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = rank p := by
  obtain ⟨X, t, hX, ht, hv⟩ := vec_realised h p.1 p.2
  refine ⟨X, t, hX, ht, ?_⟩
  let v := vec p.1 p.2
  have he : classicEightVec X = fun i ↦ value
      ((![0, 4, v 0, v 1, v 2, v 3, v 4, v 5] : Fin 8 → Nat) i) := by
    funext i
    fin_cases i
    · exact value_zero.symm
    · exact value_four.symm
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono (value_strictMono h)]
  rfl

end Mixed

end TopologyByExample.Cardinals.LargePower

end

end _Consolidated_012

-- Source: TopologyByExample.Cardinals.LargePowerMixedRecipes
section _Consolidated_013

/-!
# Mixed Classic Six profiles

The lower and upper gaps supply intermediate levels on opposite sides
of the continuum. Each profile below requires both kinds of intermediate
values in the displayed witnesses. CH rules out every listed rank.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

namespace LargePower.Mixed

/-- The first part of the sorted list of mixed sums. -/
def firstRecipes : List SumRecipe := [
  ((.part 0, []), [.niem 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.niem 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.niem 0]),
  ((.apex 0, [.part 1]), [.niem 0]),
  ((.part 0, []), [.sig 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.sig 0]),
  ((.part 0, []), [.pr 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.pr 0]),
  ((.beth .niem1, [.part 0]), [.sig 0]),
  ((.beth .niem1, [.beth (.fortCantNext 0), .apex 0]), [.sig 0]),
  ((.beth (.fortCantNext 0), [.dense 0]), [.sig 0]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 0]), [.sig 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.sig 0]),
  ((.apex 0, [.part 1]), [.sig 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.pr 0]),
  ((.apex 0, [.part 1]), [.pr 0]),
  ((.beth .niem1, [.beth (.punctNext 0), .apex 0]), [.sig 0]),
  ((.beth .niem1, [.apex 0, .part 1]), [.sig 0]),
  ((.beth (.punctNext 0), [.dense 0]), [.sig 0]),
  ((.dense 0, [.part 1]), [.sig 0]),
  ((.beth (.punctNext 0), [.dense 0, .apex 0]), [.sig 0]),
  ((.dense 0, [.apex 0, .part 1]), [.sig 0]),
  ((.beth (.starFanNext 0), [.dense 0]), [.sig 0]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 1]), [.sig 0]),
  ((.apex 0, [.dense 1]), [.sig 0]),
  ((.beth (.fortCantNext 0), [.apex 0, .dense 1]), [.sig 0]),
  ((.beth (.punctNext 0), [.dense 0, .apex 1]), [.sig 0]),
  ((.dense 0, [.apex 1, .part 2]), [.sig 0]),
  ((.beth .bernBetaN, [.dense 0]), [.sig 0]),
  ((.beth (.punctNext 0), [.apex 0, .dense 1]), [.sig 0]),
  ((.apex 0, [.dense 1, .part 2]), [.sig 0]),
  ((.beth (.sig0 1), [.part 0]), [.niem 0]),
  ((.beth (.sig0 1), [.apex 0, .part 1]), [.niem 0]),
  ((.sig 0, [.part 1]), [.niem 0]),
  ((.sig 0, [.apex 1, .part 2]), [.niem 0]),
  ((.part 0, []), [.fort 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.fort 0]),
  ((.part 0, []), [.disc 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0]),
  ((.beth .niem1, [.part 0]), [.disc 0]),
  ((.beth .niem1, [.beth (.fortCantNext 0), .apex 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.dense 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 0]), [.disc 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.fort 0]),
  ((.apex 0, [.part 1]), [.fort 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0]),
  ((.apex 0, [.part 1]), [.disc 0]),
  ((.beth .niem1, [.beth (.punctNext 0), .apex 0]), [.disc 0]),
  ((.beth .niem1, [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.dense 0]), [.disc 0]),
  ((.dense 0, [.part 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.dense 0, .apex 0]), [.disc 0]),
  ((.dense 0, [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.starFanNext 0), [.dense 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 1]), [.disc 0]),
  ((.apex 0, [.dense 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.apex 0, .dense 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.dense 0, .apex 1]), [.disc 0]),
  ((.dense 0, [.apex 1, .part 2]), [.disc 0]),
  ((.beth .bernBetaN, [.dense 0]), [.disc 0]),
  ((.beth (.punctNext 0), [.apex 0, .dense 1]), [.disc 0]),
  ((.apex 0, [.dense 1, .part 2]), [.disc 0]),
  ((.beth (.sig0 1), [.part 0]), [.fort 0]),
  ((.beth (.sig0 1), [.part 0]), [.disc 0]),
  ((.beth (.katDenseSubEq 1), [.part 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.kat 0]), [.disc 0]),
  ((.beth (.sig0 1), [.apex 0, .part 1]), [.fort 0]),
  ((.beth (.sig0 1), [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.katDenseSubEq 1), [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.kat 0]), [.disc 0]),
  ((.kat 0, [.part 1]), [.disc 0]),
  ((.kat 0, [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.sig0CantNext 1), [.kat 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.apex 0, .kat 1]), [.disc 0]),
  ((.beth (.punctNext 1), [.kat 0]), [.disc 0]),
  ((.kat 0, [.apex 1, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.apex 0, .kat 1]), [.disc 0]),
  ((.apex 0, [.kat 1, .part 2]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.tail 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.kat 1, .wide 1]), [.disc 0]),
  ((.sig 0, [.part 1]), [.fort 0]),
  ((.sig 0, [.part 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.tail 0]), [.disc 0]),
  ((.tail 0, [.part 1]), [.disc 0]),
  ((.beth .niem1, [.sig 0, .part 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.kat 1, .wide 1]), [.disc 0]),
  ((.kat 1, [.wide 1, .part 2]), [.disc 0]),
  ((.sig 0, [.kat 0, .part 1]), [.disc 0]),
  ((.tail 0, [.kat 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.tail 0, .kat 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.sig 0, .kat 1]), [.disc 0]),
  ((.sig 0, [.apex 1, .part 2]), [.fort 0]),
  ((.sig 0, [.apex 1, .part 2]), [.disc 0]),
  ((.tail 0, [.apex 1, .part 2]), [.disc 0]),
  ((.sig 0, [.kat 0, .apex 1, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.tail 0, .kat 1]), [.disc 0]),
  ((.tail 0, [.kat 1, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.sig 0, .kat 1]), [.disc 0]),
  ((.sig 0, [.kat 1, .part 2]), [.disc 0]),
  ((.sig 0, [.kat 1, .apex 1, .part 2]), [.disc 0]),
  ((.beth (.sig0CantNext 1), [.sig 0, .kat 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.sig 0, .apex 1, .kat 2]), [.disc 0]),
  ((.beth (.punctNext 1), [.sig 0, .kat 1]), [.disc 0]),
  ((.sig 0, [.kat 1, .apex 2, .part 3]), [.disc 0]),
  ((.beth (.punctNext 0), [.sig 0, .apex 1, .kat 2]), [.disc 0])
]

/-- The second part of the sorted list of mixed sums. -/
def lastRecipes : List SumRecipe := [
  ((.sig 0, [.apex 1, .kat 2, .part 3]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.sig 0, .wide 1]), [.disc 0]),
  ((.kat 0, [.wide 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.kat 0, .wide 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.tail 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.tail 1, .kat 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.sig 0, .wide 1]), [.disc 0]),
  ((.sig 0, [.wide 1, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.kat 0, .wide 1]), [.disc 0]),
  ((.kat 0, [.wide 1, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.tail 1]), [.disc 0]),
  ((.tail 1, [.part 2]), [.disc 0]),
  ((.sig 1, [.kat 0, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.tail 1, .kat 1]), [.disc 0]),
  ((.tail 1, [.kat 1, .part 2]), [.disc 0]),
  ((.tail 1, [.kat 2]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.tail 1, .kat 2]), [.disc 0]),
  ((.tail 1, [.apex 2, .part 3]), [.disc 0]),
  ((.beth (.punctNext 0), [.tail 1, .kat 2]), [.disc 0]),
  ((.tail 1, [.kat 2, .part 3]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.sig 1, .kat 0, .wide 2]), [.disc 0]),
  ((.sig 0, [.kat 1, .wide 2]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.sig 0, .kat 1, .wide 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.sig 1, .kat 0, .wide 2]), [.disc 0]),
  ((.sig 1, [.kat 0, .wide 2, .part 3]), [.disc 0]),
  ((.beth (.punctNext 0), [.sig 0, .kat 1, .wide 2]), [.disc 0]),
  ((.sig 0, [.kat 1, .wide 2, .part 3]), [.disc 0]),
  ((.beth (.fort 1), [.part 0]), [.disc 0]),
  ((.beth (.fort 1), [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.fort 1), [.sig 0, .part 1]), [.disc 0]),
  ((.beth (.fort 1), [.sig 0, .apex 1, .part 2]), [.disc 0]),
  ((.fort 0, [.part 1]), [.disc 0]),
  ((.fort 0, [.apex 1, .part 2]), [.disc 0]),
  ((.sig 1, [.fort 0, .part 2]), [.disc 0]),
  ((.sig 1, [.fort 0, .apex 2, .part 3]), [.disc 0]),
  ((.part 0, []), [.sig 0, .niem 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.sig 0, .niem 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.sig 0, .niem 1]),
  ((.apex 0, [.part 1]), [.sig 0, .niem 1]),
  ((.part 0, []), [.sig 1, .niem 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.sig 1, .niem 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.sig 1, .niem 0]),
  ((.apex 0, [.part 1]), [.sig 1, .niem 0]),
  ((.part 0, []), [.disc 0, .niem 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .niem 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .niem 1]),
  ((.apex 0, [.part 1]), [.disc 0, .niem 1]),
  ((.part 0, []), [.fort 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.fort 0, .sig 1]),
  ((.part 0, []), [.disc 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .sig 1]),
  ((.part 0, []), [.disc 0, .pr 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .pr 1]),
  ((.beth .niem1, [.part 0]), [.disc 0, .sig 1]),
  ((.beth .niem1, [.beth (.fortCantNext 0), .apex 0]), [.disc 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.dense 0]), [.disc 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 0]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.fort 0, .sig 1]),
  ((.apex 0, [.part 1]), [.fort 0, .sig 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .sig 1]),
  ((.apex 0, [.part 1]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .pr 1]),
  ((.apex 0, [.part 1]), [.disc 0, .pr 1]),
  ((.beth .niem1, [.beth (.punctNext 0), .apex 0]), [.disc 0, .sig 1]),
  ((.beth .niem1, [.apex 0, .part 1]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.dense 0]), [.disc 0, .sig 1]),
  ((.dense 0, [.part 1]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.dense 0, .apex 0]), [.disc 0, .sig 1]),
  ((.dense 0, [.apex 0, .part 1]), [.disc 0, .sig 1]),
  ((.beth (.starFanNext 0), [.dense 0]), [.disc 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 1]), [.disc 0, .sig 1]),
  ((.apex 0, [.dense 1]), [.disc 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.apex 0, .dense 1]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.dense 0, .apex 1]), [.disc 0, .sig 1]),
  ((.dense 0, [.apex 1, .part 2]), [.disc 0, .sig 1]),
  ((.beth .bernBetaN, [.dense 0]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.apex 0, .dense 1]), [.disc 0, .sig 1]),
  ((.apex 0, [.dense 1, .part 2]), [.disc 0, .sig 1]),
  ((.beth (.sig0 1), [.part 0]), [.disc 0, .niem 1]),
  ((.beth (.sig0 1), [.apex 0, .part 1]), [.disc 0, .niem 1]),
  ((.sig 0, [.part 1]), [.disc 0, .niem 1]),
  ((.sig 0, [.apex 1, .part 2]), [.disc 0, .niem 1]),
  ((.part 0, []), [.disc 0, .fort 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .fort 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .fort 1]),
  ((.apex 0, [.part 1]), [.disc 0, .fort 1]),
  ((.beth (.sig0 1), [.part 0]), [.disc 0, .fort 1]),
  ((.beth (.sig0 1), [.apex 0, .part 1]), [.disc 0, .fort 1]),
  ((.sig 0, [.part 1]), [.disc 0, .fort 1]),
  ((.sig 0, [.apex 1, .part 2]), [.disc 0, .fort 1]),
  ((.part 0, []), [.disc 0, .sig 1, .niem 2]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .sig 1, .niem 2]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .sig 1, .niem 2]),
  ((.apex 0, [.part 1]), [.disc 0, .sig 1, .niem 2]),
  ((.part 0, []), [.disc 0, .sig 2, .niem 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .sig 2, .niem 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .sig 2, .niem 1]),
  ((.apex 0, [.part 1]), [.disc 0, .sig 2, .niem 1]),
  ((.part 0, []), [.disc 0, .fort 1, .sig 2]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .fort 1, .sig 2]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .fort 1, .sig 2]),
  ((.apex 0, [.part 1]), [.disc 0, .fort 1, .sig 2])
]

/-- Disjoint sums using the two intermediate ranges. -/
def recipes : List SumRecipe := firstRecipes ++ lastRecipes

end LargePower.Mixed

/-- Profiles realised with both gaps present. -/
def mixedPowerRanks : List Rank8 := LargePower.Mixed.recipes.map LargePower.Mixed.rank

/-- The 207 profiles are strictly ordered by key and all contradict the CH rule. -/
theorem mixedPowerRanks_summary :
    mixedPowerRanks.length = 207 ∧ isStrictlySorted (mixedPowerRanks.map Rank8.key) = true ∧
      mixedPowerRanks.all (fun r ↦ !r.isChRule) = true := by
  decide +kernel

theorem mixedPowerRanks_length : mixedPowerRanks.length = 207 :=
  mixedPowerRanks_summary.1

theorem mixedPowerRanks_nodup : mixedPowerRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key mixedPowerRanks mixedPowerRanks_summary.2.1

theorem mixedPowerRanks_not_ch {r : Rank8} (hr : r ∈ mixedPowerRanks) :
    r.isChRule = false := by
  simpa using List.all_eq_true.mp mixedPowerRanks_summary.2.2 r hr

/-- The same hypotheses suffice for every listed rank. -/
theorem mixedPowerRanks_realised (h : LargePower.MixedHyp) {r : Rank8} (hr : r ∈ mixedPowerRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨p, -, rfl⟩ := List.mem_map.mp hr
  exact LargePower.Mixed.rank_realised h p

/-- Every listed profile has opposite outcomes under the two hypotheses. -/
theorem strict_independence_mixedPowerRanks {r : Rank8} (hr : r ∈ mixedPowerRanks) :
    (LargePower.MixedHyp → ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r) ∧
    ((𝔠 : Cardinal.{0}) = aleph 1 → ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
      denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ mixedPowerRanks_realised h hr,
    fun h X _ _ _ ↦ gapProfile_not_realised_of_ch h (mixedPowerRanks_not_ch hr) X⟩

assert_standard_axioms mixedPowerRanks_realised
assert_standard_axioms strict_independence_mixedPowerRanks

end TopologyByExample.Cardinals

end

end _Consolidated_013

-- Source: TopologyByExample.Cardinals.LargePowerPeakApex
section _Consolidated_014

/-!
# Character above the size of a space larger than the continuum

A separable compact cube supplies the cardinality and a separable
Lindelöf space with an independent family of neighbourhoods at one
point supplies the character. Smaller summands allow intermediate
cellularity, density and Lindelöf degree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

namespace PeakApex

/-- The four successive reference levels used in the construction. -/
abbrev Hyp : Prop := aleph.{0} 2 < (𝔠 : Cardinal.{0}) ∧
  (𝔠 : Cardinal.{0}) < 2 ^ ℵ₁ ∧ (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ 𝔠

/-- The vector construction works without any hypothesis on the power function. -/
theorem exists_vec {μ δ ν : Cardinal.{0}} (hμ : ℵ₀ ≤ μ) (hd : μ ≤ δ) (hdc : δ ≤ 𝔠)
    (hl : ℵ₀ ≤ ν) (hlc : ν ≤ 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, δ, 2 ^ 𝔠, ν, 2 ^ 𝔠, 2 ^ ℵ₁] := by
  have h₁ := aleph0_lt_aleph_one.{0}.le
  have hc := aleph0_le_continuum.{0}
  have h₁c := aleph_one_le_continuum.{0}
  have hcp : (𝔠 : Cardinal.{0}) ≤ 2 ^ ℵ₁ :=
    two_power_aleph0.ge.trans (power_le_power_left two_ne_zero h₁)
  have hct := (cantor (𝔠 : Cardinal.{0})).le
  have hd₀ := hμ.trans hd
  have hμc := hd.trans hdc
  have hdB : density (CantorCube (ℵ₁ : Cardinal.{0})) = ℵ₀ :=
    le_antisymm (CantorCube.density_le_of_le_two_pow le_rfl (h₁c.trans two_power_aleph0.ge))
      (aleph0_le_density _)
  obtain ⟨X, t, hX, ht, hv⟩ := exists_plateauApex hc le_rfl
  refine ⟨(((X ⊕ CantorCube (ℵ₁ : Cardinal.{0})) ⊕ FortCard μ) ⊕ SigmaZero δ) ⊕
    NiemytzkiSub ν hlc, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  simp only [classicSixVec_sum, hv]
  fin_cases i <;> simp [classicSixVec, hdB, CantorCube.cellularity_eq, CantorCube.weight_eq h₁,
    CantorCube.character_eq h₁, CantorCube.lindelofDegree_eq, CantorCube.card_eq h₁,
    FortCard.cellularity_eq hμ, FortCard.density_eq hμ, FortCard.weight_eq hμ,
    FortCard.lindelofDegree_eq, FortCard.character_eq hμ, FortCard.card_eq hμ,
    SigmaZero.cellularity_eq, SigmaZero.density_eq hd₀, SigmaZero.weight_eq hd₀,
    SigmaZero.character_eq hd₀, SigmaZero.lindelofDegree_eq, SigmaZero.card_eq hd₀,
    NiemytzkiSub.cellularity_eq hlc, NiemytzkiSub.density_eq hlc,
    NiemytzkiSub.weight_eq hl hlc, NiemytzkiSub.lindelofDegree_eq hl hlc,
    NiemytzkiSub.character_eq hlc, NiemytzkiSub.card_eq hl hlc,
    max_eq_right hμ, max_eq_right hd, max_eq_right hl, max_eq_right hcp,
    max_eq_left hμ, max_eq_left hd₀, max_eq_left (h₁c.trans hct),
    max_eq_left (hμc.trans hct), max_eq_left (hdc.trans hct), max_eq_left (hlc.trans hct),
    max_eq_left (hμc.trans hcp), max_eq_left (hdc.trans hcp), max_eq_left (hlc.trans hcp),
    max_eq_left (hc.trans hct)]

private noncomputable def scale : Nat → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => ℵ₁
  | 2 => aleph 2
  | 3 => 𝔠
  | 4 => 2 ^ ℵ₁
  | n + 5 => (Order.succ^[n]) (2 ^ 𝔠)

private theorem scale_strictMono (h : Hyp) : StrictMono scale := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  match n with
  | 0 => exact aleph0_lt_aleph_one
  | 1 => exact aleph_lt_aleph.mpr (by norm_num : (1 : Ordinal) < 2)
  | 2 => exact h.1
  | 3 => exact h.2.1
  | 4 => exact h.2.2
  | n + 5 =>
    change (Order.succ^[n]) _ < (Order.succ^[n + 1]) _
    rw [Function.iterate_succ_apply']
    exact Order.lt_succ _

private theorem rank_realised (h : Hyp) (i j k : Nat) (hij : i ≤ j) (hj : j ≤ 2) (hk : k ≤ 2) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = denseRankNat8 ![0, 3, i, j, 5, k, 5, 4] := by
  have hm := (scale_strictMono h).monotone
  obtain ⟨X, t, hX, ht, hv⟩ := exists_vec (hm (Nat.zero_le i)) (hm hij)
    (hm (show j ≤ 3 by omega)) (hm (Nat.zero_le k)) (hm (show k ≤ 3 by omega))
  refine ⟨X, t, hX, ht, ?_⟩
  let v : Fin 8 → Nat := ![0, 3, i, j, 5, k, 5, 4]
  have he : classicEightVec X = fun a ↦ scale (v a) := by
    funext a
    fin_cases a
    · rfl
    · rfl
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono (scale_strictMono h)]

/-- The parameters control cellularity, density and Lindelöf degree in that order. -/
abbrev Params := Nat × Nat × Nat

/-- The rank for this choice of three levels. -/
def rank (p : Params) : Rank8 := denseRankNat8 ![0, 3, p.1, p.2.1, 5, p.2.2, 5, 4]

end PeakApex

/-- One rank passing the CH test. -/
def peakApexChRanks : List Rank8 := [(0, 0, 0)].map PeakApex.rank

/-- Four ranks with an invariant strictly between ℵ₀ and the continuum. -/
def peakApexGapRanks : List Rank8 :=
  [(0, 0, 1), (0, 1, 0), (1, 1, 0), (1, 2, 0)].map PeakApex.rank

/-- Five examples with character greater than cardinality. -/
def peakApexRanks : List Rank8 := peakApexChRanks ++ peakApexGapRanks

theorem peakApexChRanks_summary :
    peakApexChRanks.length = 1 ∧ isStrictlySorted (peakApexChRanks.map Rank8.key) = true ∧
      peakApexChRanks.all (fun r ↦ r.isChRule && !r.isGchRule) = true := by
  decide +kernel

theorem peakApexGapRanks_summary :
    peakApexGapRanks.length = 4 ∧ isStrictlySorted (peakApexGapRanks.map Rank8.key) = true ∧
      peakApexGapRanks.all (fun r ↦ !r.isChRule) = true := by
  decide +kernel

theorem peakApexChRanks_length : peakApexChRanks.length = 1 := peakApexChRanks_summary.1

theorem peakApexGapRanks_length : peakApexGapRanks.length = 4 := peakApexGapRanks_summary.1

theorem peakApexRanks_length : peakApexRanks.length = 5 := by
  rw [peakApexRanks, List.length_append, peakApexChRanks_length, peakApexGapRanks_length]

theorem peakApexChRanks_rules {r : Rank8} (hr : r ∈ peakApexChRanks) :
    r.isChRule = true ∧ r.isGchRule = false := by
  simpa using List.all_eq_true.mp peakApexChRanks_summary.2.2 r hr

theorem peakApexGapRanks_not_ch {r : Rank8} (hr : r ∈ peakApexGapRanks) :
    r.isChRule = false := by
  simpa using List.all_eq_true.mp peakApexGapRanks_summary.2.2 r hr

theorem peakApexRanks_not_gch {r : Rank8} (hr : r ∈ peakApexRanks) : r.isGchRule = false := by
  rcases List.mem_append.mp hr with hc | hg
  · exact (peakApexChRanks_rules hc).2
  · have hn := peakApexGapRanks_not_ch hg
    unfold Rank8.isChRule at hn
    simp only [Rank8.isGchRule, hn, Bool.false_and]

theorem peakApexChRanks_nodup : peakApexChRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key peakApexChRanks peakApexChRanks_summary.2.1

theorem peakApexGapRanks_nodup : peakApexGapRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key peakApexGapRanks peakApexGapRanks_summary.2.1

theorem peakApexRanks_nodup : peakApexRanks.Nodup := by
  refine List.nodup_append.mpr ⟨peakApexChRanks_nodup, peakApexGapRanks_nodup, ?_⟩
  rintro r hc _ hg rfl
  exact Bool.noConfusion ((peakApexChRanks_rules hc).1.symm.trans (peakApexGapRanks_not_ch hg))

/-- Every listed profile is attained under the same cardinal hypotheses. -/
theorem peakApexRanks_realised (h : PeakApex.Hyp) {r : Rank8} (hr : r ∈ peakApexRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have hmem : r ∈ [(0, 0, 0), (0, 0, 1), (0, 1, 0), (1, 1, 0), (1, 2, 0)].map
      PeakApex.rank := hr
  obtain ⟨⟨i, j, k⟩, hp, rfl⟩ := List.mem_map.mp hmem
  have hle : i ≤ j ∧ j ≤ 2 ∧ k ≤ 2 := by
    simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hp
    omega
  exact PeakApex.rank_realised h i j k hle.1 hle.2.1 hle.2.2

/-- The two cardinal hypotheses give opposite outcomes for every listed profile. -/
theorem strict_independence_peakApexRanks {r : Rank8} (hr : r ∈ peakApexRanks) :
    (PeakApex.Hyp → ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r) ∧
    (GCH.{0} → ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
      denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ peakApexRanks_realised h hr,
    fun h X _ _ _ ↦ nonGchProfile_not_realised_of_gch h (peakApexRanks_not_gch hr) X⟩

assert_standard_axioms peakApexRanks_realised
assert_standard_axioms strict_independence_peakApexRanks

end TopologyByExample.Cardinals

end

end _Consolidated_014

-- Source: TopologyByExample.Cardinals.LargePowerPeakCone
section _Consolidated_015

/-!
# A ccc Lindelöf space with density above uncountable character

For κ = ℵ_ω, the delayed-path construction gives a ccc Lindelöf
Hausdorff space with density and weight κ⁺, character at most κ and
size at most 2^κ. A compact cube pins the character and cardinality.
The construction itself is unconditional. Larger values of the power
function yield strict gaps, and a punctured cube can raise the weight
independently to any intermediate cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Cardinal
open scoped Ordinal

/-- A ccc Lindelöf Hausdorff space of character ℵ_ω, density and weight
its successor, and cardinality 2^ℵ_ω. -/
theorem exists_scaleCone :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ (aleph ω), Order.succ (aleph ω), ℵ₀,
        aleph ω, 2 ^ aleph ω] := by
  obtain ⟨I, L, iI, iL, iW, b, hI, hL, hb⟩ := ScaleCone.exists_scale
  let κ := aleph.{0} ω
  have hκ : ℵ₀ ≤ κ := aleph0_le_aleph _
  have hIκ : #I = κ := hI
  have hκs : κ ≤ Order.succ κ := Order.le_succ _
  have hIL : #I ≤ #L := hIκ.le.trans (hκs.trans hL.ge)
  have : Infinite I := aleph0_le_mk_iff.mp (hκ.trans_eq hIκ.symm)
  let tI : TopologicalSpace I := ⊥
  have : DiscreteTopology I := ⟨rfl⟩
  have : Infinite (CantorCube κ) := CantorCube.infinite hκ
  have hl := ScaleCone.lindelof hb
  have hD := ScaleCone.le_density hb
  have hW := ScaleCone.weight_le hb hIL
  have hd : density (ScaleCone.Point b) = Order.succ κ :=
    (le_antisymm ((density_le_weight _).trans hW) hD).trans hL
  have hw : weight (ScaleCone.Point b) = Order.succ κ :=
    (le_antisymm hW (hD.trans (density_le_weight _))).trans hL
  have hχ := (ScaleCone.character_le b).trans_eq hIκ
  have hc : card (ScaleCone.Point b) ≤ 2 ^ κ := by
    simpa only [hIκ] using ScaleCone.card_le b
  have hd' := ((density_le_weight _).trans_eq (CantorCube.weight_eq hκ)).trans hκs
  refine ⟨ScaleCone.Point b ⊕ CantorCube κ, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, ScaleCone.cellularity_eq hb, hd, hw,
    lindelofDegree_eq_aleph0_iff.mpr hl, CantorCube.cellularity_eq, CantorCube.weight_eq hκ,
    CantorCube.character_eq hκ, CantorCube.lindelofDegree_eq, CantorCube.card_eq hκ,
    max_eq_left hd', max_eq_left hκs, max_eq_right hχ, max_eq_right hc]
  all_goals simp [κ]

namespace ScaleCone

/-- Additional arithmetic needed for the three strict profiles together. -/
abbrev Hyp : Prop := (𝔠 : Cardinal.{0}) < aleph ω ∧
  Order.succ (Order.succ (aleph.{0} ω)) < 2 ^ aleph ω

/-- The weight can take any value from the density to the cardinality. -/
theorem exists_vec {μ : Cardinal.{0}} (hμ : Order.succ (aleph ω) ≤ μ)
    (hs : μ ≤ 2 ^ aleph ω) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ (aleph ω), μ, ℵ₀, aleph ω, 2 ^ aleph ω] := by
  obtain ⟨X, t, hX, ht, hv⟩ := exists_scaleCone
  have hκ := aleph0_le_aleph.{0} ω
  have hκμ := (Order.lt_succ _).trans_le hμ
  obtain ⟨Y, s, hY, hs', hw⟩ := exists_generalPuncture hκ le_rfl (cantor _).le hκμ hs
  refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, hv, hw]
  fin_cases i <;> simp
  simpa using hμ

private def scale (μ : Cardinal.{0}) : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => 𝔠
  | 2 => aleph ω
  | 3 => Order.succ (aleph ω)
  | n + 4 => (Order.succ^[n]) μ

private theorem scale_strictMono (hc : (𝔠 : Cardinal.{0}) < aleph ω)
    {μ : Cardinal.{0}} (hμ : Order.succ (aleph ω) < μ) : StrictMono (scale μ) := by
  refine strictMono_nat_of_lt_succ fun n => ?_
  match n with
  | 0 => exact aleph0_lt_continuum
  | 1 => exact hc
  | 2 => exact Order.lt_succ _
  | 3 => exact hμ
  | n + 4 =>
    change (Order.succ^[n]) _ < (Order.succ^[n + 1]) _
    rw [Function.iterate_succ_apply']
    exact Order.lt_succ _

private theorem rank_realised {f : ℕ → Cardinal.{0}} (hf : StrictMono f)
    (h₀ : f 0 = ℵ₀) (h₁ : f 1 = 𝔠) (h₂ : f 2 = aleph ω)
    (h₃ : f 3 = Order.succ (aleph ω)) {m n : ℕ} (hm : 3 ≤ m) (hmn : m ≤ n)
    (hn : f n = 2 ^ aleph ω) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = denseRankNat8 ![0, 1, 0, 3, m, 0, 2, n] := by
  obtain ⟨X, t, hX, ht, hv⟩ := exists_vec (h₃.ge.trans (hf.monotone hm))
    ((hf.monotone hmn).trans_eq hn)
  refine ⟨X, t, hX, ht, ?_⟩
  let v : Fin 8 → Nat := ![0, 1, 0, 3, m, 0, 2, n]
  have he : classicEightVec X = fun a => f (v a) := by
    funext a
    fin_cases a
    · exact h₀.symm
    · exact h₁.symm
    · exact (congrFun hv 0).trans h₀.symm
    · exact (congrFun hv 1).trans h₃.symm
    · exact congrFun hv 2
    · exact (congrFun hv 3).trans h₀.symm
    · exact (congrFun hv 4).trans h₂.symm
    · exact (congrFun hv 5).trans hn.symm
  rw [he, denseRank8_comp_strictMono hf]

/-- The two endpoints require just one strict gap above the density. -/
theorem endpoints (hc : (𝔠 : Cardinal.{0}) < aleph ω)
    (h : Order.succ (aleph.{0} ω) < 2 ^ aleph ω) (m : ℕ) (hm : 3 ≤ m) (hm' : m ≤ 4) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = denseRankNat8 ![0, 1, 0, 3, m, 0, 2, 4] :=
  rank_realised (scale_strictMono hc h) rfl rfl rfl rfl hm hm' rfl

private def extended : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => 𝔠
  | 2 => aleph ω
  | 3 => Order.succ (aleph ω)
  | 4 => Order.succ (Order.succ (aleph ω))
  | n + 5 => (Order.succ^[n]) (2 ^ aleph ω)

private theorem extended_strictMono (h : Hyp) : StrictMono extended := by
  refine strictMono_nat_of_lt_succ fun n => ?_
  match n with
  | 0 => exact aleph0_lt_continuum
  | 1 => exact h.1
  | 2 => exact Order.lt_succ _
  | 3 => exact Order.lt_succ _
  | 4 => exact h.2
  | n + 5 =>
    change (Order.succ^[n]) _ < (Order.succ^[n + 1]) _
    rw [Function.iterate_succ_apply']
    exact Order.lt_succ _

end ScaleCone

/-- The two endpoint weights and one intermediate weight. -/
def peakConeRanks : List Rank8 :=
  [denseRankNat8 ![0, 1, 0, 3, 3, 0, 2, 4],
    denseRankNat8 ![0, 1, 0, 3, 4, 0, 2, 4],
    denseRankNat8 ![0, 1, 0, 3, 4, 0, 2, 5]]

theorem peakConeRanks_summary :
    peakConeRanks.length = 3 ∧ isStrictlySorted (peakConeRanks.map Rank8.key) = true ∧
      peakConeRanks.all (fun r => r.isChRule && !r.isGchRule) = true := by
  decide +kernel

theorem peakConeRanks_length : peakConeRanks.length = 3 := peakConeRanks_summary.1

theorem peakConeRanks_nodup : peakConeRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key peakConeRanks peakConeRanks_summary.2.1

theorem peakConeRanks_rules {r : Rank8} (hr : r ∈ peakConeRanks) :
    r.isChRule = true ∧ r.isGchRule = false := by
  simpa using List.all_eq_true.mp peakConeRanks_summary.2.2 r hr

theorem peakConeRanks_realised (h : ScaleCone.Hyp) {r : Rank8} (hr : r ∈ peakConeRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have hp := (Order.lt_succ _).trans h.2
  simp only [peakConeRanks, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl
  · exact ScaleCone.endpoints h.1 hp 3 le_rfl (by decide)
  · exact ScaleCone.endpoints h.1 hp 4 (by decide) le_rfl
  · exact ScaleCone.rank_realised (ScaleCone.extended_strictMono h) rfl rfl rfl rfl
      (m := 4) (n := 5) (by decide) (by decide) rfl

/-- Two cardinal hypotheses give opposite outcomes for each profile. -/
theorem strict_independence_peakConeRanks {r : Rank8} (hr : r ∈ peakConeRanks) :
    (ScaleCone.Hyp → ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r) ∧
    (GCH.{0} → ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
      denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h => peakConeRanks_realised h hr,
    fun h X _ _ _ => nonGchProfile_not_realised_of_gch h (peakConeRanks_rules hr).2 X⟩

assert_standard_axioms exists_scaleCone
assert_standard_axioms peakConeRanks_realised
assert_standard_axioms strict_independence_peakConeRanks

end TopologyByExample.Cardinals

end

end _Consolidated_015

-- Source: TopologyByExample.Cardinals.LargePowerPlateauChain
section _Consolidated_016

/-!
# Simultaneous gaps below the continuum and below the power set of ℵ₁

The cube of weight ℵ₁ is separable. A high value of its cardinality leaves
room for several intermediate sizes and weights even above the continuum.
Their comparisons also allow summands from the lower conditional chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Plateau

/-- Six lower levels and five upper levels between the three reference cardinals. -/
abbrev Hyp : Prop := aleph.{0} 6 < (𝔠 : Cardinal.{0}) ∧
  (Order.succ^[5]) (𝔠 : Cardinal.{0}) < 2 ^ aleph.{0} 1

/-- Iterated power sets starting from the power set of ℵ₁. -/
noncomputable def upperPower : Nat → Cardinal.{0}
  | 0 => 2 ^ aleph.{0} 1
  | n + 1 => 2 ^ upperPower n

/-- The common scale for all summands. -/
noncomputable def chain (n : Nat) : Cardinal.{0} :=
  if n < 7 then condChain n else if n < 13 then (Order.succ^[n - 7]) 𝔠 else upperPower (n - 13)

theorem chain_zero : chain 0 = ℵ₀ := rfl

theorem chain_one : chain 1 = aleph.{0} 1 := rfl

theorem chain_seven : chain 7 = 𝔠 := rfl

theorem chain_thirteen : chain 13 = 2 ^ aleph.{0} 1 := rfl

theorem chain_low {n : Nat} (hn : n ≤ 7) : chain n = condChain n := by
  rcases hn.eq_or_lt with rfl | h
  · exact condChain_seven.symm
  · exact ite_eq_left h

theorem chain_succ (i : Fin 5) :
    Order.succ (chain (i.val + 7)) = chain (i.val + 8) := by
  rw [chain, chain, ite_eq_right (by omega), ite_eq_left (by omega),
    ite_eq_right (by omega), ite_eq_left (by omega), show i.val + 7 - 7 = i.val by omega,
    show i.val + 8 - 7 = i.val + 1 by omega, Function.iterate_succ_apply']

theorem chain_strictMono (h : Hyp) : StrictMono chain := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  by_cases hn : n < 7
  · rw [chain_low (by omega), chain_low (by omega)]
    exact condChain_strictMono h.1 (Nat.lt_succ_self n)
  rcases lt_trichotomy n 12 with hlt | rfl | hgt
  · let i : Fin 5 := ⟨n - 7, by omega⟩
    rw [show n = i.val + 7 by dsimp [i]; omega, ← chain_succ i]
    exact Order.lt_succ _
  · exact h.2
  · rw [chain, chain, ite_eq_right (by omega), ite_eq_right (by omega),
      ite_eq_right (by omega), ite_eq_right (by omega),
      show n + 1 - 13 = n - 13 + 1 by omega, upperPower]
    exact Cardinal.cantor _

/-- Summands from the lower portion of the existing conditional chain. -/
inductive Small where
  | sub (i : Fin 8)
  | chi (i : Fin 8)
  | sorg (i : Fin 8)
  | niem (i : Fin 8)
  | dup (i : Fin 8)
  | pr (i : Fin 8)

/-- The corresponding conditional summand. -/
def Small.toCond : Small → CondAtom
  | .sub i => .sub i
  | .chi i => .cdcube i
  | .sorg i => .sorg i
  | .niem i => .niem i
  | .dup i => .adSub i
  | .pr i => .prSub i

theorem Small.bound (a : Small) (j : Fin 6) : a.toCond.vec j ≤ 7 := by
  cases a <;> fin_cases j <;> simp [toCond, CondAtom.vec] <;> omega

/-- Each of the first six steps in the scale is a successor step. -/
theorem chain_low_succ (i : Fin 6) :
    Order.succ (chain i.val) = chain (i.val + 1) := by
  fin_cases i
  · exact Cardinal.succ_aleph0
  · change Order.succ (aleph.{0} 1) = aleph 2
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 2) = aleph 3
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 3) = aleph 4
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 4) = aleph 5
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 5) = aleph 6
    rw [Cardinal.succ_aleph]
    norm_num

/-- Types of summands. Each upper parameter selects one of levels eight to twelve. -/
inductive Atom where
  | small (a : Small)
  | tail (i : Fin 6)
  | bern
  | disc (i : Nat)
  | fort (i : Nat)
  | sig (i : Nat)
  | cube
  | punct
  | dupcube
  | apex
  | tallApex
  | kat (i : Fin 5)
  | wide (i : Fin 5)
  | ad (i : Fin 5)
  | part (i : Fin 5)
  | dense (i : Fin 5)
  | marked (i : Fin 5)
  | partialAD (i : Fin 5)

/-- The levels of each summand's six invariants. -/
def Atom.vec : Atom → Fin 6 → Nat
  | .small a => a.toCond.vec
  | .tail i => let k := i.val + 1; ![0, k, k, 0, 0, k]
  | .bern => ![0, 7, 7, 0, 0, 7]
  | .disc k => ![k, k, k, k, 0, k]
  | .fort k => ![k, k, k, 0, k, k]
  | .sig k => ![0, k, k, 0, k, k]
  | .cube => ![0, 0, 1, 0, 1, 13]
  | .punct => ![0, 0, 13, 0, 1, 13]
  | .dupcube => ![13, 13, 13, 0, 1, 13]
  | .apex => ![0, 0, 13, 0, 13, 1]
  | .tallApex => ![0, 1, 14, 1, 14, 13]
  | .kat i => let k := i.val + 8; ![0, 1, k, k, 1, k]
  | .wide i => let k := i.val + 8; ![0, k, k, 1, 1, k]
  | .ad i => let k := i.val + 8; ![k, k, k, 1, 1, k]
  | .part i => ![0, 0, i.val + 8, 0, 1, 13]
  | .dense i => let k := i.val + 8; ![0, 0, k, k, 1, k]
  | .marked i => let k := i.val + 8; ![1, k, k, 0, 1, 13]
  | .partialAD i => let k := i.val + 8; ![k, k, k, 0, 1, 13]

/-- Every atomic vector comes from an infinite Hausdorff space. -/
theorem Atom.realised (h : Hyp) (a : Atom) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ chain (a.vec j) := by
  have hm := chain_strictMono h
  have lo (n : Nat) : ℵ₀ ≤ chain n := hm.monotone (Nat.zero_le n)
  have hθ : ℵ₀ ≤ aleph.{0} 1 := lo 1
  have hc : aleph.{0} 1 ≤ 𝔠 := hm.monotone (show 1 ≤ 7 by decide)
  have above (i : Fin 5) : aleph.{0} 1 < chain (i.val + 8) :=
    hm (show 1 < i.val + 8 by omega)
  have below (i : Fin 5) : chain (i.val + 8) ≤ 2 ^ aleph.{0} 1 :=
    hm.monotone (show i.val + 8 ≤ 13 by omega)
  cases a with
  | small b =>
    let a := b.toCond
    refine ⟨a.space h.1, a.instTop h.1, a.instInf h.1, a.instT2 h.1, ?_⟩
    rw [a.sound h.1]
    exact funext fun j ↦ (chain_low (b.bound j)).symm
  | tail i =>
    have hs : Order.succ (chain i.val) ≤ 2 ^ (ℵ₀ : Cardinal.{0}) := by
      rw [chain_low_succ, two_power_aleph0, ← chain_seven]
      exact hm.monotone (by omega)
    obtain ⟨X, t, hX, ht, hv⟩ := exists_plateauTail le_rfl aleph0_le_continuum (lo i.val) hs
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv, chain_low_succ]
    funext j
    fin_cases j <;> rfl
  | bern =>
    obtain ⟨X, t, hX, ht, hv⟩ := BernsteinLabels.exists_vec
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl
  | disc i =>
    have hk := lo i
    refine ⟨DiscreteCard (chain i), inferInstance, DiscreteCard.infinite hk,
      inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Atom.vec, classicSixVec, chain_zero, DiscreteCard.cellularity_eq hk,
      DiscreteCard.density_eq hk, DiscreteCard.weight_eq hk, DiscreteCard.lindelofDegree_eq hk,
      DiscreteCard.character_eq, DiscreteCard.card_eq hk]
  | fort i =>
    have hk := lo i
    refine ⟨FortCard (chain i), inferInstance, FortCard.infinite hk, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Atom.vec, classicSixVec, chain_zero, FortCard.cellularity_eq hk,
      FortCard.density_eq hk, FortCard.weight_eq hk, FortCard.lindelofDegree_eq,
      FortCard.character_eq hk, FortCard.card_eq hk]
  | sig i =>
    have hk := lo i
    refine ⟨SigmaZero (chain i), inferInstance, SigmaZero.infinite hk, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Atom.vec, classicSixVec, chain_zero, SigmaZero.cellularity_eq,
      SigmaZero.density_eq hk, SigmaZero.weight_eq hk, SigmaZero.lindelofDegree_eq,
      SigmaZero.character_eq hk, SigmaZero.card_eq hk]
  | cube =>
    refine ⟨CantorCube (aleph.{0} 1), inferInstance, CantorCube.infinite hθ, inferInstance, ?_⟩
    have hd : density (CantorCube (aleph.{0} 1)) = ℵ₀ :=
      le_antisymm (CantorCube.density_le_of_le_two_pow le_rfl (hc.trans two_power_aleph0.ge))
        (aleph0_le_density _)
    funext j
    fin_cases j <;> simp [vec, classicSixVec, chain_zero, chain_one, chain_thirteen,
      CantorCube.cellularity_eq, hd, CantorCube.weight_eq hθ, CantorCube.lindelofDegree_eq,
      CantorCube.character_eq hθ, CantorCube.card_eq hθ]
  | punct =>
    obtain ⟨X, t, hX, ht, hv⟩ := exists_plateauPuncture hθ hc (Cardinal.cantor _) le_rfl
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl
  | dupcube =>
    have : Infinite (CantorCube (aleph.{0} 1)) := CantorCube.infinite hθ
    refine ⟨AlexandroffDup (CantorCube (aleph.{0} 1)), inferInstance, AlexandroffDup.infinite,
      inferInstance, ?_⟩
    rw [classicSixVec_alexandroffDup_cantor hθ]
    funext j
    fin_cases j <;> rfl
  | apex =>
    obtain ⟨X, t, hX, ht, hv⟩ := exists_plateauApex hθ hc
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl
  | tallApex =>
    refine ⟨IndepTailApex _ (denseOnePointSumKatetovWitness hθ), inferInstance,
      IndepTailApex.infinite, inferInstance, ?_⟩
    rw [classicSixVec_indepTailApex_denseOnePoint_sum_katetov hθ]
    funext j
    fin_cases j <;> rfl
  | kat i =>
    refine ⟨KatetovDenseSub (aleph.{0} 1) (chain (i.val + 8)), inferInstance,
      KatetovDenseSub.infinite hθ (above i).le (below i), inferInstance, ?_⟩
    rw [classicSixVec_katetovDenseSub hθ (above i).le (below i)]
    funext j
    fin_cases j <;> rfl
  | wide i =>
    have hk : aleph.{0} 1 ≤ chain (i.val + 7) :=
      hm.monotone (show 1 ≤ i.val + 7 by omega)
    have hs : Order.succ (chain (i.val + 7)) ≤ 2 ^ aleph.{0} 1 := by
      rw [chain_succ]
      exact below i
    obtain ⟨X, t, hX, ht, hv⟩ := exists_plateauTail hθ hc hk hs
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv, chain_succ i]
    funext j
    fin_cases j <;> rfl
  | ad i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_plateauAD hθ hc (above i) (below i)
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl
  | part i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_plateauPuncture hθ hc (above i) (below i)
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl
  | dense i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_plateauDense hθ hc (above i) (below i)
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl
  | marked i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      MarkedCube.exists_vec_of_le hθ (above i).le (below i)
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl
  | partialAD i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_plateauPartialAD hθ hc (above i) (below i)
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl

/-- One initial summand and any finite number of further summands. -/
abbrev Recipe := Atom × List Atom

/-- Take maxima over all summands. -/
def levels (a : Atom) : List Atom → Fin 6 → Nat
  | [] => a.vec
  | b :: bs => fun j ↦ max (b.vec j) (levels a bs j)

theorem levels_realised (h : Hyp) (a : Atom) (l : List Atom) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ chain (levels a l j) := by
  induction l with
  | nil => exact a.realised h
  | cons b bs ih =>
    obtain ⟨X, t, hX, ht, hv⟩ := b.realised h
    obtain ⟨Y, s, hY, hs, hw⟩ := ih
    refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_⟩
    funext j
    rw [classicSixVec_sum, congrFun hv j, congrFun hw j]
    exact ((chain_strictMono h).monotone.map_max).symm

/-- Compress the cardinal levels of a sum to a dense rank. -/
def rank (p : Recipe) : Rank8 :=
  let v := levels p.1 p.2
  denseRankNat8 ![0, 7, v 0, v 1, v 2, v 3, v 4, v 5]

/-- Rank evaluation of the disjoint sums is sound. -/
theorem rank_realised (h : Hyp) (p : Recipe) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = rank p := by
  obtain ⟨X, t, hX, ht, hv⟩ := levels_realised h p.1 p.2
  refine ⟨X, t, hX, ht, ?_⟩
  let v := levels p.1 p.2
  have he : classicEightVec X = fun i ↦ chain
      ((![0, 7, v 0, v 1, v 2, v 3, v 4, v 5] : Fin 8 → Nat) i) := by
    funext i
    fin_cases i
    · exact chain_zero.symm
    · exact chain_seven.symm
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono (chain_strictMono h)]
  rfl

assert_standard_axioms rank_realised

end TopologyByExample.Cardinals.Plateau

end

end _Consolidated_016

-- Source: TopologyByExample.Cardinals.LargePowerPeak
section _Consolidated_017

/-!
# Large Lindelöf spaces with independently prescribed cellularity and character

The full marked cube over an infinite index set of size θ has density 2^θ.
A single-mark summand and a finite-support summand increase cellularity
and character independently, while keeping the space Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.Cardinals

namespace Peak

open Plateau

/-- A single-mark summand of any prescribed cellularity between θ and 2^θ. -/
private theorem exists_singleMark {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ)
    (hμ : θ ≤ μ) (hμ' : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, ℵ₀, θ, 2 ^ θ] := by
  have : Infinite θ.out := aleph0_le_mk_iff.mp (hθ.trans_eq (mk_out θ).symm)
  have hm : #(θ.out → Bool) = 2 ^ θ := by rw [mk_arrow, lift_id, lift_id, mk_bool, mk_out]
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp (hμ'.trans_eq hm.symm)
  have hi : #θ.out ≤ #A := by rw [mk_out, hA]; exact hμ
  have : Infinite (FortCard #θ.out) := FortCard.infinite (aleph0_le_mk _)
  refine ⟨MarkedCube.singleMark A ⊕ FortCard #θ.out, inferInstance, inferInstance,
    inferInstance, ?_⟩
  rw [MarkedCube.vec_singleMark A hi, hA, mk_out]

/-- Cellularities and characters range independently from θ to 2^θ when
the density, weight and cardinality are all 2^θ. -/
theorem exists_vec {θ μ τ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (hμ : θ ≤ μ) (hτ : θ ≤ τ)
    (hμ' : μ ≤ 2 ^ θ) (hτ' : τ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, 2 ^ θ, 2 ^ θ, ℵ₀, τ, 2 ^ θ] := by
  obtain ⟨X, t, hX, ht, hv⟩ := MarkedCube.exists_vec hθ
  obtain ⟨Y, s, hY, hs, hw⟩ := exists_singleMark hθ hμ hμ'
  have hτ₀ := hθ.trans hτ
  have : Infinite (SigmaZero τ) := SigmaZero.infinite hτ₀
  refine ⟨(X ⊕ Y) ⊕ SigmaZero τ, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_sum, hv, hw]
  fin_cases i <;> simp [classicSixVec, SigmaZero.cellularity_eq, SigmaZero.density_eq hτ₀,
    SigmaZero.weight_eq hτ₀, SigmaZero.lindelofDegree_eq, SigmaZero.character_eq hτ₀,
    SigmaZero.card_eq hτ₀, max_eq_right hμ, max_eq_right hτ, max_eq_left hμ',
    max_eq_left hτ', max_eq_left (hθ.trans hμ)]

/-- Replace level 13 by the full power set of level i, then take successors. -/
private noncomputable def scale (i n : Nat) : Cardinal.{0} :=
  if n < 13 then chain n else (Order.succ^[n - 13]) (2 ^ chain i)

private theorem below (h : Hyp) {i : Nat} (hi : 1 ≤ i) {j : Nat} (hj : j < 13) :
    chain j < 2 ^ chain i :=
  (chain_strictMono h hj).trans_le
    (power_le_power_left two_ne_zero ((chain_strictMono h).monotone hi))

private theorem scale_strictMono (h : Hyp) {i : Nat} (hi : 1 ≤ i) : StrictMono (scale i) := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  rcases lt_trichotomy n 12 with hn | rfl | hn
  · rw [scale, scale, ite_eq_left (by omega), ite_eq_left (by omega)]
    exact chain_strictMono h (Nat.lt_succ_self n)
  · exact below h hi (show 12 < 13 by decide)
  · rw [scale, scale, ite_eq_right (by omega), ite_eq_right (by omega),
      show n + 1 - 13 = n - 13 + 1 by omega, Function.iterate_succ_apply']
    exact Order.lt_succ _

/-- The parameters specify levels one to twelve for cellularity and character. -/
abbrev Params := Fin 12 × Fin 12

/-- Compress the prescribed levels to the rank of the eight quantities. -/
def rank (p : Params) : Rank8 :=
  denseRankNat8 ![0, 7, p.1.val + 1, 13, 13, 0, p.2.val + 1, 13]

theorem rank_realised (h : Hyp) (p : Params) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = rank p := by
  let j := p.1.val + 1
  let k := p.2.val + 1
  let i := min j k
  have hi : 1 ≤ i := by dsimp [i, j, k]; omega
  have hj : j < 13 := by dsimp [j]; omega
  have hk : k < 13 := by dsimp [k]; omega
  have hm := (chain_strictMono h).monotone
  have hθ : ℵ₀ ≤ chain i := hm (Nat.zero_le i)
  obtain ⟨X, t, hX, ht, hv⟩ := exists_vec hθ (hm (min_le_left j k)) (hm (min_le_right j k))
    (below h hi hj).le (below h hi hk).le
  refine ⟨X, t, hX, ht, ?_⟩
  let v : Fin 8 → Nat := ![0, 7, j, 13, 13, 0, k, 13]
  have he : classicEightVec X = fun a ↦ scale i (v a) := by
    funext a
    fin_cases a
    · rfl
    · rfl
    · change cellularity X = scale i j
      rw [scale, ite_eq_left hj]
      exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · change character X = scale i k
      rw [scale, ite_eq_left hk]
      exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono (scale_strictMono h hi)]
  rfl

end Peak

/-- The two ranks that pass the CH test. -/
def peakChRanks : List Rank8 := [(7, 6), (8, 7)].map Peak.rank

/-- The six ranks with a strict gap between ℵ₀ and the continuum. -/
def peakGapRanks : List Rank8 :=
  [(0, 0), (0, 6), (6, 0), (7, 0), (0, 1), (1, 0)].map Peak.rank

/-- Eight ranks witnessed by the three Lindelöf summands. -/
def peakRanks : List Rank8 := peakChRanks ++ peakGapRanks

/-- The ranks in increasing key order. -/
theorem peakRanks_eq : peakRanks = [
  ⟨0, 1, 2, 3, 3, 0, 1, 3⟩,
  ⟨0, 1, 3, 4, 4, 0, 2, 4⟩,
  ⟨0, 2, 1, 3, 3, 0, 1, 3⟩,
  ⟨0, 2, 1, 3, 3, 0, 2, 3⟩,
  ⟨0, 2, 2, 3, 3, 0, 1, 3⟩,
  ⟨0, 2, 3, 4, 4, 0, 1, 4⟩,
  ⟨0, 3, 1, 4, 4, 0, 2, 4⟩,
  ⟨0, 3, 2, 4, 4, 0, 1, 4⟩] := by
  decide +kernel

theorem peakChRanks_summary :
    peakChRanks.length = 2 ∧ isStrictlySorted (peakChRanks.map Rank8.key) = true ∧
      peakChRanks.all (fun r ↦ r.isChRule && !r.isGchRule) = true := by
  decide +kernel

theorem peakGapRanks_summary :
    peakGapRanks.length = 6 ∧ isStrictlySorted (peakGapRanks.map Rank8.key) = true ∧
      peakGapRanks.all (fun r ↦ !r.isChRule) = true := by
  decide +kernel

theorem peakChRanks_length : peakChRanks.length = 2 := peakChRanks_summary.1

theorem peakGapRanks_length : peakGapRanks.length = 6 := peakGapRanks_summary.1

theorem peakRanks_length : peakRanks.length = 8 := by
  rw [peakRanks, List.length_append, peakChRanks_length, peakGapRanks_length]

theorem peakChRanks_rules {r : Rank8} (hr : r ∈ peakChRanks) :
    r.isChRule = true ∧ r.isGchRule = false := by
  simpa using List.all_eq_true.mp peakChRanks_summary.2.2 r hr

theorem peakGapRanks_not_ch {r : Rank8} (hr : r ∈ peakGapRanks) :
    r.isChRule = false := by
  simpa using List.all_eq_true.mp peakGapRanks_summary.2.2 r hr

theorem peakRanks_not_gch {r : Rank8} (hr : r ∈ peakRanks) : r.isGchRule = false := by
  rcases List.mem_append.mp hr with hc | hg
  · exact (peakChRanks_rules hc).2
  · have hn := peakGapRanks_not_ch hg
    unfold Rank8.isChRule at hn
    simp only [Rank8.isGchRule, hn, Bool.false_and]

theorem peakChRanks_nodup : peakChRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key peakChRanks peakChRanks_summary.2.1

theorem peakGapRanks_nodup : peakGapRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key peakGapRanks peakGapRanks_summary.2.1

theorem peakRanks_nodup : peakRanks.Nodup := by
  refine List.nodup_append.mpr ⟨peakChRanks_nodup, peakGapRanks_nodup, ?_⟩
  rintro r hc _ hg rfl
  exact Bool.noConfusion ((peakChRanks_rules hc).1.symm.trans (peakGapRanks_not_ch hg))

/-- Every listed profile is attained under the same cardinal hypotheses. -/
theorem peakRanks_realised (h : Plateau.Hyp) {r : Rank8} (hr : r ∈ peakRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  rcases List.mem_append.mp hr with hc | hg
  · obtain ⟨p, -, rfl⟩ := List.mem_map.mp hc
    exact Peak.rank_realised h p
  · obtain ⟨p, -, rfl⟩ := List.mem_map.mp hg
    exact Peak.rank_realised h p

/-- The two cardinal hypotheses give opposite outcomes for every listed profile. -/
theorem strict_independence_peakRanks {r : Rank8} (hr : r ∈ peakRanks) :
    (Plateau.Hyp → ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r) ∧
    (GCH.{0} → ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
      denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ peakRanks_realised h hr,
    fun h X _ _ _ ↦ nonGchProfile_not_realised_of_gch h (peakRanks_not_gch hr) X⟩

assert_standard_axioms peakRanks_realised
assert_standard_axioms strict_independence_peakRanks

end TopologyByExample.Cardinals

end

end _Consolidated_017
