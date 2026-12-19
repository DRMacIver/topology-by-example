/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalGap
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.UltranormalAndRealcompact
import TopologyByExample.Theorems.CohenConeNormal

/-!
# A separable collectionwise normal space without diagonal square roots

Attach two countable sets of isolated points to the countable ordinals,
following the two sides of a Hausdorff gap. A square root avoiding the
matched pairs would separate the gap.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.OrdinalGap

namespace TopologyByExample.GapSpace

/-- Two copies of the natural numbers and the countable ordinals. -/
inductive Space
  /-- An isolated point. -/
  | pt : D → Space
  /-- An ordinal point. -/
  | edge : OmegaOne → Space

open Space

instance : Nonempty Space := ⟨edge ⊥⟩

instance : Nontrivial Space := ⟨edge ⊥, pt (true,0), by simp⟩

/-- The tail from b to a lies in U, apart from finitely many isolated points. -/
def Fits (U : Set Space) (a b : OmegaOne) : Prop :=
  b < a ∧ (∀ t, b < t → t ≤ a → edge t ∈ U) ∧
    ((layer a \ layer b) \ (pt ⁻¹' U)).Finite

private theorem Fits.raise {U : Set Space} {a b c : OmegaOne}
    (h : Fits U a b) (hbc : b ≤ c) (hca : c < a) : Fits U a c := by
  refine ⟨hca, fun t ht ↦ h.2.1 t (hbc.trans_lt ht), ?_⟩
  apply (h.2.2.union (mono hbc)).subset
  rintro d ⟨⟨hd, hdc⟩, hdu⟩
  by_cases hb : d ∈ layer b
  · exact Or.inr ⟨hb, hdc⟩
  exact Or.inl ⟨⟨hd, hb⟩, hdu⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ a, ⊥ < a → edge a ∈ U → ∃ b, Fits U a b
  isOpen_univ a ha _ := ⟨⊥, ha, fun _ _ _ ↦ trivial, by simp⟩
  isOpen_inter U _ hu hv a ha h := by
    obtain ⟨b, hb⟩ := hu a ha h.1
    obtain ⟨c, hc⟩ := hv a ha h.2
    have hm := max_lt hb.1 hc.1
    have h₁ := hb.raise (le_max_left _ c) hm
    have h₂ := hc.raise (le_max_right b _) hm
    refine ⟨_, hm, fun t ht ht' ↦ ⟨h₁.2.1 t ht ht', h₂.2.1 t ht ht'⟩, ?_⟩
    apply (h₁.2.2.union h₂.2.2).subset
    rintro d ⟨hd, hn⟩
    by_cases h : pt d ∈ U
    · exact Or.inr ⟨hd, fun h' ↦ hn ⟨h, h'⟩⟩
    exact Or.inl ⟨hd, h⟩
  isOpen_sUnion S h a ha hx := by
    obtain ⟨U, hu, he⟩ := hx
    obtain ⟨b, hb⟩ := h U hu a ha he
    exact ⟨b, hb.1, fun t ht ht' ↦ mem_sUnion_of_mem (hb.2.1 t ht ht') hu,
      hb.2.2.subset fun _ hy ↦ ⟨hy.1, fun hy' ↦ hy.2 (mem_sUnion_of_mem hy' hu)⟩⟩

private theorem open_pt (d : D) : IsOpen {pt d} := by
  rintro _ _ (h : edge _ = pt _)
  cases h

private theorem clopen_pt (d : D) : IsClopen {pt d} := by
  refine ⟨isOpen_compl_iff.mp ?_, open_pt d⟩
  intro a ha _
  refine ⟨⊥, ha, fun t _ _ h ↦ ?_, (finite_singleton d).subset ?_⟩
  · cases h
  intro e h
  exact pt.inj (show pt e = pt d from not_not.mp h.2)

private theorem clopen_bottom : IsClopen {edge ⊥} := by
  constructor
  · apply isOpen_compl_iff.mp
    intro a ha _
    refine ⟨⊥, ha, fun t ht _ h ↦ ht.ne (edge.inj h).symm, ?_⟩
    apply finite_empty.subset
    intro d h
    cases (show pt d = edge ⊥ from not_not.mp h.2)
  · intro a ha h
    exact (ha.ne (edge.inj h).symm).elim

private def segment (a : OmegaOne) : Set Space
  := {x | match x with
    | pt d => d ∈ layer a
    | edge b => b ≤ a}

private theorem clopen_segment (a : OmegaOne) : IsClopen (segment a) := by
  constructor
  · apply isOpen_compl_iff.mp
    intro b _ hb
    refine ⟨a, lt_of_not_ge hb, fun _ h _ ↦ not_le.mpr h, ?_⟩
    exact finite_empty.subset fun _ h ↦ h.2 h.1.2
  · intro b hb h
    exact ⟨⊥, hb, fun _ _ ht ↦ ht.trans h, (mono (show b ≤ a from h)).subset
      fun _ hd ↦ ⟨hd.1.1, hd.2⟩⟩

private theorem open_discrete {U : Set Space} (hu : ∀ a, edge a ∉ U) : IsOpen U :=
  fun a _ h ↦ (hu a h).elim

instance : T1Space Space where
  t1 x := by
    cases x with
    | pt d => exact (clopen_pt d).isClosed
    | edge a =>
      apply isOpen_compl_iff.mp
      intro b hb hn
      have hba : b ≠ a := fun h ↦ hn (congrArg edge h)
      have hf (c : OmegaOne) : ((layer b \ layer c) \ pt ⁻¹' ({edge a}ᶜ)).Finite := by
        apply finite_empty.subset
        intro d h
        cases (show pt d = edge a from not_not.mp h.2)
      rcases hba.lt_or_gt with h | h
      · exact ⟨⊥, hb, fun _ _ ht he ↦ (ht.trans_lt h).ne (edge.inj he), hf _⟩
      exact ⟨a, h, fun _ ht _ he ↦ ht.ne (edge.inj he).symm, hf _⟩

instance : ZeroDimensionalSpace Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  rintro (d | a) U hx hu
  · exact ⟨_, clopen_pt d, rfl, singleton_subset_iff.mpr hx⟩
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
  · exact ⟨_, clopen_bottom, rfl, singleton_subset_iff.mpr hx⟩
  obtain ⟨b, hb, he, hf⟩ := hu a ha hx
  let F := (layer a \ layer b) \ (pt ⁻¹' U)
  have hopen : IsOpen (pt '' F) := open_discrete fun _ h ↦ by
    obtain ⟨_, _, h⟩ := h
    cases h
  have hclosed : IsClosed (pt '' F) := (hf.image pt).isClosed
  let V := segment a ∩ (segment b)ᶜ ∩ (pt '' F)ᶜ
  have hcl : IsClopen V := ((clopen_segment a).inter (clopen_segment b).compl).inter
    (IsClopen.compl ⟨hclosed, hopen⟩)
  refine ⟨V, hcl, ⟨⟨show a ≤ a from le_rfl, not_le.mpr hb⟩, ?_⟩, ?_⟩
  · rintro ⟨_, _, h⟩
    cases h
  rintro (d | t) hy
  · exact by_contra fun h ↦ hy.2 ⟨d, ⟨hy.1, h⟩, rfl⟩
  exact he t (lt_of_not_ge hy.1.2) hy.1.1

/-- The ordinal points form a continuous image of the countable ordinals. -/
theorem continuous_edge : Continuous edge := by
  apply continuous_def.mpr
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  intro a hx
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
  · exact ⟨Iic (⊥ : OmegaOne), fun t (h : t ≤ ⊥) ↦ (le_bot_iff.mp h).symm ▸ hx,
      OmegaOne.isOpen_Iic _, self_mem_Iic⟩
  obtain ⟨b, hb, he, _⟩ := hu a ha hx
  exact ⟨Ioi b ∩ Iic a, fun t ht ↦ he t ht.1 ht.2,
    isOpen_Ioi.inter (OmegaOne.isOpen_Iic a), hb, self_mem_Iic⟩

instance : SeparableSpace Space := by
  refine ⟨⟨insert (edge ⊥) (range pt), (countable_range pt).insert _,
    dense_iff_inter_open.mpr ?_⟩⟩
  rintro U hu ⟨d | a, hx⟩
  · exact ⟨_, hx, Or.inr (mem_range_self _)⟩
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ a) with rfl | ha
  · exact ⟨_, hx, Or.inl rfl⟩
  obtain ⟨b, hb, _, hf⟩ := hu a ha hx
  obtain ⟨d, hd⟩ := ((strict hb).sdiff hf).nonempty
  have hm : pt d ∈ U := by_contra fun h ↦ hd.2 ⟨hd.1, h⟩
  exact ⟨pt d, hm, Or.inr (mem_range_self _)⟩

private theorem bounded_separator {A B : Set Space} (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) (he : BddAbove (edge ⁻¹' A)) :
    ∃ U, IsClopen U ∧ A ⊆ U ∧ B ⊆ Uᶜ := by
  obtain ⟨a, h⟩ := he
  have hc := (OmegaOne.isCompact_Iic a).of_isClosed_subset (ha.preimage continuous_edge)
    (fun _ hx ↦ h hx)
  obtain ⟨V, hv, hV, hbV⟩ := SatV3.exists_isClopen_of_isCompact (hc.image continuous_edge)
    hb (hd.mono_left (image_preimage_subset _ _))
  have hcl : IsClopen (A \ V) :=
    ⟨ha.sdiff hv.isOpen, open_discrete fun b h ↦ h.2 (hV ⟨b, h.1, rfl⟩)⟩
  refine ⟨_, hv.union hcl, fun x hx ↦ ?_, fun x hx h ↦ ?_⟩
  · by_cases h : x ∈ V
    · exact Or.inl h
    exact Or.inr ⟨hx, h⟩
  · exact h.elim (hbV hx) fun h ↦ disjoint_left.mp hd h.1 hx

/-- Two closed sets cannot both contain unboundedly many ordinal points
unless they intersect. This gives clopen separation. -/
theorem ultranormal : UltranormalSpace Space where
  out A B ha hb hd := by
    rcases SatV3.OmegaOne_bddAbove_of_disjoint (ha.preimage continuous_edge)
      (hb.preimage continuous_edge) (hd.preimage _) with h | h
    · exact bounded_separator ha hb hd h
    obtain ⟨U, hu, hB, hA⟩ := bounded_separator hb ha hd.symm h
    exact ⟨Uᶜ, hu.compl, hA, by simpa using hB⟩

instance : NormalSpace Space := by
  have := ultranormal
  exact normal_of_ultranormal

/-- Outside the countably compact image of the ordinals all points are isolated. -/
theorem collectionwise : CollectionwiseNormalSpace Space := by
  have h : IsOpenEmbedding pt := by
    refine IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_of_discreteTopology
      (fun _ _ he ↦ pt.inj he) ?_
    intro U _
    apply open_discrete
    rintro _ ⟨_, _, he⟩
    cases he
  have : CollectionwiseNormalSpace D := collectionwiseNormalSpace_of_paracompactSpace
  apply collectionwiseNormal_of_countablyCompact_and_openEmbedding continuous_edge h
  rintro (d | a)
  · exact Or.inr (mem_range_self _)
  exact Or.inl (mem_range_self _)

private def R (x y : Space) : Prop :=
  ∀ n : ℕ, x = pt (true,n) → y ≠ pt (false,n)

private theorem diagonal : DiagonalNeighbourhood R := by
  rintro (d | a)
  · refine ⟨_, open_pt d, rfl, ?_⟩
    rintro x rfl y rfl n h h'
    exact Bool.false_ne_true (congrArg Prod.fst (pt.inj (h'.symm.trans h)))
  · refine ⟨_, (clopen_segment a).isOpen, show a ≤ a from le_rfl, ?_⟩
    rintro x hx y hy n rfl rfl
    exact disjoint_left.mp (g.disjoint a) (show n ∈ g.A a from hx)
      (show n ∈ g.B a from hy)

/-- A square root for the relation omitting the matched pairs would
give a set separating the two sides of the Hausdorff gap. -/
theorem not_strong : ¬StronglyCollectionwiseNormalSpace Space := by
  classical
  intro h
  obtain ⟨S, hs, hr⟩ := h.root R diagonal
  choose U ho hx hu using fun a ↦ hs (edge a)
  choose! b hb using fun a ha ↦ ho a a ha (hx a)
  obtain ⟨i, hi⟩ := bounded_values b fun a ha ↦ (hb a ha).1
  let C := {d | S (pt d) (edge i) ∧ S (edge i) (pt d)}
  refine no_split i C ?_ fun n hp hq ↦ hr _ _ _ hp.1 hq.2 n rfl rfl
  intro t
  obtain ⟨a, ha, hba⟩ := hi (max t i)
  have hta := (le_max_left _ _).trans_lt ha
  have hia := (le_max_right _ _).trans_lt ha
  have hfit := hb a (bot_le.trans_lt ha)
  have hm := hfit.2.1 i hba hia.le
  apply (((mono hta.le).union (mono hba.le)).union hfit.2.2).subset
  rintro d ⟨⟨hdt, hdi⟩, hdc⟩
  by_cases hda : d ∈ layer a
  · by_cases hdb : d ∈ layer (b a)
    · exact Or.inl (Or.inr ⟨hdb, hdi⟩)
    exact Or.inr ⟨⟨hda, hdb⟩, fun hd ↦ hdc ⟨hu a _ hd _ hm, hu a _ hm _ hd⟩⟩
  exact Or.inl (Or.inl ⟨hdt, hda⟩)

end TopologyByExample.GapSpace
