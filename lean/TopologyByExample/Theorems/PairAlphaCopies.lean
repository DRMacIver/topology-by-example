/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Indistinguishable copies and the α-properties

Taking a product with an indiscrete space preserves α₂. If there are
infinitely many copies of each point and the resulting space has α₁.₅,
the original space has α₁. Consequently the universal implications from
α₂ to α₁ and from α₂ to α₁.₅ are equivalent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem project {x : X × Y} {S : Set (X × Y)} (h : Converges x S) :
    Converges x.1 (Prod.fst '' S) := by
  intro V hv
  refine ((h _ (continuous_fst.continuousAt.preimage_mem_nhds hv)).image Prod.fst).subset ?_
  rintro _ ⟨⟨z, hz, rfl⟩, h⟩
  exact ⟨z, ⟨hz, h⟩, rfl⟩

private theorem lift_rows [IndiscreteTopology Y] (h : Space .two X)
    (x : X × Y) (s : ℕ → Set (X × Y))
    (hs : ∀ i, (s i).Countable ∧ Converges x (s i))
    (hi : ∀ i, (Prod.fst '' s i).Infinite) :
    ∃ A ⊆ ⋃ i, s i, Converges x A ∧ ∀ i, (s i ∩ A).Infinite := by
  obtain ⟨D, _, _, _, hd, hc⟩ := h.out x.1 (fun i ↦ Prod.fst '' s i)
    (fun i ↦ ⟨(hs i).1.image _, hi i, project (hs i).2⟩) (by simp)
  obtain ⟨f, hf, hm⟩ := choose_distinct
    (fun n ↦ Prod.fst '' s (Nat.unpair n).1 ∩ D) (fun _ ↦ hc _)
  choose z hz he using fun n ↦ (hm n).1
  refine ⟨range z, range_subset_iff.mpr (fun n ↦ mem_iUnion.mpr ⟨_, hz n⟩), ?_, ?_⟩
  · intro V hv
    rw [isInducing_fst_of_indiscreteTopology.nhds_eq_comap] at hv
    obtain ⟨U, hu, hv⟩ := mem_comap.mp hv
    refine (((hd U hu).preimage hf.injOn).image z).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, ⟨(hm n).2, fun h ↦ hn (hv (show (z n).1 ∈ U by rwa [he]))⟩, rfl⟩
  · intro i
    have hinj : Injective (fun k ↦ z (Nat.pair i k)) := by
      intro k l h
      have hj := congrArg Prod.fst h
      change (z (Nat.pair i k)).1 = (z (Nat.pair i l)).1 at hj
      rw [he, he] at hj
      exact (Prod.mk.inj (Nat.pairEquiv.injective (hf hj))).2
    refine (infinite_range_of_injective hinj).mono ?_
    rintro _ ⟨k, rfl⟩
    exact ⟨by simpa only [Nat.unpair_pair] using hz (Nat.pair i k), mem_range_self _⟩

/-- Indistinguishable copies of points preserve α₂. -/
theorem two_prod_indiscrete [IndiscreteTopology Y] (h : Space .two X) :
    Space .two (X × Y) := by
  classical
  constructor
  intro x s hs _
  let B := ⋃ i, s i
  let F := {z : X × Y | ∀ V ∈ 𝓝 x, z ∈ V}
  have hfin (i) (hi : (Prod.fst '' s i).Finite) : (s i ∩ F).Infinite := by
    have hbad (a : X) : {z ∈ s i | z.1 = a ∧ z ∉ F}.Finite := by
      rcases (Set.eq_empty_or_nonempty {z ∈ s i | z.1 = a ∧ z ∉ F}) with he | ⟨z, _, hz, hn⟩
      · rw [he]
        exact finite_empty
      change ¬∀ V ∈ 𝓝 x, z ∈ V at hn
      push Not at hn
      obtain ⟨V, hv, hnv⟩ := hn
      rw [isInducing_fst_of_indiscreteTopology.nhds_eq_comap] at hv
      obtain ⟨U, hu, hsub⟩ := mem_comap.mp hv
      refine ((hs i).2.2 (Prod.fst ⁻¹' U)
        (continuous_fst.continuousAt.preimage_mem_nhds hu)).subset ?_
      rintro w ⟨hw, he, _⟩
      exact ⟨hw, fun h ↦ hnv (hsub (show z.1 ∈ U from (he.trans hz.symm) ▸ h))⟩
    have hsd : (s i \ F).Finite := by
      apply (hi.biUnion (fun a _ ↦ hbad a)).subset
      exact fun z hz ↦ mem_iUnion₂.mpr ⟨z.1, mem_image_of_mem _ hz.1, hz.1, rfl, hz.2⟩
    simpa only [_root_.sdiff_sdiff_right_self] using (hs i).2.1.sdiff hsd
  have hex : ∃ A ⊆ B, Converges x A ∧ ∀ i, (s i ∩ A).Infinite := by
    by_cases he : ∃ j, (Prod.fst '' s j).Infinite
    · obtain ⟨j, hj⟩ := he
      let k (i : ℕ) := if (Prod.fst '' s i).Infinite then i else j
      have hi (i) : (Prod.fst '' s (k i)).Infinite := by
        unfold k
        split
        · assumption
        · exact hj
      obtain ⟨A, ha, ht, hc⟩ := lift_rows h x (s ∘ k)
        (fun i ↦ ⟨(hs _).1, (hs _).2.2⟩) hi
      refine ⟨A ∪ (B ∩ F), union_subset (ha.trans (iUnion_subset (fun i ↦
        subset_iUnion s (k i)))) inter_subset_left, ?_, ?_⟩
      · intro V hv
        refine (ht V hv).subset ?_
        rintro z ⟨hz | hz, hn⟩
        · exact ⟨hz, hn⟩
        · exact False.elim (hn (hz.2 V hv))
      · intro i
        by_cases hproj : (Prod.fst '' s i).Infinite
        · have hi' : (s i ∩ A).Infinite := by
            simpa only [comp_apply, k, hproj, ↓reduceIte] using hc i
          exact hi'.mono (inter_subset_inter Subset.rfl subset_union_left)
        exact (hfin i (not_infinite.mp hproj)).mono fun z (hz : z ∈ s i ∩ F) ↦
          ⟨hz.1, Or.inr ⟨mem_iUnion.mpr ⟨i, hz.1⟩, hz.2⟩⟩
    · push Not at he
      refine ⟨B ∩ F, inter_subset_left, ?_, fun i ↦
        (hfin i (he i)).mono fun z (hz : z ∈ s i ∩ F) ↦
        ⟨hz.1, mem_iUnion.mpr ⟨i, hz.1⟩, hz.2⟩⟩
      intro V hv
      exact finite_empty.subset fun _ hz ↦ False.elim (hz.2 (hz.1.2 V hv))
  obtain ⟨A, ha, ht, hc⟩ := hex
  exact ⟨A, ha, (countable_iUnion fun i ↦ (hs i).1).mono ha, (hc 0).mono inter_subset_right,
    ht, hc⟩

/-- Keeping separate copies of all finite initial unions turns α₁.₅ into α₁. -/
theorem one_of_half_prod_indiscrete [IndiscreteTopology Y] [Infinite Y]
    (h : Space .half (X × Y)) : Space .one X := by
  constructor
  intro x s hs _
  let e := Infinite.natEmbedding Y
  let f (n) (z : X) := (z, e n)
  let b (n : ℕ) := ⋃ i ∈ Iic n, s i
  let t (n : ℕ) := f n '' b n
  have ht (n) : (t n).Countable ∧ (t n).Infinite ∧ Converges (x, e 0) (t n) := by
    refine ⟨((finite_Iic n).countable.biUnion (fun i _ ↦ (hs i).1)).image _,
      ((hs n).2.1.mono (subset_iUnion₂ n (mem_Iic.mpr le_rfl))).image
        (fun _ _ _ _ h ↦ (Prod.mk.inj h).1), ?_⟩
    intro V hv
    rw [isInducing_fst_of_indiscreteTopology.nhds_eq_comap] at hv
    obtain ⟨U, hu, hv⟩ := mem_comap.mp hv
    refine (((finite_Iic n).biUnion (t := fun i ↦ s i \ U)
      (fun i _ ↦ (hs i).2.2 _ hu)).image (f n)).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
    obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp hz
    exact ⟨z, mem_iUnion₂.mpr ⟨i, hi, hz, fun h ↦ hn (hv h)⟩, rfl⟩
  have hd : Pairwise (Disjoint on t) := by
    intro i j hij
    apply disjoint_left.mpr
    rintro _ ⟨z, -, rfl⟩ ⟨w, -, he⟩
    exact hij (e.injective (Prod.mk.inj he).2.symm)
  obtain ⟨A, ha, hc, _, hv, hm⟩ := h.out _ t ht (fun _ ↦ hd)
  change {n | (t n \ A).Finite}.Infinite at hm
  have hcap (i) : (s i \ (Prod.fst '' A)).Finite := by
    obtain ⟨n, hn, hin⟩ := hm.exists_notMem_finite (finite_Iio i)
    change (t n \ A).Finite at hn
    exact (hn.image Prod.fst).subset fun z hz ↦
      ⟨f n z, ⟨⟨z, mem_iUnion₂.mpr ⟨i, mem_Iic.mpr (not_lt.mp hin), hz.1⟩, rfl⟩,
        fun h ↦ hz.2 ⟨_, h, rfl⟩⟩, rfl⟩
  refine ⟨Prod.fst '' A, ?_, hc.image _, ?_, project hv, hcap⟩
  · rintro _ ⟨z, hz, rfl⟩
    obtain ⟨n, w, hw, rfl⟩ := mem_iUnion.mp (ha hz)
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hw
    exact mem_iUnion.mpr ⟨i, hi⟩
  · exact ((hs 0).2.1.sdiff (hcap 0)).mono fun z hz ↦ by
      by_contra hn
      exact hz.2 ⟨hz.1, hn⟩

/-- The two universal reverse implications with antecedent α₂ are equivalent. -/
theorem two_one_iff_two_half :
    (∀ (X : Type) [TopologicalSpace X], Space .two X → Space .one X) ↔
      (∀ (X : Type) [TopologicalSpace X], Space .two X → Space .half X) := by
  refine ⟨fun h X _ hx ↦ one_half (h X hx), fun h X _ hx ↦ ?_⟩
  let : TopologicalSpace ℕ := ⊤
  have : IndiscreteTopology ℕ := ⟨rfl⟩
  exact one_of_half_prod_indiscrete (h (X × ℕ) (two_prod_indiscrete hx))

end TopologyByExample.Alpha
