/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.SplitBridge
public import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact

/-!
# Separating stationary discrete families

Apply the combinatorial partition principle to the disjointness tables of local
bases, following the Larson–Tall splitting argument. In a completely normal ambient
space it suffices that the points form a discrete subspace. Their open expansion
can be shrunk so every compact set avoiding the remainder of their closure meets
only finitely many members.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.CompactHausdorff

open Set Topology Forcing.TreeSplit Order

variable {X ι : Type*} [TopologicalSpace X]

/-- Each marked point has an open neighbourhood excluding all other indices. -/
@[expose] def IsolatedMarks (B : Set ι) (y : ι → X) : Prop :=
  ∀ a ∈ B, ∃ U : Set X, IsOpen U ∧ y a ∈ U ∧ ∀ b ∈ B, y b ∈ U → b = a

/-- Any two disjoint parts of a discrete family are separated. -/
theorem IsolatedMarks.separated [CompletelyNormalSpace X] {B A D : Set ι} {y : ι → X}
    (hy : IsolatedMarks B y) (ha : A ⊆ B) (hd : D ⊆ B) (had : Disjoint A D) :
    SeparatedNhds (y '' A) (y '' D) := by
  have sep {P Q : Set ι} (hp : P ⊆ B) (hq : Q ⊆ B) (h : Disjoint P Q) :
      Disjoint (y '' P) (closure (y '' Q)) := by
    rw [disjoint_left]
    rintro _ ⟨a, hpa, rfl⟩ hcl
    obtain ⟨U, ho, hu, hs⟩ := hy a (hp hpa)
    obtain ⟨_, hx, b, hb, rfl⟩ := mem_closure_iff.mp hcl U ho hu
    exact disjoint_left.mp h hpa (hs b (hq hb) hx ▸ hb)
  exact separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal
    (sep hd ha had.symm).symm (sep ha hd had))

/-- Local bases code the separation of all bipartitions by monotone requirements. -/
theorem IsolatedMarks.tables [CompletelyNormalSpace X] [FirstCountableTopology X]
    {B : Set ι} {y : ι → X} (hy : IsolatedMarks B y) :
    ∃ U : ι → ℕ → Set X, (∀ a n, IsOpen (U a n)) ∧ (∀ a n, y a ∈ U a n) ∧
      (∀ a, Antitone (U a)) ∧
      ∀ A : Set ι, ∃ h : ι → ℕ, ∀ a ∈ B, ∀ b ∈ B, ¬ (a ∈ A ↔ b ∈ A) →
        Disjoint (U a (h a)) (U b (h b)) := by
  classical
  choose V hv using fun a ↦ (𝓝 (y a)).exists_antitone_basis
  let U (a : ι) (n : ℕ) := interior (V a n)
  refine ⟨U, fun _ _ ↦ isOpen_interior,
    fun a n ↦ mem_interior_iff_mem_nhds.mpr ((hv a).mem n),
    fun a _ _ h ↦ interior_mono ((hv a).antitone h), fun A ↦ ?_⟩
  obtain ⟨P, Q, hop, hoq, hp, hq, hd⟩ := hy.separated (A := B ∩ A) (D := B \ A)
    inter_subset_left sdiff_subset (disjoint_left.mpr fun _ h h' ↦ h'.2 h.2)
  have he (a : ι) : ∃ n, a ∈ B → U a n ⊆ if a ∈ A then P else Q := by
    by_cases ha : a ∈ B
    · have hm : (if a ∈ A then P else Q) ∈ 𝓝 (y a) := by
        split_ifs with h
        · exact hop.mem_nhds (hp ⟨a, ⟨ha, h⟩, rfl⟩)
        exact hoq.mem_nhds (hq ⟨a, ⟨ha, h⟩, rfl⟩)
      obtain ⟨n, hn⟩ := (hv a).mem_iff.mp hm
      exact ⟨n, fun _ ↦ interior_subset.trans hn⟩
    exact ⟨0, fun h ↦ (ha h).elim⟩
  choose h hh using he
  refine ⟨h, fun a ha b hb hne ↦ Disjoint.mono (hh a ha) (hh b hb) ?_⟩
  split_ifs with h1 h2
  · exact (hne (iff_of_true h1 h2)).elim
  · exact hd
  · exact hd.symm
  · exact (hne (iff_of_false h1 (by assumption))).elim

local notation "I" => OrdinalCombinatorics.OmegaOne

/-- A stationarily indexed discrete subspace has a stationary subfamily with
pairwise disjoint open neighbourhoods. -/
theorem stationary_separation [CompletelyNormalSpace X] [FirstCountableTopology X]
    (h : ClubSeparation) {B : Set I} {y : I → X}
    (hb : IsStationary B) (hy : IsolatedMarks B y) :
    ∃ A ⊆ B, IsStationary A ∧ ∃ O : I → Set X,
      (∀ a, IsOpen (O a)) ∧ (∀ a, y a ∈ O a) ∧ A.PairwiseDisjoint O := by
  obtain ⟨U, ho, hu, hm, hsep⟩ := hy.tables
  let R (a : I) (i : ℕ) (b : I) (j : ℕ) :=
    a ∈ B → b ∈ B → Disjoint (U a i) (U b j)
  have hcut (A : Set I) : ∃ f : I → ℕ, ∀ a b, b < a → ¬ (a ∈ A ↔ b ∈ A) → R a (f a) b (f b) := by
    obtain ⟨f, hf⟩ := hsep A
    exact ⟨f, fun a b _ h ha hb ↦ hf a ha b hb h⟩
  obtain ⟨C, hc, f, hf⟩ := h R
    (fun a b _ _ _ _ hi hj h ha hb ↦ (h ha hb).mono (hm a hi) (hm b hj)) hcut
  refine ⟨B ∩ C, inter_subset_left, isStationary_inter_club hb hc,
    fun a ↦ U a (f a), fun a ↦ ho a _, fun a ↦ hu a _, ?_⟩
  intro a ha b hb hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact (hf b hb.2 a hlt hb.1 ha.1).symm
  exact hf a ha.2 b hlt ha.1 hb.1

/-- Shrink an open expansion of a marked family. Any compact set meeting the
closure of the marked points only in marked points hits finitely many new opens. -/
theorem shrink_marks [CompletelyNormalSpace X] {A : Set ι} {y : ι → X} {O : ι → Set X}
    (ho : ∀ a, IsOpen (O a)) (hy : ∀ a ∈ A, y a ∈ O a) (hd : A.PairwiseDisjoint O) :
    ∃ V : ι → Set X, (∀ a, IsOpen (V a)) ∧ (∀ a ∈ A, y a ∈ V a) ∧
      ∀ K : Set X, IsCompact K → K ∩ closure (y '' A) ⊆ y '' A →
        {a | a ∈ A ∧ (K ∩ V a).Nonempty}.Finite := by
  let M := y '' A
  let U := ⋃ a ∈ A, O a
  have hu : IsOpen U := isOpen_biUnion fun a _ ↦ ho a
  have hm : M ⊆ U := by
    rintro _ ⟨a, ha, rfl⟩
    exact mem_iUnion₂.mpr ⟨a, ha, hy a ha⟩
  let D := Uᶜ \ closure M
  have h₁ : Disjoint (closure M) D := disjoint_left.mpr fun _ hx hy ↦ hy.2 hx
  have h₂ : Disjoint M (closure D) :=
    (disjoint_compl_right.closure_right hu).mono hm (closure_mono sdiff_subset)
  obtain ⟨G, H, hg, hh, hmG, hdH, hgh⟩ :=
    separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal h₁ h₂)
  refine ⟨fun a ↦ O a ∩ G, fun a ↦ (ho a).inter hg, fun a ha ↦
    ⟨hy a ha, hmG ⟨a, ha, rfl⟩⟩, fun K hk hkm ↦ ?_⟩
  have hcover : K ∩ closure G ⊆ ⋃ a : A, O a.val := by
    rintro x ⟨hx, hxg⟩
    have hxu : x ∈ U := by
      by_contra hu'
      exact disjoint_left.mp (hgh.closure_left hh) hxg
        (hdH ⟨hu', fun h ↦ hu' (hm (hkm ⟨hx, h⟩))⟩)
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp hxu
    exact mem_iUnion.mpr ⟨⟨a, ha⟩, hxa⟩
  obtain ⟨s, hs⟩ := (hk.inter_right isClosed_closure).elim_finite_subcover
    (fun a : A ↦ O a.val) (fun a ↦ ho a.val) hcover
  refine (s.finite_toSet.image Subtype.val).subset ?_
  rintro a ⟨ha, x, hx, hxa, hxg⟩
  obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp (hs ⟨hx, subset_closure hxg⟩)
  exact ⟨b, hb, Classical.byContradiction fun h ↦ disjoint_left.mp (hd b.property ha h) hxb hxa⟩

/-- A single shrinking works simultaneously for all σ-compact sets avoiding the
remainder of the closure of the marked points. -/
theorem shrink_marks_sigma [CompletelyNormalSpace X] {A : Set ι} {y : ι → X} {O : ι → Set X}
    (ho : ∀ a, IsOpen (O a)) (hy : ∀ a ∈ A, y a ∈ O a) (hd : A.PairwiseDisjoint O) :
    ∃ V : ι → Set X, (∀ a, IsOpen (V a)) ∧ (∀ a ∈ A, y a ∈ V a) ∧
      ∀ K : Set X, IsSigmaCompact K → K ∩ closure (y '' A) ⊆ y '' A →
        {a | a ∈ A ∧ (K ∩ V a).Nonempty}.Countable := by
  obtain ⟨V, hv, hmv, hf⟩ := shrink_marks ho hy hd
  refine ⟨V, hv, hmv, ?_⟩
  rintro _ ⟨K, hk, rfl⟩ hkm
  have ht (n : ℕ) := (hf (K n) (hk n)
    ((inter_subset_inter_left _ (Subset.refl _)).trans (show K n ∩ closure (y '' A) ⊆ y '' A from
      fun _ h ↦ hkm ⟨mem_iUnion.mpr ⟨n, h.1⟩, h.2⟩))).countable
  refine (countable_iUnion ht).mono ?_
  rintro a ⟨ha, x, hx, hvx⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  exact mem_iUnion.mpr ⟨n, ha, x, hn, hvx⟩

end TopologyByExample.CompactHausdorff
