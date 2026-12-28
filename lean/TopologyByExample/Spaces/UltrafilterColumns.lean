/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.WeaklyLindelof
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Spectral.Prespectral
import TopologyByExample.Spaces.StoneCechNaturals
import Mathlib.Topology.Separation.DisjointCover

/-!
# Rows and columns in an ultrafilter space

The compact clopen rows have dense union. Away from them the compact clopen
columns are disjoint. Refining the cover by rows and columns can only remove
finitely many initial rows from each column. The full columns retain uncountable
multiplicity, while the sparse columns have countable multiplicity and retain
infinite multiplicity somewhere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterColumns

/-- Infinite binary sequences, used as labels of the columns. -/
abbrev Label := ℕ → Bool

/-- A row number, a centre and a sequence of labels. -/
abbrev Node := ℕ × Label × (ℕ → Label)

/-- In the sparse variant, a label differing from the centre at some bit
must already have appeared in the sequence by that bit. Both variants
reserve the constant sequence at the centre for the centre itself. -/
def active (sparse : Bool) (d : Node) (a : Label) : Prop :=
  (∀ k < d.1, a k = d.2.1 k) ∧
    (sparse = true ∨ d.2.2 = (fun _ ↦ d.2.1) →
      ∀ k, a k ≠ d.2.1 k → ∃ i ≤ k, d.2.2 i = a)

/-- A block is either a row or a column. -/
def raw (sparse : Bool) : ℕ ⊕ Label → Set Node
  | .inl n => {d | d.1 = n}
  | .inr a => {d | active sparse d a}

/-- The open subspace of ultrafilters containing at least one block. -/
def domain (sparse : Bool) : Set (Ultrafilter Node) := {u | ∃ i, raw sparse i ∈ u}

/-- Full columns for `false`, sparse columns for `true`. -/
abbrev Space (sparse : Bool) := ↥(domain sparse)

/-- The compact open subset determined by a block. -/
def block (s : Bool) (i : ℕ ⊕ Label) : Set (Space s) := {u | raw s i ∈ u.val}

private def point (s : Bool) (d : Node) : Space s :=
  ⟨pure d, .intro (.inl d.1) (Ultrafilter.mem_pure.mpr rfl)⟩

instance (s : Bool) : Nonempty (Space s) := ⟨point s default⟩

private theorem open_domain (s : Bool) : IsOpen (domain s) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro u ⟨i, hi⟩
  exact ⟨_, fun _ h ↦ ⟨i, h⟩, ultrafilter_isOpen_basic (raw s i), hi⟩

/-- Each block determines a clopen subset. -/
theorem clopen_block (s : Bool) (i : ℕ ⊕ Label) : IsClopen (block s i) :=
  ⟨(ultrafilter_isClosed_basic (raw s i)).preimage continuous_subtypeVal,
    (ultrafilter_isOpen_basic (raw s i)).preimage continuous_subtypeVal⟩

/-- The whole clopen subset corresponding to a block is present in the subspace. -/
theorem compact_block (s : Bool) (i : ℕ ⊕ Label) : IsCompact (block s i) := by
  apply IsEmbedding.subtypeVal.isCompact_iff.mpr
  have eq : Subtype.val '' block s i = {u : Ultrafilter Node | raw s i ∈ u} :=
    Subset.antisymm (by rintro _ ⟨x, hx, rfl⟩; exact hx)
      (fun u hu ↦ ⟨⟨u, i, hu⟩, hu, rfl⟩)
  rw [eq]
  exact (ultrafilter_isClosed_basic _).isCompact

/-- Open subspaces of the ultrafilter space have open closures of open sets. -/
theorem extremallyDisconnected (s : Bool) : ExtremallyDisconnected (Space s) where
  open_closure _ ho := by
    have := extremallyDisconnected_ultrafilter Node
    have he := (open_domain s).isOpenEmbedding_subtypeVal
    rw [he.isInducing.closure_eq_preimage_closure_image]
    exact (ExtremallyDisconnected.open_closure _ (he.isOpenMap _ ho)).preimage he.continuous

/-- Neighbourhoods refine to clopens inside a compact block. -/
theorem prespectral (s : Bool) : PrespectralSpace (Space s) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
  intro x U hx ho
  obtain ⟨i, hi⟩ := x.property
  have he := (open_domain s).isOpenEmbedding_subtypeVal
  obtain ⟨V, hv, hxv, hs⟩ := exists_isClopen_mem_of_isOpen
    (he.isOpenMap _ (ho.inter (clopen_block s i).isOpen))
    (mem_image_of_mem _ (show x ∈ U ∩ block s i from ⟨hx, hi⟩))
  have hm : Subtype.val ⁻¹' V ⊆ U ∩ block s i := by
    intro y hy
    obtain ⟨z, hz, h⟩ := hs hy
    exact Subtype.ext h ▸ hz
  exact ⟨_, ⟨hv.isOpen.preimage he.continuous,
    (compact_block s i).of_isClosed_subset (hv.isClosed.preimage he.continuous)
      (hm.trans inter_subset_right)⟩, hxv, hm.trans inter_subset_left⟩

private theorem dense_points (s : Bool) : DenseRange (point s) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨x, hx⟩
  have he := (open_domain s).isOpenEmbedding_subtypeVal
  obtain ⟨_, ⟨y, hy, heq⟩, d, rfl⟩ := Dense.inter_open_nonempty denseRange_pure _
    (he.isOpenMap _ ho) ⟨_, x, hx, rfl⟩
  exact ⟨y, hy, d, Subtype.ext heq.symm⟩

/-- The union of the countably many compact rows is dense. -/
theorem weaklyLindelof (s : Bool) : WeaklyLindelofSpace (Space s) := by
  classical
  constructor
  intro U ho hc
  choose F hF hf hsub using fun n : ℕ ↦
    (compact_block s (.inl n)).elim_finite_subcover_image (b := U) (c := id) ho
      (by simp only [id, ← sUnion_eq_biUnion, hc, subset_univ])
  refine ⟨⋃ n, F n, iUnion_subset hF, countable_iUnion (fun n ↦ (hf n).countable),
    Dense.mono ?_ (dense_points s)⟩
  rintro _ ⟨d, rfl⟩
  obtain ⟨u, hu, hm⟩ := mem_iUnion₂.mp
    (hsub d.1 (show point s d ∈ block s (.inl d.1) from Ultrafilter.mem_pure.mpr rfl))
  exact mem_sUnion.mpr ⟨u, mem_iUnion.mpr ⟨_, hu⟩, hm⟩

private theorem column_unique {s : Bool} (u : Space s)
    (hu : ∀ n, u ∉ block s (.inl n)) {a b : Label} (ha : u ∈ block s (.inr a))
    (hb : u ∈ block s (.inr b)) : a = b := by
  funext k
  by_contra hne
  have hm : (⋃ n ∈ Iic k, raw s (.inl n)) ∈ u.val := by
    refine mem_of_superset (inter_mem ha hb) fun d hd ↦ ?_
    exact mem_iUnion₂.mpr ⟨d.1, le_of_not_gt fun h ↦
      hne ((hd.1.1 k h).trans (hd.2.1 k h).symm), rfl⟩
  obtain ⟨n, -, hn⟩ := (Ultrafilter.finite_biUnion_mem_iff (finite_Iic k)).mp hm
  exact hu n hn

private theorem countable_columns (u : Space true) :
    {a | u ∈ block true (.inr a)}.Countable := by
  let E (i : ℕ) := {a : Label | {d : Node | d.2.2 i = a} ∈ u.val}
  have he (i : ℕ) : (E i).Subsingleton := by
    intro a ha b hb
    obtain ⟨d, hd, hd'⟩ := Filter.nonempty_of_mem (inter_mem ha hb)
    exact hd.symm.trans hd'
  have hcount : (⋃ i, E i).Countable := countable_iUnion fun i ↦ (he i).countable
  let S := {a | u ∈ block true (.inr a)} \ ⋃ i, E i
  have hbit {a} (ha : a ∈ S) (k : ℕ) : {d : Node | a k = d.2.1 k} ∈ u.val := by
    by_contra h
    have hw : (⋃ i ∈ Iic k, {d : Node | d.2.2 i = a}) ∈ u.val := by
      refine mem_of_superset (inter_mem ha.1 (Ultrafilter.compl_mem_iff_notMem.mpr h)) ?_
      intro d hd
      obtain ⟨i, hi, h⟩ := hd.1.2 (.inl rfl) k hd.2
      exact mem_iUnion₂.mpr ⟨i, hi, h⟩
    obtain ⟨i, -, hi⟩ := (Ultrafilter.finite_biUnion_mem_iff (finite_Iic k)).mp hw
    exact ha.2 (mem_iUnion.mpr ⟨i, hi⟩)
  have hs : S.Subsingleton := by
    intro a ha b hb
    funext k
    obtain ⟨d, hd, hd'⟩ := Filter.nonempty_of_mem (inter_mem (hbit ha k) (hbit hb k))
    exact hd.trans hd'.symm
  exact (hs.countable.union hcount).mono (subset_sdiff_union _ _)

private theorem split_block {s : Bool} {K : Set (Space s)} (hk : IsCompact K) (ho : IsOpen K)
    {U : Set (Set (Space s))} (hu : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ W : Set (Set (Space s)), (∀ v ∈ W, IsOpen v ∧ v ⊆ K ∧ ∃ u ∈ U, v ⊆ u) ∧
      (K ⊆ ⋃₀ W) ∧ ∀ x, {v ∈ W | x ∈ v}.Subsingleton := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let T (u : U) := (Subtype.val : K → Space s) ⁻¹' u.val
  have ht (u : U) : IsOpen (T u) := (hu _ u.property).preimage continuous_subtypeVal
  have htc : ⋃ u, T u = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨u, hu, hp⟩ := Refinements.member hc p.val
    exact mem_iUnion.mpr ⟨⟨u, hu⟩, hp⟩
  obtain ⟨k, W, hw, hcover, hd⟩ :=
    (IsOpenCover.of_sets ht htc).exists_finite_nonempty_disjoint_clopen_cover
  refine ⟨range (fun i ↦ Subtype.val '' (W i : Set K)), ?_, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    obtain ⟨u, h⟩ := (hw i).2
    refine ⟨ho.isOpenMap_subtypeVal _ (W i).isOpen, ?_, _, u.property, image_subset_iff.mpr h⟩
    rintro _ ⟨x, -, rfl⟩
    exact x.property
  · intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (mem_univ (⟨x, hx⟩ : K)))
    exact mem_sUnion.mpr ⟨_, ⟨i, rfl⟩, ⟨_, hx⟩, hi, rfl⟩
  rintro _ _ ⟨⟨i, rfl⟩, y, hy, rfl⟩ _ ⟨⟨j, rfl⟩, z, hz, he⟩
  have e : z = y := Subtype.ext he
  subst z
  by_cases hij : i = j
  · rw [hij]
  exact ((hd hij).le_bot (show y ∈ W i ⊓ W j from ⟨hy, hz⟩) : False).elim

private theorem partitions {s : Bool} {U : Set (Set (Space s))}
    (hu : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ W : ℕ → Set (Set (Space s)), (∀ n, OpenRefinement U (W n)) ∧
      (∀ x, ∃ n, {v ∈ W n | x ∈ v}.Subsingleton) ∧
      ∀ x, {i | x ∈ block s i}.Countable → {v ∈ W 0 | x ∈ v}.Countable := by
  classical
  let K (n : ℕ) (i : ℕ ⊕ Label) :=
    if i = .inl n then block s i else block s i \ block s (.inl n)
  have hsub (n i) : K n i ⊆ block s i := by
    unfold K
    split
    · exact Subset.rfl
    exact sdiff_subset
  have hk (n i) : IsCompact (K n i) ∧ IsOpen (K n i) := by
    unfold K
    split
    · exact ⟨compact_block s i, (clopen_block s i).isOpen⟩
    exact ⟨(compact_block s i).inter_right (clopen_block s (.inl n)).isOpen.isClosed_compl,
      (clopen_block s i).isOpen.sdiff (clopen_block s _).isClosed⟩
  choose V hv hcov hf using fun n i ↦ split_block (hk n i).1 (hk n i).2 hu hc
  have unique (x : Space s) : ∃ n, {i | x ∈ K n i}.Subsingleton := by
    by_cases h : ∃ n, x ∈ block s (.inl n)
    · obtain ⟨n, hn⟩ := h
      have one {i} (hi : x ∈ K n i) : i = Sum.inl n := by
        by_contra hne
        simp only [K, hne, ↓reduceIte] at hi
        exact hi.2 hn
      exact ⟨n, fun _ hi _ hj ↦ (one hi).trans (one hj).symm⟩
    have hrow : ∀ n, x ∉ block s (.inl n) := not_exists.mp h
    refine ⟨0, fun i hi j hj ↦ ?_⟩
    have hi' := hsub 0 i hi
    have hj' := hsub 0 j hj
    rcases i with n | a
    · exact (hrow n hi').elim
    rcases j with m | b
    · exact (hrow m hj').elim
    exact congrArg Sum.inr (column_unique x hrow hi' hj')
  refine ⟨fun n ↦ ⋃ i, V n i, fun n ↦ ⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · intro v h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact (hv n i v hi).1
  · refine eq_univ_of_forall fun x ↦ ?_
    have hsome : ∃ i, x ∈ K n i := by
      by_cases h : x ∈ block s (.inl n)
      · exact ⟨.inl n, by simpa only [K, ↓reduceIte] using h⟩
      obtain ⟨i, hi⟩ := x.property
      refine ⟨i, ?_⟩
      unfold K
      split
      · exact hi
      exact ⟨hi, h⟩
    obtain ⟨i, hi⟩ := hsome
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hcov n i hi)
    exact mem_sUnion.mpr ⟨v, mem_iUnion.mpr ⟨i, hv⟩, hx⟩
  · intro v h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact (hv n i v hi).2.2
  · intro x
    obtain ⟨n, hn⟩ := unique x
    refine ⟨n, ?_⟩
    rintro v ⟨h, hx⟩ w ⟨h', hx'⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    obtain ⟨j, hj⟩ := mem_iUnion.mp h'
    have he : i = j := hn ((hv n i v hi).2.1 hx) ((hv n j w hj).2.1 hx')
    subst j
    exact hf n i x ⟨hi, hx⟩ ⟨hj, hx'⟩
  intro x hx
  have small : (⋃ i ∈ {i | x ∈ block s i}, {v ∈ V 0 i | x ∈ v}).Countable :=
    hx.biUnion fun i _ ↦ (hf 0 i x).countable
  refine small.mono ?_
  rintro v ⟨h, hm⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp h
  exact mem_iUnion₂.mpr ⟨i, hsub 0 i ((hv 0 i v hi).2.1 hm), hi, hm⟩

/-- At stage `n`, partition row `n` and partition the other blocks off this row. -/
theorem subparacompact (s : Bool) : SubparacompactSpace (Space s) := by
  constructor
  intro U ho hc
  obtain ⟨W, hw, hs, -⟩ := partitions ho hc
  exact ⟨W, hw, hs⟩

/-- For sparse columns the block partitions have countable order. -/
theorem metaLindelof : MetaLindelofSpace (Space true) := by
  constructor
  intro U ho hc
  obtain ⟨W, hw, -, hf⟩ := partitions ho hc
  refine ⟨W, hw, fun x ↦ hf x ?_⟩
  refine ((countable_range (Sum.inl : ℕ → ℕ ⊕ Label)).union
    ((countable_columns x).image Sum.inr)).mono ?_
  rintro (n | a) h
  · exact Or.inl ⟨n, rfl⟩
  exact Or.inr ⟨a, h, rfl⟩

private theorem uncountable_labels : ¬(Set.univ : Set Label).Countable := by
  intro h
  have := Set.countable_univ_iff.mp h
  obtain ⟨g, hg⟩ := exists_surjective_nat Label
  obtain ⟨n, hn⟩ := hg (fun k ↦ !(g k k))
  exact (Bool.not_eq_self _).mp (congrFun hn n).symm

private theorem large_prefix {A : Set Label} (ha : ¬A.Countable) (f : Label → ℕ) :
    ∃ (n : ℕ) (c : Label), ¬{a ∈ A | f a = n ∧ ∀ k < n, a k = c k}.Countable := by
  by_contra! h
  let extend (n : ℕ) (w : Fin n → Bool) : Label :=
    fun k ↦ if hk : k < n then w ⟨k, hk⟩ else false
  have hsmall : (⋃ n, ⋃ w : Fin n → Bool,
      {a ∈ A | f a = n ∧ ∀ k < n, a k = extend n w k}).Countable :=
    countable_iUnion fun n ↦ countable_iUnion fun w ↦ h n _
  apply ha
  refine hsmall.mono fun a h ↦ mem_iUnion.mpr ⟨f a, ?_⟩
  exact mem_iUnion.mpr ⟨fun j ↦ a j, h, rfl, fun k hk ↦ by simp [extend, hk]⟩

private theorem close_labels {A : Set Label} (ha : ¬A.Countable) :
    ∃ c : Label, ∀ n, ∃ a ∈ A, a ≠ c ∧ ∀ k < n, a k = c k := by
  by_contra! h
  choose f hf using h
  obtain ⟨n, c, hc⟩ := large_prefix ha f
  apply hc
  apply Set.Subsingleton.countable
  rintro a ⟨ha, hfa, hca⟩ b ⟨hb, -, hcb⟩
  by_contra hne
  obtain ⟨k, hk, hdiff⟩ := hf a b hb (Ne.symm hne)
  rw [hfa] at hk
  exact hdiff ((hcb k hk).trans (hca k hk).symm)

/-- At some row infinitely many sparse columns survive any prescribed cutoffs. -/
private theorem many_sparse (f : Label → ℕ) :
    ∃ d : Node, {a | f a ≤ d.1 ∧ active true d a}.Infinite := by
  classical
  obtain ⟨n, c, hc⟩ := large_prefix uncountable_labels f
  obtain ⟨b, hb⟩ := close_labels hc
  choose z hz hne hmatch using fun i ↦ hb (n + i)
  have hi : (range z).Infinite := by
    intro hfin
    have diff : ∀ a ∈ range z, ∃ k, a k ≠ b k := by
      rintro _ ⟨i, rfl⟩
      exact Function.ne_iff.mp (hne i)
    choose! k hk using diff
    obtain ⟨m, hm⟩ := (hfin.image k).bddAbove
    have hl : k (z (m + 1)) ≤ m := hm (mem_image_of_mem _ (mem_range_self _))
    exact hk _ (mem_range_self (m + 1)) (hmatch _ _ (by omega))
  refine ⟨(n, b, z), hi.mono ?_⟩
  rintro _ ⟨i, rfl⟩
  exact ⟨(hz i).2.1.le, fun k h ↦ hmatch i k (h.trans_le (Nat.le_add_right n i)),
    fun _ k h ↦ ⟨i, le_of_not_gt fun hi ↦ h (hmatch i k (by omega)), rfl⟩⟩

private theorem many_full (f : Label → ℕ) :
    ∃ d : Node, ¬{a | f a ≤ d.1 ∧ active false d a}.Countable := by
  obtain ⟨n, c, h⟩ := large_prefix uncountable_labels f
  let z : ℕ → Label := fun _ k ↦ !(c k)
  refine ⟨(n, c, z), fun hc ↦ h (hc.mono ?_)⟩
  rintro a ⟨-, ha, h'⟩
  refine ⟨ha.le, h', ?_⟩
  rintro (h | he)
  · cases h
  exact ((Bool.not_eq_self _).mp (congrFun (congrFun he 0) 0)).elim

private theorem block_cover (s : Bool) : ⋃₀ range (block s) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨i, hi⟩ := x.property
  exact mem_sUnion.mpr ⟨_, ⟨i, rfl⟩, hi⟩

private theorem cutoffs {s : Bool} {V : Set (Set (Space s))}
    (ho : ∀ v ∈ V, IsOpen v) (hc : ⋃₀ V = univ)
    (hr : ∀ v ∈ V, ∃ u ∈ range (block s), v ⊆ u) :
    ∃ (f : Label → ℕ) (g : Set (Space s) → ℕ ⊕ Label), ∀ d : Node,
      {a | f a ≤ d.1 ∧ active s d a} ⊆
        Sum.inr ⁻¹' (g '' {v ∈ V | point s d ∈ v}) := by
  classical
  have refine_by (v : Set (Space s)) (hv : v ∈ V) : ∃ i, v ⊆ block s i := by
    obtain ⟨_, ⟨i, rfl⟩, hs⟩ := hr v hv
    exact ⟨i, hs⟩
  choose! g hg using refine_by
  let W (a : Label) := ⋃₀ {v ∈ V | g v = Sum.inr a}
  have hw (a : Label) : IsOpen (W a) := isOpen_sUnion fun v hv ↦ ho v hv.1
  have cutoff (a : Label) : ∃ m, ∀ d : Node,
      m ≤ d.1 → active s d a → point s d ∈ W a := by
    have cover : block s (.inr a) ⊆ ⋃ n, W a ∪ block s (.inl n) := by
      intro x hx
      by_cases h : ∃ n, x ∈ block s (.inl n)
      · obtain ⟨n, hn⟩ := h
        exact mem_iUnion.mpr ⟨n, Or.inr hn⟩
      obtain ⟨v, hv, hxv⟩ := Refinements.member hc x
      have hm := hg v hv hxv
      have he : g v = Sum.inr a := by
        cases e : g v with
        | inl n =>
          rw [e] at hm
          exact (h ⟨n, hm⟩).elim
        | inr b =>
          rw [e] at hm
          exact congrArg Sum.inr (column_unique x (not_exists.mp h) hm hx)
      exact mem_iUnion.mpr ⟨0, Or.inl (mem_sUnion.mpr ⟨v, ⟨hv, he⟩, hxv⟩)⟩
    obtain ⟨t, ht⟩ := (compact_block s (.inr a)).elim_finite_subcover _
      (fun n ↦ (hw a).union (clopen_block s (.inl n)).isOpen) cover
    refine ⟨t.sup id + 1, fun d hd ha ↦ ?_⟩
    obtain ⟨n, hn, hv⟩ := mem_iUnion₂.mp
      (ht (show point s d ∈ block s (.inr a) from Ultrafilter.mem_pure.mpr ha))
    refine hv.resolve_right fun hn' ↦ ?_
    have eq : d.1 = n := Ultrafilter.mem_pure.mp hn'
    rw [eq] at hd
    exact (Nat.not_lt_of_ge (Finset.le_sup (f := id) hn)) hd
  choose f hf using cutoff
  refine ⟨f, g, fun d a ha ↦ ?_⟩
  obtain ⟨v, ⟨hv, he⟩, hx⟩ := mem_sUnion.mp (hf a d ha.1 ha.2)
  exact ⟨v, ⟨hv, hx⟩, he⟩

/-- No point-finite open refinement of the block cover exists for sparse columns. -/
theorem not_metacompact : ¬MetacompactSpace (Space true) := by
  intro h
  obtain ⟨V, ho, hc, hfin, hr⟩ := h.pointFinite_refinement _
    (forall_mem_range.mpr fun i ↦ (clopen_block true i).isOpen) (block_cover true)
  obtain ⟨f, g, hf⟩ := cutoffs ho hc hr
  obtain ⟨d, hd⟩ := many_sparse f
  have h : {v ∈ V | point true d ∈ v}.Finite :=
    ((hfin _).image Subtype.val).subset fun v hv ↦ ⟨⟨v, hv.1⟩, hv.2, rfl⟩
  exact hd (((h.image g).preimage Sum.inr_injective.injOn).subset (hf d))

/-- Every open refinement of the full block cover has uncountable order somewhere. -/
theorem not_metaLindelof : ¬MetaLindelofSpace (Space false) := by
  intro h
  obtain ⟨V, hv, hc⟩ := h.refineCover _
    (forall_mem_range.mpr fun i ↦ (clopen_block false i).isOpen) (block_cover false)
  obtain ⟨f, g, hf⟩ := cutoffs (hv 0).isOpen (hv 0).cover (hv 0).refines
  obtain ⟨d, hd⟩ := many_full f
  exact hd ((((hc (point false d)).image g).preimage Sum.inr_injective).mono (hf d))

private def marker (s : Bool) (a : Label) (n : ℕ) : Space s :=
  point s (n, a, fun _ ↦ a)

private theorem marker_row {s : Bool} {a : Label} {n k : ℕ} :
    marker s a n ∈ block s (.inl k) ↔ n = k := Ultrafilter.mem_pure

private theorem marker_column {s : Bool} {a b : Label} {n : ℕ} :
    marker s a n ∈ block s (.inr b) ↔ a = b := by
  constructor
  · intro h
    have ha : active s (n, a, fun _ ↦ a) b := Ultrafilter.mem_pure.mp h
    by_contra hne
    obtain ⟨k, hk⟩ := Function.ne_iff.mp (Ne.symm hne)
    obtain ⟨i, -, hi⟩ := ha.2 (.inr rfl) k hk
    exact hne hi
  rintro rfl
  exact Ultrafilter.mem_pure.mpr ⟨fun _ _ ↦ rfl, fun _ _ h ↦ (h rfl).elim⟩

/-- A locally finite family can cover the private points of a column by
row pieces on only finitely many rows. -/
private theorem escapes {s : Bool} {V : Set (Set (Space s))}
    (hlf : LocallyFinite (fun v : V ↦ v.val)) (a : Label) :
    ∃ n, marker s a n ∉ ⋃₀ {v ∈ V | ∃ j, v ⊆ block s (.inl j)} := by
  by_contra! h
  have hmem (n : ℕ) : ∃ v : V, marker s a n ∈ v.val ∧ v.val ⊆ block s (.inl n) := by
    obtain ⟨v, ⟨hv, j, hs⟩, hm⟩ := mem_sUnion.mp (h n)
    obtain rfl := marker_row.mp (hs hm)
    exact ⟨⟨v, hv⟩, hm, hs⟩
  choose f hf hs using hmem
  have hi : Function.Injective f := by
    intro i j he
    have hmi := hf i
    rw [he] at hmi
    exact marker_row.mp (hs j hmi)
  refine ((infinite_range_iff hi).mpr inferInstance)
    ((hlf.finite_nonempty_inter_compact (compact_block s (.inr a))).subset ?_)
  rintro _ ⟨n, rfl⟩
  exact ⟨_, hf n, marker_column.mpr rfl⟩

/-- The cover by the rows and the union of all columns has no locally finite
open refinement. -/
theorem not_countablyParacompact (s : Bool) : ¬CountablyParacompactSpace (Space s) := by
  classical
  intro h
  let R (n : ℕ) := block s (.inl n)
  let C (a : Label) := block s (.inr a)
  let U := insert (⋃ a, C a) (range R)
  have ho : ∀ u ∈ U, IsOpen u :=
    forall_mem_insert.mpr ⟨isOpen_iUnion fun a ↦ (clopen_block s (.inr a)).isOpen,
      forall_mem_range.mpr fun n ↦ (clopen_block s (.inl n)).isOpen⟩
  have hc : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n | a, hi⟩ := x.property
    · exact mem_sUnion.mpr ⟨R n, Or.inr ⟨n, rfl⟩, hi⟩
    exact mem_sUnion.mpr ⟨_, Or.inl rfl, mem_iUnion.mpr ⟨a, hi⟩⟩
  obtain ⟨V, hv, hcov, hlf, hr⟩ := h.locallyFinite_refinement U
    ((countable_range R).insert _) ho hc
  let W := ⋃₀ {v ∈ V | ∃ j, v ⊆ R j}
  have hw : IsOpen W := isOpen_sUnion fun v h ↦ hv v h.1
  have hsub (n : ℕ) : R n ∩ Wᶜ ⊆ ⋃ a, C a := by
    rintro x ⟨-, hx⟩
    obtain ⟨v, hvm, hm⟩ := Refinements.member hcov x
    obtain ⟨_, (rfl | ⟨j, rfl⟩), hs⟩ := hr v hvm
    · exact hs hm
    exact (hx (mem_sUnion.mpr ⟨v, ⟨hvm, j, hs⟩, hm⟩)).elim
  choose F hF using fun n ↦
    ((compact_block s (.inl n)).inter_right hw.isClosed_compl).elim_finite_subcover C
      (fun a ↦ (clopen_block s (.inr a)).isOpen) (hsub n)
  apply uncountable_labels
  refine (countable_iUnion fun n ↦ (F n).countable_toSet).mono fun a _ ↦ ?_
  obtain ⟨n, hn⟩ := escapes hlf a
  obtain ⟨b, hb, hm⟩ :=
    mem_iUnion₂.mp (hF n (show marker s a n ∈ R n ∩ Wᶜ from ⟨marker_row.mpr rfl, hn⟩))
  obtain rfl := marker_column.mp hm
  exact mem_iUnion.mpr ⟨n, hb⟩

end TopologyByExample.UltrafilterColumns
