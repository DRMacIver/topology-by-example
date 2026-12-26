/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import all TopologyByExample.Theorems.PointGames

/-!
# Two coarse spaces

* Countably many convergent sequences, in which a neighbourhood of any of the limits contains
  all but finitely many of the sequences. It has a base of compact open sets and is
  semi-Hausdorff. In the strong Choquet game the first player can remove one column at each move.
* The one-point compactification of an uncountable discrete set together with a countable set,
  every nonempty open set containing almost all points of the countable set. The neighbourhood
  player wins at each point by excluding the points already played, and there is no countable weak
  base at the point at infinity.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Columns

/-! ### Columns -/

private def Grid : Type := ℕ × Option ℕ

/-- The column with a given number. -/
private def Col (m : ℕ) : Set Grid := {p | p.1 = m}

/-- The limit of a column. -/
private def lim (n : ℕ) : Grid := (n, none)

private def pt (n i : ℕ) : Grid := (n, some i)

private instance : TopologicalSpace Grid where
  IsOpen U := ∀ n, lim n ∈ U → {i | pt n i ∉ U}.Finite ∧ {m | ¬ Col m ⊆ U}.Finite
  isOpen_univ := fun n _ ↦ ⟨finite_empty.subset fun _ h ↦ h trivial,
    finite_empty.subset fun _ h ↦ h (subset_univ _)⟩
  isOpen_inter U V hU hV := fun n hn ↦ by
    refine ⟨((hU n hn.1).1.union (hV n hn.2).1).subset fun i hi ↦ ?_,
      ((hU n hn.1).2.union (hV n hn.2).2).subset fun i hi ↦ ?_⟩
    · by_cases h : pt n i ∈ U
      · exact Or.inr fun h' ↦ hi ⟨h, h'⟩
      · exact Or.inl h
    · by_cases h : Col i ⊆ U
      · exact Or.inr fun h' ↦ hi (subset_inter h h')
      · exact Or.inl h
  isOpen_sUnion S hS := fun n ⟨U, hU, hn⟩ ↦
    ⟨(hS U hU n hn).1.subset fun _ h h' ↦ h ⟨U, hU, h'⟩,
      (hS U hU n hn).2.subset fun _ h h' ↦ h (h'.trans (subset_sUnion_of_mem hU))⟩

private theorem isOpen_grid {U : Set Grid} : IsOpen U ↔
    ∀ n, lim n ∈ U → {i | pt n i ∉ U}.Finite ∧ {m | ¬ Col m ⊆ U}.Finite := Iff.rfl

private theorem lim_ne {n m i : ℕ} : lim n ≠ pt m i := fun h ↦ by
  exact Option.some_ne_none i (congrArg Prod.snd h).symm

private theorem cases_grid (p : Grid) : (∃ n, p = lim n) ∨ ∃ n i, p = pt n i := by
  obtain ⟨n, _ | i⟩ := p
  · exact Or.inl ⟨n, rfl⟩
  · exact Or.inr ⟨n, i, rfl⟩

private theorem isOpen_pt (n i : ℕ) : IsOpen {pt n i} :=
  isOpen_grid.mpr fun _ h ↦ (lim_ne h).elim

private theorem isOpen_compl_pt (n i : ℕ) : IsOpen ({pt n i}ᶜ : Set Grid) := by
  refine isOpen_grid.mpr fun m _ ↦ ⟨(finite_singleton i).subset fun j hj ↦ ?_,
    (finite_singleton n).subset fun j hj ↦ ?_⟩
  · have : pt m j = pt n i := not_not.mp hj
    exact Option.some_injective _ (congrArg Prod.snd this)
  · by_contra hne
    exact hj fun p hp h ↦ hne ((show p.1 = j from hp).symm.trans (congrArg Prod.fst h))

private theorem isOpen_compl_col (n : ℕ) : IsOpen (Col n)ᶜ := by
  refine isOpen_grid.mpr fun m hm ↦ ⟨finite_empty.subset fun j hj ↦ hj hm,
    (finite_singleton n).subset fun j hj ↦ ?_⟩
  by_contra hne
  exact hj fun p hp h ↦ hne ((show p.1 = j from hp).symm.trans h)

/-- A point together with a given open set of points of the columns, almost everything. -/
private theorem isCompact_of_cofinite {U : Set Grid}
    (hU : ∀ n, lim n ∈ U ∨ Disjoint (Col n) U) : IsCompact U := by
  classical
  refine isCompact_of_finite_subcover fun {ι} V hV hcov ↦ ?_
  have hcol : ∀ n, ∃ t : Finset ι, U ∩ Col n ⊆ ⋃ i ∈ t, V i := by
    intro n
    obtain hn | hn := hU n
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hn)
      have hfin := (isOpen_grid.mp (hV i) n hi).1
      have hj : ∀ k, ∃ j, pt n k ∈ U → pt n k ∈ V j := fun k ↦ by
        by_cases hk : pt n k ∈ U
        · obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov hk)
          exact ⟨j, fun _ ↦ hj⟩
        · exact ⟨i, fun h ↦ (hk h).elim⟩
      choose j hj using hj
      refine ⟨insert i (hfin.toFinset.image j), ?_⟩
      rintro p ⟨hpU, hp⟩
      obtain ⟨m, rfl⟩ | ⟨m, k, rfl⟩ := cases_grid p
      · obtain rfl : m = n := hp
        exact mem_biUnion (Finset.mem_insert_self _ _) hi
      · obtain rfl : m = n := hp
        by_cases hk : pt m k ∈ V i
        · exact mem_biUnion (Finset.mem_insert_self _ _) hk
        · exact mem_biUnion (Finset.mem_insert_of_mem
            (Finset.mem_image_of_mem _ (hfin.mem_toFinset.mpr hk))) (hj k hpU)
    · exact ⟨∅, fun p hp ↦ (disjoint_left.mp hn hp.2 hp.1).elim⟩
  choose t ht using hcol
  by_cases h : ∃ n, lim n ∈ U
  · obtain ⟨n, hn⟩ := h
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hn)
    have hfin := (isOpen_grid.mp (hV i) n hi).2
    refine ⟨insert i (hfin.toFinset.biUnion t), fun p hp ↦ ?_⟩
    by_cases hc : Col p.1 ⊆ V i
    · exact mem_biUnion (Finset.mem_insert_self _ _) (hc rfl)
    · obtain ⟨j, hj, hpj⟩ := mem_iUnion₂.mp (ht p.1 ⟨hp, rfl⟩)
      exact mem_biUnion (Finset.mem_insert_of_mem
        (Finset.mem_biUnion.mpr ⟨p.1, hfin.mem_toFinset.mpr hc, hj⟩)) hpj
  · refine ⟨∅, fun p hp ↦ ?_⟩
    obtain hn | hn := hU p.1
    · exact (h ⟨_, hn⟩).elim
    · exact (disjoint_left.mp hn rfl hp).elim

private theorem prespectral : PrespectralSpace Grid := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun p U hp hU ↦ ?_⟩
  obtain ⟨n, rfl⟩ | ⟨n, i, rfl⟩ := cases_grid p
  · have h := isOpen_grid.mp hU n hp
    let V : Set Grid := {q | q ∈ U ∧ (Col q.1 ⊆ U ∨ q.1 = n)}
    refine ⟨V, ⟨isOpen_grid.mpr fun m hm ↦ ?_, isCompact_of_cofinite fun m ↦ ?_⟩,
      ⟨hp, Or.inr rfl⟩, fun q hq ↦ hq.1⟩
    · refine ⟨(isOpen_grid.mp hU m hm.1).1.subset fun i hi h ↦ hi ⟨h, hm.2⟩,
        (h.2.insert n).subset fun k hk ↦ ?_⟩
      by_contra hn
      simp only [mem_insert_iff, mem_ofPred_eq, not_or, not_not] at hn
      exact hk fun q hq ↦ ⟨hn.2 hq, Or.inl ((show q.1 = k from hq).symm ▸ hn.2)⟩
    · by_cases hm : Col m ⊆ U ∨ m = n
      · refine Or.inl ⟨?_, hm⟩
        obtain h | rfl := hm
        · exact h rfl
        · exact hp
      · refine Or.inr (disjoint_left.mpr fun q hq hqV ↦ hm ?_)
        obtain rfl : q.1 = m := hq
        exact hqV.2
  · exact ⟨{pt n i}, ⟨isOpen_pt n i, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hp⟩

private theorem semiHausdorff : SemiHausdorffSpace Grid := by
  refine ⟨fun p q hpq ↦ ?_⟩
  obtain ⟨m, rfl⟩ | ⟨m, k, rfl⟩ := cases_grid q
  · obtain ⟨n, rfl⟩ | ⟨n, i, rfl⟩ := cases_grid p
    · refine ⟨(Col m)ᶜ, ?_, fun h ↦ hpq (congrArg lim h), fun h ↦ h rfl⟩
      refine subset_antisymm (fun r hr hrm ↦ ?_) (interior_maximal subset_closure
        (isOpen_compl_col m))
      obtain ⟨j, hj⟩ : ∃ j, pt m j ∈ interior (closure (Col m)ᶜ) := by
        obtain ⟨a, rfl⟩ | ⟨a, j, rfl⟩ := cases_grid r
        · obtain rfl : a = m := hrm
          obtain ⟨j, hj⟩ := ((isOpen_grid.mp isOpen_interior a hr).1).infinite_compl.nonempty
          exact ⟨j, not_not.mp hj⟩
        · obtain rfl : a = m := hrm
          exact ⟨j, hr⟩
      obtain ⟨z, hz, hzc⟩ := mem_closure_iff.mp (interior_subset hj) _ (isOpen_pt m j) rfl
      obtain rfl : z = pt m j := hz
      exact hzc rfl
    · refine ⟨{pt n i}, ?_, rfl, lim_ne⟩
      have : IsClosed {pt n i} := ⟨isOpen_compl_pt n i⟩
      exact (congrArg interior this.closure_eq).trans (isOpen_pt n i).interior_eq
  · refine ⟨{pt m k}ᶜ, ?_, hpq, fun h ↦ h rfl⟩
    have : IsClosed ({pt m k}ᶜ : Set Grid) := (isOpen_pt m k).isClosed_compl
    exact (congrArg interior this.closure_eq).trans (isOpen_compl_pt m k).interior_eq

private theorem not_choquet : ¬ StronglyChoquetSpace Grid := by
  rintro ⟨V, hV, hwin⟩
  -- the first player plays limits, removing one more column at each move
  let Good : ℕ → Grid × Set Grid → Prop := fun n p ↦
    (∃ k, p.1 = lim k) ∧ p.2 ∈ 𝓝 p.1 ∧ ∀ m < n, Disjoint (Col m) p.2
  have hstep : ∀ (n : ℕ) (t : Fin n → Grid × Set Grid) (p : Grid × Set Grid),
      ∃ q, Good n p → Good (n + 1) q ∧ q.2 ⊆ V n t p := by
    intro n t p
    by_cases hp : Good n p
    · have hVp := hV n t p hp.2.1
      obtain ⟨O, hOV, hO, hpO⟩ := mem_nhds_iff.mp hVp.1
      obtain ⟨k, hk⟩ := hp.1
      have hfin := (isOpen_grid.mp hO k (hk ▸ hpO)).2
      obtain ⟨l, hl⟩ := (hfin.union (finite_le_nat n)).infinite_compl.nonempty
      have hlO : Col l ⊆ O := by
        by_contra h
        exact hl (Or.inl h)
      have hln : n < l := by
        by_contra h
        exact hl (Or.inr (not_lt.mp h))
      refine ⟨(lim l, O ∩ (Col n)ᶜ), fun _ ↦ ⟨⟨⟨l, rfl⟩, ?_, fun m hm ↦ ?_⟩,
        inter_subset_left.trans hOV⟩⟩
      · exact (hO.inter (isOpen_compl_col n)).mem_nhds ⟨hlO rfl, fun h ↦ hln.ne' h⟩
      · obtain rfl | hm := Nat.lt_succ_iff_lt_or_eq.mp hm |>.symm
        · exact disjoint_left.mpr fun q hq hq' ↦ hq'.2 hq
        · exact (hp.2.2 m hm).mono_right (inter_subset_left.trans (hOV.trans hVp.2))
    · exact ⟨p, fun h ↦ (hp h).elim⟩
  choose next hnext using hstep
  -- the play, as a sequence of finite histories
  let H : ∀ n, {h : (Fin n → Grid × Set Grid) × (Grid × Set Grid) // Good n h.2} := fun n ↦
    Nat.rec ⟨(Fin.elim0, (lim 0, univ)), ⟨0, rfl⟩, univ_mem, fun m hm ↦ (Nat.not_lt_zero m hm).elim⟩
      (fun n h ↦ ⟨(Fin.snoc h.val.1 h.val.2, next n h.val.1 h.val.2),
        (hnext n h.val.1 h.val.2 h.property).1⟩) n
  let p : ℕ → Grid × Set Grid := fun n ↦ (H n).val.2
  have hpast : ∀ n, (H n).val.1 = past p n := by
    intro n
    induction n with
    | zero => exact funext fun i ↦ i.elim0
    | succ n ih =>
      funext i
      refine Fin.lastCases ?_ (fun i ↦ ?_) i
      · exact Fin.snoc_last (α := fun _ ↦ Grid × Set Grid) _ _
      · refine (Fin.snoc_castSucc (α := fun _ ↦ Grid × Set Grid) _ _ i).trans ?_
        exact congrFun ih i
  obtain ⟨x, hx⟩ := hwin p (fun n ↦ (H n).property.2.1) fun n ↦ by
    rw [← hpast n]
    exact (hnext n _ _ (H n).property).2
  exact disjoint_left.mp ((H (x.1 + 1)).property.2.2 x.1 (Nat.lt_succ_self _)) rfl (hx _)

open FrontierMined in
/-- A semi-Hausdorff space with a base of compact open sets need not be strongly Choquet. -/
theorem op11468 : RankedTriple0864 :=
  ⟨Grid, inferInstance, prespectral, semiHausdorff, not_choquet⟩

/-! ### A compactification over a cofinite set -/

private def Pile : Type := Option ℝ ⊕ ℕ

/-- The point at infinity. -/
private def top : Pile := .inl none

private def leaf (r : ℝ) : Pile := .inl (some r)

private def low (n : ℕ) : Pile := .inr n

private instance : TopologicalSpace Pile where
  IsOpen U := U.Nonempty → {n | low n ∉ U}.Finite ∧ (top ∈ U → {r | leaf r ∉ U}.Finite)
  isOpen_univ := fun _ ↦ ⟨finite_empty.subset fun _ h ↦ h trivial,
    fun _ ↦ finite_empty.subset fun _ h ↦ h trivial⟩
  isOpen_inter U V hU hV := fun ⟨x, hx⟩ ↦ by
    obtain ⟨h₁, h₂⟩ := hU ⟨x, hx.1⟩
    obtain ⟨h₃, h₄⟩ := hV ⟨x, hx.2⟩
    refine ⟨(h₁.union h₃).subset fun i hi ↦ ?_,
      fun h ↦ ((h₂ h.1).union (h₄ h.2)).subset fun i hi ↦ ?_⟩
    · by_cases h : low i ∈ U
      · exact Or.inr fun h' ↦ hi ⟨h, h'⟩
      · exact Or.inl h
    · by_cases h : leaf i ∈ U
      · exact Or.inr fun h' ↦ hi ⟨h, h'⟩
      · exact Or.inl h
  isOpen_sUnion S hS := fun ⟨x, U, hU, hx⟩ ↦
    ⟨(hS U hU ⟨x, hx⟩).1.subset fun _ h h' ↦ h ⟨U, hU, h'⟩, fun ⟨V, hV, ht⟩ ↦
      ((hS V hV ⟨_, ht⟩).2 ht).subset fun _ h h' ↦ h ⟨V, hV, h'⟩⟩

private theorem isOpen_pile {U : Set Pile} : IsOpen U ↔ (U.Nonempty →
    {n | low n ∉ U}.Finite ∧ (top ∈ U → {r | leaf r ∉ U}.Finite)) := Iff.rfl

private theorem leaf_injective : Function.Injective leaf := fun _ _ h ↦
  Option.some_injective _ (Sum.inl_injective h)

private theorem low_injective : Function.Injective low := Sum.inr_injective

private theorem isOpen_compl_finite {F : Set Pile} (hF : F.Finite) : IsOpen Fᶜ :=
  isOpen_pile.mpr fun _ ↦
    ⟨(hF.preimage low_injective.injOn).subset fun _ h ↦ not_not.mp h,
      fun _ ↦ (hF.preimage leaf_injective.injOn).subset fun _ h ↦ not_not.mp h⟩

/-- A small neighbourhood of a point. -/
private def Start (x : Pile) : Set Pile := {y | x = top ∨ y = x ∨ ∃ n, y = low n}

private theorem isOpen_start (x : Pile) : IsOpen (Start x) := by
  refine isOpen_pile.mpr fun _ ↦ ⟨finite_empty.subset fun n h ↦ h (Or.inr (Or.inr ⟨n, rfl⟩)),
    fun h ↦ finite_empty.subset fun r hr ↦ hr (Or.inl ?_)⟩
  obtain h | h | ⟨n, h⟩ := h
  · exact h
  · exact h.symm
  · exact (Sum.inl_ne_inr h).elim

private theorem finite_start_sdiff {x : Pile} {V : Set Pile} (hV : IsOpen V) (hx : x ∈ V) :
    (Start x \ V).Finite := by
  obtain ⟨h₁, h₂⟩ := isOpen_pile.mp hV ⟨x, hx⟩
  by_cases ht : x = top
  · refine ((h₁.image low).union ((h₂ (ht ▸ hx)).image leaf)).subset fun y hy ↦ ?_
    obtain (_ | r) | n := y
    · exact (hy.2 (show top ∈ V from ht ▸ hx)).elim
    · exact Or.inr ⟨r, hy.2, rfl⟩
    · exact Or.inl ⟨n, hy.2, rfl⟩
  · refine (h₁.image low).subset fun y hy ↦ ?_
    obtain h | rfl | ⟨n, rfl⟩ := hy.1
    · exact (ht h).elim
    · exact (hy.2 hx).elim
    · exact ⟨n, hy.2, rfl⟩

private theorem pile_wSpace : WSpace Pile := by
  refine ⟨fun x ↦ ⟨fun n h ↦ Start x ∩ (range h \ {x})ᶜ, fun n h ↦ ?_, fun s hs ↦ ?_⟩⟩
  · refine ((isOpen_start x).inter (isOpen_compl_finite ?_)).mem_nhds
      ⟨Or.inr (Or.inl rfl), fun h ↦ h.2 rfl⟩
    exact (finite_range h).sdiff
  · refine tendsto_nhds.mpr fun V hV hx ↦ ?_
    have hinj : InjOn s {n | s n ∉ V} := by
      have key : ∀ m n, s m ∉ V → m < n → s m ≠ s n := fun m n hm hmn he ↦
        (hs n).2 ⟨⟨⟨m, hmn⟩, he⟩, fun h ↦ hm ((he.trans h : s m = x) ▸ hx)⟩
      intro m hm n hn he
      by_contra hne
      obtain h | h := lt_or_gt_of_ne hne
      · exact key m n hm h he
      · exact key n m hn h he.symm
    have hfin : {n | s n ∉ V}.Finite :=
      Finite.of_finite_image ((finite_start_sdiff hV hx).subset (by
        rintro _ ⟨n, hn, rfl⟩
        exact ⟨(hs n).1, hn⟩)) hinj
    rw [← Nat.cofinite_eq_atTop]
    exact hfin

private theorem pile_countablePiWeight : CountablePiWeight Pile := by
  refine ⟨range fun F : Finset ℕ ↦ low '' (F : Set ℕ)ᶜ, ⟨?_, fun V hV hne ↦ ?_⟩,
    countable_range _⟩
  · rintro _ ⟨F, rfl⟩
    refine ⟨isOpen_pile.mpr fun _ ↦ ⟨F.finite_toSet.subset fun n hn ↦ ?_, ?_⟩,
      F.finite_toSet.infinite_compl.nonempty.image _⟩
    · by_contra h
      exact hn ⟨n, h, rfl⟩
    · rintro ⟨n, -, h⟩
      exact (Sum.inr_ne_inl h).elim
  · refine ⟨_, ⟨((isOpen_pile.mp hV hne).1).toFinset, rfl⟩, ?_⟩
    rintro _ ⟨n, hn, rfl⟩
    by_contra h
    exact hn (by simpa using h)

private theorem pile_not_weak : ¬ RadialMore.Weak Pile := by
  rintro ⟨B, hB, -, ho⟩
  have hn : ∀ r, ∃ n, leaf r ∉ B top n := by
    intro r
    obtain ⟨n, hn⟩ := (ho {leaf r}ᶜ).mp (isOpen_compl_finite (finite_singleton _)) top
      (fun h : top = leaf r ↦ Option.some_ne_none r (Sum.inl_injective h).symm)
    exact ⟨n, fun h ↦ hn h rfl⟩
  choose n hn using hn
  obtain ⟨k, hk⟩ : ∃ k, (n ⁻¹' {k}).Infinite := by
    by_contra! h
    have hc : (⋃ k, n ⁻¹' {k}).Countable := countable_iUnion fun k ↦ (h k).countable
    exact not_countable_univ (α := ℝ) (hc.mono fun r _ ↦ mem_iUnion.mpr ⟨n r, rfl⟩)
  have hopen : IsOpen (leaf '' (n ⁻¹' {k}))ᶜ := by
    refine (ho _).mpr fun x hx ↦ ?_
    by_cases ht : x = top
    · refine ⟨k, ?_⟩
      rintro _ hy ⟨r, rfl, rfl⟩
      exact hn r (ht ▸ hy)
    · obtain ⟨m, hm⟩ := (ho _).mp (isOpen_start x) x (Or.inr (Or.inl rfl))
      refine ⟨m, ?_⟩
      rintro _ hy ⟨r, hr, rfl⟩
      obtain h | h | ⟨j, h⟩ := hm hy
      · exact ht h
      · exact hx ⟨r, hr, h⟩
      · exact Sum.inl_ne_inr h
  refine hk (((isOpen_pile.mp hopen ⟨top, ?_⟩).2 ?_).subset fun r hr ↦ not_not.mpr ⟨r, hr, rfl⟩)
  all_goals
    rintro ⟨r, -, h⟩
    exact Option.some_ne_none r (Sum.inl_injective h)

open FrontierMined in
/-- A `W`-space with countable `π`-weight need not be weakly first countable. -/
theorem op11460 : RankedTriple0829 :=
  ⟨Pile, inferInstance, pile_countablePiWeight, pile_wSpace, pile_not_weak⟩

end TopologyByExample.OpenProblems.Resolved.Columns
