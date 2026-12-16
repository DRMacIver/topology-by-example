/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Pairing
public import Mathlib.Order.Zorn
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Theorems.OnePointTightness
public import TopologyByExample.Theorems.WeakConvergence

/-!
# `TopologyByExample.Spaces.InjectiveMADCompact`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.InjectiveMAD
section _Consolidated_001

/-!
# A sequential countably compact space with injectively labelled almost disjoint blocks

On a set of cardinality continuum, choose a maximal almost disjoint family of countably
infinite blocks. Assign distinct labels in the underlying set to all blocks. Take the finest
topology making each block converge to its label along the cofinite filter.

Injectivity makes the space locally countable. Compact sets therefore meet only finitely
many blocks infinitely often, by a diagonal argument. This gives a countable test for
compactness of closures, although some points have no compact neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.InjectiveMAD

/-- A carrier of size continuum. -/
@[ext]
structure Space where
  /-- The subset of the naturals coding a point. -/
  bits : Set ℕ

private theorem uncountable_univ : ¬(univ : Set Space).Countable := by
  intro h
  obtain ⟨f, hf⟩ := h.exists_eq_range ⟨⟨∅⟩, trivial⟩
  apply Function.cantor_surjective (Space.bits ∘ f)
  intro s
  obtain ⟨n, hn⟩ := hf ▸ (mem_univ (Space.mk s) : Space.mk s ∈ univ)
  exact ⟨n, congrArg Space.bits hn⟩

/-- Almost disjoint families of countably infinite subsets of the carrier. -/
def AlmostDisjoint (F : Set (Set Space)) : Prop :=
  (∀ A ∈ F, A.Countable ∧ A.Infinite) ∧ F.Pairwise (fun A B ↦ (A ∩ B).Finite)

/-- Zorn’s lemma provides a maximal family. -/
theorem exists_family : ∃ F, Maximal AlmostDisjoint F := by
  refine zorn_subset {F | AlmostDisjoint F} ?_
  intro c hc hch
  refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
  · rintro A ⟨s, hs, hAs⟩
    exact (hc hs).1 A hAs
  · rintro A ⟨s, hs, hAs⟩ B ⟨t, ht, hBt⟩ hne
    rcases hch.total hs ht with h | h
    · exact (hc ht).2 (h hAs) hBt hne
    · exact (hc hs).2 hAs (h hBt) hne

/-- Fix a maximal family. -/
def family := exists_family.choose

/-- A block of the family. -/
abbrev Block := ↥family

/-- Every block is countable. -/
theorem countable_block (A : Block) : A.val.Countable :=
  (exists_family.choose_spec.1.1 _ A.property).1

/-- Every block is infinite. -/
theorem infinite_block (A : Block) : A.val.Infinite :=
  (exists_family.choose_spec.1.1 _ A.property).2

/-- Distinct blocks meet in only finitely many points. -/
theorem finite_inter {A B : Block} (h : A ≠ B) : (A.val ∩ B.val).Finite :=
  exists_family.choose_spec.1.2 A.property B.property (mt Subtype.ext h)

/-- Every infinite set meets some block in infinitely many points. -/
theorem meets_infinite {s : Set Space} (hs : s.Infinite) :
    ∃ A : Block, (A.val ∩ s).Infinite := by
  obtain ⟨t, hts, htc, hti⟩ := hs.exists_subset_countable_infinite
  by_contra! hn
  have ht (A : Set Space) (ha : A ∈ family) : (A ∩ t).Finite :=
    (hn ⟨A, ha⟩).subset (inter_subset_inter_right _ hts)
  have h : AlmostDisjoint (insert t family) := by
    constructor
    · rintro A (rfl | ha)
      · exact ⟨htc, hti⟩
      exact exists_family.choose_spec.1.1 A ha
    · rintro A (rfl | ha) B (rfl | hb) hne
      · exact (hne rfl).elim
      · rw [inter_comm]; exact ht B hb
      · exact ht A ha
      exact exists_family.choose_spec.1.2 ha hb hne
  have hm : t ∈ family := exists_family.choose_spec.2 h (subset_insert _ _) (mem_insert _ _)
  exact hti (by simpa using ht t hm)

private theorem infinite_blocks : (univ : Set Block).Infinite := by
  intro h
  have hc : (⋃ A : Block, A.val).Countable := by
    have : Finite Block := finite_univ_iff.mp h
    exact countable_iUnion countable_block
  have he : (⋃ A : Block, A.val)ᶜ.Finite := by
    by_contra! hi
    obtain ⟨A, hA⟩ := meets_infinite hi
    exact hA (finite_empty.subset fun x hx ↦ hx.2 (mem_iUnion.mpr ⟨A, hx.1⟩))
  exact uncountable_univ (by simpa only [union_compl_self] using hc.union he.countable)

/-- Enumerate the members of a block. -/
def enumerate (A : Block) : ℕ → Space :=
  ((countable_block A).exists_eq_range (infinite_block A).nonempty).choose

private theorem range_enumerate (A : Block) : range (enumerate A) = A.val :=
  ((countable_block A).exists_eq_range (infinite_block A).nonempty).choose_spec.symm

/-- Encode the sequence enumerating a block as a single point. -/
def label (A : Block) : Space :=
  ⟨{n | n.unpair.2 ∈ (enumerate A n.unpair.1).bits}⟩

/-- Different blocks have different labels. -/
theorem label_injective : Function.Injective label := by
  intro A B h
  have he : enumerate A = enumerate B := by
    funext i
    ext j
    have hm := Set.ext_iff.mp (congrArg Space.bits h) (Nat.pair i j)
    simpa [label] using hm
  exact Subtype.ext (by rw [← range_enumerate, ← range_enumerate, he])

/-- An open set containing a label contains all but finitely many points of its block. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ A : Block, label A ∈ U → (A.val \ U).Finite
  isOpen_univ _ _ := by simp
  isOpen_inter U V hu hv A hx := by
    refine ((hu A hx.1).union (hv A hx.2)).subset ?_
    exact fun _ h ↦ (not_and_or.mp h.2).imp (And.intro h.1) (And.intro h.1)
  isOpen_sUnion S h A ha := by
    obtain ⟨U, hu, hx⟩ := ha
    exact (h U hu A hx).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

instance : T1Space Space where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro A _
    exact (finite_singleton x).subset fun _ h ↦ not_not.mp h.2

/-- Infinite intersections with a block force its label into the closure. -/
theorem label_accPt {s : Set Space} {A : Block} (h : (A.val ∩ s).Infinite) :
    AccPt (label A) (𝓟 s) := by
  apply accPt_iff_nhds.mpr
  intro U hu
  obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨y, hy, hn⟩ := h.exists_notMem_finite ((hv A hx).insert (label A))
  exact ⟨y, ⟨hvu (by_contra fun h' ↦ hn (Or.inr ⟨hy.1, h'⟩)), hy.2⟩, fun he ↦ hn (Or.inl he)⟩

instance instCountablyCompactSpace : CountablyCompactSpace Space where
  isCountablyCompact_univ := by
    apply isCountablyCompact_iff_infinite_subset_has_accPt.mpr
    intro s _ hs
    obtain ⟨A, ha⟩ := meets_infinite hs
    exact ⟨_, mem_univ _, label_accPt ha⟩

/-- The cofinite filter on each block converges to its label. -/
theorem tendsto_block (A : Block) :
    Tendsto (Subtype.val : A.val → Space) cofinite (𝓝 (label A)) := by
  intro U hu
  obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  refine ((hv A hx).preimage Subtype.val_injective.injOn).subset ?_
  exact fun x hn ↦ ⟨x.property, fun h ↦ hn (hvu h)⟩

/-- Completed blocks are compact. -/
theorem compact_block (A : Block) : IsCompact (insert (label A) A.val) := by
  simpa using (tendsto_block A).isCompact_insert_range_of_cofinite

/-- A sequentially closed set includes the labels of every block it meets infinitely often. -/
instance instSequentialSpace : SequentialSpace Space where
  isClosed_of_seq s hs := by
    apply isOpen_compl_iff.mp
    intro A ha
    by_contra! hi
    let e := hi.natEmbedding
    let g (n : ℕ) : A.val := ⟨(e n).val, (e n).property.1⟩
    have hg : Function.Injective g := fun _ _ h ↦
      e.injective (Subtype.ext (congrArg (fun y : A.val ↦ y.val) h))
    apply ha
    exact hs (fun n ↦ not_not.mp (e n).property.2)
      ((tendsto_block A).comp (hg.tendsto_cofinite.mono_left atTop_le_cofinite))

/-- Every subset of a block is closed after adjoining the assigned label. -/
theorem closed_insert_label {A : Block} {s : Set Space} (hs : s ⊆ A.val) :
    IsClosed (insert (label A) s) := by
  apply isOpen_compl_iff.mp
  intro B hb
  have he : B ≠ A := fun h ↦ hb (Or.inl (congrArg label h))
  refine ((finite_inter he).insert (label A)).subset ?_
  intro x hx
  exact (not_not.mp hx.2).imp id fun h ↦ ⟨hx.1, hs h⟩

private theorem limit_eq_label {u : ℕ → Space} {x : Space} (hu : Tendsto u atTop (𝓝 x))
    {A : Block} (h : (A.val ∩ range u).Infinite) : x = label A := by
  by_contra hn
  have hc := closed_insert_label (A := A) (show A.val \ {x} ⊆ A.val from sdiff_subset)
  have hx : x ∉ insert (label A) (A.val \ {x}) := fun h ↦ h.elim hn fun h ↦ h.2 rfl
  obtain ⟨n, hₙ⟩ := eventually_atTop.mp (hu (hc.isOpen_compl.mem_nhds hx))
  apply h
  refine (((finite_Iio n).image u).insert x).subset ?_
  rintro _ ⟨ha, i, rfl⟩
  by_cases hi : i < n
  · exact Or.inr (mem_image_of_mem u hi)
  exact Or.inl (by_contra fun he ↦ hₙ i (not_lt.mp hi) (Or.inr ⟨ha, he⟩))

instance : UniqueSequentialLimitsSpace Space where
  eq_of_tendsto {u x y} hx hy := by
    by_cases h : (range u).Finite
    · have hne (z : Space) (hz : Tendsto u atTop (𝓝 z)) : ∀ᶠ i in atTop, u i = z := by
        have hc := (h.subset (show range u \ {z} ⊆ range u from sdiff_subset)).isClosed
        filter_upwards [hz (hc.isOpen_compl.mem_nhds (show z ∉ range u \ {z} from fun h ↦ h.2 rfl))]
          with i hi
        exact by_contra fun hn ↦ hi ⟨mem_range_self i, hn⟩
      obtain ⟨_, h₁, h₂⟩ := ((hne x hx).and (hne y hy)).exists
      exact h₁.symm.trans h₂
    obtain ⟨A, hA⟩ := meets_infinite h
    exact (limit_eq_label hx hA).trans (limit_eq_label hy hA).symm

instance instKCSpace : KCSpace Space := kcSpace_of_sequentialSpace_uniqueSequentialLimitsSpace

private def expand (s : Set Space) : Set Space :=
  s ∪ ⋃ A ∈ label ⁻¹' s, A.val

private theorem countable_expand {s : Set Space} (hs : s.Countable) : (expand s).Countable :=
  hs.union ((hs.preimage label_injective).biUnion fun A _ ↦ countable_block A)

/-- Starting with a singleton, repeatedly add all blocks whose labels have been reached. -/
theorem countable_open (x : Space) : ∃ U : Set Space, IsOpen U ∧ x ∈ U ∧ U.Countable := by
  let T : ℕ → Set Space := Nat.rec {x} (fun _ ↦ expand)
  refine ⟨⋃ n, T n, ?_, mem_iUnion.mpr ⟨0, rfl⟩, countable_iUnion ?_⟩
  · intro A ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    refine finite_empty.subset fun y hy ↦ ?_
    exact hy.2 (mem_iUnion.mpr ⟨n + 1, Or.inr (mem_biUnion (x := A) hn hy.1)⟩)
  · intro n
    induction n with
    | zero => exact countable_singleton _
    | succ n ih => exact countable_expand ih

/-- Compact sets have finite covers by countable open sets. -/
theorem countable_of_compact {s : Set Space} (hs : IsCompact s) : s.Countable := by
  choose U ho hm hc using countable_open
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover U ho (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  exact (t.finite_toSet.countable.biUnion (fun x _ ↦ hc x)).mono ht

/-- The uncountable carrier cannot be compact. -/
theorem not_compactSpace : ¬ CompactSpace Space :=
  fun h ↦ uncountable_univ (countable_of_compact h.isCompact_univ)

/-- The blocks meeting the given set infinitely often. -/
def support (s : Set Space) : Set Block := {A | (A.val ∩ s).Infinite}

/-- Diagonalisation against a putative countably infinite list of supporting blocks. -/
theorem finite_support_of_countable {s : Set Space} (h : (support s).Countable) :
    (support s).Finite := by
  by_contra! hi
  have : Countable (support s) := h.to_subtype
  have : Infinite (support s) := hi.to_subtype
  let e := Classical.choice (inferInstance : Nonempty (ℕ ≃ ↥(support s)))
  let A (n : ℕ) := (e n).val
  have hiA : Function.Injective A := Subtype.val_injective.comp e.injective
  have step (n : ℕ) : ∃ x ∈ (A n).val ∩ s, ∀ m < n, x ∉ (A m).val := by
    have hf : (⋃ m ∈ Iio n, (A n).val ∩ (A m).val).Finite :=
      (finite_Iio n).biUnion fun m hm ↦ finite_inter (hiA.ne (show m < n from hm).ne')
    obtain ⟨x, hx, hn⟩ := (show ((A n).val ∩ s).Infinite from
      (e n).property).exists_notMem_finite hf
    exact ⟨x, hx, fun m hm hy ↦ hn (mem_biUnion hm ⟨hx.1, hy⟩)⟩
  choose u hu hne using step
  have huinj : Function.Injective u := by
    intro i j he
    rcases lt_trichotomy i j with hlt | heq | hgt
    · exact (hne j i hlt (he ▸ (hu i).1)).elim
    · exact heq
    exact (hne i j hgt (he.symm ▸ (hu j).1)).elim
  obtain ⟨B, hb⟩ := meets_infinite (infinite_range_of_injective huinj)
  have hb' : B ∈ support s :=
    hb.mono (inter_subset_inter_right _ (range_subset_iff.mpr fun n ↦ (hu n).2))
  obtain ⟨n, hn⟩ := e.surjective ⟨B, hb'⟩
  have he : A n = B := congrArg Subtype.val hn
  apply hb
  refine ((finite_Iic n).image u).subset ?_
  rintro _ ⟨ha, i, rfl⟩
  exact mem_image_of_mem _ (show i ≤ n from le_of_not_gt fun hi ↦ hne i n hi (he.symm ▸ ha))

/-- A compact set contains the labels of its supporting blocks, so there are at most
countably many and hence only finitely many. -/
theorem finite_support_of_compact {s : Set Space} (hs : IsCompact s) : (support s).Finite := by
  apply finite_support_of_countable
  refine ((countable_of_compact hs).preimage label_injective).mono fun A ha ↦ ?_
  exact isClosed_iff_accPt.mp (KCSpace.isClosed_of_isCompact _ hs) _ (label_accPt ha)

/-- A set with finite support lies in a compact set formed by finitely many completed
blocks and finitely many extra points. -/
theorem compact_closure_of_finite_support {s : Set Space} (h : (support s).Finite) :
    IsCompact (closure s) := by
  let K := ⋃ A ∈ support s, insert (label A) A.val
  have hk : IsCompact K := h.isCompact_biUnion fun A _ ↦ compact_block A
  have hf : (s \ K).Finite := by
    by_contra! hi
    obtain ⟨A, ha⟩ := meets_infinite hi
    have hA : A ∈ support s := ha.mono (inter_subset_inter_right _ sdiff_subset)
    exact ha (finite_empty.subset fun _ hx ↦ hx.2.2 (mem_biUnion hA (Or.inr hx.1)))
  have hc := hk.union hf.isCompact
  exact hc.of_isClosed_subset isClosed_closure (closure_minimal
    (fun _ hx ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨hx, hn⟩)
    (KCSpace.isClosed_of_isCompact _ hc))

/-- If the closure fails to be compact, countably many supporting blocks already witness it. -/
theorem compact_closure_of_countable (s : Set Space)
    (h : ∀ C ⊆ s, C.Countable → IsCompact (closure C)) : IsCompact (closure s) := by
  apply compact_closure_of_finite_support
  by_contra! hi
  obtain ⟨T, hT, htc, hti⟩ := hi.exists_subset_countable_infinite
  let C := ⋃ A ∈ T, A.val ∩ s
  have hs : C ⊆ s := iUnion₂_subset fun _ _ ↦ inter_subset_right
  have hc : C.Countable := htc.biUnion fun A _ ↦ (countable_block A).mono inter_subset_left
  apply hti
  refine (finite_support_of_compact (h C hs hc)).subset fun A ha ↦ ?_
  refine (show (A.val ∩ s).Infinite from hT ha).mono ?_
  exact fun x hx ↦ ⟨hx.1, subset_closure (mem_biUnion ha hx)⟩

/-- Some block meets the labels infinitely often. A neighbourhood of its label contains
infinitely many labels, so has infinite support. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Space := by
  intro h
  have hl : (range label).Infinite := by
    simpa only [image_univ] using infinite_blocks.image label_injective.injOn
  obtain ⟨A, ha⟩ := meets_infinite hl
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds (label A)
  obtain ⟨U, hu, ho, hm⟩ := mem_nhds_iff.mp hn
  apply ha
  refine ((ho A hm).union ((finite_support_of_compact hk).image label)).subset ?_
  rintro _ ⟨hx, B, rfl⟩
  by_cases hb : label B ∈ U
  · right
    refine ⟨B, ?_, rfl⟩
    apply ((infinite_block B).sdiff (ho B hb)).mono
    exact fun _ hy ↦ ⟨hy.1, hu (by_contra fun hn ↦ hy.2 ⟨hy.1, hn⟩)⟩
  exact Or.inl ⟨hx, hb⟩

end TopologyByExample.InjectiveMAD

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.InjectiveMADCompact
section _Consolidated_002

/-!
# A countably tight nonsequential compact KC space

The injective labelling gives a countable test for compactness of closures.
Hence the compactification has countable tightness even at infinity. No
sequence of old points converges to infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
namespace TopologyByExample.InjectiveMAD

/-- The one-point compactification of the injectively labelled space. -/
abbrev Compactification := OnePoint Space

theorem compactSpace : CompactSpace Compactification := inferInstance

theorem kcSpace : KCSpace Compactification :=
  kcSpace_onePoint_of_compactlyGeneratedSpace

theorem not_t2Space : ¬T2Space Compactification :=
  fun _ ↦ not_weaklyLocallyCompactSpace weaklyLocallyCompactSpace_of_t2Space_onePoint

theorem countablyTightSpace : CountablyTightSpace Compactification := by
  have : CountablyTightSpace Space := CompactHausdorff.sequential_countablyTight
  exact countablyTightSpace_onePoint_iff.mpr compact_closure_of_countable

theorem not_sequentialSpace : ¬SequentialSpace Compactification :=
  not_sequentialSpace_onePoint_of_seqCompactSpace not_compactSpace

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace Compactification := by
  intro h
  have : SequentiallyDiscreteSpace Space := by
    refine ⟨fun u x hu ↦ ?_⟩
    exact (h.eventually_eq_of_tendsto _ _
      ((OnePoint.continuous_coe.tendsto x).comp hu)).mono
      fun _ he ↦ OnePoint.coe_injective he
  have : Finite Space := SequentiallyDiscreteSpace.finite
  exact not_compactSpace inferInstance

end TopologyByExample.InjectiveMAD

end
end _Consolidated_002
