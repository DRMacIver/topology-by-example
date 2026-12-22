/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.RetractGames
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.PointGames

/-!
# Games and compact sets in the Alexandroff duplicate

A space is a retract of its Alexandroff duplicate, so it inherits winning strategies. Conversely
the games played with compact sets, and the strong Choquet game, can be lifted to the duplicate.
We also give a condition on the limits of ultrafilters which makes the duplicate coherent.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

/-- Each neighbourhood of an inner point contains the cylinder of an open set with finitely many
outer points removed. -/
theorem exists_cylinder_subset {y : X} {s : Set (AlexandroffDuplicate X)} (hs : IsOpen s)
    (hy : inner y ∈ s) : ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ ∃ F : Set X, F.Finite ∧
      fst ⁻¹' U \ outer '' F ⊆ s := by
  induction hs with
  | basic s h =>
    rcases h with (⟨U, hU, rfl⟩ | ⟨z, rfl⟩) | ⟨z, rfl⟩
    · exact ⟨U, hU, hy, ∅, finite_empty, sdiff_subset⟩
    · exact absurd (congrArg Prod.snd hy) Bool.false_ne_true
    · exact ⟨univ, isOpen_univ, trivial, {z}, finite_singleton z,
        fun _ hp h ↦ hp.2 ⟨z, rfl, h.symm⟩⟩
  | univ => exact ⟨univ, isOpen_univ, trivial, ∅, finite_empty, subset_univ _⟩
  | inter s t _ _ ihs iht =>
    obtain ⟨U, hU, hyU, F, hF, hs⟩ := ihs hy.1
    obtain ⟨V, hV, hyV, G, hG, ht⟩ := iht hy.2
    refine ⟨U ∩ V, hU.inter hV, ⟨hyU, hyV⟩, F ∪ G, hF.union hG, fun p hp ↦ ?_⟩
    rw [image_union] at hp
    exact ⟨hs ⟨hp.1.1, fun h ↦ hp.2 (Or.inl h)⟩, ht ⟨hp.1.2, fun h ↦ hp.2 (Or.inr h)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨s, hsS, hys⟩ := hy
    obtain ⟨U, hU, hyU, F, hF, hs⟩ := ih s hsS hys
    exact ⟨U, hU, hyU, F, hF, hs.trans (subset_sUnion_of_mem hsS)⟩

open CoverGames

variable {k : Kind} {r : Size} {m : Memory}

/-- A space inherits winning strategies in the cover games from its duplicate. -/
theorem wins_reflect (h : Wins k r m (AlexandroffDuplicate X)) : Wins k r m X :=
  h.of_retract continuous_inner continuous_fst fst_inner

/-- A space inherits the countable subcover properties from its duplicate. -/
theorem countableSubcover_reflect (h : CountableSubcover k (AlexandroffDuplicate X)) :
    CountableSubcover k X :=
  h.of_retract continuous_inner continuous_fst fst_inner

/-- An open set containing the cylinder of a compact set contains the cylinder of an open
neighbourhood of it. -/
theorem exists_open_cylinder {K : Set X} (hK : IsCompact K) {U : Set (AlexandroffDuplicate X)}
    (hU : IsOpen U) (hs : fst ⁻¹' saturation K ⊆ U) :
    ∃ W : Set X, IsOpen W ∧ K ⊆ W ∧ fst ⁻¹' W ⊆ U := by
  have h (x : X) (hx : x ∈ K) : ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ ∃ F : Set X, F.Finite ∧
      fst ⁻¹' W \ outer '' F ⊆ U :=
    exists_cylinder_subset hU (hs (subset_saturation K hx))
  choose! W hW hxW F hF hsub using h
  obtain ⟨t, ht, hf, hcov⟩ := hK.elim_finite_subcover_image hW
    fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, hxW x hx⟩
  let G := (⋃ x ∈ t, F x) \ saturation K
  have hG : G.Finite := (hf.biUnion fun x hx ↦ hF x (ht hx)).subset sdiff_subset
  have he (y : X) (hy : y ∈ G) : ∃ O : Set X, IsOpen O ∧ K ⊆ O ∧ y ∉ O := by
    have := hy.2
    simp only [saturation, mem_sInter, not_forall] at this
    obtain ⟨O, ⟨hO, hKO⟩, hyO⟩ := this
    exact ⟨O, hO, hKO, hyO⟩
  choose! O hO hKO hyO using he
  refine ⟨(⋃ x ∈ t, W x) ∩ ⋂ y ∈ G, O y,
    (isOpen_biUnion fun x hx ↦ hW x (ht hx)).inter (hG.isOpen_biInter hO),
    subset_inter hcov (subset_iInter₂ hKO), fun q ⟨hq, hqO⟩ ↦ ?_⟩
  obtain ⟨x, hx, hqx⟩ := mem_iUnion₂.mp hq
  by_cases hqF : q ∈ outer '' F x
  · obtain ⟨y, hy, rfl⟩ := hqF
    refine hs ?_
    by_contra hn
    have hyG : y ∈ G := ⟨mem_biUnion hx hy, hn⟩
    exact hyO y hyG (mem_iInter₂.mp hqO y hyG)
  · exact hsub x (ht hx) ⟨hqx, hqF⟩

/-- Cylinders of compact sets are compact. -/
theorem isCompact_fst_preimage {K : Set X} (hK : IsCompact K) :
    IsCompact (fst ⁻¹' K : Set (AlexandroffDuplicate X)) := by
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun 𝒰 h𝒰 ↦ ?_
  obtain ⟨x, hx, hle⟩ := isCompact_iff_ultrafilter_le_nhds.mp hK (𝒰.map fst)
    (le_principal_iff.mpr (show fst ⁻¹' K ∈ 𝒰 from le_principal_iff.mp h𝒰))
  by_cases ho : {outer x} ∈ 𝒰
  · exact ⟨outer x, hx, le_trans (le_pure_iff.mpr ho) (pure_le_nhds _)⟩
  by_cases hp : ∃ y, {outer y} ∈ 𝒰
  · obtain ⟨y, hy⟩ := hp
    refine ⟨outer y, ?_, le_trans (le_pure_iff.mpr hy) (pure_le_nhds _)⟩
    obtain ⟨q, hq, rfl⟩ := 𝒰.nonempty_of_mem (inter_mem (le_principal_iff.mp h𝒰) hy)
    exact hq
  · refine ⟨inner x, hx, fun s hs ↦ ?_⟩
    obtain ⟨o, hos, ho', hxo⟩ := mem_nhds_iff.mp hs
    obtain ⟨W, hW, hxW, F, hF, hsub⟩ := exists_cylinder_subset ho' hxo
    refine mem_of_superset (sdiff_mem (hle (hW.mem_nhds hxW)) ?_) (hsub.trans hos)
    refine Ultrafilter.compl_mem_iff_notMem.mpr fun h ↦ hp ?_
    obtain ⟨_, ⟨y, -, rfl⟩, hy⟩ := (Ultrafilter.finite_biUnion_mem_iff (hF.image outer)
      (s := fun q ↦ {q})).mp (by rwa [biUnion_of_singleton])
    exact ⟨y, hy⟩

/-- A cover of the compact sets of the duplicate is simulated by the open sets with cylinders in
its members. -/
private theorem compact_sim (U : Set (Set (AlexandroffDuplicate X))) (hU : Legal .compact U) :
    ∃ V : Set (Set X), Legal .compact V ∧ ∃ ρ : Set X → Set (AlexandroffDuplicate X),
      MapsTo ρ V U ∧ ∀ s, Kind.compact.target s → ∀ v ∈ V, fst '' s ⊆ v → s ⊆ ρ v := by
  let V : Set (Set X) := {W | IsOpen W ∧ ∃ u ∈ U, fst ⁻¹' W ⊆ u}
  have hc : Covers .compact V := fun K hK ↦ by
    obtain ⟨u, hu, hs⟩ := hU.2.2.2 _ (isCompact_fst_preimage (IsCompact.saturation hK))
    obtain ⟨W, hW, hKW, hWu⟩ := exists_open_cylinder hK (hU.2.1 u hu) hs
    exact ⟨W, ⟨hW, u, hu, hWu⟩, hKW⟩
  have hex (W : Set X) : ∃ u, W ∈ V → u ∈ U ∧ fst ⁻¹' W ⊆ u := by
    by_cases h : W ∈ V
    · obtain ⟨u, hu, hs⟩ := h.2
      exact ⟨u, fun _ ↦ ⟨hu, hs⟩⟩
    · exact ⟨∅, fun h' ↦ absurd h' h⟩
  choose ρ hρ using hex
  refine ⟨V, ⟨?_, fun _ h ↦ h.1, fun hk ⟨_, u, hu, hs⟩ ↦ hU.2.2.1 hk ?_, hc⟩, ρ,
    fun v hv ↦ (hρ v hv).1, fun s _ v hv hs ↦ (image_subset_iff.mp hs).trans (hρ v hv).2⟩
  · obtain ⟨W, hW, -⟩ := hc ∅ isCompact_empty
    exact ⟨W, hW⟩
  · exact univ_subset_iff.mp hs ▸ hu

/-- The compact cover games on a space and on its duplicate have the same winners. -/
theorem wins_compact_iff :
    Wins .compact r m (AlexandroffDuplicate X) ↔ Wins .compact r m X :=
  ⟨wins_reflect, fun h ↦ h.simulate (image fst)
    (fun _ ↦ Kind.target_image continuous_fst) compact_sim⟩

/-- A space is k-Lindelöf if and only if its duplicate is. -/
theorem kLindelof_iff :
    CountableSubcover .compact (AlexandroffDuplicate X) ↔ CountableSubcover .compact X :=
  ⟨countableSubcover_reflect, fun h ↦ h.simulate (image fst)
    (fun _ ↦ Kind.target_image continuous_fst) compact_sim⟩

/-- The duplicate is strongly Choquet only if the space is. -/
theorem stronglyChoquet_reflect (_ : StronglyChoquetSpace (AlexandroffDuplicate X)) :
    StronglyChoquetSpace X :=
  .of_retract continuous_inner continuous_fst fst_inner

/-- Isolated points are answered by singletons and the other points by cylinders. -/
theorem stronglyChoquet_lift (h : StronglyChoquetSpace X) :
    StronglyChoquetSpace (AlexandroffDuplicate X) := by
  classical
  obtain ⟨V, hv, hw⟩ := h.out
  have he (q : AlexandroffDuplicate X × Set (AlexandroffDuplicate X)) :
      ∃ (U F : Set X), q.2 ∈ 𝓝 q.1 → q.1 = inner (fst q.1) →
        U ∈ 𝓝 (fst q.1) ∧ F.Finite ∧ fst ⁻¹' U \ outer '' F ⊆ q.2 := by
    by_cases hq : q.2 ∈ 𝓝 q.1 ∧ q.1 = inner (fst q.1)
    · obtain ⟨o, hos, ho, hx⟩ := mem_nhds_iff.mp hq.1
      obtain ⟨U, hU, hxU, F, hF, hs⟩ := exists_cylinder_subset ho (hq.2 ▸ hx)
      exact ⟨U, F, fun _ _ ↦ ⟨hU.mem_nhds hxU, hF, hs.trans hos⟩⟩
    · exact ⟨∅, ∅, fun h1 h2 ↦ absurd ⟨h1, h2⟩ hq⟩
  choose U F hUF using he
  let f (q : AlexandroffDuplicate X × Set (AlexandroffDuplicate X)) := (fst q.1, U q)
  refine ⟨fun n t q ↦ if q.1 = inner (fst q.1) then
      fst ⁻¹' V n (f ∘ t) (f q) \ outer '' F q else {q.1}, fun n t q hq ↦ ?_, fun q hq hr ↦ ?_⟩
  · beta_reduce
    split_ifs with hi
    · obtain ⟨hU, hF, hs⟩ := hUF q hq hi
      obtain ⟨h1, h2⟩ := hv n (f ∘ t) (f q) hU
      refine ⟨?_, (sdiff_subset_sdiff_left (preimage_mono h2)).trans hs⟩
      refine sdiff_mem (continuous_fst.continuousAt.preimage_mem_nhds h1) ?_
      have hc : IsClosed (outer '' F q : Set (AlexandroffDuplicate X)) := by
        rw [← biUnion_of_singleton (outer '' F q)]
        refine (hF.image outer).isClosed_biUnion fun _ h ↦ ?_
        obtain ⟨y, -, rfl⟩ := h
        exact (isClopen_singleton_outer y).1
      refine hc.isOpen_compl.mem_nhds ?_
      rw [hi]
      rintro ⟨y, -, hy⟩
      exact inner_ne_outer _ _ hy.symm
    · refine ⟨?_, singleton_subset_iff.mpr (mem_of_mem_nhds hq)⟩
      obtain ⟨x, b⟩ := q
      induction x using AlexandroffDuplicate.induction with
      | inner y => exact absurd rfl hi
      | outer y => exact (isOpen_singleton_outer y).mem_nhds rfl
  by_cases hall : ∀ n, (q n).1 = inner (fst (q n).1)
  · obtain ⟨x, hx⟩ := hw (f ∘ q) (fun n ↦ (hUF _ (hq n) (hall n)).1) fun n y hy ↦ by
      have hm : inner y ∈ (q (n + 1)).2 := (hUF _ (hq (n + 1)) (hall (n + 1))).2.2
        ⟨hy, fun ⟨_, _, h⟩ ↦ inner_ne_outer _ _ h.symm⟩
      have := hr n hm
      beta_reduce at this
      rw [ite_eq_left (hall n)] at this
      exact this.1
    exact ⟨inner x, fun n ↦ (hUF _ (hq n) (hall n)).2.2
      ⟨hx n, fun ⟨_, _, h⟩ ↦ inner_ne_outer _ _ h.symm⟩⟩
  · push Not at hall
    obtain ⟨n, hn⟩ := hall
    have hanti : Antitone fun j ↦ (q j).2 := antitone_nat_of_succ_le fun j y hy ↦ by
      have := hr j hy
      beta_reduce at this
      split_ifs at this with hi
      · obtain ⟨hU, -, hs⟩ := hUF _ (hq j) hi
        exact hs ⟨(hv j _ (f (q j)) hU).2 this.1, this.2⟩
      · exact mem_singleton_iff.mp this ▸ mem_of_mem_nhds (hq j)
    have hsing : (q (n + 1)).2 ⊆ {(q n).1} := by simpa only [ite_eq_right hn] using hr n
    have hmem (j) : (q n).1 ∈ (q (n + 1 + j)).2 := by
      have h1 := mem_of_mem_nhds (hq (n + 1 + j))
      have h2 := hsing (hanti (Nat.le_add_right (n + 1) j) h1)
      exact mem_singleton_iff.mp h2 ▸ h1
    exact ⟨(q n).1, fun j ↦ hanti (Nat.le_add_left j (n + 1)) (hmem j)⟩

/-- If any two limits of an ultrafilter are comparable in the specialization order, the duplicate
is coherent. -/
theorem coherentSpace_of_limits
    (hl : ∀ (𝒱 : Ultrafilter X) (x y : X), ↑𝒱 ≤ 𝓝 x → ↑𝒱 ≤ 𝓝 y → x ⤳ y ∨ y ⤳ x) :
    CoherentSpace (AlexandroffDuplicate X) := by
  refine ⟨fun K L hK hKs hL hLs ↦ isCompact_iff_ultrafilter_le_nhds.mpr fun 𝒰 h𝒰 ↦ ?_⟩
  have hmem : K ∩ L ∈ 𝒰 := le_principal_iff.mp h𝒰
  by_cases ho : ∃ y, {outer y} ∈ 𝒰
  · obtain ⟨y, hy⟩ := ho
    obtain ⟨q, hq, rfl⟩ := 𝒰.nonempty_of_mem (inter_mem hmem hy)
    exact ⟨_, hq, le_trans (le_pure_iff.mpr hy) (pure_le_nhds _)⟩
  have hlim {M : Set (AlexandroffDuplicate X)} (hM : IsCompact M) (hm : M ∈ 𝒰) :
      ∃ x, inner x ∈ M ∧ ↑𝒰 ≤ 𝓝 (inner x) := by
    obtain ⟨q, hq, hle⟩ := isCompact_iff_ultrafilter_le_nhds.mp hM 𝒰 (le_principal_iff.mpr hm)
    induction q using AlexandroffDuplicate.induction with
    | inner x => exact ⟨x, hq, hle⟩
    | outer x => exact absurd ⟨x, hle ((isOpen_singleton_outer x).mem_nhds rfl)⟩ ho
  obtain ⟨x, hxK, hx⟩ := hlim hK (mem_of_superset hmem inter_subset_left)
  obtain ⟨y, hyL, hy⟩ := hlim hL (mem_of_superset hmem inter_subset_right)
  have hs {a b : X} (hab : a ⤳ b) {M : Set (AlexandroffDuplicate X)} (hM : IsSaturated M)
      (hb : inner b ∈ M) : inner a ∈ M :=
    isSaturated_iff_forall_specLE.mp hM _ hb _
      (specLE_iff_specializes.mpr (hab.map continuous_inner))
  have hf {a : X} (ha : ↑𝒰 ≤ 𝓝 (inner a)) : ↑(𝒰.map fst) ≤ 𝓝 a :=
    (continuous_fst.tendsto (inner a)).mono_left ha
  rcases hl (𝒰.map fst) x y (hf hx) (hf hy) with hxy | hyx
  · exact ⟨inner x, ⟨hxK, hs hxy hLs hyL⟩, hx⟩
  · exact ⟨inner y, ⟨hs hyx hKs hxK, hyL⟩, hy⟩

end TopologyByExample.AlexandroffDuplicate
