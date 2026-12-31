/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import Mathlib.Tactic

/-!
# A one-point extension with local bounds on heights

Take a discrete copy of D at each natural number. A neighbourhood of the
extra point contains every sufficiently high point on some neighbourhood
of each label in D. Compact sets use labels covered by finitely many
members of any open cover of a Lindelöf label space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology Function

namespace TopologyByExample.OpenProblems.Resolved.LocalHeights

/-- A label space with isolated copies at each level and a single limit point. -/
inductive Space (D : Type)
  | top
  | dot (a : D) (n : ℕ)

open Space

variable {D : Type} [TopologicalSpace D]

/-- Isolated points of height at least the given number over a set of labels. -/
def strip (B : Set D) (n : ℕ) : Set (Space D) :=
  {x | ∃ a ∈ B, ∃ k ≥ n, x = dot a k}

omit [TopologicalSpace D] in
@[simp] theorem dot_strip {a : D} {k n : ℕ} {B : Set D} :
    dot a k ∈ strip B n ↔ a ∈ B ∧ n ≤ k := by
  simp [strip]

instance : TopologicalSpace (Space D) where
  IsOpen U := top ∈ U → ∀ a : D, ∃ B : Set D, IsOpen B ∧ a ∈ B ∧ ∃ n, strip B n ⊆ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, mem_univ _, 0, subset_univ _⟩
  isOpen_inter U V hu hv hx a := by
    obtain ⟨B, hb, ha, n, hn⟩ := hu hx.1 a
    obtain ⟨C, hc, ha', m, hm⟩ := hv hx.2 a
    refine ⟨B ∩ C, hb.inter hc, ⟨ha, ha'⟩, max n m, ?_⟩
    rintro _ ⟨b, hb', k, hk, rfl⟩
    exact ⟨hn (dot_strip.mpr ⟨hb'.1, le_trans (le_max_left _ _) hk⟩),
      hm (dot_strip.mpr ⟨hb'.2, le_trans (le_max_right _ _) hk⟩)⟩
  isOpen_sUnion U hU hx a := by
    obtain ⟨V, hv, ht⟩ := mem_sUnion.mp hx
    obtain ⟨B, hb, ha, n, hn⟩ := hU V hv ht a
    exact ⟨B, hb, ha, n, hn.trans (subset_sUnion_of_mem hv)⟩

theorem open_iff {U : Set (Space D)} : IsOpen U ↔
    (top ∈ U → ∀ a : D, ∃ B : Set D, IsOpen B ∧ a ∈ B ∧ ∃ n, strip B n ⊆ U) := Iff.rfl

/-- All points except the added point are isolated. -/
theorem open_dot (a : D) (n : ℕ) : IsOpen ({dot a n} : Set (Space D)) :=
  open_iff.mpr fun h ↦ by cases h

/-- Any set containing the added point is closed. -/
theorem closed_top {U : Set (Space D)} (h : top ∈ U) : IsClosed U :=
  isOpen_compl_iff.mp (open_iff.mpr fun hn ↦ (hn h).elim)

/-- Bounded heights give a closed set. -/
theorem closed_bounded {U : Set (Space D)} (_h : top ∉ U)
    (m : ℕ) (hb : ∀ a k, dot a k ∈ U → k ≤ m) : IsClosed U := by
  refine isOpen_compl_iff.mp (open_iff.mpr fun _ _ ↦
    ⟨univ, isOpen_univ, mem_univ _, m+1, ?_⟩)
  rintro _ ⟨a, _, k, hk, rfl⟩ hu
  exact Nat.not_lt.mpr (hb a k hu) hk

instance : T1Space (Space D) where
  t1 := by
    rintro (_ | ⟨a, n⟩)
    · exact closed_top rfl
    · refine closed_bounded (by simp) n ?_
      simp

instance : RegularSpace (Space D) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  rintro (_ | ⟨a, n⟩) s hs
  · exact ⟨s, hs, closed_top (mem_of_mem_nhds hs), Subset.rfl⟩
  · exact ⟨_, (open_dot a n).mem_nhds rfl, isClosed_singleton,
      singleton_subset_iff.mpr (mem_of_mem_nhds hs)⟩

theorem stratifiable : IsStratifiableSpace (Space D) := by
  classical
  let G (n : ℕ) (U : Set (Space D)) :=
    if top ∈ U then U else U ∩ {x | ∃ a k, x = dot a k ∧ k ≤ n}
  have hs (n : ℕ) (U : Set (Space D)) : G n U ⊆ U := by
    unfold G
    split
    · exact Subset.rfl
    exact inter_subset_left
  refine ⟨inferInstance, G, ?_, ?_, ?_⟩
  · intro n U hu
    by_cases he : top ∈ U
    · simp only [G, ite_eq_left he]
      exact ⟨hu, (closed_top he).closure_eq.le⟩
    have hcl : IsClosed (G n U) := by
      refine closed_bounded (fun h ↦ he (hs n U h)) n ?_
      intro a k hak
      simp only [G, he, ite_false] at hak
      obtain ⟨_, b, j, he', hj⟩ := hak
      cases he'
      exact hj
    exact ⟨open_iff.mpr fun h ↦ (he (hs n U h)).elim, hcl.closure_eq.le.trans (hs n U)⟩
  · intro U _
    refine Subset.antisymm (iUnion_subset fun n ↦ hs n U) ?_
    rintro (_ | ⟨a, k⟩) hx
    · exact mem_iUnion.mpr ⟨0, by simp [G, hx]⟩
    refine mem_iUnion.mpr ⟨k, ?_⟩
    by_cases h : top ∈ U
    · simpa [G, h] using hx
    rw [show G k U = _ from ite_eq_right h]
    exact ⟨hx, a, k, rfl, le_rfl⟩
  · intro n U V _ _ h
    by_cases hv : top ∈ V
    · simpa [G, hv] using (hs n U).trans h
    simp only [G, ite_eq_right hv, ite_eq_right (show top ∉ U from fun hu ↦ hv (h hu))]
    exact inter_subset_inter_left _ h

theorem tendsto_top {s : ℕ → D} {a : D} (hs : Tendsto s atTop (𝓝 a))
    {k : ℕ → ℕ} (hk : ∀ i, i ≤ k i) :
    Tendsto (fun i ↦ dot (s i) (k i)) atTop (𝓝 top) := by
  refine tendsto_nhds.mpr fun U hu hU ↦ ?_
  obtain ⟨V, hv, ha, n, hn⟩ := open_iff.mp hu hU a
  filter_upwards [eventually_ge_atTop n, hs.eventually (hv.mem_nhds ha)] with i hi hv'
  exact hn (dot_strip.mpr ⟨hv', hi.trans (hk i)⟩)

theorem vertical (a : D) : Tendsto (dot a) atTop (𝓝 top) :=
  tendsto_top tendsto_const_nhds (fun _ ↦ le_rfl)

theorem approaching [FirstCountableTopology D] (a : D) (P : D → ℕ → Prop)
    (h : ∀ V : Set D, IsOpen V → a ∈ V → ∀ n, ∃ b ∈ V, ∃ k ≥ n, P b k) :
    ∃ (s : ℕ → D) (k : ℕ → ℕ), Tendsto s atTop (𝓝 a) ∧
      (∀ n, n ≤ k n) ∧ ∀ n, P (s n) (k n) := by
  obtain ⟨W, hw⟩ := (𝓝 a).exists_antitone_basis
  have aux (n : ℕ) : ∃ b ∈ W n, ∃ k ≥ n, P b k := by
    obtain ⟨V, hv, ho, ha⟩ := mem_nhds_iff.mp (hw.mem n)
    obtain ⟨b, hb, k, hk, hP⟩ := h V ho ha n
    exact ⟨b, hv hb, k, hk, hP⟩
  choose s hs k hk hP using aux
  refine ⟨s, k, tendsto_def.mpr ?_, hk, hP⟩
  intro V hv
  obtain ⟨n, hn⟩ := hw.mem_iff.mp hv
  exact (eventually_ge_atTop n).mono fun i hi ↦ hn (hw.antitone hi (hs i))

instance [FirstCountableTopology D] : FrechetUrysohnSpace (Space D) where
  closure_subset_seqClosure S := by
    intro x hx
    by_cases h : x ∈ S
    · exact ⟨fun _ ↦ x, fun _ ↦ h, tendsto_const_nhds⟩
    cases x with
    | top =>
      have he : ∃ a : D, ∀ V : Set D, IsOpen V → a ∈ V → ∀ n, ∃ b ∈ V, ∃ k ≥ n, dot b k ∈ S := by
        by_contra! hn
        have ho : IsOpen Sᶜ := open_iff.mpr fun _ a ↦ by
          obtain ⟨V, hv, ha, n, hn'⟩ := hn a
          refine ⟨V, hv, ha, n, ?_⟩
          rintro _ ⟨b, hb, k, hk, rfl⟩
          exact hn' b hb k hk
        exact h ((isOpen_compl_iff.mp ho).closure_subset hx)
      obtain ⟨a, ha⟩ := he
      obtain ⟨s, k, hs, hk, hS⟩ := approaching a _ ha
      exact ⟨_, hS, tendsto_top hs hk⟩
    | dot a n =>
      obtain ⟨_, he, hs⟩ := mem_closure_iff.mp hx _ (open_dot a n) rfl
      exact (h ((show _ = dot a n from he) ▸ hs)).elim

private theorem finite_of_avoid {K : Set (Space D)} (hk : IsCompact K) (h : top ∉ K) :
    K.Finite := by
  apply hk.finite
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro (_ | ⟨a, n⟩) hx
  · exact (h hx).elim
  exact ⟨_, open_dot a n, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩

/-- A sequence using only finitely many labels in some neighbourhood of
each point has closed range if each such neighbourhood meets only
finitely many terms. -/
theorem closed_range {s : ℕ → D} (k : ℕ → ℕ)
    (h : ∀ a, ∃ V : Set D, IsOpen V ∧ a ∈ V ∧ ∀ᶠ i in atTop, s i ∉ V) :
    IsClosed (range fun i ↦ dot (s i) (k i)) := by
  refine isOpen_compl_iff.mp (open_iff.mpr fun _ a ↦ ?_)
  obtain ⟨V, hv, ha, hm⟩ := h a
  obtain ⟨m, hmv⟩ := eventually_atTop.mp hm
  obtain ⟨n, hn⟩ := ((finite_Iio m).image k).bddAbove
  refine ⟨V, hv, ha, n + 1, ?_⟩
  rintro z hz ⟨i, rfl⟩
  obtain ⟨hsi, hi⟩ := dot_strip.mp hz
  have hl : i < m := lt_of_not_ge fun h' ↦ hmv i h' hsi
  exact Nat.not_lt.mpr (hn (mem_image_of_mem k hl)) hi

variable [LindelofSpace D] [Nonempty D]

private theorem finite_labels (V : D → Set D) (hv : ∀ a, IsOpen (V a)) (ha : ∀ a, a ∈ V a)
    {K : Set (Space D)} (hk : IsCompact K) :
    ∃ F : Finset D, ∀ x n, dot x n ∈ K → ∃ a ∈ F, x ∈ V a := by
  classical
  obtain ⟨S, hs, hc⟩ := isLindelof_univ.elim_countable_subcover V hv
    (fun a _ ↦ mem_iUnion.mpr ⟨a, ha a⟩)
  obtain ⟨a⟩ := ‹Nonempty D›
  obtain ⟨b, hb, _⟩ := mem_iUnion₂.mp (hc (mem_univ a))
  obtain ⟨e, he⟩ := hs.exists_eq_range ⟨b, hb⟩
  by_contra! h
  choose s k hks hmiss using fun n ↦ h ((Finset.range n).image e)
  have avoids (x : D) : ∃ j, x ∈ V (e j) ∧ ∀ᶠ i in atTop, s i ∉ V (e j) := by
    obtain ⟨a, hA, hx⟩ := mem_iUnion₂.mp (hc (mem_univ x))
    obtain ⟨j, rfl⟩ := he ▸ hA
    exact ⟨j, hx, (eventually_gt_atTop j).mono fun i hi ↦
      hmiss i _ (Finset.mem_image_of_mem _ (Finset.mem_range.mpr hi))⟩
  have hcl := closed_range (s := s) k fun x ↦ by
    obtain ⟨j, hj, hm⟩ := avoids x
    exact ⟨_, hv _, hj, hm⟩
  obtain ⟨z, _, hz⟩ := hk.exists_mapClusterPt (u := fun i ↦ dot (s i) (k i)) (f := atTop)
    (le_principal_iff.mpr (show ∀ᶠ i in atTop, dot (s i) (k i) ∈ K from Eventually.of_forall hks))
  obtain ⟨i, rfl⟩ := hcl.closure_subset (hz.mem_closure_of_mem _ range_mem_map)
  obtain ⟨j, hj, hm⟩ := avoids (s i)
  obtain ⟨l, heq, hn⟩ := ((hz.frequently ((open_dot (s i) (k i)).mem_nhds rfl)).and_eventually
    hm).exists
  exact hn ((dot.inj heq).1.symm ▸ hj)

/-- The singletons and the high strips over basic open sets form a
point-countable k-network. -/
theorem network {B : Set (Set D)} (hb : IsTopologicalBasis B)
    (hc : ∀ x, {U ∈ B | x ∈ U}.Countable) :
    ∃ P : Set (Set (Space D)), IsKNetworkFamily P ∧
      ∀ x, {A ∈ P | x ∈ A}.Countable := by
  classical
  let P := {S : Set (Space D) | (∃ x, S = {x}) ∨ (∃ V ∈ B, ∃ n, S = strip V n)}
  refine ⟨P, ?_, ?_⟩
  · intro K U hk hu hs
    suffices H : ∃ F : Set (Set (Space D)), F.Finite ∧ F ⊆ P ∧ K ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U by
      obtain ⟨F, hf, hp, hK, hU⟩ := H
      refine ⟨hf.toFinset, fun _ h ↦ hp (hf.mem_toFinset.mp h), ?_⟩
      simpa only [← Finset.mem_coe, ← sUnion_eq_biUnion, hf.coe_toFinset] using And.intro hK hU
    by_cases ht : top ∈ K
    · have pick (a : D) : ∃ V ∈ B, a ∈ V ∧ ∃ n, strip V n ⊆ U := by
        obtain ⟨S, ho, ha, m, hm⟩ := open_iff.mp hu (hs ht) a
        obtain ⟨V, hv, hx, hv'⟩ := hb.exists_subset_of_mem_open ha ho
        refine ⟨V, hv, hx, m, ?_⟩
        rintro _ ⟨b, hb', k, hk', rfl⟩
        exact hm (dot_strip.mpr ⟨hv' hb', hk'⟩)
      choose V hv ha N hN using pick
      obtain ⟨F, hf⟩ := finite_labels V (fun a ↦ hb.isOpen (hv a)) ha hk
      let G := insert ({top} : Set (Space D)) ((fun a ↦ strip (V a) (N a)) '' (F : Set D))
      have hg : G.Finite := (F.finite_toSet.image _).insert _
      have hmiss : top ∉ K \ ⋃₀ G :=
        fun h ↦ h.2 (mem_sUnion.mpr ⟨{top}, Or.inl rfl, rfl⟩)
      have hleft : (K \ ⋃₀ G).Finite := by
        apply finite_of_avoid _ hmiss
        apply hk.of_isClosed_subset _ sdiff_subset
        refine closed_bounded hmiss (F.sup N) ?_
        intro a k h
        obtain ⟨b, hb', hab⟩ := hf _ _ h.1
        refine le_trans (le_of_not_ge fun hle ↦ h.2 ?_) (Finset.le_sup hb')
        exact mem_sUnion.mpr ⟨_, Or.inr (mem_image_of_mem _ hb'), dot_strip.mpr ⟨hab, hle⟩⟩
      refine ⟨G ∪ (fun x ↦ {x}) '' (K \ ⋃₀ G), hg.union (hleft.image _), ?_, ?_, ?_⟩
      · rintro _ ((rfl | ⟨a, _, rfl⟩) | ⟨x, _, rfl⟩)
        · exact Or.inl ⟨_, rfl⟩
        · exact Or.inr ⟨_, hv a, N a, rfl⟩
        exact Or.inl ⟨_, rfl⟩
      · intro x hx
        by_cases he : x ∈ ⋃₀ G
        · exact sUnion_mono subset_union_left he
        exact mem_sUnion.mpr ⟨{x}, Or.inr ⟨x, ⟨hx, he⟩, rfl⟩, rfl⟩
      · refine sUnion_subset ?_
        rintro _ ((rfl | ⟨a, _, rfl⟩) | ⟨x, hx, rfl⟩)
        · exact singleton_subset_iff.mpr (hs ht)
        · exact hN a
        exact singleton_subset_iff.mpr (hs hx.1)
    refine ⟨(fun x ↦ {x}) '' K, (finite_of_avoid hk ht).image _, ?_, ?_, ?_⟩
    · rintro _ ⟨x, _, rfl⟩
      exact Or.inl ⟨_, rfl⟩
    · exact fun x hx ↦ mem_sUnion.mpr ⟨{x}, mem_image_of_mem _ hx, rfl⟩
    · refine sUnion_subset ?_
      rintro _ ⟨x, hx, rfl⟩
      exact singleton_subset_iff.mpr (hs hx)
  · intro x
    let E := {A ∈ B | ∃ n, x ∈ strip A n}
    have he : E.Countable := by
      cases x with
      | top =>
        apply countable_empty.mono
        rintro _ ⟨_, _, _, _, _, _, h⟩
        cases h
      | dot a n =>
        apply (hc a).mono
        rintro V ⟨hv, m, hm⟩
        exact ⟨hv, (dot_strip.mp hm).1⟩
    apply (((he.prod countable_univ).image (uncurry strip)).insert {x}).mono
    rintro U ⟨(⟨z, rfl⟩ | ⟨V, hv, n, rfl⟩), hx⟩
    · exact Or.inl (by rw [show x = z from hx])
    exact Or.inr ⟨(V, n), ⟨⟨hv, n, hx⟩, mem_univ _⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.LocalHeights
