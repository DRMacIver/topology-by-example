/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointwiseCountableType
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic.TypeStar

/-!
# A chain of compact rows with countable deletions

The neighbourhoods of each pole contain a cofinite part of its own
row and a cocountable part of the next. A compact witness of countable
character would have to propagate to all later poles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A chain of rows indexed by the natural numbers. -/
inductive LinkedCompactRows
  /-- The pole of one compact row. -/
  | pole (n : ℕ)
  /-- An isolated point in one row. -/
  | dot (n : ℕ) (r : ℝ)

namespace LinkedCompactRows

/-- Each row is compact with its pole. The pole is also adherent to the next
row, where it can omit any countable set of points. -/
instance : TopologicalSpace LinkedCompactRows where
  IsOpen W := ∀ n, pole n ∈ W → {r | dot n r ∉ W}.Finite ∧
    {r | dot (n + 1) r ∉ W}.Countable
  isOpen_univ := by simp
  isOpen_inter U V hu hv n hn := by
    obtain ⟨hf, hc⟩ := hu n hn.1
    obtain ⟨hf', hc'⟩ := hv n hn.2
    exact ⟨(hf.union hf').subset fun _ hx ↦ not_and_or.mp hx,
      (hc.union hc').mono fun _ hx ↦ not_and_or.mp hx⟩
  isOpen_sUnion S hs n hn := by
    obtain ⟨U, hu, hn'⟩ := mem_sUnion.mp hn
    obtain ⟨hf, hc⟩ := hs U hu n hn'
    exact ⟨hf.subset fun _ hx hy ↦ hx (mem_sUnion.mpr ⟨_, hu, hy⟩),
      hc.mono fun r hx ↦ show dot (n + 1) r ∉ U from fun hy ↦ hx (mem_sUnion.mpr ⟨_, hu, hy⟩)⟩

/-- The space is inhabited. -/
instance : Nonempty LinkedCompactRows := ⟨pole 0⟩

private theorem dot_injective (n : ℕ) : Function.Injective (dot n) := by
  intro r s h
  exact (dot.inj h).2

/-- The non-pole points are isolated. -/
theorem isOpen_dot (n : ℕ) (r : ℝ) : IsOpen ({dot n r} : Set LinkedCompactRows) := by
  intro i hi
  cases (show pole i = dot n r from hi)

instance : T1Space LinkedCompactRows := by
  constructor
  intro x
  rw [← isOpen_compl_iff]
  have hf (n : ℕ) : {r | dot n r ∉ ({x}ᶜ : Set LinkedCompactRows)}.Finite := by
    simp only [mem_compl_iff, not_not]
    exact (finite_singleton x).preimage (dot_injective n).injOn
  exact fun n _ ↦ ⟨hf n, (hf _).countable⟩

/-- One row, with its own pole. -/
def row (n : ℕ) : Set LinkedCompactRows := insert (pole n) (range (dot n))

/-- Each row is compact as a one-point extension of a discrete space. -/
theorem row_compact (n : ℕ) : IsCompact (row n) := by
  apply Tendsto.isCompact_insert_range_of_cofinite
  intro S hs
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
  exact (ho n hx).1.subset fun _ h hy ↦ h (hu hy)

/-- The open neighbourhood of a pole consisting of the pole and its two rows of dots. -/
def patch (n : ℕ) : Set LinkedCompactRows := row n ∪ range (dot (n + 1))

@[simp] theorem pole_mem_patch {i n : ℕ} : pole i ∈ patch n ↔ i = n := by
  simp [patch, row]

/-- Each patch is open. -/
theorem isOpen_patch (n : ℕ) : IsOpen (patch n) := by
  intro i hi
  obtain rfl := pole_mem_patch.mp hi
  simp [patch, row]

private theorem mem_row (x : LinkedCompactRows) : ∃ n, x ∈ row n := by
  cases x with
  | pole n => exact ⟨n, .inl rfl⟩
  | dot n r => exact ⟨n, .inr (mem_range_self r)⟩

/-- Countably many compact rows cover the space. -/
instance : SigmaCompactSpace LinkedCompactRows :=
  SigmaCompactSpace_iff_exists_compact_covering.mpr ⟨row, row_compact,
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr (mem_row x)⟩

/-- Two adjacent rows give each point a compact neighbourhood. -/
instance : WeaklyLocallyCompactSpace LinkedCompactRows := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_row x
  refine ⟨row n ∪ row (n + 1), (row_compact _).union (row_compact _),
    mem_of_superset ((isOpen_patch n).mem_nhds (.inl hn)) ?_⟩
  exact union_subset_union (subset_refl _) (subset_insert _ _)

/-- The space is σ-locally compact. -/
theorem sigmaLocallyCompact : SigmaCompactSpace LinkedCompactRows ∧
    WeaklyLocallyCompactSpace LinkedCompactRows :=
  ⟨inferInstance, inferInstance⟩

private theorem countable_missed {K : Set LinkedCompactRows} {n : ℕ}
    (hn : pole n ∈ K) (hb : (𝓝ˢ K).IsCountablyGenerated) :
    {r | dot (n + 1) r ∉ K}.Countable := by
  obtain ⟨B, ho, hbase⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  have hc (m : ℕ) : {r | dot (n + 1) r ∉ B m}.Countable :=
    ((ho m).1 n ((ho m).2 hn)).2
  refine (countable_iUnion hc).mono ?_
  intro r hr
  have hu : {dot (n + 1) r}ᶜ ∈ 𝓝ˢ K :=
    isClosed_singleton.isOpen_compl.mem_nhdsSet.mpr
      (fun _ hx he ↦ hr ((show _ = dot (n + 1) r from he) ▸ hx))
  obtain ⟨m, hm⟩ := hbase.mem_iff.mp hu
  exact mem_iUnion.mpr ⟨m, fun hx ↦ hm hx rfl⟩

private theorem closed_with_pole (n : ℕ) {C : Set ℝ} (hc : C.Countable) :
    IsClosed (insert (pole n) (dot n '' C)) := by
  rw [← isOpen_compl_iff]
  intro i hi
  have hn : i ≠ n := fun he ↦ hi (.inl (he ▸ rfl))
  constructor
  · have he : {r | dot i r ∉ (insert (pole n) (dot n '' C))ᶜ} = ∅ := by
      simp [Ne.symm hn]
    rw [he]
    exact finite_empty
  · have hs : {r | dot (i + 1) r ∉ (insert (pole n) (dot n '' C))ᶜ} ⊆ C := by
      intro r hr
      simp only [mem_ofPred_eq, mem_compl_iff, not_not, mem_insert_iff, mem_image] at hr
      rcases hr with he | ⟨s, hs, he⟩
      · cases he
      exact (dot.inj he).2 ▸ hs
    exact hc.mono hs

private theorem pole_of_infinite {K : Set LinkedCompactRows} (hk : IsCompact K) (n : ℕ)
    (hi : {r | dot n r ∈ K}.Infinite) : pole n ∈ K := by
  by_contra hn
  let e := hi.natEmbedding _
  let f (m : ℕ) := (e m).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  let S := dot n '' range f
  have hs : S ⊆ K := by
    rintro _ ⟨_, ⟨m, rfl⟩, rfl⟩
    exact (e m).property
  have he : K ∩ insert (pole n) S = S := by
    ext x
    refine ⟨fun hx ↦ ?_, fun hx ↦ ⟨hs hx, .inr hx⟩⟩
    rcases hx with ⟨hx, rfl | hm⟩
    · exact (hn hx).elim
    exact hm
  have hc : IsCompact S := he ▸ hk.inter_right (closed_with_pole n (countable_range f))
  have hd : IsDiscrete S := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨r, hr, rfl⟩
    exact ⟨_, isOpen_dot n r, inter_eq_left.mpr
      (singleton_subset_iff.mpr (mem_image_of_mem _ hr))⟩
  exact ((infinite_range_of_injective hf).image (dot_injective n).injOn) (hc.finite hd)

/-- Countable character of a compact set forces it to contain the next pole. -/
theorem next_pole {K : Set LinkedCompactRows} (hk : IsCompact K)
    (hb : (𝓝ˢ K).IsCountablyGenerated) {n : ℕ} (hn : pole n ∈ K) : pole (n + 1) ∈ K := by
  apply pole_of_infinite hk
  intro hf
  have hu := hf.countable.union (countable_missed hn hb)
  exact not_countable_univ (α := ℝ) (hu.mono fun r _ ↦
    Classical.em (dot (n + 1) r ∈ K))

/-- No compact set of countable character can contain the first pole. -/
theorem not_pointwiseCountableType : ¬PointwiseCountableType LinkedCompactRows := by
  intro hx
  obtain ⟨K, h0, hk, hb⟩ := hx (pole 0)
  have hp (n : ℕ) : pole n ∈ K := Nat.rec h0 (fun _ h ↦ next_pole hk hb h) n
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover patch isOpen_patch (by
    intro x _
    obtain ⟨n, hn⟩ := mem_row x
    exact mem_iUnion.mpr ⟨n, .inl hn⟩)
  apply infinite_univ (α := ℕ)
  refine s.finite_toSet.subset fun n _ ↦ ?_
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (hs (hp n))
  exact (pole_mem_patch.mp he).symm ▸ hi

instance : Nontrivial LinkedCompactRows := ⟨pole 0, pole 1, by simp⟩

/-- Each nonempty subspace either contains an isolated dot or lies among the poles. -/
theorem scattered : ScatteredSpace LinkedCompactRows := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : ∃ n r, dot n r ∈ S
  · obtain ⟨n, r, hr⟩ := h
    exact ⟨_, hr, _, (isOpen_dot n r).mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := hs
  cases x with
  | dot n r => exact (h ⟨n, r, hx⟩).elim
  | pole i =>
    refine ⟨_, hx, _, (isOpen_patch i).mem_nhds (by simp), ?_⟩
    rintro y ⟨hy, hy'⟩
    cases y with
    | pole j => exact congrArg pole (pole_mem_patch.mp hy)
    | dot n r => exact (h ⟨n, r, hy'⟩).elim

/-- Successive poles cannot have disjoint neighbourhoods. -/
theorem not_t2 : ¬T2Space LinkedCompactRows := by
  intro ht
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation
    (show pole 0 ≠ pole 1 by simp)
  have hc := (hu 0 hx).2.union (hv 1 hy).1.countable
  apply not_countable_univ (α := ℝ)
  refine hc.mono fun r _ ↦ ?_
  exact or_iff_not_imp_left.mpr fun hr ↦ disjoint_left.mp hd (of_not_not hr)

/-- The second row without its pole witnesses uncountable tightness at the first pole. -/
theorem not_countablyTight : ¬CountablyTightSpace LinkedCompactRows := by
  intro ht
  have hp : pole 0 ∈ closure (range (dot 1)) := by
    rw [mem_closure_iff]
    intro U hu hx
    by_contra hn
    exact not_countable_univ (α := ℝ) ((hu 0 hx).2.mono
      fun r _ ↦ show dot (0 + 1) r ∉ U from fun hr ↦ hn ⟨_, hr, mem_range_self r⟩)
  obtain ⟨C, hsub, hc, hm⟩ := ht.out _ _ hp
  have hs : C ⊆ insert (pole 1) (dot 1 '' (dot 1 ⁻¹' C)) := by
    intro x hx
    obtain ⟨r, rfl⟩ := hsub hx
    exact .inr ⟨r, hx, rfl⟩
  have he := closure_minimal hs (closed_with_pole 1 (hc.preimage (dot_injective 1))) hm
  simp at he

/-- The isolated points in any fixed row violate the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set LinkedCompactRows), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  let F (r : ℝ) := ({dot 0 r} : Set LinkedCompactRows)
  have hF : Function.Injective F := by
    intro r s he
    exact dot_injective 0 (singleton_injective he)
  have hc : (range F).Countable := by
    apply h
    · rintro _ ⟨r, rfl⟩
      exact ⟨isOpen_dot _ _, singleton_nonempty _⟩
    rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne
    exact disjoint_singleton.mpr (fun he ↦ hne (congrArg singleton he))
  exact not_countable_univ (α := ℝ) ((hc.preimage hF).mono fun _ _ ↦ mem_range_self _)

end LinkedCompactRows

end TopologyByExample
