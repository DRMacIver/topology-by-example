/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SparseTwin013

/-!
# `TopologyByExample.Spaces.FenceFanProperties`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.FenceFan
section _Consolidated_001

/-!
# A fan of infinite fences

Each arm is a sequence of isolated vertices with an edge point between each consecutive
pair. Every neighbourhood of the edge point includes both endpoints. A neighbourhood
of the common apex includes a uniform tail of every arm.

Continuous real functions agree at the two endpoints of every edge and hence on each
arm. Continuity at the apex gives the same value on all arms. Grouping the vertex
singletons, edge stars and tails by height gives a σ-locally finite basis. The isolated
vertices at height zero force every basis to have size greater than the continuum.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Spaces.FenceFan

/-- A common apex and one infinite fence for each subset of the reals. -/
inductive Space
  | apex
  | vertex (a : Set ℝ) (n : ℕ)
  | edge (a : Set ℝ) (n : ℕ)

open Space

/-- An edge point together with both endpoints. -/
def edgeStar (a : Set ℝ) (n : ℕ) : Set Space :=
  {edge a n, vertex a n, vertex a (n + 1)}

/-- A basic neighbourhood of the common apex. -/
def tail (n : ℕ) : Set Space :=
  {x | match x with
    | apex => True
    | vertex _ m | edge _ m => n ≤ m}

/-- A single arm without its limit point. -/
def arm (a : Set ℝ) : Set Space :=
  {x | match x with
    | apex => False
    | vertex b _ | edge b _ => b = a}

private theorem tail_antitone : Antitone tail := by
  intro m n h x hx
  cases x with
  | apex => trivial
  | vertex _ _ | edge _ _ => exact le_trans h hx

instance : TopologicalSpace Space where
  IsOpen U := (∀ a n, edge a n ∈ U → edgeStar a n ⊆ U) ∧
    (apex ∈ U → ∃ n, tail n ⊆ U)
  isOpen_univ := ⟨fun _ _ _ ↦ subset_univ _, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun a n h ↦ subset_inter (hu.1 a n h.1) (hv.1 a n h.2), fun h ↦ ?_⟩
    obtain ⟨m, hm⟩ := hu.2 h.1
    obtain ⟨n, hn⟩ := hv.2 h.2
    exact ⟨max m n, subset_inter ((tail_antitone (le_max_left m n)).trans hm)
      ((tail_antitone (le_max_right m n)).trans hn)⟩
  isOpen_sUnion S hS := by
    constructor
    · rintro a n ⟨U, hu, he⟩
      exact ((hS U hu).1 a n he).trans (subset_sUnion_of_mem hu)
    · rintro ⟨U, hu, hp⟩
      obtain ⟨n, hn⟩ := (hS U hu).2 hp
      exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

/-- Openness is determined by the stars at edge points and the tails at the apex. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ (∀ a n, edge a n ∈ U → edgeStar a n ⊆ U) ∧
      (apex ∈ U → ∃ n, tail n ⊆ U) := Iff.rfl

/-- All vertices are isolated. -/
theorem isOpen_vertex (a : Set ℝ) (n : ℕ) : IsOpen ({vertex a n} : Set Space) := by
  simp [isOpen_iff]

/-- The star of an edge is open. -/
theorem isOpen_edgeStar (a : Set ℝ) (n : ℕ) : IsOpen (edgeStar a n) := by
  refine isOpen_iff.mpr ⟨?_, by simp [edgeStar]⟩
  intro b m h
  obtain ⟨rfl, rfl⟩ : b = a ∧ m = n := by simpa [edgeStar] using h
  exact Subset.rfl

/-- The uniform tails are open. -/
theorem isOpen_tail (n : ℕ) : IsOpen (tail n) := by
  refine isOpen_iff.mpr ⟨?_, fun _ ↦ ⟨n, Subset.rfl⟩⟩
  intro a m h
  change n ≤ m at h
  rintro x (rfl | rfl | rfl)
  · exact h
  · exact h
  · exact Nat.le.step h

/-- Away from the apex each arm is open. -/
theorem isOpen_arm (a : Set ℝ) : IsOpen (arm a) := by
  refine isOpen_iff.mpr ⟨?_, fun h ↦ False.elim h⟩
  intro b m h
  rintro x (rfl | rfl | rfl) <;> exact h

/-- The basis elements starting at height `n`. -/
def layer (n : ℕ) : Set (Set Space) :=
  {U | U = tail n ∨ ∃ a, U = {vertex a n} ∨ U = edgeStar a n}

/-- The layers form a basis. -/
theorem basis : IsTopologicalBasis (⋃ n, layer n) := by
  apply isTopologicalBasis_of_isOpen_of_nhds
  · intro U hU
    obtain ⟨n, hn⟩ := mem_iUnion.mp hU
    rcases hn with rfl | ⟨a, rfl | rfl⟩
    · exact isOpen_tail n
    · exact isOpen_vertex a n
    · exact isOpen_edgeStar a n
  · intro x U hx hu
    cases x with
    | apex =>
      obtain ⟨n, hn⟩ := (isOpen_iff.mp hu).2 hx
      exact ⟨tail n, mem_iUnion.mpr ⟨n, Or.inl rfl⟩, trivial, hn⟩
    | vertex a n =>
      exact ⟨{vertex a n}, mem_iUnion.mpr ⟨n, Or.inr ⟨a, Or.inl rfl⟩⟩,
        mem_singleton _, singleton_subset_iff.mpr hx⟩
    | edge a n =>
      exact ⟨edgeStar a n, mem_iUnion.mpr ⟨n, Or.inr ⟨a, Or.inr rfl⟩⟩,
        mem_insert _ _, (isOpen_iff.mp hu).1 a n hx⟩

private theorem local_arm (n : ℕ) (x : Space) :
    ∃ U ∈ 𝓝 x, ∃ a : Set ℝ, ∀ b : Set ℝ, ∀ y ∈ edgeStar b n, y ∈ U → b = a := by
  cases x with
  | apex =>
    refine ⟨tail (n + 2), (isOpen_tail _).mem_nhds trivial, ∅, ?_⟩
    rintro b y (rfl | rfl | rfl) h
    · change n + 2 ≤ n at h
      omega
    · change n + 2 ≤ n at h
      omega
    · change n + 2 ≤ n + 1 at h
      omega
  | vertex a m | edge a m =>
    refine ⟨arm a, (isOpen_arm a).mem_nhds rfl, a, ?_⟩
    rintro b y (rfl | rfl | rfl) h <;> exact h

/-- A neighbourhood meets at most three members of a fixed layer. -/
theorem locallyFinite_layer (n : ℕ) :
    LocallyFinite (fun b : layer n ↦ (b : Set Space)) := by
  intro x
  obtain ⟨U, hu, a, ha⟩ := local_arm n x
  have hf : ({tail n, {vertex a n}, edgeStar a n} : Set (Set Space)).Finite :=
    ((finite_singleton _).insert _).insert _
  refine ⟨U, hu, (hf.preimage (Subtype.val_injective (p := (· ∈ layer n))).injOn).subset ?_⟩
  rintro ⟨B, hB⟩ ⟨y, hy, hyU⟩
  change B ∈ ({tail n, {vertex a n}, edgeStar a n} : Set (Set Space))
  change y ∈ B at hy
  rcases hB with rfl | ⟨b, rfl | rfl⟩
  · exact Or.inl rfl
  · have he := ha b y (by simp [mem_singleton_iff.mp hy, edgeStar]) hyU
    subst b
    exact Or.inr (Or.inl rfl)
  · have he := ha b y hy hyU
    subst b
    exact Or.inr (Or.inr rfl)

/-- The height decomposition is a σ-locally finite basis. -/
instance sigmaLocallyFiniteBase : SigmaLocallyFiniteBase Space :=
  ⟨⟨layer, basis, locallyFinite_layer⟩⟩

private theorem star_value (f : C(Space, ℝ)) (a : Set ℝ) (n : ℕ)
    {x : Space} (hx : x ∈ edgeStar a n) : f x = f (edge a n) := by
  have h : x ⤳ edge a n := specializes_iff_forall_open.mpr fun _ hu he ↦
    (isOpen_iff.mp hu).1 a n he hx
  exact (h.map f.continuous).eq

private theorem vertex_value (f : C(Space, ℝ)) (a : Set ℝ) (n : ℕ) :
    f (vertex a n) = f (vertex a 0) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h₁ : f (vertex a n) = f (edge a n) := star_value f a n (by simp [edgeStar])
    have h₂ : f (vertex a (n + 1)) = f (edge a n) := star_value f a n (by simp [edgeStar])
    exact h₂.trans (h₁.symm.trans ih)

/-- Every continuous real function takes its apex value everywhere. -/
theorem eq_apex (f : C(Space, ℝ)) (x : Space) : f x = f apex := by
  have h (a : Set ℝ) : f (vertex a 0) = f apex := by
    by_contra hn
    have ho : IsOpen (f ⁻¹' ({f (vertex a 0)} : Set ℝ)ᶜ) :=
      isClosed_singleton.isOpen_compl.preimage f.continuous
    obtain ⟨n, hsub⟩ := (isOpen_iff.mp ho).2 (Ne.symm hn)
    exact hsub (show vertex a n ∈ tail n from Nat.le_refl n) (vertex_value f a n)
  cases x with
  | apex => rfl
  | vertex a n => exact (vertex_value f a n).trans (h a)
  | edge a n =>
    have he : f (vertex a n) = f (edge a n) := star_value f a n (by simp [edgeStar])
    exact he.symm.trans ((vertex_value f a n).trans (h a))

/-- Continuity at the apex forces agreement between all arms. -/
instance stronglyConnectedSpace : StronglyConnectedSpace Space :=
  ⟨fun f x y ↦ (eq_apex f x).trans (eq_apex f y).symm⟩

/-- All continuous real functions on the fan are bounded. -/
theorem pseudocompactSpace : PseudocompactSpace Space := inferInstance

private theorem large_family {B : Set (Set Space)}
    (h : ∀ a : Set ℝ, {vertex a 0} ∈ B) : 𝔠 < #B := by
  let g : Set ℝ → B := fun a ↦ ⟨{vertex a 0}, h a⟩
  have hi : Function.Injective g := by
    intro a b hab
    have he : ({vertex a 0} : Set Space) = {vertex b 0} := congrArg Subtype.val hab
    simpa using he
  have hl : 𝔠 < #(Set ℝ) := by
    rw [mk_set, mk_real]
    exact cantor _
  exact hl.trans_le (mk_le_of_injective hi)

/-- The isolated vertices at height zero violate the countable chain condition. -/
theorem not_countableChainCondition :
    ¬(∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro h
  let B := range (fun a : Set ℝ ↦ ({vertex a 0} : Set Space))
  have hc : B.Countable := by
    apply h
    · rintro _ ⟨a, rfl⟩
      exact ⟨isOpen_vertex a 0, singleton_nonempty _⟩
    · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
      exact disjoint_singleton.mpr fun he ↦ hne (congrArg (fun x ↦ ({x} : Set Space)) he)
  exact (large_family (B := B) (fun a ↦ mem_range_self a)).not_ge
    (hc.le_aleph0.trans aleph0_le_continuum)

/-- Every basis must contain each isolated singleton. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  rintro ⟨B, hB, hle⟩
  refine (large_family (B := B) ?_).not_ge hle
  intro a
  obtain ⟨U, hu, hx, hs⟩ := hB.exists_subset_of_mem_open (mem_singleton _) (isOpen_vertex a 0)
  exact (Subset.antisymm hs (singleton_subset_iff.mpr hx)) ▸ hu

/-- The fan has no countable basis. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology Space :=
  fun _ ↦ not_weightAtMostContinuum CompactHausdorff.secondCountable_weightAtMostContinuum

end TopologyByExample.Spaces.FenceFan

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.FenceFanProperties
section _Consolidated_002

/-!
# Covering properties of the fan of fences

In a subspace, keep one member of the cover containing the apex if it is present.
For the points left uncovered use the vertex singletons and edge stars. Each point
belongs to only finitely many such stars. Away from the apex, finite neighbourhoods
turn this into local finiteness. At the apex, a sufficiently high tail misses all
the stars used in the refinement.

The edge points of any given height form an uncountable closed discrete set.
Such a set lies in every neighbourhood of the apex if the height is large enough.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Spaces.FenceFan

open Space

private def block : Space → Set Space
  | apex => ∅
  | vertex a n => {vertex a n}
  | edge a n => edgeStar a n

private theorem block_open (x : Space) : IsOpen (block x) := by
  cases x with
  | apex => exact isOpen_empty
  | vertex a n => exact isOpen_vertex a n
  | edge a n => exact isOpen_edgeStar a n

private theorem block_mem (x : Space) (hx : x ≠ apex) : x ∈ block x := by
  cases x with
  | apex => exact (hx rfl).elim
  | vertex _ _ => exact mem_singleton _
  | edge _ _ => exact mem_insert _ _

private theorem block_finite (x : Space) : (block x).Finite := by
  cases x with
  | apex => exact finite_empty
  | vertex _ _ => exact finite_singleton _
  | edge _ _ => exact ((finite_singleton _).insert _).insert _

private theorem block_point_finite (y : Space) : {x | y ∈ block x}.Finite := by
  let prev : Space → Space
    | vertex a n => edge a (n - 1)
    | x => x
  let nextEdge : Space → Space
    | vertex a n => edge a n
    | x => x
  have hf : ({y, prev y, nextEdge y} : Set Space).Finite :=
    ((finite_singleton _).insert _).insert _
  apply hf.subset
  intro x hx
  change y ∈ block x at hx
  cases x with
  | apex => exact False.elim hx
  | vertex a n => exact Or.inl (mem_singleton_iff.mp hx).symm
  | edge a n =>
    rcases hx with rfl | rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inr rfl)
    · exact Or.inr (Or.inl rfl)

private theorem block_tail {x y : Space} {n : ℕ}
    (hy : y ∈ block x) (ht : y ∈ tail (n + 1)) : x ∈ tail n := by
  cases x with
  | apex => trivial
  | vertex a m =>
    obtain rfl := mem_singleton_iff.mp hy
    exact le_trans (Nat.le_succ n) ht
  | edge a m =>
    rcases hy with rfl | rfl | rfl
    · exact le_trans (Nat.le_succ n) ht
    · exact le_trans (Nat.le_succ n) ht
    · exact Nat.le_of_succ_le_succ ht

private theorem refine_cover {S : Set Space} (u : S → Set S)
    (ho : ∀ x, IsOpen (u x)) (hc : ∀ x, x ∈ u x) :
    ∃ r : S → Set S, (∀ x, IsOpen (r x)) ∧ (⋃ x, r x) = univ ∧
      LocallyFinite r ∧ ∀ x, r x ⊆ u x := by
  classical
  let A := {x : S | ∃ p : S, p.val = apex ∧ x ∈ u p}
  let r (x : S) : Set S :=
    if x.val = apex then u x else
      if x ∈ A then ∅ else u x ∩ Subtype.val ⁻¹' block x.val
  have hsmall (x : S) (hx : x.val ≠ apex) (y : S) (hy : y ∈ r x) :
      x ∉ A ∧ y.val ∈ block x.val := by
    by_cases ha : x ∈ A
    · simp [r, hx, ha] at hy
    · rw [show r x = u x ∩ Subtype.val ⁻¹' block x.val by simp [r, hx, ha]] at hy
      exact ⟨ha, hy.2⟩
  have hfin (y : S) : {x : S | y ∈ r x}.Finite := by
    have hf : (Subtype.val ⁻¹' insert apex {x | y.val ∈ block x} : Set S).Finite :=
      ((block_point_finite y.val).insert apex).preimage Subtype.val_injective.injOn
    refine hf.subset fun x hx ↦ ?_
    by_cases he : x.val = apex
    · exact Or.inl he
    · exact Or.inr (hsmall x he y hx).2
  refine ⟨r, ?_, ?_, ?_, ?_⟩
  · intro x
    unfold r
    split
    · exact ho x
    split
    · exact isOpen_empty
    · exact (ho x).inter ((block_open _).preimage continuous_subtypeVal)
  · apply iUnion_eq_univ_iff.mpr
    intro x
    by_cases ha : x ∈ A
    · obtain ⟨p, hp, hxp⟩ := ha
      exact ⟨p, by simpa [r, hp] using hxp⟩
    · have hx : x.val ≠ apex := fun h ↦ ha ⟨x, h, hc x⟩
      refine ⟨x, ?_⟩
      rw [show r x = u x ∩ Subtype.val ⁻¹' block x.val by simp [r, hx, ha]]
      exact ⟨hc x, block_mem _ hx⟩
  · intro p
    by_cases hp : p.val = apex
    · obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (ho p)
      have hV : apex ∈ V := by
        rw [← hp]
        exact (show p ∈ Subtype.val ⁻¹' V by rw [he]; exact hc p)
      obtain ⟨n, hn⟩ := (isOpen_iff.mp hv).2 hV
      have hpt : p ∈ (Subtype.val ⁻¹' tail (n + 1) : Set S) := by
        change p.val ∈ tail (n + 1)
        rw [hp]
        trivial
      refine ⟨_, ((isOpen_tail (n + 1)).preimage continuous_subtypeVal).mem_nhds hpt,
        (finite_singleton p).subset ?_⟩
      rintro x ⟨y, hy, hyt⟩
      by_cases hx : x.val = apex
      · exact mem_singleton_iff.mpr (Subtype.ext (hx.trans hp.symm))
      obtain ⟨ha, hb⟩ := hsmall x hx y hy
      exfalso
      apply ha
      refine ⟨p, hp, ?_⟩
      rw [← he]
      exact hn (block_tail hb hyt)
    · let U : Set S := Subtype.val ⁻¹' block p.val
      have hu : IsOpen U := (block_open _).preimage continuous_subtypeVal
      have hf : U.Finite := (block_finite _).preimage Subtype.val_injective.injOn
      have hf' : (⋃ y ∈ U, {x : S | y ∈ r x}).Finite := hf.biUnion fun y _ ↦ hfin y
      refine ⟨U, hu.mem_nhds (block_mem _ hp), hf'.subset ?_⟩
      rintro x ⟨y, hy, hyu⟩
      exact mem_biUnion hyu hy
  · intro x
    unfold r
    split
    · exact Subset.rfl
    split
    · exact empty_subset _
    · exact inter_subset_left

/-- Every subspace of the fan admits locally finite refinements of open covers. -/
public instance hereditarilyParacompactSpace : HereditarilyParacompactSpace Space where
  out S := by
    constructor
    intro ι s ho hc
    choose i hi using iUnion_eq_univ_iff.mp hc
    obtain ⟨r, hr, hcov, hf, hsub⟩ := refine_cover (fun x ↦ s (i x)) (fun _ ↦ ho _) hi
    exact ⟨S, r, hr, hcov, hf, fun x ↦ ⟨i x, hsub x⟩⟩

/-- In particular, the fan itself is paracompact. -/
public theorem paracompactSpace : ParacompactSpace Space :=
  CompactHausdorff.hereditarilyParacompact_paracompact

private def row (n : ℕ) : Set Space := range (fun a : ℝ ↦ edge {a} n)

private theorem row_uncountable (n : ℕ) : ¬(row n).Countable := by
  intro hc
  have hi : Function.Injective (fun a : ℝ ↦ edge {a} n) := by
    intro a b h
    simpa using h
  apply not_countable_univ (α := ℝ)
  apply countable_of_injective_of_countable_image hi.injOn
  simpa only [image_univ, row] using hc

private theorem row_no_accPt (n : ℕ) (x : Space) : ¬AccPt x (𝓟 (row n)) := by
  intro h
  cases x with
  | apex =>
    obtain ⟨_, ⟨hy, a, rfl⟩, -⟩ := accPt_iff_nhds.mp h _
      ((isOpen_tail (n + 1)).mem_nhds trivial)
    exact Nat.not_succ_le_self n hy
  | vertex a m =>
    obtain ⟨y, ⟨hy, -⟩, hne⟩ := accPt_iff_nhds.mp h _
      ((isOpen_vertex a m).mem_nhds (mem_singleton _))
    exact hne (mem_singleton_iff.mp hy)
  | edge a m =>
    obtain ⟨_, ⟨hy, b, rfl⟩, hne⟩ := accPt_iff_nhds.mp h _
      ((isOpen_edgeStar a m).mem_nhds (mem_insert _ _))
    rcases hy with he | he | he
    · exact hne he
    · cases he
    · cases he

/-- An uncountable row without accumulation points rules out the Lindelöf property. -/
public theorem not_lindelofSpace : ¬LindelofSpace Space := by
  intro h
  obtain ⟨x, hx⟩ := countableExtent_of_lindelofSpace _ (row_uncountable 0)
  exact row_no_accPt 0 x hx

/-- The fan cannot be covered by countably many compact sets. -/
public theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space :=
  fun _ ↦ not_lindelofSpace inferInstance

/-- Every apex neighbourhood contains an infinite row without accumulation points. -/
public theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace Space := by
  intro h
  obtain ⟨K, hk, hp⟩ := exists_compact_mem_nhds apex
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hp
  obtain ⟨n, hn⟩ := (isOpen_iff.mp ho).2 hx
  have hi : (row n).Infinite := fun hf ↦ row_uncountable n hf.countable
  have hsub : row n ⊆ K := by
    rintro _ ⟨a, rfl⟩
    exact hu (hn (Nat.le_refl n))
  obtain ⟨x, -, hacc⟩ := hi.exists_accPt_of_subset_isCompact hk hsub
  exact row_no_accPt n x hacc

/-- No open neighbourhood of the apex has compact closure. -/
public theorem not_locallyRelativelyCompactSpace : ¬LocallyRelativelyCompactSpace Space :=
  fun _ ↦ not_weaklyLocallyCompactSpace inferInstance

/-- The height-zero row witnesses failure of limit point compactness. -/
public theorem not_limitPointCompact :
    ¬(∀ s : Set Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  obtain ⟨x, hx⟩ := h (row 0) (fun hf ↦ row_uncountable 0 hf.countable)
  exact row_no_accPt 0 x hx

/-- The fan fails countable compactness. -/
public theorem not_countablyCompactSpace : ¬CountablyCompactSpace Space := by
  intro h
  refine not_limitPointCompact fun s hs ↦ ?_
  obtain ⟨x, -, hx⟩ := h.isCountablyCompact_univ.exists_accPt_of_infinite (subset_univ s) hs
  exact ⟨x, hx⟩

/-- Sequential compactness would imply countable compactness. -/
public theorem not_seqCompactSpace : ¬SeqCompactSpace Space :=
  fun _ ↦ not_countablyCompactSpace inferInstance

/-- Compactness would imply countable compactness. -/
public theorem not_compactSpace : ¬CompactSpace Space :=
  fun _ ↦ not_countablyCompactSpace inferInstance

end TopologyByExample.Spaces.FenceFan

end _Consolidated_002
