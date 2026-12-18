/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster, Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues,
  Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.Real.Hyperreal
public import Mathlib.Topology.Compactness.CountablyCompact
import Batteries.Linter.Basic
import Batteries.Linter.Misc
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.SparseTwin015`

Sparse DAG bundle of 6 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.Branch
section _Consolidated_001

/-!
# A tree topology with prescribed local cardinal bounds

A node is a finite list. Adding an entry at the front moves to a child.
A basic neighbourhood keeps the node and all descendants except those in
branches beginning with a prescribed small set of children. The bound on the
size of this exceptional set may vary from node to node.

Each basic neighbourhood is clopen. From another node, at most one child
can lead toward the centre of the neighbourhood. Removing that branch suffices
to stay in the complement.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Spaces.Branch

variable {I : Type}

/-- Nodes of the tree with local bounds given by k. -/
def X (_k : List I → Cardinal.{0}) := List I

variable (k : List I → Cardinal.{0})

/-- Regard a list as a point. -/
abbrev pt (l : List I) : X k := l

/-- Read the list underlying a point. -/
abbrev val (x : X k) : List I := x

/-- The subtree rooted at x with branches in S deleted. -/
def basic (x : X k) (S : Set I) : Set (X k) :=
  {y | y = x ∨ ∃ i ∉ S, (i :: val k x) <:+ val k y}

/-- The centre is kept regardless of the deleted branches. -/
theorem mem_basic (x : X k) (S : Set I) : x ∈ basic k x S := Or.inl rfl

/-- Every point of a basic set extends its centre. -/
theorem basic_suffix {x y : X k} {S : Set I} (hy : y ∈ basic k x S) :
    val k x <:+ val k y := by
  rcases hy with rfl | ⟨i, _, hi⟩
  · exact List.suffix_refl _
  exact (List.suffix_cons i _).trans hi

/-- Deleting more branches produces a smaller set. -/
theorem basic_anti (x : X k) {S T : Set I} (h : S ⊆ T) : basic k x T ⊆ basic k x S := by
  rintro y (rfl | ⟨i, hi, hs⟩)
  · exact mem_basic _ _ _
  exact Or.inr ⟨i, fun h' ↦ hi (h h'), hs⟩

variable [Fact (∀ x, ℵ₀ < k x)]

/-- The local deletion bound is uncountable. -/
theorem bound (x : X k) : ℵ₀ < k (val k x) :=
  (Fact.out : ∀ t, ℵ₀ < k t) _

/-- The whole subtree is always an allowed neighbourhood. -/
theorem empty_lt (x : X k) : #(∅ : Set I) < k (val k x) := by
  simpa only [mk_eq_zero] using aleph0_pos.trans (bound k x)

instance : TopologicalSpace (X k) where
  IsOpen U := ∀ x ∈ U, ∃ S : Set I, #S < k (val k x) ∧ basic k x S ⊆ U
  isOpen_univ := fun x _ ↦ ⟨∅, empty_lt k x, subset_univ _⟩
  isOpen_inter U V hU hV := by
    rintro x ⟨hx, hy⟩
    obtain ⟨S, hs, hS⟩ := hU x hx
    obtain ⟨T, ht, hT⟩ := hV x hy
    refine ⟨S ∪ T, (mk_union_le _ _).trans_lt (add_lt_of_lt (bound k x).le hs ht), ?_⟩
    exact subset_inter ((basic_anti k x subset_union_left).trans hS)
      ((basic_anti k x subset_union_right).trans hT)
  isOpen_sUnion F hF := by
    rintro x ⟨U, hu, hx⟩
    obtain ⟨S, hs, hS⟩ := hF U hu x hx
    exact ⟨S, hs, hS.trans (subset_sUnion_of_mem hu)⟩

/-- Away from the centre a basic open set contains whole subtrees. -/
theorem basic_open (x : X k) (S : Set I) (hS : #S < k (val k x)) :
    IsOpen (basic k x S) := by
  rintro y (rfl | ⟨i, hi, hiy⟩)
  · exact ⟨S, hS, Subset.rfl⟩
  exact ⟨∅, empty_lt k y, fun z hz ↦ Or.inr ⟨i, hi, hiy.trans (basic_suffix k hz)⟩⟩

/-- From y at most one child leads toward x. -/
private theorem toward_lt (y x : X k) :
    #{i | (i :: val k y) <:+ val k x} < k (val k y) := by
  refine lt_of_le_of_lt (mk_le_one_iff_set_subsingleton.mpr ?_)
    (one_lt_aleph0.trans (bound k y))
  intro i hi j hj
  have he := List.suffix_of_suffix_length_le hi hj (by simp only [List.length_cons, Std.le_refl])
  exact (List.cons.inj (he.eq_of_length (by simp))).1

/-- A pruned subtree is closed even for arbitrarily many deleted branches. -/
theorem basic_closed (x : X k) (S : Set I) : IsClosed (basic k x S) := by
  rw [← isOpen_compl_iff]
  intro y hy
  refine ⟨_, toward_lt k y x, ?_⟩
  rintro z (rfl | ⟨i, hi, hiz⟩)
  · exact hy
  intro hz
  have hxz := basic_suffix k hz
  have hyz := (List.suffix_cons i _).trans hiz
  have hle : (val k x).length ≤ (val k y).length := by
    by_contra! h
    exact hi (List.suffix_of_suffix_length_le hiz hxz h)
  have hxy := List.suffix_of_suffix_length_le hxz hyz hle
  apply hy
  rcases hle.eq_or_lt with he | he
  · exact Or.inl (hxy.eq_of_length he).symm
  rcases hz with rfl | ⟨j, hj, hjz⟩
  · exact (he.not_ge hyz.length_le).elim
  exact Or.inr ⟨j, hj, List.suffix_of_suffix_length_le hjz hyz he⟩

/-- Every permitted deletion gives a clopen set. -/
theorem basic_clopen (x : X k) (S : Set I) (hS : #S < k (val k x)) :
    IsClopen (basic k x S) :=
  ⟨basic_closed k x S, basic_open k x S hS⟩

/-- Neighbourhoods are exactly the sets containing a basic neighbourhood. -/
theorem nhds (x : X k) (U : Set (X k)) :
    U ∈ 𝓝 x ↔ ∃ S : Set I, #S < k (val k x) ∧ basic k x S ⊆ U := by
  constructor
  · intro h
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
    obtain ⟨S, hs, hS⟩ := ho x hx
    exact ⟨S, hs, hS.trans hv⟩
  rintro ⟨S, hs, hS⟩
  exact Filter.mem_of_superset ((basic_open k x S hs).mem_nhds (mem_basic _ _ _)) hS

instance : T1Space (X k) where
  t1 x := by
    rw [← isOpen_compl_iff]
    intro y hy
    refine ⟨_, toward_lt k y x, ?_⟩
    rintro z (rfl | ⟨i, hi, hiz⟩)
    · exact hy
    rintro (rfl : z = x)
    exact hi hiz

instance : ZeroDimensionalSpace (X k) := by
  apply ZeroDimensionalSpace.of_hasBasis
  exact fun x ↦ ⟨Set I, fun S ↦ #S < k (val k x), basic k x, basic_clopen k x,
    ⟨fun {U} ↦ nhds k x U⟩⟩

/-- The clopen basis separates every pair of distinct nodes. -/
theorem totallySeparated : TotallySeparatedSpace (X k) := inferInstance

end TopologyByExample.Spaces.Branch

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.MadSequentialNoetherian
section _Consolidated_002

/-!
# A Noetherian sequential space that is not Fréchet–Urysohn

Fix an infinite maximal almost disjoint family `𝒜` of infinite subsets of `ℕ`. The points are the
naturals, one point `b_A` for each `A ∈ 𝒜`, and one extra point `p`. A proper subset `C` is
closed when it contains only finitely many points `b_A`, contains `A` whenever it contains `b_A`,
and contains only finitely many naturals outside the sets `A` with `b_A ∈ C`. So the proper
closed sets are the finite unions of the sets `A ∪ {b_A}` and of finite sets of naturals and `p`.

* The space is Noetherian: along a strictly decreasing chain of closed sets the number of points
  `b_A`, and then the number of remaining naturals and of `p`, strictly decrease.
* It is sequential. Let `S` be sequentially closed. Distinct points `b_A` converge to every
  point, so if `S` contains infinitely many of them then `S` is everything. The constant
  sequence `b_A` converges to every point of `A`, so `S` contains `A` with `b_A`. And if
  infinitely many naturals of `S` lay outside the sets `A` with `b_A ∈ S`, by maximality
  infinitely many of them would lie in one `A ∈ 𝒜`, and enumerating them gives a sequence
  converging to `b_A`.
* It is not Fréchet–Urysohn: `p` lies in the closure of `ℕ`, but a sequence of naturals either
  has finite range, a closed set missing `p`, or by maximality meets some `A ∪ {b_A}`, a closed
  set missing `p`, infinitely often; either way it does not converge to `p`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MadSequentialNoetherian

/-! ### Maximal almost disjoint families -/

/-- A family of infinite, pairwise almost disjoint subsets of `ℕ`. -/
def IsAD (𝒜 : Set (Set ℕ)) : Prop :=
  (∀ A ∈ 𝒜, A.Infinite) ∧ 𝒜.Pairwise fun A B => (A ∩ B).Finite

/-- The columns of `ℕ ≃ ℕ × ℕ`. -/
def seed : Set (Set ℕ) := range fun k => range fun m => Nat.pair k m

/-- The columns form an almost disjoint family. -/
theorem seed_isAD : IsAD seed := by
  refine ⟨?_, ?_⟩
  · rintro _ ⟨k, rfl⟩
    exact infinite_range_of_injective fun a b h => by
      simpa only [Nat.unpair_pair] using congrArg (fun x => (Nat.unpair x).2) h
  · rintro _ ⟨k, rfl⟩ _ ⟨l, rfl⟩ hne
    have hkl : k ≠ l := fun h => hne (h ▸ rfl)
    refine finite_empty.subset ?_
    rintro _ ⟨⟨m, rfl⟩, ⟨m', h⟩⟩
    have := congrArg (fun x => (Nat.unpair x).1) h
    simp only [Nat.unpair_pair] at this
    exact hkl this.symm

/-- There are infinitely many columns. -/
theorem seed_infinite : seed.Infinite := by
  refine infinite_range_of_injective fun k l h => ?_
  have : Nat.pair k 0 ∈ range fun m => Nat.pair l m := h ▸ ⟨0, rfl⟩
  obtain ⟨m, hm⟩ := this
  have := congrArg (fun x => (Nat.unpair x).1) hm
  exact (by simpa using this : l = k).symm

/-- A maximal almost disjoint family containing the columns. -/
theorem exists_mad : ∃ 𝒜 : Set (Set ℕ), IsAD 𝒜 ∧ seed ⊆ 𝒜 ∧
    ∀ R : Set ℕ, R.Infinite → ∃ A ∈ 𝒜, (R ∩ A).Infinite := by
  obtain ⟨M, hseed, hmax⟩ := zorn_subset_nonempty {𝒜 : Set (Set ℕ) | IsAD 𝒜 ∧ seed ⊆ 𝒜}
    (fun c hc hchain hne => by
      refine ⟨⋃₀ c, ⟨⟨fun A hA => ?_, fun A hA B hB hAB => ?_⟩, ?_⟩,
        fun s hs => subset_sUnion_of_mem hs⟩
      · obtain ⟨a, ha, hAa⟩ := mem_sUnion.1 hA
        exact (hc ha).1.1 A hAa
      · obtain ⟨a, ha, hAa⟩ := mem_sUnion.1 hA
        obtain ⟨b, hb, hBb⟩ := mem_sUnion.1 hB
        rcases hchain.total ha hb with hab | hba
        · exact (hc hb).1.2 (hab hAa) hBb hAB
        · exact (hc ha).1.2 hAa (hba hBb) hAB
      · obtain ⟨a, ha⟩ := hne
        exact (hc ha).2.trans (subset_sUnion_of_mem ha))
    seed ⟨seed_isAD, subset_rfl⟩
  refine ⟨M, hmax.prop.1, hmax.prop.2, fun R hR => ?_⟩
  by_contra! h
  have hRM : R ∉ M := fun hRM => by
    have := h R hRM
    rw [inter_self] at this
    exact hR this
  have hins : insert R M ∈ {𝒜 : Set (Set ℕ) | IsAD 𝒜 ∧ seed ⊆ 𝒜} := by
    refine ⟨⟨fun A hA => ?_, ?_⟩, hmax.prop.2.trans (subset_insert _ _)⟩
    · rcases hA with rfl | hA
      · exact hR
      · exact hmax.prop.1.1 A hA
    · refine pairwise_insert.2 ⟨hmax.prop.1.2, fun A hA _ => ⟨?_, ?_⟩⟩
      · exact h A hA
      · rw [inter_comm]
        exact h A hA
  exact hRM (hmax.2 hins (subset_insert _ _) (mem_insert R M))

/-- A fixed maximal almost disjoint family. -/
noncomputable def mad : Set (Set ℕ) := Classical.choose exists_mad

/-- The family `mad` is almost disjoint. -/
theorem mad_isAD : IsAD mad := (Classical.choose_spec exists_mad).1

/-- The family `mad` is infinite. -/
theorem mad_infinite : mad.Infinite :=
  seed_infinite.mono (Classical.choose_spec exists_mad).2.1

/-- The family `mad` is maximal. -/
theorem mad_max {R : Set ℕ} (hR : R.Infinite) : ∃ A ∈ mad, (R ∩ A).Infinite :=
  (Classical.choose_spec exists_mad).2.2 R hR

/-- Distinct members of `mad` meet in a finite set. -/
theorem finite_inter {A B : mad} (h : A ≠ B) : ((A : Set ℕ) ∩ B).Finite :=
  mad_isAD.2 A.property B.property fun e => h (Subtype.ext e)

/-! ### The space -/

/-- The carrier: naturals, one point for each member of `mad`, and an extra point. -/
inductive Pt : Type
  /-- A natural number. -/
  | nat : ℕ → Pt
  /-- The point attached to a member of `mad`. -/
  | blk : mad → Pt
  /-- The extra point. -/
  | top : Pt

/-- The members of `mad` whose point lies in `C`. -/
def blks (C : Set Pt) : Set mad := {A | Pt.blk A ∈ C}

/-- The naturals of `C` outside the members of `mad` whose point lies in `C`. -/
def rest (C : Set Pt) : Set ℕ := {n | Pt.nat n ∈ C ∧ ∀ A : mad, Pt.blk A ∈ C → n ∉ (A : Set ℕ)}

/-- The proper closed sets. -/
def Proper (C : Set Pt) : Prop :=
  (blks C).Finite ∧ (∀ A : mad, Pt.blk A ∈ C → ∀ n ∈ (A : Set ℕ), Pt.nat n ∈ C) ∧
    (rest C).Finite

/-- A proper closed set meets a member of `mad` whose point it misses in a finite set. -/
theorem Proper.trace {C : Set Pt} (hC : Proper C) {A : mad} (hA : Pt.blk A ∉ C) :
    {n | n ∈ (A : Set ℕ) ∧ Pt.nat n ∈ C}.Finite := by
  refine ((hC.1.biUnion fun B _ => (finite_inter (A := A) (B := B) ?_)).union hC.2.2).subset ?_
  · intro e
    subst e
    exact hA ‹_›
  · rintro n ⟨hnA, hnC⟩
    by_cases h : ∀ B : mad, Pt.blk B ∈ C → n ∉ (B : Set ℕ)
    · exact Or.inr ⟨hnC, h⟩
    · push Not at h
      obtain ⟨B, hB, hnB⟩ := h
      exact Or.inl (mem_biUnion (x := B) hB ⟨hnA, hnB⟩)

/-- The closed sets. -/
def IsClosedPt (C : Set Pt) : Prop := C = univ ∨ Proper C

/-- The topology on `Pt`. -/
instance : TopologicalSpace Pt :=
  TopologicalSpace.ofClosed {C | IsClosedPt C}
    (Or.inr ⟨by simp [blks], fun _ h => h.elim, by simp [rest]⟩)
    (fun 𝒞 h𝒞 => by
      by_cases hall : ∀ C ∈ 𝒞, C = univ
      · exact Or.inl (sInter_eq_univ.2 hall)
      push Not at hall
      obtain ⟨C₀, hC₀, hC₀u⟩ := hall
      have hP₀ : Proper C₀ := (h𝒞 hC₀).resolve_left hC₀u
      have hsub : ⋂₀ 𝒞 ⊆ C₀ := sInter_subset_of_mem hC₀
      have key : ∀ A : mad, Pt.blk A ∉ ⋂₀ 𝒞 →
          {n | n ∈ (A : Set ℕ) ∧ Pt.nat n ∈ ⋂₀ 𝒞}.Finite := by
        intro A hA
        simp only [mem_sInter, not_forall] at hA
        obtain ⟨C, hC, hAC⟩ := hA
        have hCu : C ≠ univ := fun e => hAC (e ▸ mem_univ _)
        exact ((h𝒞 hC).resolve_left hCu).trace hAC |>.subset
          fun n hn => ⟨hn.1, hn.2 C hC⟩
      refine Or.inr ⟨hP₀.1.subset fun A hA => hsub hA, fun A hA n hn => ?_, ?_⟩
      · refine mem_sInter.2 fun C hC => ?_
        rcases h𝒞 hC with rfl | hP
        · exact mem_univ _
        · exact hP.2.1 A (mem_sInter.1 hA C hC) n hn
      · have hfin : {A : mad | Pt.blk A ∈ C₀ ∧ Pt.blk A ∉ ⋂₀ 𝒞}.Finite :=
          hP₀.1.subset fun A hA => hA.1
        refine (hP₀.2.2.union (hfin.biUnion fun A hA => key A hA.2)).subset ?_
        rintro n ⟨hnS, hn⟩
        by_cases h : ∀ A : mad, Pt.blk A ∈ C₀ → n ∉ (A : Set ℕ)
        · exact Or.inl ⟨hsub hnS, h⟩
        · push Not at h
          obtain ⟨A, hA, hnA⟩ := h
          exact Or.inr (mem_biUnion (x := A) ⟨hA, fun hAS => hn A hAS hnA⟩ ⟨hnA, hnS⟩))
    (fun C hC D hD => by
      rcases hC with rfl | hC
      · exact Or.inl (univ_union _)
      rcases hD with rfl | hD
      · exact Or.inl (union_univ _)
      refine Or.inr ⟨(hC.1.union hD.1).subset fun A hA => hA, fun A hA n hn => ?_, ?_⟩
      · rcases hA with hA | hA
        · exact Or.inl (hC.2.1 A hA n hn)
        · exact Or.inr (hD.2.1 A hA n hn)
      · refine (hC.2.2.union hD.2.2).subset ?_
        rintro n ⟨hn | hn, h⟩
        · exact Or.inl ⟨hn, fun A hA => h A (Or.inl hA)⟩
        · exact Or.inr ⟨hn, fun A hA => h A (Or.inr hA)⟩)

/-- Closed sets of `Pt`. -/
theorem isClosed_iff {C : Set Pt} : IsClosed C ↔ IsClosedPt C := by
  rw [← isOpen_compl_iff]
  change Cᶜᶜ ∈ {C | IsClosedPt C} ↔ _
  rw [compl_compl]
  rfl

/-- Convergence: a sequence converges to `y` if it eventually avoids each proper closed set
missing `y`. -/
theorem tendsto_of_proper {u : ℕ → Pt} {y : Pt}
    (h : ∀ C, Proper C → y ∉ C → ∀ᶠ n in atTop, u n ∉ C) : Tendsto u atTop (𝓝 y) := by
  refine tendsto_nhds.2 fun U hU hyU => ?_
  have hc : IsClosedPt Uᶜ := isClosed_iff.1 hU.isClosed_compl
  have hcu : Uᶜ ≠ univ := fun e => (e ▸ mem_univ y : y ∈ Uᶜ) hyU
  exact (h Uᶜ (hc.resolve_left hcu) (not_not.2 hyU)).mono fun n hn => not_not.1 hn

/-- A convergent sequence eventually avoids each closed set missing the limit. -/
theorem eventually_not_mem {u : ℕ → Pt} {y : Pt} (hu : Tendsto u atTop (𝓝 y)) {C : Set Pt}
    (hC : Proper C) (hy : y ∉ C) : ∀ᶠ n in atTop, u n ∉ C :=
  hu.eventually ((isClosed_iff.2 (Or.inr hC)).isOpen_compl.mem_nhds hy)

/-! ### Noetherian -/

/-- A measure of the size of a closed set. -/
noncomputable def size (C : Set Pt) : WithTop (ℕ ×ₗ ℕ) := by
  classical
  exact if C = univ then ⊤ else
    (toLex ((blks C).ncard, (rest C).ncard + ({Pt.top} ∩ C).ncard) : ℕ ×ₗ ℕ)

/-- The measure strictly decreases along strict inclusions of closed sets. -/
theorem size_lt {C D : Set Pt} (hC : IsClosedPt C) (hD : IsClosedPt D) (h : C ⊂ D) :
    size C < size D := by
  have hCu : C ≠ univ := fun e => h.2 (e ▸ subset_univ D)
  rcases hD with rfl | hD
  · simp only [size, hCu, ↓reduceIte, WithTop.coe_lt_top]
  have hDu : D ≠ univ := by
    rintro rfl
    have hf : (univ : Set mad).Finite := by simpa only [blks, mem_univ, ofPred_true] using hD.1
    exact mad_infinite (Set.finite_coe_iff.1 (finite_univ_iff.1 hf))
  have hP : Proper C := hC.resolve_left hCu
  simp only [size, hCu, hDu, ite_false, WithTop.coe_lt_coe, Prod.Lex.toLex_lt_toLex]
  have hb : blks C ⊆ blks D := fun A hA => h.1 hA
  have htf : ({Pt.top} ∩ D).Finite := (finite_singleton _).subset inter_subset_left
  have ht : ({Pt.top} ∩ C).ncard ≤ ({Pt.top} ∩ D).ncard :=
    ncard_le_ncard (inter_subset_inter_right _ h.1) htf
  rcases (ncard_le_ncard hb hD.1).lt_or_eq with hlt | heq
  · exact Or.inl hlt
  · refine Or.inr ⟨heq, ?_⟩
    have hbe : blks C = blks D := eq_of_subset_of_ncard_le hb heq.ge hD.1
    have hr : rest C ⊆ rest D := fun n hn => ⟨h.1 hn.1, fun A hA => hn.2 A (by
      change A ∈ blks C
      rw [hbe]
      exact hA)⟩
    have hle := ncard_le_ncard hr hD.2.2
    obtain ⟨x, hxD, hxC⟩ := exists_of_ssubset h
    cases x with
    | nat n =>
      have hnr : n ∈ rest D \ rest C := by
        refine ⟨⟨hxD, fun A hA hnA => hxC (hP.2.1 A (by
          change A ∈ blks C
          rw [hbe]
          exact hA) n hnA)⟩, fun hn => hxC hn.1⟩
      have hlt := ncard_lt_ncard (ssubset_of_subset_of_ne hr fun e => hnr.2 (e ▸ hnr.1)) hD.2.2
      omega
    | blk A =>
      have hA : A ∈ blks C := by
        rw [hbe]
        exact hxD
      exact absurd hA hxC
    | top =>
      have hlt : ({Pt.top} ∩ C).ncard < ({Pt.top} ∩ D).ncard :=
        ncard_lt_ncard ⟨inter_subset_inter_right _ h.1, fun hsub =>
          hxC (hsub ⟨mem_singleton _, hxD⟩).2⟩ htf
      omega

/-- The space is Noetherian. -/
theorem noetherianSpace : NoetherianSpace Pt := by
  have hwf : WellFounded fun C D : Closeds Pt => C < D :=
    Subrelation.wf (r := InvImage (· < ·) fun C : Closeds Pt => size C)
      (fun {C D} (hCD : C < D) => size_lt (isClosed_iff.1 C.isClosed) (isClosed_iff.1 D.isClosed)
        (SetLike.coe_ssubset_coe.2 hCD))
      (InvImage.wf _ wellFounded_lt)
  have : WellFoundedLT (Closeds Pt) := hwf
  exact ((noetherianSpace_tfae Pt).out 1 2).2 this

/-! ### Sequential -/

/-- Points `b_A` for distinct `A` converge to every point. -/
theorem tendsto_blk_of_injective {f : ℕ → mad} (hf : Function.Injective f) (y : Pt) :
    Tendsto (fun n => Pt.blk (f n)) atTop (𝓝 y) := by
  refine tendsto_of_proper fun C hC _ => ?_
  rw [← Nat.cofinite_eq_atTop]
  exact (hC.1.preimage hf.injOn).eventually_cofinite_notMem

/-- The constant sequence `b_A` converges to every point of `A`. -/
theorem tendsto_blk_nat {A : mad} {n : ℕ} (hn : n ∈ (A : Set ℕ)) :
    Tendsto (fun _ : ℕ => Pt.blk A) atTop (𝓝 (Pt.nat n)) :=
  tendsto_of_proper fun _ hC hnC => Eventually.of_forall fun _ hA => hnC (hC.2.1 A hA n hn)

/-- Distinct naturals of `A` converge to `b_A`. -/
theorem tendsto_nat_blk {A : mad} {g : ℕ → ℕ} (hg : Function.Injective g)
    (hgA : ∀ k, g k ∈ (A : Set ℕ)) : Tendsto (fun k => Pt.nat (g k)) atTop (𝓝 (Pt.blk A)) := by
  refine tendsto_of_proper fun C hC hAC => ?_
  rw [← Nat.cofinite_eq_atTop]
  refine ((hC.trace hAC).preimage hg.injOn).eventually_cofinite_notMem.mono fun k hk hkC => ?_
  exact hk ⟨hgA k, hkC⟩

/-- The space is sequential. -/
theorem sequentialSpace : SequentialSpace Pt := by
  refine ⟨fun S hS => isClosed_iff.2 ?_⟩
  by_cases hb : (blks S).Finite
  swap
  · refine Or.inl (eq_univ_of_forall fun y => ?_)
    let e := Set.Infinite.natEmbedding _ hb
    exact hS (fun k => (e k).property)
      (tendsto_blk_of_injective (f := fun k => (e k).val)
        (fun a b h => e.injective (Subtype.ext h)) y)
  refine Or.inr ⟨hb, fun A hA n hn => hS (fun _ => hA) (tendsto_blk_nat hn), ?_⟩
  by_contra hr
  obtain ⟨A, hAm, hA⟩ := mad_max hr
  let e := Set.Infinite.natEmbedding _ hA
  have hAS : Pt.blk ⟨A, hAm⟩ ∈ S :=
    hS (fun k => (e k).property.1.1)
      (tendsto_nat_blk (A := ⟨A, hAm⟩) (g := fun k => (e k).val)
        (fun a b h => e.injective (Subtype.ext h)) fun k => (e k).property.2)
  exact (e 0).property.1.2 ⟨A, hAm⟩ hAS (e 0).property.2

/-! ### Not Fréchet–Urysohn -/

/-- The extra point lies in the closure of the naturals. -/
theorem top_mem_closure : Pt.top ∈ closure (range Pt.nat) := by
  rcases isClosed_iff.1 (isClosed_closure (s := range Pt.nat)) with h | hP
  · rw [h]
    exact mem_univ _
  have : Infinite mad := mad_infinite.to_subtype
  obtain ⟨A, hA⟩ := hP.1.exists_notMem
  refine absurd ((hP.trace hA).subset fun n hn => ⟨hn, subset_closure ⟨n, rfl⟩⟩) ?_
  exact mad_isAD.1 A A.property

/-- No sequence of naturals converges to the extra point. -/
theorem not_tendsto_top (g : ℕ → ℕ) : ¬Tendsto (fun n => Pt.nat (g n)) atTop (𝓝 Pt.top) := by
  intro hg
  by_cases hR : (range g).Finite
  · have hP : Proper (Pt.nat '' range g) :=
      ⟨by simp [blks], fun _ h => by simp at h, hR.subset fun n hn => by
        obtain ⟨m, hm, hmn⟩ := hn.1
        cases hmn
        exact hm⟩
    obtain ⟨N, hN⟩ := (eventually_not_mem hg hP (by simp)).exists
    exact hN ⟨g N, mem_range_self N, rfl⟩
  obtain ⟨A, hAm, hA⟩ := mad_max hR
  have hP : Proper ({Pt.blk ⟨A, hAm⟩} ∪ Pt.nat '' A) := by
    refine ⟨(finite_singleton (⟨A, hAm⟩ : mad)).subset fun B hB => ?_, fun B hB n hn => ?_, ?_⟩
    · simpa only [mem_singleton_iff, blks, singleton_union, mem_insert_iff, Pt.blk.injEq,
        mem_image, reduceCtorEq, and_false, exists_const, or_false, ofPred_eq_eq_singleton] using hB
    · have : B = ⟨A, hAm⟩ := by simpa only [singleton_union, mem_insert_iff, Pt.blk.injEq,
        mem_image, reduceCtorEq, and_false, exists_const, or_false] using hB
      subst this
      exact Or.inr ⟨n, hn, rfl⟩
    · refine finite_empty.subset fun n hn => ?_
      have hnA : n ∈ A := by simpa only [singleton_union, mem_insert_iff, reduceCtorEq, mem_image,
          Pt.nat.injEq, exists_eq_right, false_or] using hn.1
      exact hn.2 ⟨A, hAm⟩ (Or.inl rfl) hnA
  obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_not_mem hg hP (by simp))
  refine hA ((finite_Iio N).image g |>.subset ?_)
  rintro _ ⟨⟨k, rfl⟩, hk⟩
  refine ⟨k, ?_, rfl⟩
  by_contra hkN
  exact hN k (not_lt.1 hkN) (Or.inr ⟨g k, hk, rfl⟩)

/-- The space is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace Pt := by
  intro _
  obtain ⟨x, hx, hxt⟩ := mem_closure_iff_seq_limit.1 top_mem_closure
  choose g hg using hx
  have : x = fun n => Pt.nat (g n) := funext fun n => (hg n).symm
  subst this
  exact not_tendsto_top g hxt

end TopologyByExample.MadSequentialNoetherian

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.RigidCellLabels
section _Consolidated_003

/-!
# Cardinal labels for cells

We choose an infinite set large enough to label all its elements by distinct cardinals
strictly between the cardinality of the power set of the reals and that of the set itself.
An ordinal fixed point supplies enough labels. At each level we can use the same index set
for the cells and for the points in their interiors, and partition the next level of cells
into families of the prescribed cardinalities.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Ordinal Cardinal Metric
open scoped Cardinal Ordinal

namespace TopologyByExample.RigidCellLabels

/-- The initial ordinal used to place all labels above the specified bound. -/
@[expose] def start : Ordinal.{0} := ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠)).ord

/-- A fixed point of the shifted enumeration of infinite initial ordinals. -/
@[expose] def bound : Ordinal.{0} := nfp (fun α ↦ omega (start + α)) 0

private theorem card_bound : bound.card = ℵ_ (start + bound) := by
  have h : omega (start + bound) = bound :=
    nfp_fp (isNormal_omega.comp (isNormal_add_right start)) 0
  exact (congrArg Ordinal.card h).symm.trans (card_omega _)

/-- The common index set of the levels. -/
def CellIndex := bound.ToType

private theorem large (α : Ordinal.{0}) : 2 ^ 𝔠 < ℵ_ (start + α) :=
  (cantor (2 ^ 𝔠)).trans_le <|
    (le_aleph_ord _).trans (aleph.monotone (le_add_right (le_refl start)))

/-- The set of indices has cardinality strictly greater than the power set of the reals. -/
theorem large_index : 2 ^ 𝔠 < #CellIndex := by
  unfold CellIndex
  rw [mk_toType, card_bound]
  exact large _

private theorem infinite_size : ℵ₀ ≤ #CellIndex :=
  aleph0_le_continuum.trans ((cantor _).trans large_index).le

/-- A distinguished index. -/
def a₀ : CellIndex := Classical.choice (mk_ne_zero_iff.mp (aleph0_pos.trans_le infinite_size).ne')

private def index : ℕ × CellIndex ≃ CellIndex := by
  refine Classical.choice (Cardinal.eq.mp ?_)
  rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_nat]
  exact mul_eq_right infinite_size infinite_size aleph0_pos.ne'

/-- The number of cells to attach at each point. -/
def label (p : ℕ × CellIndex) : Cardinal.{0} :=
  ℵ_ (start + typein (α := bound.ToType) (· < ·) (index p))

/-- The number of incident cells uniquely identifies a point. -/
theorem label_injective : Function.Injective label :=
  aleph.injective.comp ((isNormal_add_right start).strictMono.injective.comp
    ((typein_injective (α := bound.ToType) (· < ·)).comp index.injective))

/-- Each label is larger than the power set of the reals. -/
theorem large_label (p : ℕ × CellIndex) : 2 ^ 𝔠 < label p := large _

/-- Even the smallest label dominates the continuum. -/
theorem continuum_le_label (p : ℕ × CellIndex) : 𝔠 ≤ label p :=
  ((cantor 𝔠).trans (large_label p)).le

private theorem upper (p : ℕ × CellIndex) : label p < #CellIndex := by
  unfold CellIndex
  rw [mk_toType, card_bound]
  exact aleph.strictMono ((isNormal_add_right start).strictMono (typein_lt_self (index p)))

private theorem ball_size (n : ℕ) : #↥(ball (0 : Fin n → ℝ) 1) ≤ 𝔠 := by
  refine (mk_subtype_le _).trans ?_
  rw [mk_arrow, Cardinal.lift_id, Cardinal.lift_id, mk_real]
  exact (power_le_power_left continuum_pos.ne' (mk_le_aleph0_iff.mpr inferInstance)).trans
    continuum_power_aleph0.le

/-- The points of a level can be indexed by its cells and coordinates in the open ball. -/
def levelEquiv (n : ℕ) : (CellIndex × ↥(ball (0 : Fin n → ℝ) 1)) ≃ CellIndex := by
  refine Classical.choice (Cardinal.eq.mp ?_)
  rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id]
  apply mul_eq_left infinite_size ((ball_size n).trans ((cantor _).trans large_index).le)
  exact mk_ne_zero_iff.mpr ⟨⟨0, mem_ball_self zero_lt_one⟩⟩

/-- At each level the cells above a point can be enumerated by the point's label. -/
def fiberEquiv (n : ℕ) : CellIndex ≃ Σ a : CellIndex, (label (n, a)).out := by
  refine Classical.choice (Cardinal.eq.mp ?_)
  apply le_antisymm
  · have hn (a : CellIndex) : Nonempty (label (n, a)).out := by
      rw [← mk_ne_zero_iff, mk_out]
      exact (continuum_pos.trans_le (continuum_le_label _)).ne'
    exact mk_le_of_injective (f := fun a ↦ ⟨a, Classical.choice (hn a)⟩)
      (fun _ _ h ↦ congrArg Sigma.fst h)
  · rw [mk_sigma]
    simp only [mk_out]
    refine (sum_le_sum _ (fun _ ↦ #CellIndex) fun a ↦ (upper (n, a)).le).trans ?_
    rw [sum_const, Cardinal.lift_id, mul_eq_self infinite_size]

end TopologyByExample.RigidCellLabels

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.SigmaLevel
section _Consolidated_004

/-!
# A sequentially compact, totally separated space that is not a Baire space

Let `C = ℕ → Bool` be the Cantor space. The points are the functions `f : ℝ → C` that are
constant, with value the *level* of `f`, off a countable set. Take the pointwise topology and
make open, in addition, the sets `L n` of points whose level `c` has first nonzero coordinate at
index at least `n`.

* Every `L n` is dense: a point can be changed off any finite set of coordinates to have any
  level, in particular one in `L n` and in every `L m` containing the point. Their intersection
  is empty, so the space is not a Baire space.
* The space is sequentially compact: the exceptional sets of a sequence lie in one countable
  set `E`, so the sequence is controlled by its restrictions to `E` and its levels, which lie in
  a compact metrizable space; a convergent subsequence there converges in the space, since the
  sets `L n` are pulled back from open sets of levels.
* The space is totally separated, since its topology is finer than the pointwise one.
  Hence it is also countably compact and Hausdorff.

The declarations are in the namespace `TopologyByExample.SigmaLevel`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.SigmaLevel

/-- The Cantor space, the alphabet of the levels. -/
abbrev C : Type := ℕ → Bool

/-- Functions `ℝ → C` that are constant off a countable set. -/
@[ext]
structure Pt : Type where
  /-- The underlying function. -/
  val : ℝ → C
  /-- The function is constant off a countable set. -/
  prop : ∃ c : C, {x | val x ≠ c}.Countable

/-- A function constant off a countable set has only one such constant value. -/
theorem eqOfCountable {g : ℝ → C} {c c' : C} (h : {x | g x ≠ c}.Countable)
    (h' : {x | g x ≠ c'}.Countable) : c = c' := by
  obtain ⟨x, hx⟩ : ∃ x, x ∉ {x | g x ≠ c} ∪ {x | g x ≠ c'} := by
    by_contra hne
    push Not at hne
    exact Cardinal.not_countable_real ((h.union h').mono fun x _ ↦ hne x)
  simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hx
  exact hx.1.symm.trans hx.2

/-- The level of a point: its value off a countable set. -/
noncomputable def level (f : Pt) : C := f.prop.choose

/-- A point takes its level off a countable set. -/
theorem levelSpec (f : Pt) : {x | f.val x ≠ level f}.Countable := f.prop.choose_spec

/-- The level is the value taken off a countable set. -/
theorem levelEq {f : Pt} {c : C} (h : {x | f.val x ≠ c}.Countable) : level f = c :=
  eqOfCountable (levelSpec f) h

/-- Nonzero levels with no `1` before index `n`. -/
def D (n : ℕ) : Set C := {a | (∀ j < n, a j = false) ∧ ∃ k, a k = true}

/-- The sets `D n` are open. -/
theorem isOpenD (n : ℕ) : IsOpen (D n) := by
  change IsOpen ({a : C | ∀ j < n, a j = false} ∩ {a | ∃ k, a k = true})
  refine IsOpen.inter ?_ ?_
  · have : {a : C | ∀ j < n, a j = false} = ⋂ j ∈ Finset.range n, {a | a j = false} := by
      ext; simp only [mem_ofPred_eq, Finset.mem_range, mem_iInter]
    rw [this]
    exact isOpen_biInter_finset fun j _ ↦ by
      change IsOpen ((fun a : C ↦ a j) ⁻¹' {false})
      exact (isOpen_discrete _).preimage (continuous_apply j)
  · have : {a : C | ∃ k, a k = true} = ⋃ k, {a | a k = true} := by ext; simp only [mem_ofPred_eq,
      mem_iUnion]
    rw [this]
    exact isOpen_iUnion fun k ↦ by
      change IsOpen ((fun a : C ↦ a k) ⁻¹' {true})
      exact (isOpen_discrete _).preimage (continuous_apply k)

/-- The points whose level lies in `D n`. -/
def L (n : ℕ) : Set Pt := {f | level f ∈ D n}

/-- The pointwise topology, refined by making every `L n` open. -/
instance : TopologicalSpace Pt :=
  TopologicalSpace.induced Pt.val inferInstance ⊓ TopologicalSpace.generateFrom (range L)

/-- The neighbourhoods of a point. -/
theorem nhdsEq (f : Pt) :
    𝓝 f = comap Pt.val (𝓝 f.val) ⊓ ⨅ s ∈ {s | f ∈ s ∧ s ∈ range L}, 𝓟 s := by
  have h := @nhds_inf Pt (TopologicalSpace.induced Pt.val inferInstance)
    (TopologicalSpace.generateFrom (range L)) f
  rw [nhds_induced] at h
  exact h.trans (congrArg (comap Pt.val (𝓝 f.val) ⊓ ·) TopologicalSpace.nhds_generateFrom)

/-- The underlying function depends continuously on the point. -/
theorem continuousVal : Continuous Pt.val :=
  continuous_iff_le_induced.2 inf_le_left

/-- The sets `L n` are open. -/
theorem isOpenL (n : ℕ) : IsOpen (L n) :=
  TopologicalSpace.le_def.1 (inf_le_right : (inferInstance : TopologicalSpace Pt) ≤ _) _
    (TopologicalSpace.GenerateOpen.basic _ ⟨n, rfl⟩)

/-- The sets `L n` are dense. -/
theorem denseL (n : ℕ) : Dense (L n) := by
  classical
  intro f
  rw [mem_closure_iff_nhds, nhdsEq]
  intro t ht
  obtain ⟨A, hA, B, hB, rfl⟩ := mem_inf_iff.1 ht
  obtain ⟨V, hV, hVA⟩ := mem_comap.1 hA
  rw [nhds_pi, Filter.mem_pi'] at hV
  obtain ⟨I, tt, htt, hsub⟩ := hV
  obtain ⟨d, hdn, hdm⟩ : ∃ d : C, d ∈ D n ∧ ∀ m, level f ∈ D m → d ∈ D m := by
    by_cases hc : ∃ k, level f k = true
    · obtain ⟨k, hk⟩ := hc
      refine ⟨fun j ↦ decide (j = n + k), ⟨fun j hj ↦ ?_, n + k, by simp⟩,
        fun m hm ↦ ⟨fun j hj ↦ ?_, n + k, by simp⟩⟩
      · simp only [decide_eq_false_iff_not]; omega
      · have hkm : m ≤ k := by
          by_contra h
          have := hm.1 k (by omega)
          rw [hk] at this
          exact Bool.noConfusion this
        simp only [decide_eq_false_iff_not]; omega
    · refine ⟨fun j ↦ decide (j = n), ⟨fun j hj ↦ ?_, n, by simp⟩, fun m hm ↦ absurd hm.2 hc⟩
      simp only [decide_eq_false_iff_not]; omega
  have hcount : {x | (fun x ↦ if x ∈ I then f.val x else d) x ≠ d}.Countable := by
    refine (I.finite_toSet.subset fun x hx ↦ ?_).countable
    by_contra hxI
    have hxI' : x ∉ I := fun h ↦ hxI (Finset.mem_coe.2 h)
    simp only [ne_eq, ite_eq_right_iff, not_imp, mem_ofPred_eq, hxI', false_and] at hx
  let y : Pt := ⟨fun x ↦ if x ∈ I then f.val x else d, ⟨d, hcount⟩⟩
  have hly : level y = d := levelEq hcount
  have hT : 𝓟 {g : Pt | ∀ m, f ∈ L m → g ∈ L m} ≤
      ⨅ s ∈ {s | f ∈ s ∧ s ∈ range L}, 𝓟 s := by
    refine le_iInf₂ fun s hs ↦ principal_mono.2 fun g hg ↦ ?_
    obtain ⟨hfs, m, rfl⟩ := hs
    exact hg m hfs
  refine ⟨y, ⟨hVA (hsub fun i hi ↦ ?_), hT hB fun m hm ↦ ?_⟩, ?_⟩
  · simp only [y, Finset.mem_coe.1 hi, ite_true]
    exact mem_of_mem_nhds (htt i)
  · change level y ∈ D m
    rw [hly]
    exact hdm m hm
  · change level y ∈ D n
    rw [hly]
    exact hdn

/-- The space is nonempty. -/
instance : Nonempty Pt := ⟨⟨fun _ ↦ fun _ ↦ false, ⟨fun _ ↦ false, by simp⟩⟩⟩

/-- The space is not a Baire space. -/
theorem notBaireSpace : ¬ BaireSpace Pt := by
  intro _
  have hd := dense_iInter_of_isOpen_nat isOpenL denseL
  have hempty : ⋂ n, L n = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun f hf ↦ ?_
    rw [mem_iInter] at hf
    obtain ⟨k, hk⟩ := (hf 0).2
    have := (hf (k + 1)).1 k (Nat.lt_succ_self k)
    rw [hk] at this
    exact Bool.noConfusion this
  rw [hempty] at hd
  simpa only [isClosed_empty, IsClosed.closure_eq,
      mem_empty_iff_false] using hd (Classical.arbitrary Pt)

/-- The space is Hausdorff. -/
theorem t2Space : T2Space Pt :=
  T2Space.of_injective_continuous (fun _ _ h ↦ Pt.ext h) continuousVal

/-- The space is totally separated. -/
theorem totallySeparatedSpace : TotallySeparatedSpace Pt := by
  refine ⟨fun f _ g _ hfg ↦ ?_⟩
  obtain ⟨x, hx⟩ : ∃ x, f.val x ≠ g.val x := by
    by_contra h
    push Not at h
    exact hfg (Pt.ext (funext h))
  obtain ⟨k, hk⟩ : ∃ k, f.val x k ≠ g.val x k := by
    by_contra h
    push Not at h
    exact hx (funext h)
  have hcont : Continuous fun h : Pt ↦ h.val x k :=
    (continuous_apply k).comp ((continuous_apply x).comp continuousVal)
  set U : Set Pt := (fun h : Pt ↦ h.val x k) ⁻¹' {f.val x k}
  refine ⟨U, Uᶜ, (isOpen_discrete _).preimage hcont,
    ((isClosed_discrete _).preimage hcont).isOpen_compl, rfl, fun h ↦ hk h.symm, by simp,
    disjoint_compl_right⟩

/-- The space is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace Pt := by
  classical
  refine ⟨fun u _ ↦ ?_⟩
  set E : Set ℝ := ⋃ k, {x | (u k).val x ≠ level (u k)}
  have hE : E.Countable := countable_iUnion fun k ↦ levelSpec (u k)
  have : Countable E := hE.to_subtype
  let ψ : ℕ → (E → C) × C := fun k ↦ (fun e ↦ (u k).val e, level (u k))
  obtain ⟨⟨r, c⟩, φ, hφ, hψ⟩ := SeqCompactSpace.tendsto_subseq ψ
  have hout : ∀ k, ∀ x ∉ E, (u k).val x = level (u k) := fun k x hx ↦ by
    by_contra h
    exact hx (mem_iUnion.2 ⟨k, h⟩)
  have hcount : {x | (fun x ↦ if hx : x ∈ E then r ⟨x, hx⟩ else c) x ≠ c}.Countable := by
    refine hE.mono fun x hx ↦ ?_
    by_contra hxE
    simp only [ne_eq, dite_eq_right_iff, not_forall, mem_ofPred_eq, hxE, IsEmpty.exists_iff] at hx
  let a : Pt := ⟨fun x ↦ if hx : x ∈ E then r ⟨x, hx⟩ else c, ⟨c, hcount⟩⟩
  have hla : level a = c := levelEq hcount
  refine ⟨a, mem_univ _, φ, hφ, ?_⟩
  rw [nhdsEq, tendsto_inf, tendsto_comap_iff]
  constructor
  · refine tendsto_pi_nhds.2 fun x ↦ ?_
    by_cases hx : x ∈ E
    · have := (((continuous_apply (⟨x, hx⟩ : E)).comp continuous_fst).tendsto (r, c)).comp hψ
      simpa [a, hx, ψ, Function.comp_def] using this
    · have := (continuous_snd.tendsto (r, c)).comp hψ
      simpa [a, hx, ψ, Function.comp_def, hout _ x hx] using this
  · simp only [tendsto_iInf, tendsto_principal]
    rintro s ⟨has, n, rfl⟩
    have hc : c ∈ D n := hla ▸ has
    have := ((continuous_snd.tendsto (r, c)).comp hψ) ((isOpenD n).mem_nhds hc)
    simpa only [L, comp_apply, mem_ofPred_eq, eventually_atTop, comp_def, mem_map, mem_atTop_sets,
        mem_preimage] using this

end TopologyByExample.SigmaLevel

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.TailTopologyGroup
section _Consolidated_005

/-!
# Groups of finitely supported functions with the tail topology

Let `ι` be a linear order without largest element and `M` an abelian group. On the group
`ι →₀ M` of finitely supported functions we use the *tail topology*, in which the basic
neighbourhoods of `x` are the sets of functions agreeing with `x` below some index `β`
(`tailTopology`). It is a `T₁` group topology (`tail_isTopologicalAddGroup`, `tail_t1Space`).

* If every countable subset of `ι` is bounded above, a coherent family of restrictions to initial
  segments has finite support, so `ι →₀ M` is closed in every Hausdorff topological group into
  which it embeds as a topological subgroup (`tail_isClosed_range`).
* The subgroup `evenSubgroup ι` of finitely supported `ι → ZMod 2` with an even number of nonzero
  values is not closed in `ι →₀ ZMod 2`, since its closure contains functions of odd parity
  (`not_isClosed_evenSubgroup`).

Now let `Pos` be the positive hyperreals: a linear order without largest element in which every
countable subset is bounded above (`pos_exists_gt`). Both `Pos →₀ ℝ*` and `evenSubgroup Pos` are
coded bijectively by finite lists of pairs of positive hyperreals (a list of gaps and labels, and
a list of consecutive gaps respectively). A neighbourhood of a point corresponds on both sides to
the lists extending its code by an entry whose first gap is large, so the two codings compose to a
homeomorphism (`homeo`). Thus a Hausdorff group closed in every Hausdorff group containing it can be
homeomorphic to one that is not.

The topologies are scoped instances in the namespace `TopologyByExample.TailTopologyGroup`.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TailTopologyGroup

open Set Filter Function Topology
open scoped Hyperreal

section TailTopology

variable {ι M : Type*} [LinearOrder ι] [Nonempty ι] [AddCommGroup M]

/-- The tail topology on finitely supported functions: a set is open when with each point `x` it
contains all functions agreeing with `x` below some index `β`. -/
@[reducible] def tailTopology (ι M : Type*) [LinearOrder ι] [Nonempty ι] [AddCommGroup M] :
    TopologicalSpace (ι →₀ M) where
  IsOpen s := ∀ x ∈ s, ∃ β : ι, ∀ y : ι →₀ M, (∀ a < β, y a = x a) → y ∈ s
  isOpen_univ := fun _ _ => ⟨Classical.arbitrary ι, fun _ _ => trivial⟩
  isOpen_inter := by
    intro s t hs ht x hx
    obtain ⟨β, hβ⟩ := hs x hx.1
    obtain ⟨β', hβ'⟩ := ht x hx.2
    exact ⟨max β β', fun y hy => ⟨hβ y fun a ha => hy a (lt_max_of_lt_left ha),
      hβ' y fun a ha => hy a (lt_max_of_lt_right ha)⟩⟩
  isOpen_sUnion := by
    intro S hS x hx
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨β, hβ⟩ := hS s hs x hxs
    exact ⟨β, fun y hy => ⟨s, hs, hβ y hy⟩⟩

attribute [scoped instance] tailTopology

/-- Basic neighbourhoods of `x` in the tail topology: the functions agreeing with `x` below `β`. -/
theorem tail_nhds_basis (x : ι →₀ M) :
    (𝓝 x).HasBasis (fun _ : ι => True) fun β => {y | ∀ a < β, y a = x a} := by
  refine ⟨fun s => ⟨fun hs => ?_, fun ⟨β, _, hβ⟩ => ?_⟩⟩
  · obtain ⟨t, hts, ht, hxt⟩ := mem_nhds_iff.1 hs
    obtain ⟨β, hβ⟩ := ht x hxt
    exact ⟨β, trivial, fun y hy => hts (hβ y hy)⟩
  · exact mem_nhds_iff.2 ⟨_, hβ, fun y hy => ⟨β, fun z hz a ha => (hz a ha).trans (hy a ha)⟩,
      fun _ _ => rfl⟩

/-- The tail topology is a group topology. -/
theorem tail_isTopologicalAddGroup : IsTopologicalAddGroup (ι →₀ M) where
  continuous_add := by
    refine continuous_iff_continuousAt.2 fun p => ?_
    rw [ContinuousAt, nhds_prod_eq]
    refine (((tail_nhds_basis p.1).prod (tail_nhds_basis p.2)).tendsto_iff
      (tail_nhds_basis (p.1 + p.2))).2 fun β _ => ⟨(β, β), ⟨trivial, trivial⟩, fun q hq a ha => ?_⟩
    change (q.1 + q.2) a = (p.1 + p.2) a
    rw [Finsupp.add_apply, Finsupp.add_apply, hq.1 a ha, hq.2 a ha]
  continuous_neg := by
    refine continuous_iff_continuousAt.2 fun x => ?_
    refine ((tail_nhds_basis x).tendsto_iff (tail_nhds_basis (-x))).2
      fun β _ => ⟨β, trivial, fun y hy a ha => ?_⟩
    change (-y) a = (-x) a
    rw [Finsupp.neg_apply, Finsupp.neg_apply, hy a ha]

/-- The tail topology is `T₁` when the index order has no largest element. -/
theorem tail_t1Space [NoMaxOrder ι] : T1Space (ι →₀ M) := by
  refine ⟨fun x => isOpen_compl_iff.1 fun y hy => ?_⟩
  obtain ⟨a, ha⟩ := DFunLike.ne_iff.1 (show y ≠ x from hy)
  obtain ⟨β, hβ⟩ := exists_gt a
  exact ⟨β, fun z hz hzx => ha (by rw [← hz a hβ, Set.mem_singleton_iff.1 hzx])⟩

attribute [scoped instance] tail_isTopologicalAddGroup tail_t1Space

/-- If every countable set of indices is bounded above, then the group of finitely supported
functions with the tail topology is closed in every Hausdorff topological group into which it
embeds homomorphically. -/
theorem tail_isClosed_range [NoMaxOrder ι] (hbd : ∀ f : ℕ → ι, ∃ b, ∀ n, f n < b)
    {H : Type*} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H]
    (φ : Multiplicative (ι →₀ M) →* H) (hφ : IsEmbedding φ) : IsClosed (range φ) := by
  let ψ : (ι →₀ M) → H := fun g => φ (Multiplicative.ofAdd g)
  have hψsub : ∀ g g', ψ (g - g') = ψ g / ψ g' := fun g g' => by
    simp only [ψ, ofAdd_sub, map_div]
  have hψadd : ∀ g g', ψ (g + g') = ψ g * ψ g' := fun g g' => by
    simp only [ψ, ofAdd_add, map_mul]
  have hψ : IsEmbedding ψ := hφ
  have hψ0 : ψ 0 = 1 := map_one φ
  refine isClosed_of_closure_subset fun z hz => ?_
  have hz' : ∀ N ∈ 𝓝 z, ∃ g, ψ g ∈ N := fun N hN => by
    obtain ⟨_, hy, ⟨g, rfl⟩⟩ := mem_closure_iff_nhds.1 hz N hN
    exact ⟨Multiplicative.toAdd g, hy⟩
  have hA : ∀ β : ι, ∃ N ∈ 𝓝 z, ∀ g g', ψ g ∈ N → ψ g' ∈ N → ∀ a < β, g a = g' a := by
    intro β
    have hU : {y : ι →₀ M | ∀ a < β, y a = (0 : ι →₀ M) a} ∈ 𝓝 (0 : ι →₀ M) :=
      (tail_nhds_basis 0).mem_of_mem trivial
    rw [hψ.nhds_eq_comap, hψ0] at hU
    obtain ⟨W, hW, hWU⟩ := hU
    have hdiv : Tendsto (fun p : H × H => p.1 / p.2) (𝓝 z ×ˢ 𝓝 z) (𝓝 1) := by
      have h := (tendsto_fst (f := 𝓝 z) (g := 𝓝 z)).div' tendsto_snd
      rwa [div_self'] at h
    obtain ⟨N, hN, hNW⟩ := mem_prod_self_iff.1 (hdiv hW)
    refine ⟨N, hN, fun g g' hg hg' a ha => ?_⟩
    have h1 : ψ (g - g') ∈ W := by
      rw [hψsub]
      exact hNW (mk_mem_prod hg hg')
    have h2 := hWU h1 a ha
    simpa only [Finsupp.coe_sub, Pi.sub_apply, Finsupp.coe_zero, Pi.zero_apply,
        sub_eq_zero] using h2
  choose N hN hNag using hA
  choose g hg using fun β => hz' (N β) (hN β)
  choose b hb using fun a : ι => exists_gt a
  let c : ι → M := fun a => g (b a) a
  have hc : ∀ β, ∀ a < β, g β a = c a := by
    intro β a ha
    obtain ⟨g', hg'⟩ := hz' (N β ∩ N (b a)) (inter_mem (hN β) (hN (b a)))
    change g β a = g (b a) a
    rw [hNag β (g β) g' (hg β) hg'.1 a ha, hNag (b a) (g (b a)) g' (hg (b a)) hg'.2 a (hb a)]
  have hfin : (Function.support c).Finite := by
    by_contra hinf
    obtain ⟨β, hβ⟩ := hbd fun n => ((Set.Infinite.natEmbedding _ hinf) n : ι)
    have hsub : range (fun n => ((Set.Infinite.natEmbedding _ hinf) n : ι)) ⊆ (g β).support := by
      rintro _ ⟨n, rfl⟩
      rw [Finset.mem_coe, Finsupp.mem_support_iff, hc β _ (hβ n)]
      exact ((Set.Infinite.natEmbedding _ hinf) n).property
    exact (infinite_range_of_injective
      (Subtype.val_injective.comp (Set.Infinite.natEmbedding _ hinf).injective))
      ((g β).support.finite_toSet.subset hsub)
  let c' : ι →₀ M := Finsupp.ofSupportFinite c hfin
  have hc' : ∀ a, c' a = c a := fun a => rfl
  refine ⟨Multiplicative.ofAdd c', ?_⟩
  change ψ c' = z
  by_contra hne
  have hopen : {ψ c'}ᶜ ∈ 𝓝 z := isOpen_compl_singleton.mem_nhds (Ne.symm hne)
  have hmul : Tendsto (fun p : H × H => p.1 * p.2) (𝓝 1 ×ˢ 𝓝 z) (𝓝 z) := by
    have := (continuous_mul : Continuous fun p : H × H => p.1 * p.2).tendsto (1, z)
    simpa only [nhds_prod_eq, one_mul] using this
  obtain ⟨N₁, hN₁, N₂, hN₂, hsub⟩ := mem_prod_iff.1 (hmul hopen)
  have hpre : ψ ⁻¹' N₁ ∈ 𝓝 (0 : ι →₀ M) :=
    hψ.continuous.continuousAt.preimage_mem_nhds (by rwa [hψ0])
  obtain ⟨β, -, hβ⟩ := (tail_nhds_basis 0).mem_iff.1 hpre
  obtain ⟨g', hg'⟩ := hz' (N₂ ∩ N β) (inter_mem hN₂ (hN β))
  have h1 : ψ (c' - g') ∈ N₁ := hβ fun a ha => by
    rw [Finsupp.sub_apply, hc', ← hc β a ha, hNag β (g β) g' (hg β) hg'.2 a ha, sub_self]
    rfl
  have h2 : ψ (c' - g') * ψ g' ∈ {ψ c'}ᶜ := mem_preimage.1 (hsub (mk_mem_prod h1 hg'.1))
  rw [← hψadd, sub_add_cancel] at h2
  exact h2 rfl

/-- The sum of the values of a finitely supported `ZMod 2`-valued function. -/
def paritySum (ι : Type*) : (ι →₀ ZMod 2) →+ ZMod 2 :=
  Finsupp.liftAddHom fun _ => AddMonoidHom.id (ZMod 2)

omit [LinearOrder ι] [Nonempty ι] in
/-- The parity sum of a single value is that value. -/
theorem paritySum_single (a : ι) (d : ZMod 2) : paritySum ι (Finsupp.single a d) = d := by
  simp only [paritySum, Finsupp.liftAddHom_apply, AddMonoidHom.coe_id, id_eq,
      Finsupp.sum_single_index]

/-- The subgroup of finitely supported `ZMod 2`-valued functions with an even number of nonzero
values, as a multiplicative group. -/
def evenSubgroup (ι : Type*) : Subgroup (Multiplicative (ι →₀ ZMod 2)) :=
  AddSubgroup.toSubgroup (paritySum ι).ker

/-- The even subgroup is not closed in the Hausdorff group of all finitely supported functions:
its closure contains functions of odd parity. -/
theorem not_isClosed_evenSubgroup [NoMaxOrder ι] :
    ¬ IsClosed ((evenSubgroup ι : Subgroup (Multiplicative (ι →₀ ZMod 2))) :
      Set (Multiplicative (ι →₀ ZMod 2))) := by
  intro hcl
  have hcl' : IsClosed {x : ι →₀ ZMod 2 | paritySum ι x = 0} := hcl
  let a₀ : ι := Classical.arbitrary ι
  have hmem : Finsupp.single a₀ (1 : ZMod 2) ∈ closure {x : ι →₀ ZMod 2 | paritySum ι x = 0} := by
    refine (mem_closure_iff_nhds_basis (tail_nhds_basis _)).2 fun β _ => ?_
    obtain ⟨b, hb⟩ := exists_gt β
    refine ⟨Finsupp.single a₀ 1 + Finsupp.single b 1, ?_, fun a ha => ?_⟩
    · change paritySum ι _ = 0
      rw [map_add, paritySum_single, paritySum_single]
      decide
    · rw [Finsupp.add_apply, Finsupp.single_eq_of_ne' (ha.trans hb).ne', add_zero]
  have h0 : paritySum ι (Finsupp.single a₀ (1 : ZMod 2)) = 0 := hcl'.closure_subset hmem
  rw [paritySum_single] at h0
  exact one_ne_zero h0

end TailTopology

/-! ### The index order -/

/-- The positive hyperreals. -/
abbrev Pos : Type := {a : ℝ* // 0 < a}

scoped instance : Nonempty Pos := ⟨⟨1, one_pos⟩⟩

scoped instance : NoMaxOrder Pos :=
  ⟨fun a => ⟨⟨a.val + 1, by linarith [a.property]⟩, show a.val < a.val + 1 by linarith⟩⟩

/-- Every sequence of hyperreals is bounded above. -/
theorem hyperreal_exists_gt (f : ℕ → ℝ*) : ∃ b, ∀ n, f n < b := by
  choose g hg using fun n => Hyperreal.ofSeq_surjective (f n)
  refine ⟨Hyperreal.ofSeq fun k => ∑ i ∈ Finset.range (k + 1), |g i k| + 1, fun n => ?_⟩
  rw [← hg n, Hyperreal.ofSeq_lt_ofSeq]
  refine ((eventually_ge_atTop n).filter_mono Nat.hyperfilter_le_atTop).mono fun k hk => ?_
  calc g n k ≤ |g n k| := le_abs_self _
    _ ≤ ∑ i ∈ Finset.range (k + 1), |g i k| :=
      Finset.single_le_sum (f := fun i => |g i k|) (fun i _ => abs_nonneg _)
        (Finset.mem_range.2 (by omega))
    _ < _ := lt_add_one _

/-- Every sequence of positive hyperreals is bounded above. -/
theorem pos_exists_gt (f : ℕ → Pos) : ∃ b, ∀ n, f n < b := by
  obtain ⟨b, hb⟩ := hyperreal_exists_gt fun n => (f n).val
  exact ⟨⟨|b| + 1, by positivity⟩, fun n => show (f n).val < |b| + 1 by
    linarith [hb n, le_abs_self b]⟩

/-- A bijection from the positive hyperreals onto the nonzero hyperreals. -/
theorem exists_label : ∃ e : Pos → ℝ*, Injective e ∧ (∀ t, e t ≠ 0) ∧
    ∀ d : ℝ*, d ≠ 0 → ∃ t, e t = d := by
  let f0 : ℝ* → ℝ* := fun d => if 0 < d then d + 1 else (1 - d)⁻¹
  have hf0 : ∀ d, 0 < f0 d := fun d => by
    simp only [f0]
    split_ifs with h
    · linarith
    · exact inv_pos.2 (by linarith [not_lt.1 h])
  have hf0inj : Injective f0 := by
    intro d d' h
    simp only [f0] at h
    split_ifs at h with h1 h2 h2
    · linarith
    · have := inv_le_one_of_one_le₀ (show (1 : ℝ*) ≤ 1 - d' by linarith [not_lt.1 h2])
      linarith
    · have := inv_le_one_of_one_le₀ (show (1 : ℝ*) ≤ 1 - d by linarith [not_lt.1 h1])
      linarith
    · have := inv_injective h
      linarith
  let f : {d : ℝ* // d ≠ 0} → Pos := fun d => ⟨f0 d.val, hf0 d.val⟩
  have hf : Injective f := fun d d' h => Subtype.ext (hf0inj (Subtype.ext_iff.1 h))
  let g : Pos → {d : ℝ* // d ≠ 0} := fun a => ⟨a.val, a.property.ne'⟩
  have hg : Injective g := fun a b h =>
    Subtype.ext (show a.val = b.val from congrArg (fun x : {d : ℝ* // d ≠ 0} => x.val) h)
  obtain ⟨σ, hσ⟩ := Function.Embedding.schroeder_bernstein hg hf
  refine ⟨fun t => (σ t).val, fun a b h => hσ.1 (Subtype.ext h), fun t => (σ t).property,
    fun d hd => ?_⟩
  obtain ⟨t, ht⟩ := hσ.2 ⟨d, hd⟩
  exact ⟨t, congrArg Subtype.val ht⟩

/-! ### Coding finitely supported functions by lists of gaps -/

section Coding

variable {T D : Type} [AddCommGroup D] (e : T → D)

/-- The decoder: starting from the offset `o`, each entry `(ρ, t)` of the list places the value
`e t` at the position `ρ` beyond the previous position. -/
def dec : ℝ* → List (Pos × T) → (ℝ* →₀ D)
  | _, [] => 0
  | o, p :: t => Finsupp.single (o + p.1) (e p.2) + dec (o + p.1) t

/-- The total length of the gaps of a list. -/
def len : List (Pos × T) → ℝ*
  | [] => 0
  | p :: t => p.1 + len t

/-- `u` is empty or its first gap is at least `b`. -/
def Ext (b : ℝ*) (u : List (Pos × T)) : Prop := ∀ p t, u = p :: t → b ≤ (p.1 : ℝ*)

/-- The total length of the gaps is nonnegative. -/
theorem len_nonneg : ∀ s : List (Pos × T), 0 ≤ len s
  | [] => le_rfl
  | p :: t => add_nonneg p.1.property.le (len_nonneg t)

/-- The decoded function vanishes at and below the offset. -/
theorem dec_apply_of_le : ∀ (s : List (Pos × T)) (o a : ℝ*), a ≤ o → dec e o s a = 0
  | [], _, _, _ => rfl
  | p :: t, o, a, h => by
    have h1 : a < o + p.1 := lt_of_le_of_lt h (lt_add_of_pos_right o p.1.property)
    rw [dec, Finsupp.add_apply, Finsupp.single_eq_of_ne' h1.ne',
      dec_apply_of_le t _ _ h1.le, add_zero]

/-- The decoded function vanishes below its first position. -/
theorem dec_cons_apply_of_lt (p : Pos × T) (t : List (Pos × T)) (o a : ℝ*) (h : a < o + p.1) :
    dec e o (p :: t) a = 0 := by
  rw [dec, Finsupp.add_apply, Finsupp.single_eq_of_ne' h.ne',
    dec_apply_of_le e t _ _ h.le, add_zero]

/-- The value of the decoded function at its first position is the first label. -/
theorem dec_cons_apply_self (p : Pos × T) (t : List (Pos × T)) (o : ℝ*) :
    dec e o (p :: t) (o + p.1) = e p.2 := by
  rw [dec, Finsupp.add_apply, Finsupp.single_eq_same, dec_apply_of_le e t _ _ le_rfl, add_zero]

/-- Decoding a concatenation: the second list is decoded beyond the first. -/
theorem dec_append : ∀ (s u : List (Pos × T)) (o : ℝ*),
    dec e o (s ++ u) = dec e o s + dec e (o + len s) u
  | [], u, o => by simp only [List.nil_append, dec, len, add_zero, zero_add]
  | p :: t, u, o => by
    simp only [List.cons_append, dec, len, dec_append t u, add_assoc]

/-- Appending a list whose first gap is at least `b` does not change the values below
`o + len s + b`. -/
theorem dec_append_apply (s u : List (Pos × T)) (o b a : ℝ*) (hu : Ext b u)
    (ha : a < o + len s + b) : dec e o (s ++ u) a = dec e o s a := by
  rw [dec_append, Finsupp.add_apply]
  cases u with
  | nil => simp only [dec, Finsupp.coe_zero, Pi.zero_apply, add_zero]
  | cons p t =>
    rw [dec_cons_apply_of_lt e p t _ _ (by linarith [hu p t rfl]), add_zero]

/-- If `dec e o s'` agrees with `dec e o s` below `β`, where `β` lies beyond the support of
`dec e o s`, then `s'` extends `s` by a list whose first gap reaches `β`. -/
theorem exists_append_of_agree (he0 : ∀ t, e t ≠ 0) (hinj : Injective e) :
    ∀ (s s' : List (Pos × T)) (o β : ℝ*), o + len s < β →
      (∀ a < β, dec e o s' a = dec e o s a) → ∃ u, s' = s ++ u ∧ Ext (β - (o + len s)) u
  | [], s', o, β, _, h => by
    refine ⟨s', rfl, fun p t hpt => ?_⟩
    subst hpt
    by_contra hlt
    have hlt' : o + p.1 < β := by
      simp only [len] at hlt
      linarith [not_le.1 hlt]
    have h1 := h _ hlt'
    rw [dec_cons_apply_self] at h1
    exact he0 _ h1
  | q :: s₁, [], o, β, hβ, h => by
    exfalso
    have hq : o + q.1 < β := by
      simp only [len] at hβ
      linarith [len_nonneg s₁]
    have h1 := h _ hq
    rw [dec_cons_apply_self] at h1
    exact he0 _ h1.symm
  | q :: s₁, p :: t, o, β, hβ, h => by
    have hq : o + q.1 < β := by
      simp only [len] at hβ
      linarith [len_nonneg s₁]
    have hpq : (p.1 : ℝ*) = q.1 := by
      rcases lt_trichotomy (p.1 : ℝ*) q.1 with hlt | heq | hgt
      · exfalso
        have h1 := h (o + p.1) (by linarith)
        rw [dec_cons_apply_self, dec_cons_apply_of_lt e q s₁ o (o + p.1) (by linarith)] at h1
        exact he0 _ h1
      · exact heq
      · exfalso
        have h1 := h (o + q.1) hq
        rw [dec_cons_apply_self, dec_cons_apply_of_lt e p t o (o + q.1) (by linarith)] at h1
        exact he0 _ h1.symm
    have hp2 : p.2 = q.2 := by
      have h1 := h (o + q.1) hq
      rw [dec_cons_apply_self, ← hpq, dec_cons_apply_self] at h1
      exact hinj h1
    have hpq' : p = q := Prod.ext (Subtype.ext hpq) hp2
    subst hpq'
    obtain ⟨u, hu, hext⟩ := exists_append_of_agree he0 hinj s₁ t (o + p.1) β
      (by simp only [len] at hβ; linarith) (fun a ha => by
        have h1 := h a ha
        rw [dec, dec, Finsupp.add_apply, Finsupp.add_apply] at h1
        exact add_left_cancel h1)
    refine ⟨u, by rw [hu, List.cons_append], ?_⟩
    simpa only [len, add_assoc] using hext

/-- The decoder is injective when the labels are nonzero and distinct. -/
theorem dec_injective (he0 : ∀ t, e t ≠ 0) (hinj : Injective e) (o : ℝ*) :
    Injective (dec e o) := by
  intro s s' h
  obtain ⟨u, hu, -⟩ := exists_append_of_agree e he0 hinj s s' o (o + len s + 1) (by linarith)
    (fun a _ => by rw [h])
  obtain ⟨u', hu', -⟩ := exists_append_of_agree e he0 hinj s' s o (o + len s' + 1) (by linarith)
    (fun a _ => by rw [h])
  have h1 := congrArg List.length hu
  have h2 := congrArg List.length hu'
  rw [List.length_append] at h1 h2
  have hu0 : u = [] := List.eq_nil_of_length_eq_zero (by omega)
  rw [hu, hu0, List.append_nil]

/-- Every finitely supported function supported beyond the offset is decoded from a list. -/
theorem exists_dec_eq (hsurj : ∀ d : D, d ≠ 0 → ∃ t, e t = d) (f : ℝ* →₀ D) :
    ∀ o : ℝ*, (∀ c ∈ f.support, o < c) → ∃ s, dec e o s = f := by
  induction f using Finsupp.induction_on_min with
  | zero => exact fun o _ => ⟨[], rfl⟩
  | single_add a b f hf hb ih =>
    intro o ho
    have hfa : f a = 0 := by
      by_contra h
      exact lt_irrefl a (hf a (Finsupp.mem_support_iff.2 h))
    have hoa : o < a := ho a (by
      rw [Finsupp.mem_support_iff, Finsupp.add_apply, Finsupp.single_eq_same, hfa, add_zero]
      exact hb)
    obtain ⟨ξ, hξ⟩ := hsurj b hb
    obtain ⟨s, hs⟩ := ih a hf
    exact ⟨(⟨a - o, sub_pos.2 hoa⟩, ξ) :: s, by simp only [dec, add_sub_cancel, hξ, hs]⟩

/-- The decoder with values restricted to the positive hyperreals. -/
def decP (s : List (Pos × T)) : Pos →₀ D := (dec e 0 s).subtypeDomain fun a => 0 < a

/-- The restricted decoder agrees pointwise with the decoder. -/
theorem decP_apply (s : List (Pos × T)) (a : Pos) : decP e s a = dec e 0 s a := rfl

/-- Every finitely supported function on the positive hyperreals is decoded from a list. -/
theorem decP_surjective (hsurj : ∀ d : D, d ≠ 0 → ∃ t, e t = d) : Surjective (decP e) := by
  classical
  intro f
  obtain ⟨s, hs⟩ := exists_dec_eq e hsurj f.extendDomain 0 fun c hc =>
    Finsupp.support_extendDomain_subset f (Finset.mem_coe.2 hc)
  exact ⟨s, by rw [decP, hs, Finsupp.subtypeDomain_extendDomain]⟩

/-- The restricted decoder is injective. -/
theorem decP_injective (he0 : ∀ t, e t ≠ 0) (hinj : Injective e) : Injective (decP e) := by
  intro s s' h
  refine dec_injective e he0 hinj 0 (Finsupp.ext fun a => ?_)
  rcases le_or_gt a 0 with ha | ha
  · rw [dec_apply_of_le e s 0 a ha, dec_apply_of_le e s' 0 a ha]
  · exact DFunLike.congr_fun h (⟨a, ha⟩ : Pos)

/-- Extensions of a list by a list with a large first gap decode into any given neighbourhood. -/
theorem decP_ext_mem_nhds (s : List (Pos × T)) {M : Set (Pos →₀ D)} (hM : M ∈ 𝓝 (decP e s)) :
    ∃ b : ℝ*, ∀ u, Ext b u → decP e (s ++ u) ∈ M := by
  obtain ⟨β, -, hβ⟩ := (tail_nhds_basis (decP e s)).mem_iff.1 hM
  refine ⟨β.val - len s, fun u hu => hβ fun a ha => ?_⟩
  have ha' : (a : ℝ*) < β := ha
  exact dec_append_apply e s u 0 _ a hu (by linarith)

/-- Some neighbourhood of a decoded point only contains points decoded from extensions with a
large first gap. -/
theorem decP_nhds_ext (he0 : ∀ t, e t ≠ 0) (hinj : Injective e) (s : List (Pos × T)) (b : ℝ*) :
    ∃ N ∈ 𝓝 (decP e s), ∀ s', decP e s' ∈ N → ∃ u, s' = s ++ u ∧ Ext b u := by
  have hβpos : (0 : ℝ*) < len s + |b| + 1 := by linarith [len_nonneg s, abs_nonneg b]
  refine ⟨_, (tail_nhds_basis (decP e s)).mem_of_mem (i := ⟨len s + |b| + 1, hβpos⟩) trivial,
    fun s' hs' => ?_⟩
  obtain ⟨u, hu, hext⟩ := exists_append_of_agree e he0 hinj s s' 0 (len s + |b| + 1)
    (by linarith [abs_nonneg b]) (fun a ha => by
      rcases le_or_gt a 0 with ha0 | ha0
      · rw [dec_apply_of_le e s 0 a ha0, dec_apply_of_le e s' 0 a ha0]
      · exact hs' ⟨a, ha0⟩ ha)
  exact ⟨u, hu, fun p t hpt => le_trans (by linarith [le_abs_self b]) (hext p t hpt)⟩

end Coding

/-- A map between two spaces coded by lists is continuous as soon as neighbourhoods in the source
force extensions with a large first gap, and such extensions stay in neighbourhoods in the
target. -/
theorem tree_continuous {T X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (dX : List (Pos × T) → X) (dY : List (Pos × T) → Y) (f : X → Y)
    (hsurj : Surjective dX) (hf : ∀ s, f (dX s) = dY s)
    (hN : ∀ s (b : ℝ*), ∃ N ∈ 𝓝 (dX s), ∀ s', dX s' ∈ N → ∃ u, s' = s ++ u ∧ Ext b u)
    (hE : ∀ s, ∀ M ∈ 𝓝 (dY s), ∃ b : ℝ*, ∀ u, Ext b u → dY (s ++ u) ∈ M) : Continuous f := by
  refine continuous_iff_continuousAt.2 fun x => ?_
  obtain ⟨s, rfl⟩ := hsurj x
  intro M hM
  rw [hf] at hM
  obtain ⟨b, hb⟩ := hE s M hM
  obtain ⟨N, hN', hNs⟩ := hN s b
  refine mem_map.2 (mem_of_superset hN' fun x' hx' => ?_)
  obtain ⟨s', rfl⟩ := hsurj x'
  obtain ⟨u, rfl, hu⟩ := hNs s' hx'
  change f (dX (s ++ u)) ∈ M
  rw [hf]
  exact hb u hu

/-! ### The two groups and the homeomorphism -/

section Homeo

/-- The constant label used to code `ZMod 2`-valued functions. -/
def one2 : Unit → ZMod 2 := fun _ => 1

/-- The constant label is nonzero. -/
theorem one2_ne_zero (t : Unit) : one2 t ≠ 0 := one_ne_zero

/-- The constant label is injective, its domain being a singleton. -/
theorem one2_injective : Injective one2 := fun _ _ _ => rfl

/-- The constant label attains the only nonzero element of `ZMod 2`. -/
theorem one2_surjective (d : ZMod 2) (hd : d ≠ 0) : ∃ t, one2 t = d := by
  refine ⟨(), ?_⟩
  revert d
  decide

/-- Split every pair of gaps into two consecutive unlabelled entries. -/
def flat : List (Pos × Pos) → List (Pos × Unit)
  | [] => []
  | p :: t => (p.1, ()) :: (p.2, ()) :: flat t

/-- Splitting pairs commutes with concatenation. -/
theorem flat_append : ∀ s u : List (Pos × Pos), flat (s ++ u) = flat s ++ flat u
  | [], _ => rfl
  | p :: t, u => by simp only [List.cons_append, flat, flat_append t u]

/-- Splitting pairs doubles the length. -/
theorem length_flat : ∀ s : List (Pos × Pos), (flat s).length = 2 * s.length
  | [] => rfl
  | p :: t => by simp only [flat, List.length_cons, length_flat t]; omega

/-- Splitting pairs does not change the first gap. -/
theorem ext_flat {b : ℝ*} {u : List (Pos × Pos)} : Ext b (flat u) ↔ Ext b u := by
  cases u with
  | nil => exact ⟨fun _ _ _ h => (by cases h), fun _ _ _ h => (by cases h)⟩
  | cons q u =>
    refine ⟨fun h p t hpt => ?_, fun h p t hpt => ?_⟩
    · rw [← (List.cons.inj hpt).1]
      exact h (q.1, ()) ((q.2, ()) :: flat u) rfl
    · rw [← (List.cons.inj (hpt : (q.1, ()) :: (q.2, ()) :: flat u = p :: t)).1]
      exact h q u rfl

/-- If the splitting of `s'` begins with the splitting of `s`, then `s'` begins with `s`. -/
theorem flat_prefix : ∀ (s s' : List (Pos × Pos)) (v : List (Pos × Unit)),
    flat s' = flat s ++ v → ∃ u, s' = s ++ u ∧ v = flat u
  | [], s', v, h => ⟨s', rfl, h.symm⟩
  | q :: s₁, [], v, h => by simp only [flat, List.cons_append, List.nil_eq, reduceCtorEq] at h
  | q :: s₁, p :: t, v, h => by
    simp only [flat, List.cons_append, List.cons.injEq, Prod.mk.injEq, and_true] at h
    obtain ⟨h1, h2, h3⟩ := h
    obtain ⟨u, rfl, rfl⟩ := flat_prefix s₁ t v h3
    exact ⟨u, by rw [show p = q from Prod.ext h1 h2, List.cons_append], rfl⟩

/-- Splitting pairs is injective. -/
theorem flat_injective : Injective flat := by
  intro s s' h
  obtain ⟨u, hu, hv⟩ := flat_prefix s s' [] (by rw [List.append_nil, h])
  cases u with
  | nil => rw [hu, List.append_nil]
  | cons p t => cases hv

/-- Every list of even length is the splitting of a list of pairs. -/
theorem exists_flat_of_even : ∀ l : List (Pos × Unit), Even l.length → ∃ s, l = flat s
  | [], _ => ⟨[], rfl⟩
  | [x], h => by simp only [List.length_cons, List.length_nil, zero_add, Nat.not_even_one] at h
  | x :: y :: l, h => by
    obtain ⟨s, rfl⟩ := exists_flat_of_even l (by
      rw [List.length_cons, List.length_cons] at h
      obtain ⟨k, hk⟩ := h
      exact ⟨k - 1, by omega⟩)
    exact ⟨(x.1, y.1) :: s, rfl⟩

/-- Restricting a single value at a positive position. -/
theorem subtypeDomain_single_pos (a : ℝ*) (ha : 0 < a) (d : ZMod 2) :
    (Finsupp.single a d).subtypeDomain (fun a : ℝ* => 0 < a) =
      Finsupp.single (⟨a, ha⟩ : Pos) d := by
  classical
  rw [← Finsupp.extendDomain_single (⟨a, ha⟩ : Pos) d, Finsupp.subtypeDomain_extendDomain]

/-- The parity sum of a decoded function is the parity of the length of the list. -/
theorem paritySum_dec : ∀ (l : List (Pos × Unit)) (o : ℝ*), 0 ≤ o →
    paritySum Pos ((dec one2 o l).subtypeDomain fun a => 0 < a) = (l.length : ZMod 2)
  | [], _, _ => by simp only [dec, Finsupp.subtypeDomain_zero, map_zero, List.length_nil,
      Nat.cast_zero]
  | p :: t, o, ho => by
    have hpos : 0 < o + p.1 := add_pos_of_nonneg_of_pos ho p.1.property
    rw [dec, Finsupp.subtypeDomain_add, map_add, paritySum_dec t _ hpos.le,
      subtypeDomain_single_pos _ hpos, paritySum_single, List.length_cons, Nat.cast_succ,
      add_comm]
    rfl

/-- The parity sum of a decoded function is the parity of the length of the list. -/
theorem paritySum_decP (l : List (Pos × Unit)) :
    paritySum Pos (decP one2 l) = (l.length : ZMod 2) :=
  paritySum_dec l 0 le_rfl

/-- The coding of the even subgroup by lists of pairs of gaps. -/
def decK (s : List (Pos × Pos)) : evenSubgroup Pos :=
  ⟨Multiplicative.ofAdd (decP one2 (flat s)), show paritySum Pos (decP one2 (flat s)) = 0 by
    rw [paritySum_decP, length_flat, ZMod.natCast_eq_zero_iff_even]
    exact even_two_mul _⟩

/-- The coding of the even subgroup is injective. -/
theorem decK_injective : Injective decK := fun _ _ h =>
  flat_injective (decP_injective one2 one2_ne_zero one2_injective (congrArg Subtype.val h))

/-- The coding of the even subgroup is surjective. -/
theorem decK_surjective : Surjective decK := by
  intro y
  obtain ⟨l, hl⟩ := decP_surjective one2 one2_surjective (Multiplicative.toAdd y.val)
  have hy : paritySum Pos (Multiplicative.toAdd y.val) = 0 := y.property
  rw [← hl, paritySum_decP, ZMod.natCast_eq_zero_iff_even] at hy
  obtain ⟨s, rfl⟩ := exists_flat_of_even l hy
  exact ⟨s, Subtype.ext hl⟩

/-- Some neighbourhood of a point of the even subgroup only contains points coded by extensions
with a large first gap. -/
theorem decK_nhds_ext (s : List (Pos × Pos)) (b : ℝ*) :
    ∃ N ∈ 𝓝 (decK s), ∀ s', decK s' ∈ N → ∃ u, s' = s ++ u ∧ Ext b u := by
  obtain ⟨N, hN, hNs⟩ := decP_nhds_ext one2 one2_ne_zero one2_injective (flat s) b
  refine ⟨Subtype.val ⁻¹' N, continuous_subtypeVal.continuousAt.preimage_mem_nhds hN,
    fun s' hs' => ?_⟩
  obtain ⟨v, hv, hext⟩ := hNs (flat s') hs'
  obtain ⟨u, rfl, rfl⟩ := flat_prefix s s' v hv
  exact ⟨u, rfl, ext_flat.1 hext⟩

/-- Extensions of a code by a list with a large first gap stay in any given neighbourhood in the
even subgroup. -/
theorem decK_ext_mem_nhds (s : List (Pos × Pos)) (M : Set (evenSubgroup Pos))
    (hM : M ∈ 𝓝 (decK s)) : ∃ b : ℝ*, ∀ u, Ext b u → decK (s ++ u) ∈ M := by
  obtain ⟨N, hN, hNM⟩ := mem_nhds_subtype _ _ _ |>.1 hM
  obtain ⟨b, hb⟩ := decP_ext_mem_nhds one2 (flat s) hN
  refine ⟨b, fun u hu => hNM ?_⟩
  change decP one2 (flat (s ++ u)) ∈ N
  rw [flat_append]
  exact hb _ (ext_flat.2 hu)

/-- The complete group and the even subgroup are homeomorphic. -/
def homeo (e : Pos → ℝ*) (hinj : Injective e) (he0 : ∀ t, e t ≠ 0)
    (hsurj : ∀ d : ℝ*, d ≠ 0 → ∃ t, e t = d) : (Pos →₀ ℝ*) ≃ₜ evenSubgroup Pos where
  toEquiv := (Equiv.ofBijective (decP e)
    ⟨decP_injective e he0 hinj, decP_surjective e hsurj⟩).symm.trans
      (Equiv.ofBijective decK ⟨decK_injective, decK_surjective⟩)
  continuous_toFun := tree_continuous (decP e) decK _ (decP_surjective e hsurj)
    (fun s => congrArg decK ((Equiv.ofBijective (decP e)
      ⟨decP_injective e he0 hinj, decP_surjective e hsurj⟩).symm_apply_apply s))
    (decP_nhds_ext e he0 hinj) decK_ext_mem_nhds
  continuous_invFun := tree_continuous decK (decP e) _ decK_surjective
    (fun s => congrArg (decP e) ((Equiv.ofBijective decK
      ⟨decK_injective, decK_surjective⟩).symm_apply_apply s))
    decK_nhds_ext (fun s _ hM => decP_ext_mem_nhds e s hM)

end Homeo

end TopologyByExample.TailTopologyGroup

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.Wallace.FiniteCombinatorics
section _Consolidated_006

/-!
# Finite combinatorics used in the Wallace construction

This file formalizes the finite torsion-free-group bookkeeping used in Sections 4 and 5 of the
current paper:

* the reindexing part of the triangular enumeration;
* extraction of finite bounded-independent sets;
* uniform integer dependence for bounded finite vectors;
* bounded deletion of at most `|A|` points.

The paper writes integer bounds as `|c| ≤ M`.  We use `Int.natAbs c ≤ M`, which is
definitionally the corresponding natural-number inequality.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/FiniteCombinatorics.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and Mathlib
and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`; one proof
repaired (`zsmul_right_injective` now needs `HasUniqueDiv`; replaced by
`AddCommute.zsmul_right_inj`) and deprecated `if_pos`/`if_neg`/`dif_pos` renamed; upstream's `import
Mathlib` replaced by specific Mathlib imports; no statement changed. For this repository's linters,
docstrings were added to `equationSolution`, `BoundedVectorFamily.size`, `BoundedVectorFamily.vec`,
`chosenIntegerDependence`, `familyDependenceBound` and `MixedRelationFree`, and
`boundedIndependent_insert_of_not_forbidden` and `bounded_deletion` marked `@[nolint
unusedArguments]` (their `[IsAddTorsionFree G]` argument is unused but kept).

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped BigOperators
open Set

universe u v

namespace TopologyByExample.Wallace
namespace FiniteCombinatorics

noncomputable section

section Triangular

variable {I : Type u} {T : Type v} [LinearOrder I]

/-- The support condition in the triangular enumeration: every coordinate occurring in a term of
the sequence lies strictly below its assigned index. -/
def SupportedBelow (s : ℕ → I →₀ ℤ) (i : I) : Prop :=
  ∀ n j, j ∈ (s n).support → j < i

/-- Reindex a family by the range of an injective assignment of fresh upper bounds.

This is the final reindexing step of the triangular-coding lemma in the paper.  The genuinely
set-theoretic input of that lemma—that continuum many countable supports admit distinct upper
bounds below the initial ordinal of the continuum—is deliberately visible as `hbound`; it is not
silently postulated here. -/
theorem triangular_reindex
    (t : T → ℕ → I →₀ ℤ) (index : T ↪ I)
    (ht : Function.Injective t)
    (hbound : ∀ a, SupportedBelow (t a) (index a)) :
    ∃ (Λ : Set I) (s : Λ → ℕ → I →₀ ℤ),
      Function.Injective s ∧ Set.range s = Set.range t ∧
        ∀ α : Λ, SupportedBelow (s α) α := by
  let Λ : Set I := Set.range index
  let e : T ≃ Λ := Equiv.ofInjective index index.injective
  let s : Λ → ℕ → I →₀ ℤ := t ∘ e.symm
  refine ⟨Λ, s, ?_, ?_, ?_⟩
  · exact ht.comp e.symm.injective
  · ext z
    constructor
    · rintro ⟨a, rfl⟩
      exact ⟨e.symm a, rfl⟩
    · rintro ⟨a, rfl⟩
      exact ⟨e a, by simp only [Function.comp_apply, Equiv.symm_apply_apply, s]⟩
  · intro α
    have hα : (index (e.symm α) : I) = α := by
      exact Subtype.ext_iff.mp (e.apply_symm_apply α)
    simpa [s, SupportedBelow, hα] using hbound (e.symm α)

end Triangular

section Relations

variable {G : Type u} [AddCommGroup G]

/-- A finite set is `M`-independent if every integer relation whose coefficients have absolute
value at most `M` is trivial.  This is the paper's definition, specialized to a finite set. -/
def BoundedIndependent (M : ℕ) (X : Finset G) : Prop :=
  ∀ c : G → ℤ, (∀ x ∈ X, Int.natAbs (c x) ≤ M) →
    (∑ x ∈ X, c x • x) = 0 → ∀ x ∈ X, c x = 0

/-- A point is forbidden over `B` if it satisfies one of the finitely many bounded equations used
in the bounded-independence extraction argument. -/
def Forbidden (M : ℕ) (B : Finset G) (x : G) : Prop :=
  ∃ (q : ℤ) (c : B → ℤ), q ≠ 0 ∧ Int.natAbs q ≤ M ∧
    (∀ b, Int.natAbs (c b) ≤ M) ∧
      q • x + ∑ b, c b • (b : G) = 0

/-- The finite interval of integer coefficients of absolute value at most `M`. -/
def boundedIntFinset (M : ℕ) : Finset ℤ :=
  Finset.Icc (-(M : ℤ)) (M : ℤ)

@[simp]
theorem mem_boundedIntFinset_iff {M : ℕ} {z : ℤ} :
    z ∈ boundedIntFinset M ↔ Int.natAbs z ≤ M := by
  simp only [boundedIntFinset, Finset.mem_Icc]
  constructor
  · intro h
    have habs : |z| ≤ (M : ℤ) := abs_le.mpr h
    have hcast : (Int.natAbs z : ℤ) ≤ (M : ℤ) := by
      rw [Int.abs_eq_natAbs] at habs
      exact habs
    exact Int.ofNat_le.mp hcast
  · intro h
    apply abs_le.mp
    have hcast : (Int.natAbs z : ℤ) ≤ (M : ℤ) := Int.ofNat_le.mpr h
    rw [Int.abs_eq_natAbs]
    exact hcast

/-- All bounded coefficient functions on a finite set. -/
def coefficientPatterns (M : ℕ) (B : Finset G) : Finset (B → ℤ) := by
  classical
  exact Fintype.piFinset fun _ ↦ boundedIntFinset M

omit [AddCommGroup G] in
@[simp] theorem mem_coefficientPatterns_iff {M : ℕ} {B : Finset G} {c : B → ℤ} :
    c ∈ coefficientPatterns M B ↔ ∀ b, Int.natAbs (c b) ≤ M := by
  classical
  rw [coefficientPatterns, Fintype.mem_piFinset]
  simp only [mem_boundedIntFinset_iff]

/-- A solution `x` of `q • x + ∑ b, c b • b = 0`, if one exists, and `0` otherwise. -/
noncomputable def equationSolution (B : Finset G) (q : ℤ) (c : B → ℤ) : G :=
  by
    classical
    exact if h : ∃ x : G, q • x + ∑ b, c b • (b : G) = 0 then Classical.choose h else 0

theorem equationSolution_spec {B : Finset G} {q : ℤ} {c : B → ℤ}
    (h : ∃ x : G, q • x + ∑ b, c b • (b : G) = 0) :
    q • equationSolution B q c + ∑ b, c b • (b : G) = 0 := by
  classical
  simp only [equationSolution, dite_eq_left h]
  exact Classical.choose_spec h

/-- A concrete finite set containing every forbidden point. -/
noncomputable def forbiddenFinset (M : ℕ) (B : Finset G) : Finset G :=
  by
    classical
    exact ((boundedIntFinset M).erase 0 ×ˢ coefficientPatterns M B).image
      (fun p ↦ equationSolution B p.1 p.2)

theorem forbidden_mem_forbiddenFinset [IsAddTorsionFree G]
    {M : ℕ} {B : Finset G} {x : G} (hx : Forbidden M B x) :
    x ∈ forbiddenFinset M B := by
  classical
  rcases hx with ⟨q, c, hq0, hqM, hcM, hx⟩
  have hqmem : q ∈ (boundedIntFinset M).erase 0 := by
    simp only [Finset.mem_erase, ne_eq, hq0, not_false_eq_true, mem_boundedIntFinset_iff, hqM,
        and_self]
  have hcmem : c ∈ coefficientPatterns M B :=
    mem_coefficientPatterns_iff.mpr hcM
  have hw := equationSolution_spec (B := B) (q := q) (c := c) ⟨x, hx⟩
  have hqx : q • x = q • equationSolution B q c := by
    calc
      q • x = -(∑ b, c b • (b : G)) := eq_neg_of_add_eq_zero_left hx
      _ = q • equationSolution B q c := (eq_neg_of_add_eq_zero_left hw).symm
  have hxeq : x = equationSolution B q c :=
    ((AddCommute.all _ _).zsmul_right_inj hq0).mp hqx
  rw [hxeq]
  exact Finset.mem_image.mpr ⟨(q, c), Finset.mem_product.mpr ⟨hqmem, hcmem⟩, rfl⟩

@[nolint unusedArguments]
theorem boundedIndependent_insert_of_not_forbidden [IsAddTorsionFree G] [DecidableEq G]
    {M : ℕ} {Y : Finset G} {x : G}
    (hY : BoundedIndependent M Y) (hxY : x ∉ Y)
    (hx : ¬ Forbidden M Y x) : BoundedIndependent M (insert x Y) := by
  classical
  intro c hc hsum
  have hsum' : c x • x + ∑ y ∈ Y, c y • y = 0 := by
    simpa only [hxY, not_false_eq_true, Finset.sum_insert] using hsum
  have hcx : c x = 0 := by
    by_contra hcx0
    apply hx
    let cY : Y → ℤ := fun y ↦ c y
    refine ⟨c x, cY, hcx0, hc x (Finset.mem_insert_self x Y), ?_, ?_⟩
    · intro y
      exact hc y (Finset.mem_insert_of_mem y.property)
    · rw [← Finset.sum_finset_coe] at hsum'
      exact hsum'
  have hsumY : ∑ y ∈ Y, c y • y = 0 := by
    simpa only [hcx, zero_smul, zero_add] using hsum'
  have hcY : ∀ y ∈ Y, c y = 0 :=
    hY c (fun y hy ↦ hc y (Finset.mem_insert_of_mem hy)) hsumY
  intro z hz
  rcases Finset.mem_insert.mp hz with rfl | hzY
  · exact hcx
  · exact hcY z hzY

/-- **Bounded-independence extraction** (Lemma `lem:finite-extraction` in the paper).

Every infinite subset of a torsion-free Abelian group contains an `M`-independent finite subset
of any prescribed cardinality `N`. -/
theorem exists_boundedIndependent_finset [IsAddTorsionFree G]
    {S : Set G} (hS : S.Infinite) (M N : ℕ) :
    ∃ X : Finset G, (X : Set G) ⊆ S ∧ X.card = N ∧ BoundedIndependent M X := by
  classical
  induction N with
  | zero =>
      refine ⟨∅, by simp, by simp, ?_⟩
      intro c _ _ x hx
      simp only [Finset.notMem_empty] at hx
  | succ N ih =>
      obtain ⟨Y, hYS, hYcard, hYind⟩ := ih
      obtain ⟨x, hxS, hxout⟩ :=
        hS.exists_notMem_finset (Y ∪ forbiddenFinset M Y)
      have hxY : x ∉ Y := fun hx ↦ hxout (Finset.mem_union_left _ hx)
      have hxforbidden : ¬ Forbidden M Y x := by
        intro hx
        exact hxout (Finset.mem_union_right _ (forbidden_mem_forbiddenFinset hx))
      refine ⟨insert x Y, ?_, ?_,
        boundedIndependent_insert_of_not_forbidden hYind hxY hxforbidden⟩
      · intro z hz
        rcases Finset.mem_insert.mp hz with rfl | hz
        · exact hxS
        · exact hYS hz
      · simp [Finset.card_insert_of_notMem hxY, hYcard]

section IntegerDependence

/-- `s+1` integer vectors in `ℤ^s` have a nontrivial integer dependence.

We first obtain a rational dependence by the dimension theorem and then clear all denominators
using mathlib's localization API. -/
theorem exists_integer_dependence (s : ℕ) (b : Fin (s + 1) → Fin s → ℤ) :
    ∃ coeff : Fin (s + 1) → ℤ,
      (∃ i, coeff i ≠ 0) ∧ ∀ j, ∑ i, coeff i * b i j = 0 := by
  classical
  let v : Fin (s + 1) → (Fin s → ℚ) := fun i j ↦ (b i j : ℚ)
  have hv : ¬ LinearIndependent ℚ v := by
    intro hli
    have hcard := hli.fintype_card_le_finrank
    simp only [Fintype.card_fin, Module.finrank_fintype_fun_eq_card, add_le_iff_nonpos_right,
        nonpos_iff_eq_zero, one_ne_zero] at hcard
  obtain ⟨g, hgsum, i₀, hgi₀⟩ := Fintype.not_linearIndependent_iff.mp hv
  let D : Submonoid.pos ℤ :=
    IsLocalization.commonDenom (Submonoid.pos ℤ) Finset.univ g
  let coeff : Fin (s + 1) → ℤ := fun i ↦
    IsLocalization.integerMultiple (Submonoid.pos ℤ) Finset.univ g
      ⟨i, Finset.mem_univ i⟩
  have hcoeffCast (i : Fin (s + 1)) : (coeff i : ℚ) = (D : ℤ) • g i := by
    exact IsLocalization.map_integerMultiple (Submonoid.pos ℤ) Finset.univ g
      ⟨i, Finset.mem_univ i⟩
  have hD0 : (D : ℤ) ≠ 0 := ne_of_gt D.property
  have hcoeffi₀ : coeff i₀ ≠ 0 := by
    intro hzero
    have hz : (D : ℤ) • g i₀ = 0 := by
      rw [← hcoeffCast]
      simp only [hzero, Int.cast_zero]
    have : g i₀ = 0 := by
      simpa only [zsmul_eq_mul, mul_eq_zero, Int.cast_eq_zero, hD0, false_or] using hz
    exact hgi₀ this
  refine ⟨coeff, ⟨i₀, hcoeffi₀⟩, ?_⟩
  intro j
  have hcoord : ∑ i, g i * (b i j : ℚ) = 0 := by
    have := congrFun hgsum j
    simpa only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] using this
  have hcast : ((∑ i, coeff i * b i j : ℤ) : ℚ) = 0 := by
    simp only [Int.cast_sum, Int.cast_mul]
    simp_rw [hcoeffCast]
    simp_rw [← Int.cast_smul_eq_zsmul ℚ, smul_eq_mul]
    simp_rw [mul_assoc]
    rw [← Finset.mul_sum]
    simp only [hcoord, mul_zero]
  exact_mod_cast hcast

/-- Integer coefficients in `[-Q,Q]`, as a finite type. -/
abbrev BoundedInt (Q : ℕ) := ↑(boundedIntFinset Q)

/-- All bounded vector families of every dimension at most `r`. -/
structure BoundedVectorFamily (r Q : ℕ) where
  /-- The dimension `s ≤ r`. -/
  size : Fin (r + 1)
  /-- The `s + 1` vectors of `ℤ^s`, with entries in `[-Q, Q]`. -/
  vec : Fin (size + 1) → Fin size → BoundedInt Q
deriving Fintype

/-- A chosen nontrivial integer dependence among the vectors of `B`. -/
noncomputable def chosenIntegerDependence {r Q : ℕ} (B : BoundedVectorFamily r Q) :
    Fin (B.size + 1) → ℤ :=
  Classical.choose <| exists_integer_dependence B.size fun i j ↦ B.vec i j

theorem chosenIntegerDependence_spec {r Q : ℕ} (B : BoundedVectorFamily r Q) :
    (∃ i, chosenIntegerDependence B i ≠ 0) ∧
      ∀ j, ∑ i, chosenIntegerDependence B i * (B.vec i j : ℤ) = 0 :=
  Classical.choose_spec <| exists_integer_dependence B.size fun i j ↦ B.vec i j

/-- The largest absolute value of a coefficient of `chosenIntegerDependence B`. -/
noncomputable def familyDependenceBound {r Q : ℕ} (B : BoundedVectorFamily r Q) : ℕ :=
  Finset.univ.sup fun i ↦ Int.natAbs (chosenIntegerDependence B i)

/-- A uniform bound for an integer dependence among any `s+1` vectors in `ℤ^s`, for `s ≤ r`,
whose entries have absolute value at most `Q`.  Finiteness of the parameter space gives the
uniformity; no unproved determinant estimate is used. -/
noncomputable def integerDependenceBound (r Q : ℕ) : ℕ :=
  Finset.univ.sup fun B : BoundedVectorFamily r Q ↦ familyDependenceBound B

theorem exists_uniform_integer_dependence
    {r Q s : ℕ} (hs : s ≤ r) (b : Fin (s + 1) → Fin s → ℤ)
    (hb : ∀ i j, Int.natAbs (b i j) ≤ Q) :
    ∃ coeff : Fin (s + 1) → ℤ,
      (∃ i, coeff i ≠ 0) ∧
        (∀ j, ∑ i, coeff i * b i j = 0) ∧
          ∀ i, Int.natAbs (coeff i) ≤ integerDependenceBound r Q := by
  classical
  let B : BoundedVectorFamily r Q :=
    { size := ⟨s, Nat.lt_succ_iff.mpr hs⟩
      vec := fun i j ↦ ⟨b i j, mem_boundedIntFinset_iff.mpr (hb i j)⟩ }
  let coeff : Fin (s + 1) → ℤ := chosenIntegerDependence B
  have hspec := chosenIntegerDependence_spec B
  refine ⟨coeff, hspec.1, ?_, ?_⟩
  · intro j
    exact hspec.2 j
  · intro i
    apply le_trans (Finset.le_sup (s := Finset.univ) (f := fun k ↦
      Int.natAbs (chosenIntegerDependence B k)) (Finset.mem_univ i))
    exact Finset.le_sup (s := Finset.univ) (f := familyDependenceBound)
      (Finset.mem_univ B)

end IntegerDependence

section BoundedDeletion

/-- A bounded relation using both the finite families `A` and `Y`. -/
def HasMixedRelation (Q : ℕ) (A Y : Finset G) : Prop :=
  ∃ (b c : G → ℤ),
    (∀ a ∈ A, Int.natAbs (b a) ≤ Q) ∧
    (∀ y ∈ Y, Int.natAbs (c y) ≤ Q) ∧
    (∃ a ∈ A, b a ≠ 0) ∧
    (∃ y ∈ Y, c y ≠ 0) ∧
      (∑ a ∈ A, b a • a) + ∑ y ∈ Y, c y • y = 0

/-- There is no mixed relation with coefficients bounded by `Q` between `A` and `Y`. -/
def MixedRelationFree (Q : ℕ) (A Y : Finset G) : Prop :=
  ¬ HasMixedRelation Q A Y

theorem mixedRelationFree_empty (Q : ℕ) (A : Finset G) :
    MixedRelationFree Q A ∅ := by
  rintro ⟨b, c, hb, hc, hb0, hc0, hsum⟩
  simp only [Finset.notMem_empty, ne_eq, false_and, exists_const] at hc0

/-- A maximal relation-free subset of `X`.  Maximality is by cardinality and therefore implies
that adjoining any omitted point creates a mixed relation. -/
theorem exists_maximal_mixedRelationFree [DecidableEq G] (Q : ℕ) (A X : Finset G) :
    ∃ Y : Finset G, Y ⊆ X ∧ MixedRelationFree Q A Y ∧
      ∀ x ∈ X, x ∉ Y → HasMixedRelation Q A (insert x Y) := by
  classical
  let candidates : Finset (Finset G) :=
    X.powerset.filter fun Y ↦ MixedRelationFree Q A Y
  have hempty : ∅ ∈ candidates := by
    simp only [Finset.mem_filter, Finset.mem_powerset, Finset.empty_subset,
        mixedRelationFree_empty, and_self, candidates]
  have hne : candidates.Nonempty := ⟨∅, hempty⟩
  obtain ⟨Y, hYmem, hYmax⟩ := candidates.exists_mem_eq_sup hne Finset.card
  have hYX : Y ⊆ X := by
    exact Finset.mem_powerset.mp (Finset.mem_filter.mp hYmem).1
  have hYfree : MixedRelationFree Q A Y := (Finset.mem_filter.mp hYmem).2
  refine ⟨Y, hYX, hYfree, ?_⟩
  intro x hxX hxY
  by_contra hfree
  have hinsertX : insert x Y ⊆ X := by
    intro z hz
    rcases Finset.mem_insert.mp hz with rfl | hzY
    · exact hxX
    · exact hYX hzY
  have hinsertMem : insert x Y ∈ candidates := by
    exact Finset.mem_filter.mpr
      ⟨Finset.mem_powerset.mpr hinsertX, hfree⟩
  have hle : (insert x Y).card ≤ candidates.sup Finset.card :=
    Finset.le_sup (s := candidates) (f := Finset.card) hinsertMem
  rw [hYmax, Finset.card_insert_of_notMem hxY] at hle
  omega

theorem mixedRelation_insert_witness [DecidableEq G]
    {Q : ℕ} {A Y : Finset G} {x : G}
    (hY : MixedRelationFree Q A Y) (hxY : x ∉ Y)
    (hrel : HasMixedRelation Q A (insert x Y)) :
    ∃ (b c : G → ℤ),
      (∀ a ∈ A, Int.natAbs (b a) ≤ Q) ∧
      (∀ z ∈ insert x Y, Int.natAbs (c z) ≤ Q) ∧
      (∃ a ∈ A, b a ≠ 0) ∧ c x ≠ 0 ∧
        (∑ a ∈ A, b a • a) + ∑ z ∈ insert x Y, c z • z = 0 := by
  rcases hrel with ⟨b, c, hbQ, hcQ, hb0, hc0, hsum⟩
  have hcx : c x ≠ 0 := by
    intro hcx0
    apply hY
    refine ⟨b, c, hbQ, ?_, hb0, ?_, ?_⟩
    · intro y hy
      exact hcQ y (Finset.mem_insert_of_mem hy)
    · rcases hc0 with ⟨z, hz, hcz⟩
      rcases Finset.mem_insert.mp hz with rfl | hzY
      · exact (hcz hcx0).elim
      · exact ⟨z, hzY, hcz⟩
    · simpa only [hxY, not_false_eq_true, Finset.sum_insert, hcx0, zero_smul, zero_add] using hsum
  exact ⟨b, c, hbQ, hcQ, hb0, hcx, hsum⟩

/-- The independence threshold from the current paper.  Here `integerDependenceBound r Q` is
the finite maximum denoted by `B(r,Q)`, so this is exactly `M(r,Q) = (r+1) B(r,Q) Q`. -/
noncomputable def deletionIndependenceBound (r Q : ℕ) : ℕ :=
  (r + 1) * (integerDependenceBound r Q * Q)

/-- **Bounded deletion** (Lemma `lem:bounded-deletion` in the paper).

From an adequately bounded-independent finite set `X`, delete at most `|A|` points so that no
bounded relation uses both `A` and the retained set.  The threshold and the conclusion—including
the sharp deletion count `|X \ Y| ≤ |A|`—are the ones in the paper. -/
@[nolint unusedArguments]
theorem bounded_deletion [IsAddTorsionFree G] [DecidableEq G]
    (r Q : ℕ) (A X : Finset G) (hAr : A.card ≤ r)
    (hX : BoundedIndependent (deletionIndependenceBound r Q) X) :
    ∃ Y : Finset G, Y ⊆ X ∧ (X \ Y).card ≤ A.card ∧ MixedRelationFree Q A Y := by
  classical
  obtain ⟨Y, hYX, hYfree, hYmax⟩ := exists_maximal_mixedRelationFree Q A X
  refine ⟨Y, hYX, ?_, hYfree⟩
  by_contra hcard
  have hlarge : A.card + 1 ≤ (X \ Y).card := by omega
  obtain ⟨D, hDsub, hDcard⟩ :=
    Finset.exists_subset_card_eq hlarge
  let s := A.card
  let eA : Fin s ≃ A := A.equivFin.symm
  let eD : Fin (s + 1) ≃ D :=
    (finCongr hDcard.symm).trans D.equivFin.symm
  let point : Fin (s + 1) → G := fun i ↦ (eD i : G)
  have hpointD (i : Fin (s + 1)) : point i ∈ D := (eD i).property
  have hpointX (i : Fin (s + 1)) : point i ∈ X :=
    (Finset.mem_sdiff.mp (hDsub (hpointD i))).1
  have hpointY (i : Fin (s + 1)) : point i ∉ Y :=
    (Finset.mem_sdiff.mp (hDsub (hpointD i))).2
  have hwitness (i : Fin (s + 1)) :=
    mixedRelation_insert_witness hYfree (hpointY i)
      (hYmax (point i) (hpointX i) (hpointY i))
  choose b c hbQ hcQ hb0 hcx hsum using hwitness
  obtain ⟨coeff, hcoeff0, hcoeffDep, hcoeffBound⟩ :=
    exists_uniform_integer_dependence hAr
      (fun i j ↦ b i (eA j))
      (fun i j ↦ hbQ i (eA j) (eA j).property)
  let cN : Fin (s + 1) → G → ℤ := fun i z ↦
    if z ∈ insert (point i) Y then c i z else 0
  have hcNBound (i : Fin (s + 1)) (z : G) : Int.natAbs (cN i z) ≤ Q := by
    by_cases hz : z ∈ insert (point i) Y
    · rw [show cN i z = c i z by simp only [cN, ite_eq_left hz]]
      exact hcQ i z hz
    · rw [show cN i z = 0 by simp only [cN, ite_eq_right hz]]
      simp
  have hcNPoint (i : Fin (s + 1)) : cN i (point i) ≠ 0 := by
    simpa [cN] using hcx i
  have hsumN (i : Fin (s + 1)) :
      (∑ a ∈ A, b i a • a) +
        ∑ z ∈ insert (point i) Y, cN i z • z = 0 := by
    rw [← hsum i]
    congr 1
    apply Finset.sum_congr rfl
    intro z hz
    rw [show cN i z = c i z by simp only [cN, ite_eq_left hz]]
  let k : G → ℤ := fun z ↦ ∑ i, coeff i * cN i z
  have hkBound : ∀ z ∈ X,
      Int.natAbs (k z) ≤ deletionIndependenceBound r Q := by
    intro z hzX
    calc
      Int.natAbs (k z) ≤ ∑ i ∈ (Finset.univ : Finset (Fin (s + 1))),
          Int.natAbs (coeff i * cN i z) := by
            simpa [k] using Int.natAbs_sum_le
              (Finset.univ : Finset (Fin (s + 1)))
              (fun i ↦ coeff i * cN i z)
      _ = ∑ i : Fin (s + 1), Int.natAbs (coeff i) * Int.natAbs (cN i z) := by
            simp only [Int.natAbs_mul]
      _ ≤ ∑ _i : Fin (s + 1), integerDependenceBound r Q * Q := by
            exact Finset.sum_le_sum fun i _ ↦
              Nat.mul_le_mul (hcoeffBound i) (hcNBound i z)
      _ = (s + 1) * (integerDependenceBound r Q * Q) := by simp only [Finset.sum_const,
          Finset.card_univ, Fintype.card_fin, Nat.nsmul_eq_mul]
      _ ≤ (r + 1) * (integerDependenceBound r Q * Q) := by
            exact Nat.mul_le_mul_right _ (Nat.add_le_add_right hAr 1)
      _ = deletionIndependenceBound r Q := rfl
  have hApart :
      ∑ i, coeff i • (∑ a ∈ A, b i a • a) = 0 := by
    calc
      ∑ i, coeff i • (∑ a ∈ A, b i a • a) =
          ∑ a ∈ A, (∑ i, coeff i * b i a) • a := by
            simp_rw [Finset.smul_sum, smul_smul]
            rw [Finset.sum_comm]
            apply Finset.sum_congr rfl
            intro a ha
            exact (Finset.sum_smul (s := Finset.univ)
              (f := fun i ↦ coeff i * b i a) (x := a)).symm
      _ = 0 := by
        apply Finset.sum_eq_zero
        intro a ha
        have hdep := hcoeffDep (eA.symm ⟨a, ha⟩)
        have hea : (eA (eA.symm ⟨a, ha⟩) : G) = a := by simp only [Equiv.apply_symm_apply]
        simp only [hea] at hdep
        rw [hdep, zero_zsmul]
  have htotal :
      ∑ i, coeff i •
        ((∑ a ∈ A, b i a • a) +
          ∑ z ∈ insert (point i) Y, cN i z • z) = 0 := by
    apply Finset.sum_eq_zero
    intro i _
    rw [hsumN i, smul_zero]
  have hXpart :
      ∑ i, coeff i •
        (∑ z ∈ insert (point i) Y, cN i z • z) = 0 := by
    have hsplit := htotal
    simp only [smul_add, Finset.sum_add_distrib] at hsplit
    rw [hApart, zero_add] at hsplit
    exact hsplit
  have hinsertX (i : Fin (s + 1)) : insert (point i) Y ⊆ X := by
    intro z hz
    rcases Finset.mem_insert.mp hz with rfl | hzY
    · exact hpointX i
    · exact hYX hzY
  have hkSumEq :
      (∑ z ∈ X, k z • z) =
        ∑ i, coeff i •
          (∑ z ∈ insert (point i) Y, cN i z • z) := by
    calc
      (∑ z ∈ X, k z • z) =
          ∑ z ∈ X, ∑ i, (coeff i * cN i z) • z := by
            apply Finset.sum_congr rfl
            intro z hz
            change (∑ i, coeff i * cN i z) • z =
              ∑ i, (coeff i * cN i z) • z
            exact Finset.sum_smul (s := Finset.univ)
              (f := fun i ↦ coeff i * cN i z) (x := z)
      _ = ∑ i, ∑ z ∈ X, (coeff i * cN i z) • z := by
            rw [Finset.sum_comm]
      _ = ∑ i, ∑ z ∈ insert (point i) Y,
          (coeff i * cN i z) • z := by
            apply Finset.sum_congr rfl
            intro i hi
            symm
            apply Finset.sum_subset (hinsertX i)
            intro z hzX hznot
            have hcz : cN i z = 0 := by simp only [cN, ite_eq_right hznot]
            simp only [hcz, mul_zero, zero_smul]
      _ = ∑ i, coeff i •
          (∑ z ∈ insert (point i) Y, cN i z • z) := by
            apply Finset.sum_congr rfl
            intro i hi
            simp_rw [Finset.smul_sum, smul_smul]
  have hkSum : ∑ z ∈ X, k z • z = 0 := hkSumEq.trans hXpart
  have hkZero : ∀ z ∈ X, k z = 0 := hX k hkBound hkSum
  obtain ⟨i₀, hi₀⟩ := hcoeff0
  have hcNOther (i : Fin (s + 1)) (hi : i ≠ i₀) : cN i (point i₀) = 0 := by
    have hne : point i₀ ≠ point i := by
      intro heq
      apply hi
      exact eD.injective (Subtype.ext heq.symm)
    simp only [Finset.mem_insert, hne, hpointY i₀, or_self, ↓reduceIte, cN]
  have hkPoint : k (point i₀) = coeff i₀ * cN i₀ (point i₀) := by
    dsimp only [k]
    rw [Fintype.sum_eq_single i₀]
    intro i hi
    rw [hcNOther i hi]
    simp only [mul_zero]
  have hkPointNe : k (point i₀) ≠ 0 := by
    rw [hkPoint]
    exact mul_ne_zero hi₀ (hcNPoint i₀)
  exact hkPointNe (hkZero (point i₀) (hpointX i₀))

end BoundedDeletion

end Relations

end
end FiniteCombinatorics
end TopologyByExample.Wallace

end
end _Consolidated_006
