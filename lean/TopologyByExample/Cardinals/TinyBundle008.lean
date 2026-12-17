/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesCore
public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Cardinals.TinyBundle007
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.SigmaProductCantorCube
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.TinyBundle008`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.StandardStoneHyper
section _Consolidated_001

/-!
# The chosen free ultrafilter on the natural numbers

The single-ultrafilter space and its square have the same character.
For the ultrafilter topology and its compact variant this cardinal also
measures local π-bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

/-- The basis cardinality of the specific free ultrafilter on the naturals
used to construct the examples. -/
def hyperCharacter : Cardinal.{0} := ultraCharacter (hyperfilter ℕ)

theorem aleph_one_le_hyperCharacter : ℵ₁ ≤ hyperCharacter := by
  rw [aleph_one_le_iff, ← mk_nat]
  exact mk_lt_ultraCharacter _ fun A hA ↦ by
    rw [mk_nat, aleph0_le_mk_iff]
    exact Set.infinite_coe_iff.mpr fun hf ↦ hf.notMem_hyperfilter hA

theorem hyperCharacter_le_continuum : hyperCharacter ≤ 𝔠 := by
  simpa only [hyperCharacter, mk_nat, two_power_aleph0] using ultraCharacter_le (hyperfilter ℕ)

theorem aleph0_le_hyperCharacter : ℵ₀ ≤ hyperCharacter :=
  aleph0_lt_aleph_one.le.trans aleph_one_le_hyperCharacter

section Single

open SingleUltrafilter

theorem single_character : character (SingleUltrafilter (hyperfilter ℕ)) = hyperCharacter := by
  let F := hyperfilter ℕ
  have ho (A : Set ℕ) (hA : A ∈ F) : IsOpen (insert (point F) (nat F '' A)) := by
    apply isOpen_iff.mpr
    intro _
    exact mem_of_superset hA fun n hn ↦ mem_insert_of_mem _ (mem_image_of_mem _ hn)
  refine le_antisymm ?_ (ultraCharacter_le_character_of_trace F (nat F) (point F)
    (fun _ h hx ↦ isOpen_iff.mp h hx) ?_)
  · rw [character_le_iff aleph0_le_hyperCharacter]
    intro x
    rcases eq_point_or_exists_nat x with rfl | ⟨n, rfl⟩
    · exact local_base_of_trace (p := F) le_rfl (fun _ h hx ↦ isOpen_iff.mp h hx) ho
    · exact ⟨{{nat F n}}, by simpa [F] using isOpen_singleton_nat (F := F) n,
        fun U _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
        (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans
          aleph0_le_hyperCharacter⟩
  intro A hA
  refine ⟨_, ho A hA, mem_insert _ _, fun n hn ↦ ?_⟩
  obtain ⟨m, hm, he⟩ := (mem_insert_iff.mp hn).resolve_left (nat_ne_point n)
  exact nat_injective he ▸ hm

theorem singleSquare_character : character (SingleUltrafilter (hyperfilter ℕ) ×
    SingleUltrafilter (hyperfilter ℕ)) = hyperCharacter := by
  have : Nonempty (SingleUltrafilter (hyperfilter ℕ)) := ⟨point _⟩
  rw [character_prod, single_character, max_self]

end Single

section Free

open UltrafilterTopology

theorem free_piCharacter :
    hyperCharacter ≤ piCharacter (UltrafilterTopology (hyperfilter ℕ)) := by
  let e := (equivNat (hyperfilter ℕ)).symm
  apply ultraCharacter_le_piCharacter_of_trace hyperfilter_le_cofinite e.injective
  · intro A hA
    apply isOpen_iff.mpr
    left
    exact mem_filter.mpr (mem_of_superset hA (subset_preimage_image _ _))
  exact fun _ ho hn _ ↦ mem_filter.mp (mem_filter_of_isOpen ho hn)

theorem free_character :
    character (UltrafilterTopology (hyperfilter ℕ)) ≤ hyperCharacter := by
  rw [character_le_iff aleph0_le_hyperCharacter]
  intro x
  let e := (equivNat (hyperfilter ℕ)).symm
  refine local_base_of_trace (p := hyperfilter ℕ) (ι := e) le_rfl
    (fun _ ho hx ↦ mem_filter.mp (mem_filter_of_isOpen ho ⟨x, hx⟩)) ?_
  intro A hA
  exact isOpen_iff.mpr (Or.inl (mem_filter.mpr (mem_of_superset hA fun _ hn ↦
    mem_insert_of_mem _ (mem_image_of_mem _ hn))))

end Free

section Compact

open CompactUltrafilterTopology

private theorem open_nat (A : Set ℕ) (hA : A ∈ hyperfilter ℕ) : IsOpen (nat '' A) := by
  refine isOpen_iff.mpr (Or.inr ⟨mem_of_superset hA (subset_preimage_image _ _), ?_⟩)
  rintro ⟨n, -, hn⟩
  exact (nat_ne_infty n hn).elim

theorem compactUltra_piCharacter : hyperCharacter ≤ piCharacter CompactUltrafilterTopology := by
  apply ultraCharacter_le_piCharacter_of_trace hyperfilter_le_cofinite nat_injective open_nat
  exact fun _ ho hn _ ↦ ((isOpen_iff.mp ho).resolve_left hn.ne_empty).1

theorem compactUltra_character : character CompactUltrafilterTopology ≤ hyperCharacter := by
  rw [character_le_iff aleph0_le_hyperCharacter]
  rintro ⟨_ | n⟩
  · refine local_base_of_cofinite aleph0_le_hyperCharacter ?_
    intro U hU hx
    have hf := ((isOpen_iff.mp hU).resolve_left ((nonempty_of_mem hx).ne_empty)).2 hx
    apply (hf.image nat).subset
    rintro ⟨_ | n⟩ hn
    · exact (hn hx).elim
    exact ⟨n, hn, rfl⟩
  refine local_base_of_trace (p := hyperfilter ℕ) (ι := nat) le_rfl
    (fun _ ho hx ↦ ((isOpen_iff.mp ho).resolve_left ((nonempty_of_mem hx).ne_empty)).1) ?_
  intro A hA
  change IsOpen (insert (nat n) _)
  rw [← image_insert_eq]
  exact open_nat _ (mem_of_superset hA (subset_insert _ _))

end Compact

assert_standard_axioms aleph_one_le_hyperCharacter
assert_standard_axioms hyperCharacter_le_continuum
assert_standard_axioms singleSquare_character
assert_standard_axioms compactUltra_piCharacter

end TopologyByExample.Cardinals.Standard
end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardProducts
section _Consolidated_002

/-!
# Local cardinal functions on powers

Finite coordinate tests detect spread, pseudocharacter and π-character
in powers and finite-support subspaces. The support argument for tightness
of the full product also computes density in the finite-support subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable {I X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem cover_bound {κ : Cardinal} (hκ : ℵ₀ ≤ κ) {B : Type} (hB : #B ≤ κ)
    (F : B → Set I) (hf : ∀ b, (F b).Finite) (h : ∀ i, ∃ b, i ∈ F b) : #I ≤ κ := by
  have hs : (univ : Set I) ⊆ ⋃ b, F b := fun i _ ↦ mem_iUnion.mpr (h i)
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hs).trans ((mk_iUnion_le _).trans
    ((mul_le_mul' hB (ciSup_le' fun b ↦
      (le_aleph0_iff_set_countable.mpr (hf b).countable).trans hκ)).trans_eq (mul_eq_self hκ)))

private theorem finite_coords {e : X → (I → Y)} (he : IsInducing e)
    {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ F : Set I, F.Finite ∧ ∀ z, (∀ i ∈ F, e z i = e x i) → z ∈ U := by
  obtain ⟨V, ho, rfl⟩ := he.isOpen_iff.mp hU
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp ho (e x) hx
  refine ⟨F, F.finite_toSet, fun z hz ↦ hs fun i hi ↦ ?_⟩
  rw [hz i hi]
  exact (hw i hi).2

/-- Changing one coordinate to a fixed value detects the entire index set
in the local bases and in the discrete subspaces. -/
theorem coords_le [T1Space Y] [T1Space X] {e : X → (I → Y)} (he : IsInducing e)
    (x : X) (b : Y) (hne : ∀ i, e x i ≠ b)
    (h : ∀ z : X, ∀ i, ∃ w, e w i = b ∧ ∀ j, j ≠ i → e w j = e z j) :
    #I ≤ spread X ∧ #I ≤ piCharacter X ∧ #I ≤ pseudocharacter X := by
  choose w hw hw' using h
  have hopen (i : I) (a : Y) : IsOpen {z : X | e z i ≠ a} :=
    isClosed_singleton.isOpen_compl.preimage ((continuous_apply i).comp he.continuous)
  have sep (i j : I) (hij : i ≠ j) : e (w x j) i ≠ b := by rw [hw' x j i hij]; exact hne i
  refine ⟨?_, ?_, ?_⟩
  · have hi : Function.Injective (w x) := by
      intro i j hij
      by_contra hne'
      exact sep i j hne' (hij ▸ hw x i)
    rw [← mk_range_eq _ hi]
    apply mk_le_spread
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨i, rfl⟩
    refine ⟨_, hopen i (e x i), Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨?_, mem_range_self i⟩)⟩
    · rintro _ ⟨hs, j, rfl⟩
      by_cases h : i = j
      · simp [h]
      exact False.elim (hs (hw' x j i h))
    · exact (hw x i).trans_ne (hne i).symm
  · obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff
      (X := X) (aleph0_le_piCharacter X)).mp le_rfl x
    choose z hz using fun u : B ↦ (ho _ u.property).2
    choose F hf hs using fun u : B ↦ finite_coords he (ho _ u.property).1 (hz u)
    apply cover_bound (aleph0_le_piCharacter X) hb F hf
    intro i
    obtain ⟨u, hu, hu'⟩ := hr _ (hopen i b) (hne i)
    let v : B := ⟨u, hu⟩
    refine ⟨v, ?_⟩
    by_contra hm
    exact hu' (hs v (w (z v) i) fun j hj ↦ hw' _ _ _ (fun h ↦ hm (h ▸ hj))) (hw _ _)
  · obtain ⟨B, ho, hB, hb⟩ := (pseudocharacter_le_iff
      (X := X) (aleph0_le_pseudocharacter X)).mp le_rfl x
    have hx : x ∈ ⋂₀ B := hB.symm ▸ mem_singleton _
    choose F hf hs using fun u : B ↦ finite_coords he (ho _ u.property)
      (mem_sInter.mp hx _ u.property)
    apply cover_bound (aleph0_le_pseudocharacter X) hb F hf
    intro i
    by_contra! hm
    have hx' : w x i ∈ ⋂₀ B := mem_sInter.mpr fun u hu ↦
      hs ⟨u, hu⟩ _ fun j hj ↦ hw' _ _ _ (fun h ↦ hm ⟨u, hu⟩ (h ▸ hj))
    rw [hB, mem_singleton_iff] at hx'
    exact hne i (hx' ▸ hw x i)

/-- Any set of finitely supported functions accumulating at a constant
different from the default must jointly use every coordinate. -/
theorem mk_le_tightness_power (I Y : Type) [TopologicalSpace Y] [T1Space Y]
    [Nontrivial Y] : #I ≤ tightness (I → Y) := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  let D : Set (I → Y) := {f | {i | f i ≠ a}.Finite}
  have hm : (fun _ ↦ b) ∈ closure D := by
    rw [mem_closure_iff]
    intro U ho hU
    obtain ⟨F, hs, hv⟩ := finite_coords IsInducing.id ho hU
    refine ⟨fun i ↦ if i ∈ F then b else a, hv _ ?_, hs.subset ?_⟩
    · intro i hi
      simp [hi]
    · intro i hi
      by_contra h
      exact hi (by simp [h])
  obtain ⟨B, hB, hb, hx⟩ :=
    (tightness_le_iff (aleph0_le_tightness (I → Y))).mp le_rfl D _ hm
  apply cover_bound (aleph0_le_tightness _) hb (fun f : B ↦ {i | f.val i ≠ a})
    (fun f ↦ hB f.property)
  intro i
  obtain ⟨f, hf, hf'⟩ := mem_closure_iff.mp hx _ (isClosed_singleton.isOpen_compl.preimage
    (continuous_apply i)) hab.symm
  exact ⟨⟨f, hf'⟩, hf⟩

/-- The three coordinate bounds hold in every power of a nontrivial T₁ space. -/
theorem coords_le_power (I Y : Type) [TopologicalSpace Y] [T1Space Y] [Nontrivial Y] :
    #I ≤ spread (I → Y) ∧ #I ≤ piCharacter (I → Y) ∧ #I ≤ pseudocharacter (I → Y) := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  apply coords_le (I := I) (Y := Y) IsInducing.id (fun _ ↦ a) b (fun _ ↦ hab)
  exact fun z i ↦ ⟨Function.update z i b, Function.update_self _ _ _,
    fun _ h ↦ Function.update_of_ne h _ _⟩

open TopologicalSpace

/-- Powers of nontrivial compact metrizable spaces have the same size as
the corresponding Boolean powers. -/
theorem size_power_eq (I Y : Type) [TopologicalSpace Y] [MetrizableSpace Y] [CompactSpace Y]
    [Nontrivial Y] (hi : ℵ₀ ≤ #I) : #(I → Y) = 2 ^ #I := by
  obtain ⟨g, _, hs⟩ := CantorSet.exists_continuous_surjective_of_compactSpace Y
  rw [mk_arrow, lift_id, lift_id]
  apply le_antisymm _ (power_le_power_right (two_le_iff.mpr (exists_pair_ne Y)))
  refine (power_le_power_right (mk_le_of_surjective hs)).trans_eq ?_
  rw [mk_arrow, lift_id, lift_id, mk_nat, mk_bool, ← power_mul, aleph0_mul_eq hi]

/-- The cardinal logarithm of the size of the power set of the reals. -/
def logPower : Cardinal.{0} := sInf {μ | (2 : Cardinal.{0}) ^ 𝔠 ≤ 2 ^ μ}

theorem logPower_le_continuum : logPower ≤ 𝔠 :=
  csInf_le' (show (𝔠 : Cardinal.{0}) ∈ {μ | (2 : Cardinal.{0}) ^ 𝔠 ≤ 2 ^ μ} from by simp)

theorem power_le_two_pow_logPower : (2 : Cardinal.{0}) ^ 𝔠 ≤ 2 ^ logPower := by
  change logPower ∈ {μ : Cardinal.{0} | (2 : Cardinal.{0}) ^ 𝔠 ≤ 2 ^ μ}
  exact csInf_mem ⟨𝔠, by simp⟩

theorem aleph_one_le_logPower : ℵ₁ ≤ logPower := by
  rw [aleph_one_le_iff]
  by_contra! h
  exact (cantor 𝔠).not_ge (power_le_two_pow_logPower.trans
    ((power_le_power_left two_ne_zero h).trans_eq two_power_aleph0))

/-- The density is the least possible size allowed by the weight inequality. -/
theorem density_power (Y : Type) [TopologicalSpace Y] [MetrizableSpace Y] [CompactSpace Y]
    [Nontrivial Y] : density (Set ℝ → Y) = logPower := by
  apply le_antisymm
  · obtain ⟨g, hc, hs⟩ := CantorSet.exists_continuous_surjective_of_compactSpace Y
    let f : ((Set ℝ × ℕ) → Bool) → Set ℝ → Y := fun p i ↦ g (fun n ↦ p (i, n))
    have hf : Continuous f :=
      continuous_pi fun i ↦ hc.comp (continuous_pi fun n ↦ continuous_apply (i, n))
    have hsur : Function.Surjective f := by
      intro x
      choose p hp using fun i ↦ hs (x i)
      exact ⟨fun t ↦ p t.1 t.2, funext hp⟩
    refine (density_le_of_continuous_surjective hf hsur).trans ?_
    have he : ((Set ℝ × ℕ) → Bool) ≃ₜ CantorCube #(Set ℝ × ℕ) :=
      Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) Cardinal.outMkEquiv.symm
    rw [density_homeomorph he]
    apply CantorCube.density_le_of_le_two_pow (aleph0_lt_aleph_one.le.trans aleph_one_le_logPower)
    rw [mk_prod, lift_id, lift_id, mk_nat, mul_aleph0_eq (aleph0_le_mk _), mk_set, mk_real]
    exact power_le_two_pow_logPower
  · unfold logPower
    apply csInf_le'
    have ht := mk_le_tightness_power (Set ℝ) Y
    rw [mk_set, mk_real] at ht
    exact ht.trans ((tightness_le_character _).trans
      ((character_le_weight _).trans (weight_le_two_pow_density _)))

open OpenProblems.Solutions.SigmaProductCantorCube

/-- In the finite-support Boolean product, any dense subset must jointly
use every coordinate. -/
theorem mk_le_density_sigma (I : Type) : #I ≤ density (SigmaProduct I) := by
  obtain ⟨D, hd, hb⟩ := (density_le_iff (aleph0_le_density (SigmaProduct I))).mp le_rfl
  apply cover_bound (aleph0_le_density _) hb (fun z : D ↦ {i | z.val.val i = true})
    (fun z ↦ z.val.property)
  intro i
  have ho : IsOpen {z : SigmaProduct I | z.val i = true} :=
    (isOpen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply i).comp (continuous_subtypeVal (p := fun x ↦ x ∈ SigmaProduct I)))
  classical
  have hm : {z : SigmaProduct I | z.val i = true}.Nonempty := by
    refine ⟨⟨fun j ↦ decide (j = i), (finite_singleton i).subset ?_⟩, by simp⟩
    simp
  obtain ⟨z, hz, hz'⟩ := hd.inter_open_nonempty _ ho hm
  exact ⟨⟨z, hz'⟩, hz⟩

/-- Coordinates also bound the local invariants in the finite-support subspace. -/
theorem coords_le_sigma (I : Type) :
    #I ≤ spread (SigmaProduct I) ∧ #I ≤ piCharacter (SigmaProduct I) ∧
    #I ≤ pseudocharacter (SigmaProduct I) := by
  classical
  let x : SigmaProduct I := ⟨fun _ ↦ false, by simp [SigmaProduct]⟩
  apply coords_le IsInducing.subtypeVal x true (by simp [x])
  intro z i
  refine ⟨⟨Function.update z.val i true, ?_⟩, Function.update_self _ _ _,
    fun _ h ↦ Function.update_of_ne h _ _⟩
  refine (z.property.insert i).subset ?_
  intro j hj
  by_cases h : j = i
  · exact Or.inl h
  exact Or.inr ((Function.update_of_ne h true z.val).symm.trans hj)

/-- Finite supports determine their points uniquely. -/
theorem size_sigma_le (I : Type) [Infinite I] : #(SigmaProduct I) ≤ #I := by
  have hi : Function.Injective (supp (ι := I)) := by
    intro x y h
    apply Subtype.ext
    funext i
    have he := (mem_supp (x := x) (i := i)).symm.trans (h.symm ▸ mem_supp (x := y))
    exact Bool.eq_iff_iff.mpr he
  exact (mk_le_of_injective hi).trans_eq (mk_finset_of_infinite _)

assert_standard_axioms coords_le
assert_standard_axioms mk_le_tightness_power
assert_standard_axioms density_power

end TopologyByExample.Cardinals.Standard
end

end _Consolidated_002
