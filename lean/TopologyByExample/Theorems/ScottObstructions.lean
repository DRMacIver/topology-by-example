/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.CountableScottLattice
import all TopologyByExample.Spaces.SparseTwin013
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.RadialMore

/-!
# Obstructions to convergence in the countable Scott lattice

An arbitrary choice of one chain node in each of several distinct rows generates
a Scott-closed lower set. This lets us test convergence on all rows at once.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Function Topology TopologicalSpace DedekindCut

namespace TopologyByExample.CountableScottLattice

open OpenProblems.Solutions.TbeOp0626
open Pt Row

/-- A union of principal ideals is closed if any point of the original poset
belongs to at most one ideal outside a common lower bound. -/
private lemma closed_fan {ι : Type} [Nonempty ι] (f : ι → Pt) (b : Set Pt)
    (hb : ∀ i, b ⊆ Iic (f i))
    (hf : ∀ z ∉ b, ∀ i j, z ≤ f i → z ≤ f j → i = j) :
    IsClosed {X : Space | ∃ i, X ≤ principal (f i)} := by
  rw [Topology.IsScott.isClosed_iff_isLowerSet_and_dirSupClosed]
  refine ⟨?_, fun d hd _ hdir a ha ↦ ?_⟩
  · rintro X Y hy ⟨i, hi⟩
    exact ⟨i, hy.trans hi⟩
  by_cases h : ∀ X ∈ d, X.left ⊆ b
  · obtain ⟨i⟩ := ‹Nonempty ι›
    refine ⟨i, ha.2 fun X hx ↦ ?_⟩
    rw [← left_subset_left_iff, left_principal]
    exact (h X hx).trans (hb i)
  push Not at h
  obtain ⟨X, hx, h⟩ := h
  obtain ⟨z, hz, hzb⟩ := not_subset.mp h
  obtain ⟨i, hi⟩ := hd hx
  refine ⟨i, ha.2 fun Y hy ↦ ?_⟩
  obtain ⟨Z, hZ, hxZ, hyZ⟩ := hdir X hx Y hy
  obtain ⟨j, hj⟩ := hd hZ
  have hzi : z ≤ f i := principal_le_principal.mp ((principal_le_iff.mpr hz).trans hi)
  have hzj : z ≤ f j := principal_le_principal.mp
    ((principal_le_iff.mpr hz).trans (hxZ.trans hj))
  rw [hf z hzb i j hzi hzj]
  exact hyZ.trans hj

private def g (m : ℕ) := gad base base m []
private def seq (m k : ℕ) := principal (cnode (g m) k)

private lemma finite_rows {x : Space} (hx : ∀ m k, ¬x ≤ seq m k)
    {A : Set Space} (ha : Alpha.Converges x A) :
    {m | (range (seq m) ∩ A).Nonempty}.Finite := by
  let M := {m | (range (seq m) ∩ A).Nonempty}
  change M.Finite
  by_cases he : M.Nonempty
  · have : Nonempty M := he.to_subtype
    choose k hk using fun i : M ↦ (show ∃ n, seq i.val n ∈ A by
      obtain ⟨_, ⟨n, rfl⟩, hn⟩ := i.property
      exact ⟨n, hn⟩)
    let f (i : M) := cnode (g i.val) (k i)
    have hu (z : Pt) (i j : M) (hi : z ≤ f i) (hj : z ≤ f j) : i = j := by
      have he : g i.val = g j.val := (rowOf_eq_of_le_node (by intro r h; cases h) hi).symm.trans
        (rowOf_eq_of_le_node (by intro r h; cases h) hj)
      exact Subtype.ext (Row.gad.inj he).2.2.1
    have hc := closed_fan f ∅ (fun i ↦ empty_subset _) (fun z _ ↦ hu z)
    have hxc : x ∈ {X : Space | ∃ i, X ≤ principal (f i)}ᶜ := by
      rintro ⟨i, hi⟩
      exact hx _ _ hi
    have hf : (range (DedekindCut.principal ∘ f)).Finite := by
      refine (ha _ (hc.isOpen_compl.mem_nhds hxc)).subset ?_
      rintro _ ⟨i, rfl⟩
      exact ⟨hk i, fun hn ↦ hn ⟨i, le_rfl⟩⟩
    have hinj : Injective (DedekindCut.principal ∘ f) := fun i j h ↦ hu _ i j le_rfl
      (principal_le_principal.mp (le_of_eq h))
    have : Finite (range (DedekindCut.principal ∘ f)) := hf.to_subtype
    exact finite_coe_iff.mp (Finite.of_injective (rangeFactorization (DedekindCut.principal ∘ f))
      (fun _ _ he ↦ hinj (congrArg Subtype.val he)))
  exact not_nonempty_iff_eq_empty.mp he ▸ finite_empty

/-- Every chain in a first gadget row converges to the initial base chain point.
No convergent set at that point can meet infinitely many such chains. -/
theorem no_alphaFour : ¬Alpha.Space .four Space := by
  intro h
  let x := principal (cnode base 0)
  let S (m : ℕ) := range (seq m)
  have hv (m : ℕ) : (S m).Countable ∧ (S m).Infinite ∧ Alpha.Converges x (S m) := by
    refine ⟨countable_range _, infinite_range_of_injective ?_, ?_⟩
    · intro i j he
      exact le_antisymm (cnode_le_cnode.mp (principal_le_principal.mp he.le)).2
        (cnode_le_cnode.mp (principal_le_principal.mp he.ge)).2
    intro U hU
    obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp hU
    have hle : cnode base 0 ≤ top (g m) := Or.inr ⟨rfl, Nat.zero_le _⟩
    obtain ⟨n, hn⟩ := exists_cnode_mem ho (principal_mem_of_le ho hle hx)
    refine ((finite_Iio n).image (seq m)).subset ?_
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨k, lt_of_not_ge fun hnk ↦ hk (hs (principal_mem_of_le ho
      (cnode_le_cnode.mpr ⟨rfl, hnk⟩) hn)), rfl⟩
  obtain ⟨A, _, _, _, ha, hits⟩ := h.out x S hv (by simp)
  have hi : {m | (S m ∩ A).Nonempty}.Infinite := hits
  exact hi.not_finite (finite_rows (by
    intro m k hle
    cases (cnode_le_cnode.mp (principal_le_principal.mp hle)).1) ha)

/-- The tip of the base row lies in the closure of the union of the gadget chains,
but no sequence in this union converges to the tip. -/
theorem not_frechetUrysohn : ¬FrechetUrysohnSpace Space := by
  intro h
  let x := principal (top base)
  have hx : x ∈ closure (⋃ m, range (seq m)) := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨m, hm⟩ := exists_cnode_mem ho hu
    have hle : cnode base m ≤ top (g m) := Or.inr ⟨rfl, le_rfl⟩
    obtain ⟨n, hn⟩ := exists_cnode_mem ho (principal_mem_of_le ho hle hm)
    exact ⟨_, hn, mem_iUnion.mpr ⟨m, mem_range_self n⟩⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hx
  have hc : Alpha.Converges x (range u) := by
    intro U hU
    obtain ⟨n, hn⟩ := eventually_atTop.1 (ht.eventually hU)
    refine ((finite_Iio n).image u).subset ?_
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨k, lt_of_not_ge fun hnk ↦ hk (hn k hnk), rfl⟩
  have hm := finite_rows (by
    intro m k hle
    cases top_le_iff.mp (principal_le_principal.mp hle)) hc
  have hcl := hm.isClosed_biUnion (f := fun m ↦ Iic (principal (top (g m)))) (by
    intro m _
    rw [← IsScott.closure_singleton]
    exact isClosed_closure)
  have hx' := hcl.closure_subset_iff.mpr (show range u ⊆ _ by
    rintro _ ⟨n, rfl⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp (hu n)
    refine mem_iUnion₂.mpr ⟨m, ⟨u n, hm, mem_range_self n⟩, ?_⟩
    obtain ⟨k, he⟩ := hm
    rw [← he]
    exact principal_le_principal.mpr (Or.inl rfl)) (mem_closure_of_tendsto ht (Eventually.of_forall
      fun n ↦ mem_range_self n))
  obtain ⟨m, _, he⟩ := mem_iUnion₂.mp hx'
  cases top_le_iff.mp (principal_le_principal.mp he)

/-- The child subtrees are disjoint outside their common initial segment. -/
private lemma separate_children (a : ℕ) (l : List ℕ) (z y y' : Pt)
    (hz : ¬ z ≤ tnode base a l) (i j : ℕ)
    (hi : tnode base i (a :: l) ≤ y) (hj : tnode base j (a :: l) ≤ y')
    (hs : ∀ r, y ≠ top r) (hs' : ∀ r, y' ≠ top r)
    (hy : z ≤ y) (hy' : z ≤ y') : i = j := by
  cases y with
  | top r => exact (hs r rfl).elim
  | cnode _ _ => exact hi.elim
  | tnode _ b u =>
    cases y' with
    | top r => exact (hs' r rfl).elim
    | cnode _ _ => exact hj.elim
    | tnode _ c v =>
      cases z with
      | top _ => cases top_le_iff.mp hy
      | cnode _ _ => exact hy.elim
      | tnode r d w =>
        obtain ⟨rfl, hi1⟩ := tnode_le_tnode.mp hi
        obtain ⟨rfl, hj1⟩ := tnode_le_tnode.mp hj
        obtain ⟨hr, hy⟩ := tnode_le_tnode.mp hy
        have hlen : (a :: l).length < (d :: w).length := lt_of_not_ge fun h ↦
          hz ⟨hr, List.suffix_of_suffix_length_le hy ((List.suffix_cons _ _).trans hi1) h⟩
        have hi' := List.suffix_of_suffix_length_le hi1 hy hlen
        have hj' := List.suffix_of_suffix_length_le hj1 (tnode_le_tnode.mp hy').2 hlen
        exact (List.cons.inj ((List.suffix_of_suffix_length_le hi' hj' le_rfl).eq_of_length rfl)).1

/-- A putative weak base admits a branch whose lower closure passes
the weak closedness test while missing the supremum of the branch. -/
theorem not_weaklyFirstCountable : ¬RadialMore.Weak Space := by
  intro h
  obtain ⟨B, _, _, hop⟩ := h.out
  obtain ⟨e, he⟩ := exists_surjective_nat Space
  let P (x : Space) (t : Pt) :=
    ∃ n, ∀ y : Pt, t ≤ y → (∀ r, y ≠ top r) → ¬ x ≤ principal y →
      ∀ Y ∈ B x n, ¬ Y ≤ principal y
  have step' (x : Space) (a : ℕ) (l : List ℕ) :
      ∃ i, P x (tnode base i (a :: l)) := by
    by_contra! hf
    unfold P at hf
    push Not at hf
    choose f hi hs hx Y hY hle using fun i ↦ hf i i
    have hc := closed_fan f (Iic (tnode base a l))
      (fun i ↦ Iic_subset_Iic.mpr ((tnode_le_tnode.mpr ⟨rfl, List.suffix_cons i _⟩).trans (hi i)))
      (fun z hz i j ↦ separate_children a l z _ _ hz i j (hi i) (hi j) (hs i) (hs j))
    obtain ⟨n, hn⟩ := (hop _).mp hc.isOpen_compl x (by rintro ⟨i, h⟩; exact hx i h)
    exact hn (hY n) ⟨n, hle n⟩
  let G : List ℕ → Prop
    | i :: a :: l => P (e l.length) (tnode base i (a :: l))
    | _ => True
  have step : ∀ l, G l → ∃ i, G (i :: l) := by
    rintro (_ | ⟨a,l⟩) _
    · exact ⟨0, trivial⟩
    · exact step' _ _ _
  have h0 : G [] := trivial
  let f (k : ℕ) := tnode base (vlet G step h0 k) (vseq G step h0 k).val
  have hm : Monotone f := by
    intro k m hkm
    refine ⟨rfl, ?_⟩
    rw [← vseq_succ, ← vseq_succ]
    exact vseq_suffix G step h0 (Nat.succ_le_succ hkm)
  let W := {X : Space | ∀ k, ¬X ≤ principal (f k)}
  have ho : IsOpen W := by
    refine (hop _).mpr ?_
    intro x hx
    obtain ⟨k, rfl⟩ := he x
    have hP : P (e k) (f (k + 1)) := by
      have := (vseq G step h0 (k + 2)).property
      simp only [G, vseq_succ, length_vseq] at this
      exact this
    obtain ⟨n, hn⟩ := hP
    refine ⟨n, fun Y hY m hYm ↦ ?_⟩
    let j := max (k + 1) m
    exact hn (f j) (hm (le_max_left _ _)) (by intro r h; cases h)
      (hx j) Y hY (hYm.trans (principal_le_principal.mpr (hm (le_max_right _ _))))
  have hx : principal (top base) ∈ W := by
    intro k h
    cases top_le_iff.mp (principal_le_principal.mp h)
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := exists_principal_mem ho (range_nonempty f)
    (directedOn_range.2 hm.directed_le) (r := base)
    (fun y ↦ ⟨fun hy ↦ eq_top_of_unbounded_tnode fun N ↦
        ⟨vlet G step h0 N, (vseq G step h0 N).val, (length_vseq G step h0 N).ge, hy ⟨N, rfl⟩⟩,
      by rintro rfl _ ⟨k, rfl⟩; exact Or.inl rfl⟩) hx
  exact hk k le_rfl

end TopologyByExample.CountableScottLattice


namespace TopologyByExample

/-- The isolated singleton itself is a π-base. -/
theorem countablePiWeight_of_hyperconnected_isolated
    {X : Type*} [TopologicalSpace X] [PreirreducibleSpace X] [h : HasIsolatedPoint X] :
    CountablePiWeight X := by
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  refine CountablePiWeight.of_isolated (countable_singleton x) fun U hu hn ↦ ?_
  obtain ⟨y, hyU, hy⟩ := (hx.dense (singleton_nonempty x)).inter_open_nonempty U hu hn
  exact ⟨y, hy, hyU, mem_singleton_iff.mp hy ▸ hx⟩
end TopologyByExample
