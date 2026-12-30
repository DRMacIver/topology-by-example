/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpreadClosure.Retain

/-!
# A rigid dense subspace with continuum many accumulation labels

Keep any prescribed continuum-sized set while making the remaining
choices. In particular, the disjoint countably closed sets needed
for the dimension obstruction can still be retained.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

open LayerBases

namespace Moves

/-- A retained subspace supports the prescribed spread labelling. -/
theorem label {K : Type} [TopologicalSpace K] {d : ℕ → K} {e : Task K ↪ K}
    (he : ∀ a, e a ∈ target a) {Y : Set K}
    (h : ∀ a, (∀ n, trigger d a n ∈ Y) → e a ∈ Y) :
    ∃ ℓ : Y → Mark, Spread ℓ := by
  let f (a : (ℕ ↪ K) × Mark) := e (Sum.inl a)
  let g := Function.extend f Prod.snd (fun _ ↦ ∅)
  have hi : Injective f := e.injective.comp Sum.inl_injective
  have hs : SpreadOn g Y := by
    intro S hS hI p
    let s : ℕ ↪ K := (hI.natEmbedding S).trans (Embedding.subtype fun x ↦ x ∈ S)
    have hm : range s ⊆ S := by
      rintro _ ⟨n,rfl⟩
      exact (hI.natEmbedding S n).property
    have ha : AccPt (f (s,p)) (𝓟 (range s)) := he (Sum.inl (s,p))
    exact ⟨f (s,p),h (Sum.inl (s,p)) (fun n ↦ hS (hm (mem_range_self n))),
      hi.extend_apply _ _ _,ha.mono (principal_mono.mpr hm)⟩
  exact ⟨_,LayerSelection.spread_of_spreadOn hs surjective_id⟩

/-- A rigid dense subspace with continuum many accumulation labels
and any prescribed set of at most continuum many points. -/
theorem rigid_dense {K : Type} [TopologicalSpace K] [Ground K] [SeparableSpace K]
    {A : Set K} (ha : #A ≤ 𝔠) :
    ∃ Y : Set K, A ⊆ Y ∧ Dense Y ∧ #Y = 𝔠 ∧ RigidSpace Y ∧ ∃ ℓ : Y → Mark, Spread ℓ := by
  obtain ⟨d,hd⟩ := exists_dense_seq K
  have hs : #(A ∪ range d : Set K) ≤ 𝔠 := (mk_union_le _ _).trans
    (add_le_of_le aleph0_le_continuum ha (mk_range_le.trans (mk_nat.trans_le aleph0_le_continuum)))
  obtain ⟨e,he,hf⟩ := select hd hs
  obtain ⟨Y,hy,hm,hc,h⟩ := retain hd e hs
  have hn : Dense Y := Dense.mono (subset_union_right.trans hy) hd
  have : Infinite Y := by
    rw [Set.infinite_coe_iff]
    intro hi
    exact infinite_univ (α := K) ((hi.isClosed.closure_eq.symm.trans hn.closure_eq) ▸ hi)
  obtain ⟨ℓ,hℓ⟩ := label he h
  exact ⟨Y,subset_union_left.trans hy,hn,le_antisymm hc
    (card_mark.symm.trans_le (mk_le_of_surjective (spread_surjective (ℓ := ℓ)))),
    rigid hd subset_union_right hf hy hm h,ℓ,hℓ⟩

end Moves

/-- A rigid version of the base in the absolute of Cantor space.
It retains the obstruction to finite covering dimension. -/
theorem rigid_choice :
    ∃ Y : Set CantorAbsolute, Dense Y ∧ #Y = 𝔠 ∧ RigidSpace Y ∧
      (∃ ℓ : Y → Mark, Spread ℓ) ∧ HasRows Y := by
  have := CountablePiWeight.separable (X := CantorAbsolute)
  have := CompactHausdorff.extremallyDisconnected_fSpace (X := CantorAbsolute)
  have := CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat (X := CantorAbsolute)
    (not_finite_iff_infinite.mpr inferInstance)
  obtain ⟨A,ha,he⟩ := seed (X := CantorAbsolute) Ground.weight rows_of_beta
  obtain ⟨Y,hy,hd,hc,hr,h⟩ := Moves.rigid_dense ha
  exact ⟨Y,hd,hc,hr,h,he Y hy⟩

/-- The chosen rigid ground space. -/
def FixedBase := ↥rigid_choice.choose

/-- The finite label of a point in the rigid ground space. -/
def fixedMark : FixedBase → Mark := rigid_choice.choose_spec.2.2.2.1.choose

/-- The subspace topology inherited from the absolute. -/
instance : TopologicalSpace FixedBase :=
  inferInstanceAs (TopologicalSpace ↥rigid_choice.choose)

/-- The rigid ground space is Tychonoff, as a subspace of a compact Hausdorff space. -/
instance : T35Space FixedBase := inferInstanceAs (T35Space ↥rigid_choice.choose)

/-- Clopen subsets of the absolute separate the points. -/
instance : TotallySeparatedSpace FixedBase :=
  inferInstanceAs (TotallySeparatedSpace ↥rigid_choice.choose)

/-- A dense subspace of the absolute has no isolated points. -/
instance : PerfectSpace FixedBase := perfectSpace_of_dense rigid_choice.choose_spec.1

/-- Extremal disconnectedness passes to the dense subspace. -/
instance : ExtremallyDisconnected FixedBase :=
  TopologyByExample.ExtremallyDisconnected.of_dense rigid_choice.choose_spec.1

/-- A countable π-base of the absolute restricts to the dense subspace. -/
instance : CountablePiWeight FixedBase := countablePiWeight_of_dense rigid_choice.choose_spec.1

/-- The identity is the only self-homeomorphism of the ground space. -/
instance : RigidSpace FixedBase := rigid_choice.choose_spec.2.2.1

/-- Every infinite set accumulates at each finite label. -/
instance : Spread fixedMark := rigid_choice.choose_spec.2.2.2.1.choose_spec

/-- The obstruction in the rigid ground. -/
theorem fixed_rows : HasRows FixedBase := rigid_choice.choose_spec.2.2.2.2

/-- Size of the rigid ground. -/
theorem card_fixed : #FixedBase = 𝔠 := rigid_choice.choose_spec.2.1

/-- The ground space is infinite. -/
instance : Infinite FixedBase :=
  aleph0_le_mk_iff.mp (aleph0_le_continuum.trans_eq card_fixed.symm)

/-- Compact subsets are finite, since the space has at most continuum many points. -/
instance : AnticompactSpace FixedBase := small_anticompact rigid_choice.choose_spec.2.1.le

end TopologyByExample.SpreadClosure
