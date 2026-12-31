/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Detection
public import TopologyByExample.Theorems.RelativeClosedPoints
import TopologyByExample.Theorems.SparseTwin059
import TopologyByExample.Theorems.PseudoradialDichotomy
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.ForbiddenTriples.Games

/-!
# Separating points from descending closed sets under the proper forcing axiom

A countable set meeting each intersection of a neighbourhood of a point and
a neighbourhood of a descending closed set yields an ultrafilter on this
set. Closed points and collectionwise Hausdorff separation supply the open
tests. Fan tightness and local finiteness of compact-finite sets give the
compact tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Bisequential

open SetTheory CollectionwiseHausdorffSpace CoverGames

universe u

variable {X : Type u} [TopologicalSpace X] {F : ℕ → Set X}

private theorem closed_range (hc : ∀ i, IsClosed (F i)) (ha : Antitone F)
    (he : ⋂ n, F n = ∅) {y : ℕ → X} (hy : ∀ n, y n ∈ F n)
    (hp : ∀ n, IsClosed ({y n} : Set X)) :
    IsClosed (range y) ∧ IsDiscrete (range y) := by
  apply isClosed_and_isDiscrete_iff_forall_not_accPt.mpr
  intro x hx
  obtain ⟨k, hk⟩ := not_forall.mp (show ¬∀ k, x ∈ F k by
    rw [← mem_iInter, he]
    exact notMem_empty _)
  let B := ⋃ n ∈ Iio k, ({y n} : Set X) \ {x}
  have hb : IsClosed B := by
    refine (finite_Iio k).isClosed_biUnion fun n _ ↦ ?_
    by_cases hnx : y n = x
    · simp [hnx]
    rw [sdiff_eq_left.mpr (disjoint_singleton.mpr hnx)]
    exact hp n
  have hxb : x ∉ B := by simp [B]
  obtain ⟨_, ⟨⟨hm, hn⟩, i, rfl⟩, hix⟩ := accPt_iff_nhds.mp hx _
    (((hc k).isOpen_compl.sdiff hb).mem_nhds ⟨hk, hxb⟩)
  have hik : i < k := lt_of_not_ge fun hi ↦ hm (ha hi (hy i))
  exact hn (mem_iUnion₂.mpr ⟨i, hik, rfl, hix⟩)

private theorem touching_filter {D : Set X} (hd : Dense D)
    (ha : Antitone F) {p : X}
    (hp : ∀ U : Set X, IsOpen U → p ∈ U → ∀ n, ¬ Disjoint (closure U) (F n)) :
    ∃ q : Ultrafilter X, (q : Filter X) ≤ 𝓝 p ∧ D ∈ q ∧
      ∀ A ∈ q, ∀ n, (closure A ∩ F n).Nonempty := by
  let L := ⨅ n, 𝓝ˢ (F n)
  have hdir : Directed (· ≥ ·) (fun n ↦ 𝓝ˢ (F n)) :=
    fun i j ↦ ⟨max i j, nhdsSet_mono (ha (le_max_left _ _)), nhdsSet_mono (ha (le_max_right _ _))⟩
  have : NeBot ((𝓝 p ⊓ L) ⊓ 𝓟 D) := by
    rw [Filter.neBot_iff]
    intro h
    have h0 : ∅ ∈ (𝓝 p ⊓ L) ⊓ 𝓟 D := by rw [h]; exact mem_bot
    obtain ⟨W, hw, E, hE, he⟩ := mem_inf_iff.mp h0
    obtain ⟨U, hu, V, hv, hs⟩ := mem_inf_iff.mp hw
    obtain ⟨n, hn⟩ := (mem_iInf_of_directed hdir _).mp hv
    obtain ⟨U', huU, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨V', ho', hF, hV⟩ := mem_nhdsSet_iff_exists.mp hn
    obtain ⟨y, hy, hy'⟩ := not_disjoint_iff.mp (hp U' ho hx n)
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy V' ho' (hF hy')
    obtain ⟨a, ⟨h₁, h₂⟩, h₃⟩ := hd.inter_open_nonempty _ (ho.inter ho') ⟨z, hz', hz⟩
    exact (show a ∉ W ∩ E from he ▸ notMem_empty a)
      ⟨hs.symm ▸ ⟨huU h₁, hV h₂⟩, (mem_principal.mp hE) h₃⟩
  let q := Ultrafilter.of ((𝓝 p ⊓ L) ⊓ 𝓟 D)
  have hq : (q : Filter X) ≤ (𝓝 p ⊓ L) ⊓ 𝓟 D := Ultrafilter.of_le _
  refine ⟨q, hq.trans (inf_le_left.trans inf_le_left),
    (hq.trans inf_le_right) (mem_principal_self _), ?_⟩
  intro A ha n
  by_contra hn
  have hsub : F n ⊆ (closure A)ᶜ := fun _ hx hy ↦ hn ⟨_, hy, hx⟩
  have hm : (closure A)ᶜ ∈ q := (hq.trans (inf_le_left.trans inf_le_right))
    (mem_iInf_of_mem n (isClosed_closure.isOpen_compl.mem_nhdsSet.mpr hsub))
  obtain ⟨x, hx, hx'⟩ := Filter.nonempty_of_mem (inter_mem hm ha : _ ∈ (q : Filter X))
  exact hx (subset_closure hx')

variable [CollectionwiseHausdorffSpace X]

private theorem open_thin (hpts : ClosureCriteria X) {D : Set X}
    (hc : IsClosed D) (hd : IsDiscrete D) (K : Set X) (hk : IsCompact K) :
    ∃ U : Set X, IsOpen U ∧ (D ∩ closure U).Finite ∧ K ⊆ U := by
  let 𝒰 := {U : Set X | IsOpen U ∧ (D ∩ closure U).Finite}
  have hc' : K ⊆ ⋃₀ 𝒰 := by
    intro x _
    obtain ⟨U, hu, hx, hf⟩ := exists_open_meets_finitely hpts.pts hc hd x
    exact mem_sUnion.mpr ⟨U, ⟨hu, hf⟩, hx⟩
  obtain ⟨V, hv, hf, hs⟩ := hk.elim_finite_subcover_image (c := id)
    (show ∀ U ∈ 𝒰, IsOpen (id U) from fun _ hu ↦ hu.1)
    (by simpa only [id_eq, sUnion_eq_biUnion] using hc')
  refine ⟨⋃₀ V, isOpen_sUnion fun _ h ↦ (hv h).1, ?_,
    by simpa only [id_eq, sUnion_eq_biUnion] using hs⟩
  rw [hf.closure_sUnion]
  refine (hf.biUnion (t := fun U ↦ D ∩ closure U) fun _ h ↦ (hv h).2).subset ?_
  intro d h
  obtain ⟨U, hu, hm⟩ := mem_iUnion₂.mp h.2
  exact mem_iUnion₂.mpr ⟨U, hu, h.1, hm⟩

/-- A countable family of sets adhering to all levels of a decreasing sequence
of closed sets with empty intersection can be missed simultaneously by every
member of one countable k-cover. -/
theorem open_of_adherence (hL : CountableSubcover .compact X)
    (hpts : ClosureCriteria X) (hc : ∀ i, IsClosed (F i)) (ha : Antitone F)
    (he : ⋂ n, F n = ∅) (S : ℕ → Set X)
    (hs : ∀ n, (closure (S n) ∩ F n).Nonempty) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (∀ K : Set X, IsCompact K → ∃ n, K ⊆ U n) ∧
      ∀ n b, ∃ j ≥ b, ¬ S j ⊆ U n := by
  have h (n : ℕ) : ∃ y ∈ F n, y ∈ closure (S n) ∧ IsClosed ({y} : Set X) := by
    obtain ⟨x, h₁, h₂⟩ := hs n
    obtain ⟨y, hy, hcl⟩ := hpts.pts x
    have hxy := specializes_iff_mem_closure.mpr hy
    exact ⟨_, hxy.mem_closed (hc n) h₂, hxy.mem_closed isClosed_closure h₁, hcl⟩
  choose y hy hS hcy using h
  obtain ⟨h₁, h₂⟩ := closed_range hc ha he hy hcy
  let 𝒰 := {U : Set X | IsOpen U ∧ (range y ∩ closure U).Finite}
  have cover : Covers .compact 𝒰 := by
    intro K hK
    obtain ⟨U, ho, hf, hu⟩ := open_thin hpts h₁ h₂ K hK
    exact ⟨U, ⟨ho, hf⟩, hu⟩
  have miss {U} (hu : U ∈ 𝒰) (b : ℕ) : ∃ j ≥ b, ¬ S j ⊆ U := by
    obtain ⟨m, hm⟩ := hu.2.isCompact.elim_directed_family_closed F hc
      (by rw [he]; exact disjoint_empty _) ha.directed_ge
    refine ⟨max m b, le_max_right _ _, fun hs ↦ ?_⟩
    exact disjoint_left.mp hm ⟨mem_range_self _, closure_mono hs (hS _)⟩
      (ha (le_max_left _ _) (hy _))
  obtain ⟨W, hw, -⟩ := cover _ isCompact_empty
  have hl : Legal .compact 𝒰 := by
    refine ⟨⟨W, hw⟩, fun _ h ↦ h.1, fun _ h ↦ ?_, cover⟩
    obtain ⟨j, -, hj⟩ := miss h 0
    exact hj (subset_univ _)
  obtain ⟨V, hv, hv', hd⟩ := hL.out _ hl
  obtain ⟨W, hw, -⟩ := hd _ isCompact_empty
  obtain ⟨U, rfl⟩ := hv'.exists_eq_range ⟨W, hw⟩
  refine ⟨U, fun n ↦ (hv (mem_range_self n)).1, fun K hk ↦ ?_,
    fun n ↦ miss (hv (mem_range_self n))⟩
  obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hd _ hk
  exact ⟨n, hs⟩

/-- Under PFA a point in a separable k-Lindelöf space can be separated
from some term of any descending closed family with empty intersection,
given countable fan tightness, local finiteness of compact-finite sets
and collectionwise separation of the closed points. -/
theorem separate_closed [SeparableSpace X] (hp : PFAFor.{u})
    (hL : CountableSubcover .compact X) (hpts : ClosureCriteria X)
    (hf : FanTightness .fin X) (hl : compactFinite.LocalFiniteness X)
    (hc : ∀ i, IsClosed (F i)) (ha : Antitone F) (he : ⋂ n, F n = ∅) (p : X) :
    ∃ U : Set X, IsOpen U ∧ p ∈ U ∧ ∃ n, Disjoint (closure U) (F n) := by
  by_contra! hn
  obtain ⟨D, hd, hden⟩ := exists_countable_dense X
  obtain ⟨q, hq, hD, hm⟩ := touching_filter hden ha hn
  let B := D \ saturation {p}
  have hB : B ∈ q := by
    have hs : saturation {p} ∉ q := by
      intro hs
      have hK :=
        hpts.compactClosure_of_compact (IsCompact.saturation (isCompact_singleton (x := p)))
      obtain ⟨i, hi⟩ := hK.elim_directed_family_closed F hc
        (by rw [he]; exact disjoint_empty _) ha.directed_ge
      exact (not_disjoint_iff_nonempty_inter.mpr (hm _ hs i)) hi
    exact inter_mem hD (Ultrafilter.compl_mem_iff_notMem.mpr hs)
  refine impossible hp hL q (fun _ ↦ B) (compact_hits hf hl hq hB (sdiff_subset_compl _ _))
    ?_ (fun _ ↦ hd.mono sdiff_subset)
  intro H hh hs hi
  obtain ⟨a, hH⟩ := hh.exists_eq_range ⟨_, hi ∅ (empty_subset _) finite_empty⟩
  let S (n : ℕ) := (⋂₀ (a '' Iic n)) ∩ B
  have hS (n) : S n ∈ q := by
    exact inter_mem (show ⋂₀ (a '' Iic n) ∈ (q : Filter X) from hs
      (hi _ (by rw [hH]; exact image_subset_range _ _) ((finite_Iic n).image a))) hB
  obtain ⟨U, ho, hu, hmiss⟩ := open_of_adherence hL hpts hc ha he S fun n ↦ hm _ (hS n) n
  refine ⟨U, ho, hu, fun A hA n ↦ ?_⟩
  have hBB : B ⊆ ⋃ _ ∈ H, B := subset_iUnion₂ (s := fun _ _ ↦ B) A hA
  rw [hH] at hA
  obtain ⟨b, rfl⟩ := hA
  obtain ⟨j, hj, h⟩ := hmiss n b
  obtain ⟨x, ⟨hx, hxb⟩, hnt⟩ := not_subset.mp h
  exact ⟨x, hnt, mem_sInter.mp hx (a b) (mem_image_of_mem a hj), hBB hxb⟩

/-- Countable paracompactness under PFA from collectionwise separation,
closed points, compact coherence and countable fan tightness. -/
theorem countablyParacompact [SeparableSpace X] [CompactlyCoherentSpace X]
    (hp : PFAFor.{u}) (hL : CountableSubcover .compact X) (hpts : ClosureCriteria X)
    (hf : FanTightness .fin X) : CountablyParacompactSpace X := by
  have : LindelofSpace X := Classical.byContradiction (ForbiddenTriples.k2_1 X hL)
  apply countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty.mpr
  intro F hc ha he
  choose U ho hx m hm using
    separate_closed hp hL hpts hf compactFinite.of_compactlyCoherent hc ha he
  obtain ⟨S, hs, hS⟩ := isLindelof_univ.elim_countable_subcover U ho fun x _ ↦
    mem_iUnion.mpr ⟨x, hx x⟩
  have := hs.to_subtype
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat S
  let A (n : ℕ) := {s : S | f s ≤ n ∧ m s ≤ n}
  have hA (n) : (A n).Finite := ((finite_Iic n).preimage hf.injOn).subset fun _ h ↦ h.1
  let V (n) := ⋃ s ∈ A n, closure (U s)
  refine ⟨fun n ↦ (V n)ᶜ, fun n ↦ ((hA n).isClosed_biUnion fun _ _ ↦
    (isClosed_closure : IsClosed (closure (U _)))).isOpen_compl, ?_, ?_⟩
  · intro n x h hmem
    obtain ⟨s, hs, hU⟩ := mem_iUnion₂.mp hmem
    exact disjoint_left.mp (hm s) hU (ha hs.2 h)
  rw [eq_empty_iff_forall_notMem]
  intro x h
  obtain ⟨s, hs, hu⟩ := mem_iUnion₂.mp (hS (mem_univ x))
  let n := max (f ⟨s, hs⟩) (m s)
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (mem_iInter.mp h n) _ (ho s) hu
  exact hy' (mem_iUnion₂.mpr ⟨⟨s, hs⟩, ⟨le_max_left _ _, le_max_right _ _⟩, subset_closure hy⟩)

/-- Collectionwise Hausdorff D-spaces admit the closed-point argument. -/
theorem countablyParacompact_dSpace [SeparableSpace X] [CompactlyCoherentSpace X]
    (hd : VanDouwenDSpace X) (hL : CountableSubcover .compact X)
    (hf : FanTightness .fin X) (hp : PFAFor.{u}) : CountablyParacompactSpace X :=
  countablyParacompact hp hL (.dSpace hd) hf

/-- In the T₀ case submetacompactness supplies closed specialisations. -/
theorem countablyParacompact_submeta [SeparableSpace X] [CompactlyCoherentSpace X]
    [T0Space X] [SubmetacompactSpace X] (hL : CountableSubcover .compact X)
    (hf : FanTightness .fin X) (hp : PFAFor.{u}) : CountablyParacompactSpace X :=
  countablyParacompact hp hL .submeta hf

end TopologyByExample.Bisequential
