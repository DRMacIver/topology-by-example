/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OmegaLindelofPowers
import all TopologyByExample.Theorems.CoverGames

/-!
# A cofinite extension of Baire space

Adjoin countably many points and insist that every nonempty open set contain
all but finitely many of them. This forces hyperconnectedness. The countable
point-finite refinements on Baire space lift by attaching progressively
shorter tails of the added points. The coordinate covers of Baire space still
defeat finite selections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.CofiniteBaire

open CoverGames

/-- The points of Baire space and the additional natural numbers. -/
inductive Space
  /-- A point of Baire space. -/
  | basePt (x : ℕ → ℕ)
  /-- A point of the cofinite part. -/
  | extra (n : ℕ)

open Space

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (basePt ⁻¹' U) ∧ (U.Nonempty → (extra ⁻¹' U)ᶜ.Finite)
  isOpen_univ := ⟨isOpen_univ, by simp⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    rw [preimage_inter, compl_inter]
    exact (hu.2 (h.mono inter_subset_left)).union (hv.2 (h.mono inter_subset_right))
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    rintro ⟨x, U, hU, hx⟩
    exact ((hS U hU).2 ⟨x, hx⟩).subset fun _ h h' ↦ h (mem_sUnion_of_mem h' hU)

instance : Nonempty Space := ⟨extra 0⟩

instance : T1Space Space where
  t1 x := by
    rw [← isOpen_compl_iff]
    constructor
    · rw [preimage_compl]
      exact ((finite_singleton x).preimage (show Function.Injective basePt from
        fun _ _ h ↦ basePt.inj h).injOn).isClosed.isOpen_compl
    intro _
    rw [preimage_compl, compl_compl]
    exact (finite_singleton x).preimage (show Function.Injective extra from
      fun _ _ h ↦ extra.inj h).injOn

instance : PreirreducibleSpace Space where
  isPreirreducible_univ U V hu hv hU hV := by
    obtain ⟨n, hn⟩ := ((hu.2 (hU.mono inter_subset_right)).union
      (hv.2 (hV.mono inter_subset_right))).exists_notMem
    simp only [mem_union, mem_compl_iff, mem_preimage, not_or, not_not] at hn
    exact ⟨extra n, trivial, hn⟩

/-- Hyperconnectedness forces all continuous real-valued functions to be constant. -/
theorem pseudocompact : PseudocompactSpace Space := inferInstance

private def patch (A : Set (ℕ → ℕ)) (D : Set ℕ) : Set Space :=
  {x | match x with
    | basePt b => b ∈ A
    | extra d => d ∈ D}

private theorem open_patch {A : Set (ℕ → ℕ)} {D : Set ℕ} (ha : IsOpen A) (hd : Dᶜ.Finite) :
    IsOpen (patch A D) := ⟨ha, fun _ ↦ hd⟩

private theorem patch_subset {A : Set (ℕ → ℕ)} {D : Set ℕ} {U : Set Space}
    (ha : A ⊆ basePt ⁻¹' U) (hd : D ⊆ extra ⁻¹' U) : patch A D ⊆ U := by
  rintro (b | d) hx
  · exact ha hx
  exact hd hx

instance : SecondCountableTopology Space := by
  let B := insert ∅ (countableBasis (ℕ → ℕ))
  let T := {s : Set ℕ | s.Finite ∧ s ⊆ univ}
  have hb : B.Countable := (countable_countableBasis _).insert _
  have ht : T.Countable := countable_ofPred_finite_subset (to_countable _)
  refine IsTopologicalBasis.secondCountableTopology ?_
    ((hb.prod ht).image (fun p ↦ patch p.1 p.2ᶜ))
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨⟨A, E⟩, ⟨ha, he⟩, rfl⟩
    apply open_patch _ (by simpa using he.1)
    rcases ha with rfl | ha
    · exact isOpen_empty
    exact isOpen_of_mem_countableBasis ha
  intro x U hx hu
  have he : (extra ⁻¹' U)ᶜ ∈ T := ⟨hu.2 ⟨x, hx⟩, subset_univ _⟩
  cases x with
  | basePt b =>
    obtain ⟨A, ha, hm, hs⟩ := (isBasis_countableBasis _).exists_subset_of_mem_open
      (show b ∈ basePt ⁻¹' U from hx) hu.1
    exact ⟨_, ⟨(A, _), ⟨mem_insert_of_mem _ ha, he⟩, rfl⟩, hm,
      patch_subset hs (compl_compl _).subset⟩
  | extra d =>
    exact ⟨_, ⟨(∅, _), ⟨mem_insert _ _, he⟩, rfl⟩, not_not.mpr hx,
      patch_subset (empty_subset _) (compl_compl _).subset⟩

/-- Finite powers are second countable and hence Lindelöf. -/
theorem omegaLindelof : CountableSubcover .omega Space :=
  countableSubcover_omega_iff_lindelof_fin.mpr fun _ ↦ inferInstance

private theorem cover_extra {U : Set (Set Space)} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ) : ∃ T ⊆ U, T.Finite ∧ ∀ d, extra d ∈ ⋃₀ T := by
  have aux (d : ℕ) : ∃ u ∈ U, extra d ∈ u := mem_sUnion.mp (hc.symm ▸ mem_univ _)
  choose W hw hm using aux
  let E := (extra ⁻¹' W 0)ᶜ
  have he : E.Finite := (ho _ (hw 0)).2 ⟨_, hm 0⟩
  refine ⟨insert (W 0) (W '' E), insert_subset (hw 0) (image_subset_iff.mpr fun d _ ↦ hw d),
    (he.image W).insert _, fun d ↦ ?_⟩
  by_cases h : extra d ∈ W 0
  · exact mem_sUnion_of_mem h (mem_insert _ _)
  exact mem_sUnion_of_mem (hm d) (mem_insert_of_mem _ (mem_image_of_mem _ h))

instance : MetacompactSpace Space where
  pointFinite_refinement U ho hc := by
    classical
    obtain ⟨T, ht, htf, htc⟩ := cover_extra ho hc
    obtain ⟨V, hv, hvc, hvf, hvr⟩ := MetacompactSpace.pointFinite_refinement
      (preimage basePt '' U) (forall_mem_image.mpr fun u hu ↦ (ho _ hu).1)
      (eq_univ_of_forall fun b ↦ by
        obtain ⟨u, hu, hb⟩ := mem_sUnion.mp (show basePt b ∈ ⋃₀ U by rw [hc]; trivial)
        exact mem_sUnion_of_mem hb (mem_image_of_mem _ hu))
    let J := {v : V | v.val.Nonempty}
    have hj : J.Countable := countable_nonempty_of_pointFinite (fun v : V ↦ hv v v.property) hvf
    let : Encodable J := hj.toEncodable
    let e : J → ℕ := Encodable.encode
    have he : Function.Injective e := Encodable.encode_injective
    have aux (j : J) : ∃ u ∈ U, j.val.val ⊆ basePt ⁻¹' u := by
      obtain ⟨_, ⟨u, hu, rfl⟩, h⟩ := hvr _ j.val.property
      exact ⟨u, hu, h⟩
    choose W hw hs using aux
    let P (j : J) := patch j.val.val ((extra ⁻¹' W j) ∩ Ici (e j))
    have hp (j : J) : IsOpen (P j) := by
      refine open_patch (hv _ j.val.property) ?_
      rw [compl_inter, compl_Ici]
      exact ((ho _ (hw j)).2 (j.property.image basePt |>.mono (image_subset_iff.mpr (hs j)))).union
        (finite_Iio _)
    have hpf (x : Space) : {j | x ∈ P j}.Finite := by
      cases x with
      | basePt b => exact (hvf b).preimage Subtype.val_injective.injOn
      | extra d =>
        exact ((finite_Iic d).preimage he.injOn).subset fun j hj ↦
          (show d ∈ (extra ⁻¹' W j) ∩ Ici (e j) from hj).2
    refine ⟨T ∪ range P, forall_mem_union.mpr ⟨fun u hu ↦ ho _ (ht hu), forall_mem_range.mpr hp⟩,
      eq_univ_of_forall ?_, ?_, ?_⟩
    · rintro (b | d)
      · obtain ⟨v, hv', hb⟩ := mem_sUnion.mp (show b ∈ ⋃₀ V by rw [hvc]; trivial)
        let j : J := ⟨⟨v, hv'⟩, b, hb⟩
        exact mem_sUnion_of_mem (show basePt b ∈ P j from hb) (Or.inr (mem_range_self j))
      exact sUnion_mono (subset_union_left (t := range P)) (htc d)
    · intro x
      apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
      apply (htf.union ((hpf x).image P)).subset
      rintro _ ⟨⟨u, hu | ⟨j, rfl⟩⟩, hx, rfl⟩
      · exact Or.inl hu
      exact Or.inr ⟨j, hx, rfl⟩
    rintro u (hu | ⟨j, rfl⟩)
    · exact ⟨u, ht hu, Subset.rfl⟩
    exact ⟨W j, hw j, patch_subset (hs j) inter_subset_left⟩

private def window (n k : ℕ) : Set Space := patch {b | b n < k} univ

private theorem legal_window (n : ℕ) : Legal .omega (range (window n)) := by
  refine ⟨range_nonempty _, forall_mem_range.mpr fun k ↦ ?_, ?_, fun s hs ↦ ?_⟩
  · exact open_patch (isOpen_Iio.preimage (continuous_apply n)) (by simp)
  · rintro _ ⟨k, hk⟩
    exact lt_irrefl k (show basePt (fun _ ↦ k) ∈ window n k from hk.symm ▸ mem_univ _)
  have hf : (basePt ⁻¹' s).Finite := (show s.Finite from hs).preimage
    (show Function.Injective basePt from fun _ _ h ↦ basePt.inj h).injOn
  obtain ⟨k, hk⟩ := (hf.image (fun b ↦ b n)).bddAbove
  refine ⟨_, mem_range_self (k + 1), ?_⟩
  rintro (b | d) hx
  · exact Nat.lt_succ_of_le (hk (mem_image_of_mem _ hx))
  exact mem_univ d

/-- Finite selections of coordinate windows miss their diagonal sequence. -/
theorem not_omegaMenger : ¬ Wins .omega .fin .sequence Space := by
  classical
  rintro ⟨F, _, hF⟩
  let U (n : ℕ) := range (window n)
  obtain ⟨hs, hc⟩ := hF U legal_window
  have bound (n : ℕ) : ∃ k, ∀ w ∈ F U n, ∀ b, basePt b ∈ w → b n < k := by
    have aux (w : F U n) : ∃ k, window n k = w.val := (hs n).1 w.property
    choose f hf using aux
    have : Finite (F U n) := (show (F U n).Finite from (hs n).2).to_subtype
    obtain ⟨k, hk⟩ := (finite_range f).bddAbove
    refine ⟨k, fun w hw b hb ↦ ?_⟩
    have h : basePt b ∈ window n (f ⟨w, hw⟩) := by rw [hf]; exact hb
    exact (show b n < f ⟨w, hw⟩ from h).trans_le (hk (mem_range_self _))
  choose b hb using bound
  obtain ⟨w, hw, h⟩ := hc {basePt b} (finite_singleton _)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  exact lt_irrefl _ (hb n w hn b (h rfl))

end TopologyByExample.CofiniteBaire
