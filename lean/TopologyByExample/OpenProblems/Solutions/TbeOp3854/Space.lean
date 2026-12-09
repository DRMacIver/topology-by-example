/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.Sequences
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Order.Zorn

/-!
# A variant of Burke's space

A variant of Burke's space: a point `inl A` for each member `A` of a maximal almost disjoint
family of admissible sets of reals, and an isolated point `inr r` for each real `r`. We prove that
it is Hausdorff, that compact sets are separated from outside points by compact open sets, and
the facts about the basic compact open neighbourhoods `bnbd A ε` used elsewhere; and that every
infinite bounded set of reals contains an admissible set.

Burke's space is described in H. Bennett and D. Lutzer, Canad. Math. Bull. 54 (2011), 193–206,
Example 4.2, after D. K. Burke; the variant here (reals instead of the Cantor set, convergence to a
point outside the set instead of a unique cluster point) is the agents' own adaptation. The
library's almost disjoint families of subsets of `ℕ`, used for the `Ψ`-spaces in
`TopologyByExample.Theorems.AlmostDisjointFamily`, are not reused, since the family here consists
of admissible sets of reals.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3854

/-- An admissible set of reals: infinite, converging (along the cofinite filter) to a point
outside the set. -/
def Admissible (A : Set ℝ) : Prop :=
  A.Infinite ∧ ∃ z ∉ A, Tendsto (Subtype.val : A → ℝ) cofinite (𝓝 z)

/-- A family of admissible sets, pairwise almost disjoint. -/
def IsADFamily (𝒜 : Set (Set ℝ)) : Prop :=
  (∀ A ∈ 𝒜, Admissible A) ∧ ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, A ≠ B → (A ∩ B).Finite

/-- A maximal almost disjoint family of admissible sets: every admissible set meets one of its
members in an infinite set. -/
theorem exists_maximal_adFamily :
    ∃ 𝒜 : Set (Set ℝ), IsADFamily 𝒜 ∧ ∀ B, Admissible B → ∃ A ∈ 𝒜, (A ∩ B).Infinite := by
  obtain ⟨M, hM⟩ := zorn_subset {𝒜 : Set (Set ℝ) | IsADFamily 𝒜} <| by
    intro c hc hchain
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
    · rintro A ⟨𝒜, h𝒜, hA⟩
      exact (hc h𝒜).1 A hA
    · rintro A ⟨𝒜, h𝒜, hA⟩ B ⟨ℬ, hℬ, hB⟩ hAB
      rcases hchain.total h𝒜 hℬ with h | h
      · exact (hc hℬ).2 A (h hA) B hB hAB
      · exact (hc h𝒜).2 A hA B (h hB) hAB
  refine ⟨M, hM.prop, fun B hB => ?_⟩
  by_contra! h
  by_cases hBM : B ∈ M
  · exact hB.1 (by simpa using h B hBM)
  have hins : IsADFamily (insert B M) := by
    refine ⟨?_, ?_⟩
    · rintro A (rfl | hA)
      exacts [hB, hM.prop.1 A hA]
    · rintro A (rfl | hA) C (rfl | hC) hAC
      · exact absurd rfl hAC
      · rw [inter_comm]; exact h C hC
      · exact h A hA
      · exact hM.prop.2 A hA C hC hAC
  exact hBM (hM.eq_of_subset hins (subset_insert _ _) ▸ mem_insert B M)

/-- The chosen maximal family. -/
def fam : Set (Set ℝ) := exists_maximal_adFamily.choose

/-- The chosen family is almost disjoint and consists of admissible sets. -/
theorem fam_isADFamily : IsADFamily fam := exists_maximal_adFamily.choose_spec.1

/-- Maximality of `fam`. -/
theorem fam_maximal (B : Set ℝ) (hB : Admissible B) : ∃ A ∈ fam, (A ∩ B).Infinite :=
  exists_maximal_adFamily.choose_spec.2 B hB

/-- The index set of the non-isolated points: the members of `fam`. -/
abbrev Idx : Type := fam

/-- The chosen limit of a member of the family. -/
def lim (A : Idx) : ℝ := (fam_isADFamily.1 A.val A.property).2.choose

/-- The chosen limit of a member lies outside it. -/
theorem lim_not_mem (A : Idx) : lim A ∉ A.val := (fam_isADFamily.1 A.val A.property).2.choose_spec.1

/-- A member of the family converges, along the cofinite filter, to its chosen limit. -/
theorem tendsto_lim (A : Idx) :
    Tendsto (Subtype.val : A.val → ℝ) cofinite (𝓝 (lim A)) :=
  (fam_isADFamily.1 A.val A.property).2.choose_spec.2

/-- The underlying type of the space: a point `inl A` for each member `A` of the family, and an
isolated point `inr r` for each real `r`. -/
abbrev Burke : Type := Idx ⊕ ℝ

/-- The topology: a set is open when, for each `inl A` in it, it contains `inr r` for all but
finitely many `r ∈ A`. -/
instance : TopologicalSpace Burke where
  IsOpen U := ∀ A : Idx, Sum.inl A ∈ U → {r ∈ A.val | Sum.inr r ∉ U}.Finite
  isOpen_univ _ _ := by simp
  isOpen_inter U V hU hV A hA :=
    ((hU A hA.1).union (hV A hA.2)).subset fun r ⟨hr, hrUV⟩ => by
      by_cases hrU : Sum.inr r ∈ U
      · exact Or.inr ⟨hr, fun hrV => hrUV ⟨hrU, hrV⟩⟩
      · exact Or.inl ⟨hr, hrU⟩
  isOpen_sUnion s hs A := by
    rintro ⟨t, ht, hAt⟩
    exact (hs t ht A hAt).subset fun r ⟨hr, hrs⟩ => ⟨hr, fun hrt => hrs ⟨t, ht, hrt⟩⟩

/-- The definition of the open sets of `Burke`. -/
theorem isOpen_iff {U : Set Burke} :
    IsOpen U ↔ ∀ A : Idx, Sum.inl A ∈ U → {r ∈ A.val | Sum.inr r ∉ U}.Finite := Iff.rfl

/-- Every isolated point `inr r` is open. -/
theorem isOpen_singleton_inr (r : ℝ) : IsOpen ({Sum.inr r} : Set Burke) := by
  intro A hA
  simp at hA

/-- The set `{inl A} ∪ inr '' S`. -/
def nbd (A : Idx) (S : Set ℝ) : Set Burke := insert (Sum.inl A) (Sum.inr '' S)

/-- The only non-isolated point of `nbd A S` is `inl A`. -/
@[simp]
theorem inl_mem_nbd {A B : Idx} {S : Set ℝ} : Sum.inl B ∈ nbd A S ↔ B = A := by
  simp [nbd]

/-- `inr r` lies in `nbd A S` exactly when `r ∈ S`. -/
@[simp]
theorem inr_mem_nbd {A : Idx} {S : Set ℝ} {r : ℝ} : Sum.inr r ∈ nbd A S ↔ r ∈ S := by
  simp [nbd]

/-- `nbd A S` is compact when `S ⊆ A`: the points `inr r`, `r ∈ S`, converge to `inl A`. -/
theorem isCompact_nbd (A : Idx) {S : Set ℝ} (hS : S ⊆ A.val) : IsCompact (nbd A S) := by
  have hf : Tendsto (Sum.inr ∘ Subtype.val : S → Burke) cofinite (𝓝 (Sum.inl A)) := by
    rw [tendsto_def]
    intro U hU
    obtain ⟨V, hVU, hV, hAV⟩ := mem_nhds_iff.1 hU
    rw [mem_cofinite]
    refine (((hV A hAV).preimage Subtype.val_injective.injOn).preimage
      (inclusion_injective hS).injOn).subset ?_
    intro r hr
    exact ⟨hS r.property, fun h => hr (hVU h)⟩
  have := hf.isCompact_insert_range_of_cofinite
  rwa [range_comp, Subtype.range_coe] at this

/-- `nbd A S` is open when `S` contains all but finitely many points of `A`. -/
theorem isOpen_nbd (A : Idx) {S : Set ℝ} (hS : (A.val \ S).Finite) : IsOpen (nbd A S) := by
  intro B hB
  rw [inl_mem_nbd] at hB
  subst hB
  exact hS.subset fun r ⟨hr, hrS⟩ => ⟨hr, fun h => hrS (inr_mem_nbd.2 h)⟩

/-- `Burke` is Hausdorff. -/
instance : T2Space Burke := by
  refine ⟨fun x y hxy => ?_⟩
  rcases x with A | r <;> rcases y with B | s
  · have hAB : A ≠ B := fun h => hxy (congrArg _ h)
    have hfin : (A.val ∩ B.val).Finite :=
      fam_isADFamily.2 _ A.property _ B.property fun h => hAB (Subtype.ext h)
    refine ⟨nbd A (A.val \ B.val), nbd B (B.val \ A.val), isOpen_nbd A ?_, isOpen_nbd B ?_,
      inl_mem_nbd.2 rfl, inl_mem_nbd.2 rfl, disjoint_left.2 ?_⟩
    · rwa [sdiff_sdiff_right_self]
    · rwa [sdiff_sdiff_right_self, inter_comm]
    · rintro (C | t) h1 h2
      · simp only [inl_mem_nbd] at h1 h2
        exact hAB (h1.symm.trans h2)
      · simp only [inr_mem_nbd, Set.mem_sdiff] at h1 h2
        exact h1.2 h2.1
  · refine ⟨nbd A (A.val \ {s}), {Sum.inr s}, isOpen_nbd A ?_, isOpen_singleton_inr s,
      inl_mem_nbd.2 rfl, rfl, disjoint_singleton_right.2 ?_⟩
    · exact (finite_singleton s).subset fun t ⟨_, ht⟩ => by_contra fun h => ht ⟨‹_›, h⟩
    · simp
  · refine ⟨{Sum.inr r}, nbd B (B.val \ {r}), isOpen_singleton_inr r, isOpen_nbd B ?_,
      rfl, inl_mem_nbd.2 rfl, disjoint_singleton_left.2 ?_⟩
    · exact (finite_singleton r).subset fun t ⟨_, ht⟩ => by_contra fun h => ht ⟨‹_›, h⟩
    · simp
  · refine ⟨{Sum.inr r}, {Sum.inr s}, isOpen_singleton_inr r, isOpen_singleton_inr s, rfl, rfl,
      disjoint_singleton.2 hxy⟩

/-- Each point has a compact open neighbourhood avoiding any other given point. -/
theorem exists_compact_open_nhds_notMem {y x : Burke} (hyx : y ≠ x) :
    ∃ W : Set Burke, IsCompact W ∧ IsOpen W ∧ y ∈ W ∧ x ∉ W := by
  rcases y with A | r
  · rcases x with B | s
    · refine ⟨nbd A A.val, isCompact_nbd A subset_rfl, isOpen_nbd A (by simp),
        inl_mem_nbd.2 rfl, fun h => hyx (congrArg _ (inl_mem_nbd.1 h).symm)⟩
    · refine ⟨nbd A (A.val \ {s}), isCompact_nbd A sdiff_subset, isOpen_nbd A ?_,
        inl_mem_nbd.2 rfl, by simp⟩
      exact (finite_singleton s).subset fun t ⟨_, ht⟩ => by_contra fun h => ht ⟨‹_›, h⟩
  · exact ⟨{Sum.inr r}, isCompact_singleton, isOpen_singleton_inr r, rfl, Ne.symm hyx⟩

/-- Compact sets are separated from outside points by compact open sets. -/
theorem exists_compact_open_sep {K : Set Burke} (hK : IsCompact K) {x : Burke} (hx : x ∉ K) :
    ∃ V : Set Burke, IsCompact V ∧ IsOpen V ∧ K ⊆ V ∧ x ∉ V := by
  have hW (y : K) := exists_compact_open_nhds_notMem (fun h : y.val = x => hx (h ▸ y.property))
  choose W hWc hWo hyW hxW using hW
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWo fun y hy => mem_iUnion.2 ⟨⟨y, hy⟩, hyW _⟩
  refine ⟨⋃ i ∈ t, W i, t.isCompact_biUnion fun i _ => hWc i,
    isOpen_biUnion fun i _ => hWo i, ht, ?_⟩
  simp only [mem_iUnion, not_exists]
  exact fun i _ => hxW i

/-- The basic neighbourhood `M(A, ε)`. -/
def bnbd (A : Idx) (ε : ℝ) : Set Burke := nbd A (A.val ∩ ball (lim A) ε)

/-- The basic neighbourhoods are compact. -/
theorem isCompact_bnbd (A : Idx) (ε : ℝ) : IsCompact (bnbd A ε) :=
  isCompact_nbd A inter_subset_left

/-- The basic neighbourhoods of positive radius are open. -/
theorem isOpen_bnbd (A : Idx) {ε : ℝ} (hε : 0 < ε) : IsOpen (bnbd A ε) := by
  refine isOpen_nbd A ?_
  have hfin := eventually_cofinite.1 ((tendsto_lim A).eventually (ball_mem_nhds _ hε))
  refine (hfin.image Subtype.val).subset ?_
  rintro r ⟨hr, hrb⟩
  exact ⟨⟨r, hr⟩, fun h => hrb ⟨hr, h⟩, rfl⟩

/-- The only non-isolated point of `bnbd A ε` is `inl A`. -/
theorem inl_mem_bnbd_iff {A B : Idx} {ε : ℝ} : Sum.inl B ∈ bnbd A ε ↔ B = A := inl_mem_nbd

/-- An isolated point `inr r` of `bnbd A ε` has `r ∈ A` within `ε` of the limit of `A`. -/
theorem inr_mem_bnbd {A : Idx} {ε r : ℝ} (h : Sum.inr r ∈ bnbd A ε) :
    r ∈ A.val ∧ dist r (lim A) < ε :=
  inr_mem_nbd.1 h

/-- An open set containing `inl A` contains `inr r` for all but finitely many `r ∈ A`. -/
theorem finite_of_isOpen {U : Set Burke} (hU : IsOpen U) {A : Idx} (hA : Sum.inl A ∈ U) :
    {r ∈ A.val | Sum.inr r ∉ U}.Finite := hU A hA

/-- Every infinite bounded set of reals contains an admissible set. -/
theorem exists_admissible_subset {T : Set ℝ} (hT : T.Infinite) (hb : Bornology.IsBounded T) :
    ∃ B ⊆ T, Admissible B := by
  set e := hT.natEmbedding
  set u : ℕ → ℝ := fun n => (e n).val
  have hu : Function.Injective u := fun m n h => e.injective (Subtype.ext h)
  obtain ⟨L, -, φ, hφ, hlim⟩ := tendsto_subseq_of_bounded hb (x := u) fun n => (e n).property
  set v := u ∘ φ
  have hv : Function.Injective v := hu.comp hφ.injective
  refine ⟨v '' {n | v n ≠ L}, ?_, ?_, L, ?_, ?_⟩
  · rintro _ ⟨n, -, rfl⟩
    exact (e (φ n)).property
  · refine (infinite_of_finite_compl ?_).image hv.injOn
    refine Subsingleton.finite fun m hm n hn => hv ?_
    simp only [mem_compl_iff, mem_ofPred_eq, not_not] at hm hn
    rw [hm, hn]
  · rintro ⟨n, hn, h⟩
    exact hn h
  · rw [tendsto_def]
    intro U hU
    rw [← Nat.cofinite_eq_atTop] at hlim
    have hfin : {n | v n ∉ U}.Finite := eventually_cofinite.1 (hlim.eventually hU)
    rw [mem_cofinite]
    refine ((hfin.image v).preimage Subtype.val_injective.injOn).subset ?_
    intro x hx
    obtain ⟨n, -, hn⟩ := x.property
    exact ⟨n, show v n ∉ U by rw [hn]; exact hx, hn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3854
