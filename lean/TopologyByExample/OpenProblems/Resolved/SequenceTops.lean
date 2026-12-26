/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import all TopologyByExample.Theorems.DomainTheoryProperties

/-!
# A Scott space of finite sequences

Consider all finite sequences of natural numbers, and for each sequence `u` a further point `tip u`.
Let `tail u k` be the set of all points whose sequence extends `u` by some `m ≥ k`. A set `U` is
open if

* `tip u ∈ U` implies `tail u k ⊆ U` for some `k`, and
* a sequence `s` in `U` has `tip s ∈ U`, and if `s` extends `u` by the last term `n`, then
  `tip u ∈ U` and `tail u (n + 1) ⊆ U`.

This is the Scott topology of its specialisation order: the only directed sets that matter are
the sequences of all one-term extensions of a sequence `u`, with supremum `tip u`. No nonempty open
set is compact, because one can follow the smallest one-term extensions in such a set.

The sets `core u k`, consisting of `tip u` and `tail u k`, are nested or disjoint for different `u`,
apart from the order of the parameters, and every point has a base of neighbourhoods each of which
is the union of the point and at most two sets `core u k`. It follows that all subspaces are
paracompact: the basic neighbourhoods of the minimal points of a subspace can be thinned out so that
each of them meets only finitely many others.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.SequenceTops

/-- Finite sequences, the last term first, and a further point for each of them. -/
private inductive Pt : Type
  | fin : List ℕ → Pt
  | tip : List ℕ → Pt

open Pt

/-- The sequence belonging to a point. -/
private def node : Pt → List ℕ
  | fin s => s
  | tip s => s

/-- The points whose sequence extends `u` by some `m ≥ k`. -/
private def tail (u : List ℕ) (k : ℕ) : Set Pt := {p | ∃ m, k ≤ m ∧ (m :: u) <:+ node p}

private theorem tail_anti (u : List ℕ) {k l : ℕ} (h : k ≤ l) : tail u l ⊆ tail u k :=
  fun _ ⟨m, hm, hp⟩ ↦ ⟨m, h.trans hm, hp⟩

private theorem tail_subset {u v : List ℕ} {k : ℕ} (l : ℕ) (h : tip v ∈ tail u k) :
    tail v l ⊆ tail u k := fun _ ⟨m, _, hp⟩ ↦
  let ⟨i, hi, hv⟩ := h
  ⟨i, hi, (show (i :: u) <:+ v from hv).trans ((List.suffix_cons m v).trans hp)⟩

/-- The point `tip u` with a tail. -/
private def core (u : List ℕ) (k : ℕ) : Set Pt := insert (tip u) (tail u k)

/-- The condition for openness at a point. -/
private def Cond (U : Set Pt) : Pt → Prop
  | tip u => ∃ k, tail u k ⊆ U
  | fin [] => tip [] ∈ U
  | fin (n :: u) => tip (n :: u) ∈ U ∧ core u (n + 1) ⊆ U

private theorem Cond.mono {U V : Set Pt} (h : U ⊆ V) {p : Pt} (hp : Cond U p) : Cond V p := by
  match p, hp with
  | tip u, ⟨k, hk⟩ => exact ⟨k, hk.trans h⟩
  | fin [], hp => exact h hp
  | fin (n :: u), hp => exact ⟨h hp.1, hp.2.trans h⟩

private instance : TopologicalSpace Pt where
  IsOpen U := ∀ p ∈ U, Cond U p
  isOpen_univ p _ := by
    match p with
    | tip u => exact ⟨0, subset_univ _⟩
    | fin [] => trivial
    | fin (n :: u) => exact ⟨trivial, subset_univ _⟩
  isOpen_inter U V hU hV p hp := by
    match p, hU p hp.1, hV p hp.2 with
    | tip u, ⟨k, hk⟩, ⟨l, hl⟩ =>
      exact ⟨max k l, subset_inter ((tail_anti u (le_max_left _ _)).trans hk)
        ((tail_anti u (le_max_right _ _)).trans hl)⟩
    | fin [], h, h' => exact ⟨h, h'⟩
    | fin (n :: u), h, h' => exact ⟨⟨h.1, h'.1⟩, subset_inter h.2 h'.2⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hU, hpU⟩ := mem_sUnion.mp hp
    exact (hS U hU p hpU).mono (subset_sUnion_of_mem hU)

private theorem isOpen_iff {U : Set Pt} : IsOpen U ↔ ∀ p ∈ U, Cond U p := Iff.rfl

private theorem fin_mem_tail {n : ℕ} {u v : List ℕ} {k : ℕ} (h : fin (n :: v) ∈ tail u k) :
    (v = u ∧ k ≤ n) ∨ tip v ∈ tail u k := by
  obtain ⟨m, hm, hs⟩ := h
  rcases List.suffix_cons_iff.mp (show (m :: u) <:+ n :: v from hs) with h | h
  · obtain ⟨rfl, rfl⟩ := List.cons.inj h
    exact Or.inl ⟨rfl, hm⟩
  · exact Or.inr ⟨m, hm, h⟩

private theorem core_subset {n : ℕ} {u v : List ℕ} {k : ℕ} (h : fin (n :: v) ∈ tail u k) :
    core v (n + 1) ⊆ core u k := by
  rcases fin_mem_tail h with ⟨rfl, hk⟩ | h
  · exact insert_subset_insert (tail_anti _ (by omega))
  · exact insert_subset (Or.inr h) ((tail_subset _ h).trans (subset_insert _ _))

private theorem isOpen_core (u : List ℕ) (k : ℕ) : IsOpen (core u k) := by
  rintro p (rfl | hp)
  · exact ⟨k, subset_insert _ _⟩
  match p, hp with
  | tip v, hp => exact ⟨0, (tail_subset 0 hp).trans (subset_insert _ _)⟩
  | fin [], ⟨m, _, hs⟩ => simp [node] at hs
  | fin (n :: v), hp => exact ⟨Or.inr hp, core_subset hp⟩

/-- The set of points above a point. -/
private def up : Pt → Set Pt
  | tip u => {tip u}
  | fin [] => {fin [], tip []}
  | fin (n :: u) => insert (fin (n :: u)) (insert (tip (n :: u)) (core u (n + 1)))

/-- The basic neighbourhoods. -/
private def nbhd (p : Pt) (k : ℕ) : Set Pt := up p ∪ core (node p) k

private theorem mem_up (p : Pt) : p ∈ up p := by
  match p with
  | tip u => rfl
  | fin [] => exact Or.inl rfl
  | fin (n :: u) => exact Or.inl rfl

private theorem isOpen_nbhd (p : Pt) (k : ℕ) : IsOpen (nbhd p k) := by
  match p with
  | tip u =>
    have : nbhd (tip u) k = core u k :=
      union_eq_right.mpr (singleton_subset_iff.mpr (mem_insert _ _))
    exact this ▸ isOpen_core u k
  | fin [] =>
    rintro q ((rfl | rfl) | hq)
    · exact Or.inr (mem_insert _ _)
    · exact ⟨k, fun _ h ↦ Or.inr (Or.inr h)⟩
    · exact (isOpen_core _ _ q hq).mono subset_union_right
  | fin (n :: u) =>
    rintro q ((rfl | rfl | hq) | hq)
    · exact ⟨Or.inr (mem_insert _ _), fun _ h ↦ Or.inl (Or.inr (Or.inr h))⟩
    · exact ⟨k, fun _ h ↦ Or.inr (Or.inr h)⟩
    · exact (isOpen_core _ _ q hq).mono fun _ h ↦ Or.inl (Or.inr (Or.inr h))
    · exact (isOpen_core _ _ q hq).mono subset_union_right

private theorem up_subset {U : Set Pt} (hU : IsOpen U) {p : Pt} (hp : p ∈ U) : up p ⊆ U := by
  match p, hp, hU p hp with
  | tip u, hp, _ => exact singleton_subset_iff.mpr hp
  | fin [], hp, h => exact insert_subset hp (singleton_subset_iff.mpr h)
  | fin (n :: u), hp, h => exact insert_subset hp (insert_subset h.1 h.2)

private theorem exists_nbhd {U : Set Pt} (hU : IsOpen U) {p : Pt} (hp : p ∈ U) :
    ∃ k, nbhd p k ⊆ U := by
  have ht : tip (node p) ∈ U := by
    match p, hp, hU p hp with
    | tip u, hp, _ => exact hp
    | fin [], _, h => exact h
    | fin (n :: u), _, h => exact h.1
  obtain ⟨k, hk⟩ := hU _ ht
  exact ⟨k, union_subset (up_subset hU hp) (insert_subset ht hk)⟩

private theorem mem_up_of_nbhd {p q : Pt} (h : ∀ k, q ∈ nbhd p k) : q ∈ up p := by
  by_contra hn
  have hc (k : ℕ) : q ∈ core (node p) k := (h k).resolve_left hn
  have ht : q ≠ tip (node p) := by
    rintro rfl
    refine hn ?_
    match p with
    | tip u => rfl
    | fin [] => exact Or.inr rfl
    | fin (n :: u) => exact Or.inr (Or.inl rfl)
  obtain ⟨m, -, hm⟩ := (hc 0).resolve_left ht
  obtain ⟨l, hl, hl'⟩ := (hc (m + 1)).resolve_left ht
  have := List.suffix_of_suffix_length_le hm hl' (by simp)
  have := (List.cons.inj (this.eq_of_length (by simp))).1
  omega

private theorem specLE_iff {p q : Pt} : SpecLE p q ↔ q ∈ up p := by
  constructor
  · intro h
    exact mem_up_of_nbhd fun k ↦ specLE_iff_forall_isOpen.mp h _ (isOpen_nbhd p k)
      (Or.inl (mem_up p))
  · exact fun h ↦ specLE_iff_forall_isOpen.mpr fun U hU hp ↦ up_subset hU hp h

private theorem sum_lt {n : ℕ} {u : List ℕ} {p : Pt} (h : p ∈ tail u (n + 1)) :
    (n :: u).sum < (node p).sum := by
  obtain ⟨m, hm, l, hl⟩ := h
  rw [← hl, List.sum_append, List.sum_cons, List.sum_cons]
  omega

/-- Below a point of an open set there are only finitely many points outside this set. -/
private theorem finite_below {U : Set Pt} (hU : IsOpen U) {y : Pt} (hy : y ∈ U) :
    {x | y ∈ up x ∧ x ∉ U}.Finite := by
  obtain ⟨k, hk⟩ : ∃ k, ∀ u, y = tip u → tail u k ⊆ U := by
    match y, hU y hy with
    | tip u, ⟨k, hk⟩ => exact ⟨k, fun v hv ↦ by cases hv; exact hk⟩
    | fin [], _ => exact ⟨0, fun _ h ↦ nomatch h⟩
    | fin (n :: u), _ => exact ⟨0, fun _ h ↦ nomatch h⟩
  have h₁ : ((fun n ↦ fin (n :: node y)) '' Iio k).Finite := (finite_Iio k).image _
  have h₂ : (⋃ v ∈ {v | v <:+ node y}, (fun n ↦ fin (n :: v.tail)) '' Iio (v.headD 0)).Finite := by
    refine Finite.biUnion ?_ fun v _ ↦ (finite_Iio _).image _
    refine ((node y).tails.toFinset.finite_toSet).subset fun v hv ↦ ?_
    simpa using hv
  refine ((h₁.union h₂).union (toFinite {fin [], fin (node y)})).subset ?_
  rintro x ⟨hx, hxU⟩
  match x, hx, hxU with
  | tip u, hx, hxU => exact (hxU ((mem_singleton_iff.mp hx) ▸ hy)).elim
  | fin [], _, _ => exact Or.inr (Or.inl rfl)
  | fin (n :: u), hx, hxU =>
    rcases hx with rfl | rfl | rfl | hx
    · exact (hxU hy).elim
    · exact Or.inr (Or.inr rfl)
    · refine Or.inl (Or.inl ⟨n, ?_, rfl⟩)
      by_contra hn
      exact hxU (hk u rfl ⟨n, not_lt.mp hn, List.suffix_rfl⟩)
    · obtain ⟨m, hm, hs⟩ := hx
      exact Or.inl (Or.inr (mem_iUnion₂.mpr ⟨m :: u, hs, n, hm, rfl⟩))

private theorem up_trans {p q r : Pt} (h : q ∈ up p) (h' : r ∈ up q) : r ∈ up p :=
  specLE_iff.mp ((specLE_iff.mpr h).trans (specLE_iff.mpr h'))

private theorem fin_mem_up {n m : ℕ} (u : List ℕ) (h : n ≤ m) :
    fin (m :: u) ∈ up (fin (n :: u)) := by
  rcases h.eq_or_lt with rfl | h
  · exact Or.inl rfl
  · exact Or.inr (Or.inr (Or.inr ⟨m, h, List.suffix_rfl⟩))

private theorem scott : ScottTopologySpace Pt := by
  refine ⟨fun U ↦ ⟨fun hU ↦ ⟨IsOpen.isSaturated hU, fun S hne hS y hy hyU ↦ ?_⟩, fun ⟨hs, hd⟩ ↦ ?_⟩⟩
  · by_contra hn
    have hSU (x : Pt) (hx : x ∈ S) : x ∉ U := fun h ↦ hn ⟨x, hx, h⟩
    have hf : S.Finite := (finite_below hU hyU).subset fun x hx ↦
      ⟨specLE_iff.mp (hy.1 x hx), hSU x hx⟩
    -- a finite directed set has a largest element
    have hmax : ∀ F : Set Pt, F.Finite → F ⊆ S → ∃ z ∈ S, ∀ x ∈ F, SpecLE x z := by
      intro F hF
      induction F, hF using Set.Finite.induction_on with
      | empty => exact fun _ ↦ ⟨hne.some, hne.some_mem, fun _ h ↦ h.elim⟩
      | insert _ _ ih =>
        intro h
        obtain ⟨z, hz, hz'⟩ := ih ((subset_insert _ _).trans h)
        obtain ⟨w, hw, h₁, h₂⟩ := hS _ (h (mem_insert _ _)) z hz
        exact ⟨w, hw, fun x hx ↦ hx.elim (fun e ↦ e ▸ h₁) fun e ↦ (hz' x e).trans h₂⟩
    obtain ⟨z, hz, h⟩ := hmax S hf Subset.rfl
    exact hSU z hz (specLE_iff_forall_isOpen.mp (hy.2 z h) U hU hyU)
  · have hup {p q : Pt} (hp : p ∈ U) (h : q ∈ up p) : q ∈ U :=
      isSaturated_iff_forall_specLE.mp hs _ hp _ (specLE_iff.mpr h)
    intro p hp
    match p, hp with
    | fin [], hp => exact hup hp (Or.inr rfl)
    | fin (n :: u), hp =>
      exact ⟨hup hp (Or.inr (Or.inl rfl)), fun q hq ↦ hup hp (Or.inr (Or.inr hq))⟩
    | tip u, hp =>
      have hlub : IsSpecLUB (range fun n ↦ fin (n :: u)) (tip u) := by
        constructor
        · rintro _ ⟨n, rfl⟩
          exact specLE_iff.mpr (Or.inr (Or.inr (Or.inl rfl)))
        · intro y hy
          refine specLE_iff.mpr (mem_up_of_nbhd fun k ↦ Or.inr ?_)
          exact specLE_iff_forall_isOpen.mp (hy _ ⟨k, rfl⟩) _ (isOpen_core u k)
            (Or.inr ⟨k, le_rfl, List.suffix_rfl⟩)
      have hdir : DirectedOn SpecLE (range fun n ↦ fin (n :: u)) := by
        rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩
        exact ⟨_, ⟨max n m, rfl⟩, specLE_iff.mpr (fin_mem_up u (le_max_left _ _)),
          specLE_iff.mpr (fin_mem_up u (le_max_right _ _))⟩
      obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hd _ (range_nonempty _) hdir (tip u) hlub hp
      exact ⟨n + 1, fun q hq ↦ hup hn (Or.inr (Or.inr (Or.inr hq)))⟩

/-! ### Compact open sets -/

private theorem not_compact {K : Set Pt} (hK : IsOpen K) (hne : K.Nonempty) : ¬ IsCompact K := by
  classical
  have hchild (u : List ℕ) (h : tip u ∈ K) : ∃ n, fin (n :: u) ∈ K :=
    let ⟨k, hk⟩ := hK _ h
    ⟨k, hk ⟨k, le_rfl, List.suffix_rfl⟩⟩
  have htip {u : List ℕ} (h : fin u ∈ K) : tip u ∈ K := by
    match u, hK _ h with
    | [], h => exact h
    | n :: u, h => exact h.1
  obtain ⟨s, hs, hmin⟩ : ∃ s, fin s ∈ K ∧ ∀ t, fin t ∈ K → s.sum ≤ t.sum := by
    have hex : ∃ n s, fin s ∈ K ∧ s.sum = n := by
      obtain ⟨p, hp⟩ := hne
      cases p with
      | fin s => exact ⟨_, s, hp, rfl⟩
      | tip u =>
        obtain ⟨n, hn⟩ := hchild u hp
        exact ⟨_, _, hn, rfl⟩
    obtain ⟨s, hs, hn⟩ := Nat.find_spec hex
    exact ⟨s, hs, fun t ht ↦ hn ▸ Nat.find_min' hex ⟨t, ht, rfl⟩⟩
  let next (v : {v // fin v ∈ K}) : {v // fin v ∈ K} :=
    ⟨Nat.find (hchild _ (htip v.property)) :: v.val, Nat.find_spec (hchild _ (htip v.property))⟩
  let x (i : ℕ) : {v // fin v ∈ K} := next^[i] ⟨s, hs⟩
  have hx (i : ℕ) : x (i + 1) = next (x i) := Function.iterate_succ_apply' _ _ _
  have hlen (i : ℕ) : (x i).val.length = i + s.length := by
    induction i with
    | zero => simp [x]
    | succ i ih => rw [hx, List.length_cons, ih]; omega
  have hinj {i j : ℕ} (h : (x i).val = (x j).val) : i = j := by
    have := congrArg List.length h
    rw [hlen, hlen] at this
    omega
  have hmono {i j : ℕ} (h : i ≤ j) : (x i).val <:+ (x j).val := by
    induction j, h using Nat.le_induction with
    | base => exact List.suffix_rfl
    | succ j _ ih => rw [hx]; exact ih.trans (List.suffix_cons _ _)
  -- the points of the branch are minimal points of `K`
  have hbelow (i : ℕ) : ∀ t, fin t ∈ K → fin (x i).val ∈ up (fin t) → t = (x i).val := by
    induction i with
    | zero =>
      intro t ht h
      match t, ht, h with
      | [], _, h => exact (Pt.fin.inj (h.resolve_right fun h ↦ nomatch h)).symm
      | n :: u, ht, h =>
        rcases h with h | h | h | h
        · exact (Pt.fin.inj h).symm
        · cases h
        · cases h
        · exact absurd (hmin _ ht) (not_le.mpr (sum_lt h))
    | succ i ih =>
      intro t ht h
      rw [hx] at h ⊢
      match t, ht, h with
      | [], _, h => exact (Pt.fin.inj (h.resolve_right fun h ↦ nomatch h)).symm
      | n :: u, ht, h =>
        rcases h with h | h | h | h
        · exact (Pt.fin.inj h).symm
        · cases h
        · cases h
        · rcases fin_mem_tail h with ⟨rfl, hn⟩ | h
          · exact (Nat.find_min (hchild _ (htip (x i).property)) hn ht).elim
          · have h' : fin (x i).val ∈ tail u (n + 1) := h
            have := ih _ ht (Or.inr (Or.inr (Or.inr h')))
            exact absurd (sum_lt h') (by rw [this]; exact lt_irrefl _)
  let O (i : ℕ) : Set Pt := {p ∈ K | ∀ j, i ≤ j → p ≠ fin (x j).val}
  have hO (i : ℕ) : IsOpen (O i) := by
    intro p hp
    match p, hp, hK p hp.1 with
    | fin [], hp, h => exact ⟨h, fun _ _ h ↦ nomatch h⟩
    | fin (n :: u), hp, h =>
      refine ⟨⟨h.1, fun _ _ h ↦ nomatch h⟩, fun q hq ↦ ⟨h.2 hq, ?_⟩⟩
      rintro j hj rfl
      exact hp.2 j hj (congrArg fin (hbelow j _ hp.1 (Or.inr (Or.inr hq))))
    | tip u, hp, ⟨k, hk⟩ =>
      by_cases h : ∃ j m, (m :: u) <:+ (x j).val
      · obtain ⟨j, m, hm⟩ := h
        refine ⟨max k (m + 1), fun q hq ↦ ⟨hk (tail_anti u (le_max_left _ _) hq), ?_⟩⟩
        rintro l - rfl
        obtain ⟨m', hm', hs⟩ := hq
        have hs' : (m' :: u) <:+ (x (max j l)).val := hs.trans (hmono (le_max_right _ _))
        have := List.suffix_of_suffix_length_le (hm.trans (hmono (le_max_left j l))) hs' (by simp)
        have := (List.cons.inj (this.eq_of_length (by simp))).1
        omega
      · refine ⟨k, fun q hq ↦ ⟨hk hq, ?_⟩⟩
        rintro l - rfl
        obtain ⟨m, -, hs⟩ := hq
        exact h ⟨l, m, hs⟩
  intro hc
  obtain ⟨i, hi⟩ := hc.elim_directed_cover O hO (fun p hp ↦ by
    by_cases h : ∃ j, p = fin (x j).val
    · obtain ⟨j, rfl⟩ := h
      exact mem_iUnion.mpr ⟨j + 1, hp, fun l hl h ↦ by have := hinj (Pt.fin.inj h); omega⟩
    · exact mem_iUnion.mpr ⟨0, hp, fun j _ hj ↦ h ⟨j, hj⟩⟩)
    (directed_of_isDirected_le fun i j hij p hp ↦ ⟨hp.1, fun l hl ↦ hp.2 l (hij.trans hl)⟩)
  exact (hi (x i).property).2 i le_rfl rfl

private theorem not_prespectral : ¬ PrespectralSpace Pt := by
  intro h
  obtain ⟨K, hK, hp, -⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (mem_univ (tip [])) isOpen_univ
  exact not_compact hK.1 ⟨_, hp⟩ hK.2

/-! ### Subspaces -/

/-- The sequences whose cores make up the basic neighbourhoods of a point. -/
private def centers : Pt → Set (List ℕ)
  | tip u => {u}
  | fin [] => {[]}
  | fin (n :: u) => {n :: u, u}

private theorem centers_finite (p : Pt) : (centers p).Finite := by
  match p with
  | tip u => exact finite_singleton _
  | fin [] => exact finite_singleton _
  | fin (n :: u) => exact toFinite {n :: u, u}

private theorem mem_nbhd {p z : Pt} {k : ℕ} (h : z ∈ nbhd p k) :
    z = p ∨ ∃ u ∈ centers p, ∃ i, z ∈ core u i ∧ core u i ⊆ nbhd p k := by
  match p, h with
  | tip u, Or.inl h => exact Or.inl h
  | tip u, Or.inr h => exact Or.inr ⟨u, rfl, k, h, subset_union_right⟩
  | fin [], Or.inl (Or.inl h) => exact Or.inl h
  | fin [], Or.inl (Or.inr h) =>
    exact Or.inr ⟨[], rfl, k, h ▸ mem_insert _ _, subset_union_right⟩
  | fin [], Or.inr h => exact Or.inr ⟨[], rfl, k, h, subset_union_right⟩
  | fin (n :: u), Or.inl (Or.inl h) => exact Or.inl h
  | fin (n :: u), Or.inl (Or.inr (Or.inl h)) =>
    exact Or.inr ⟨n :: u, Or.inl rfl, k, h ▸ mem_insert _ _, subset_union_right⟩
  | fin (n :: u), Or.inl (Or.inr (Or.inr h)) =>
    exact Or.inr ⟨u, Or.inr rfl, n + 1, h, fun _ h ↦ Or.inl (Or.inr (Or.inr h))⟩
  | fin (n :: u), Or.inr h => exact Or.inr ⟨n :: u, Or.inl rfl, k, h, subset_union_right⟩

private theorem mem_tail_of_center {p : Pt} {u w : List ℕ} {i : ℕ} (hu : u ∈ centers p)
    (h : tip u ∈ tail w i) : p ∈ tail w i := by
  obtain ⟨m, hm, hs⟩ := h
  refine ⟨m, hm, (show (m :: w) <:+ u from hs).trans ?_⟩
  match p, hu with
  | tip v, hu => exact mem_singleton_iff.mp hu ▸ List.suffix_rfl
  | fin [], hu => exact mem_singleton_iff.mp hu ▸ List.suffix_rfl
  | fin (n :: v), Or.inl hu => exact hu ▸ List.suffix_rfl
  | fin (n :: v), Or.inr hu => exact mem_singleton_iff.mp hu ▸ List.suffix_cons _ _

private theorem core_inter {u v : List ℕ} {i j : ℕ} {z : Pt} (hu : z ∈ core u i)
    (hv : z ∈ core v j) : u = v ∨ tip v ∈ tail u i ∨ tip u ∈ tail v j := by
  rcases hu with rfl | ⟨m, hm, hs⟩
  · rcases hv with h | h
    · exact Or.inl (Pt.tip.inj h)
    · exact Or.inr (Or.inr h)
  rcases hv with rfl | ⟨l, hl, hs'⟩
  · exact Or.inr (Or.inl ⟨m, hm, hs⟩)
  rcases List.suffix_or_suffix_of_suffix hs hs' with h | h
  · rcases List.suffix_cons_iff.mp h with h | h
    · exact Or.inl (List.cons.inj h).2
    · exact Or.inr (Or.inl ⟨m, hm, h⟩)
  · rcases List.suffix_cons_iff.mp h with h | h
    · exact Or.inl (List.cons.inj h).2.symm
    · exact Or.inr (Or.inr ⟨l, hl, h⟩)

private theorem nbhd_subset {p : Pt} {u : List ℕ} {i : ℕ} (l : ℕ) (h : p ∈ tail u i) :
    nbhd p l ⊆ core u i :=
  union_subset (up_subset (isOpen_core u i) (Or.inr h)) (insert_subset (Or.inr h)
    ((tail_subset l (show tip (node p) ∈ tail u i from h)).trans (subset_insert _ _)))

/-- The minimal points of a set. -/
private def minimal (Q : Set Pt) : Set Pt := {x ∈ Q | ∀ y ∈ Q, x ∈ up y → y = x}

private theorem exists_minimal {Q : Set Pt} {q : Pt} (hq : q ∈ Q) :
    ∃ m ∈ minimal Q, q ∈ up m := by
  have hfin : ∀ (n : ℕ) (s : List ℕ), s.sum = n → fin s ∈ Q → ∃ m ∈ minimal Q, fin s ∈ up m := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro s hn hs
      by_cases hm : fin s ∈ minimal Q
      · exact ⟨_, hm, mem_up _⟩
      obtain ⟨y, hy, hsy, hne⟩ : ∃ y ∈ Q, fin s ∈ up y ∧ y ≠ fin s := by
        by_contra! h
        exact hm ⟨hs, h⟩
      match y, hy, hsy, hne with
      | tip u, _, h, _ => cases h
      | fin [], _, h, hne => exact (hne (h.resolve_right fun h ↦ nomatch h).symm).elim
      | fin (i :: u), hy, h, hne =>
        have ht : fin s ∈ tail u (i + 1) := by
          rcases h with h | h | h | h
          · exact (hne h.symm).elim
          · cases h
          · cases h
          · exact h
        obtain ⟨m, hm, h'⟩ := ih _ (hn ▸ sum_lt ht) (i :: u) rfl hy
        exact ⟨m, hm, up_trans h' h⟩
  match q, hq with
  | fin s, hq => exact hfin _ s rfl hq
  | tip u, hq =>
    by_cases hm : tip u ∈ minimal Q
    · exact ⟨_, hm, mem_up _⟩
    obtain ⟨y, hy, hsy, hne⟩ : ∃ y ∈ Q, tip u ∈ up y ∧ y ≠ tip u := by
      by_contra! h
      exact hm ⟨hq, h⟩
    match y, hy, hsy, hne with
    | tip v, _, h, hne => exact (hne (mem_singleton_iff.mp h).symm).elim
    | fin s, hy, h, _ =>
      obtain ⟨m, hm, h'⟩ := hfin _ s rfl hy
      exact ⟨m, hm, up_trans h' h⟩

private theorem finite_centered (Q : Set Pt) (u : List ℕ) :
    {y ∈ minimal Q | u ∈ centers y}.Finite := by
  have h : ({y ∈ minimal Q | ∃ n, y = fin (n :: u)}).Subsingleton := by
    rintro _ ⟨hy, n, rfl⟩ _ ⟨hz, m, rfl⟩
    rcases le_total n m with h | h
    · exact hz.2 _ hy.1 (fin_mem_up u h)
    · exact (hy.2 _ hz.1 (fin_mem_up u h)).symm
  refine ((toFinite {tip u, fin u}).union h.finite).subset ?_
  rintro y ⟨hy, hu⟩
  match y, hy, hu with
  | tip v, _, hu => exact Or.inl (Or.inl (congrArg tip (mem_singleton_iff.mp hu).symm))
  | fin [], _, hu => exact Or.inl (Or.inr (congrArg fin (mem_singleton_iff.mp hu).symm))
  | fin (n :: v), _, Or.inl hu => exact Or.inl (Or.inr (congrArg fin hu.symm))
  | fin (n :: v), hy, Or.inr hu =>
    exact Or.inr ⟨hy, n, congrArg (fun w ↦ fin (n :: w)) (mem_singleton_iff.mp hu).symm⟩

private theorem mem_tail_of_minimal {Q : Set Pt} {x y : Pt} {k : ℕ} (hx : x ∈ minimal Q)
    (hy : y ∈ minimal Q) (hne : y ≠ x) (h : x ∈ nbhd y k) : x ∈ tail (node y) k := by
  have hu : x ∉ up y := fun h ↦ hne (hx.2 y hy.1 h)
  rcases h.resolve_left hu with h | h
  · refine (hu ?_).elim
    subst h
    match y with
    | tip u => rfl
    | fin [] => exact Or.inr rfl
    | fin (n :: u) => exact Or.inr (Or.inl rfl)
  · exact h

private theorem paracompact (Q : Set Pt) : ParacompactSpace Q := by
  refine ⟨fun α s hs hcov ↦ ?_⟩
  have hex (x : Pt) (hx : x ∈ Q) : ∃ k a, (Subtype.val ⁻¹' nbhd x k : Set Q) ⊆ s a := by
    obtain ⟨a, ha⟩ := mem_iUnion.mp (hcov ▸ mem_univ (⟨x, hx⟩ : Q))
    obtain ⟨O, hO, hOs⟩ := isOpen_induced_iff.mp (hs a)
    obtain ⟨k, hk⟩ := exists_nbhd hO (show x ∈ O from by rw [← hOs] at ha; exact ha)
    exact ⟨k, a, hOs ▸ preimage_mono hk⟩
  choose! k hk using hex
  let B (x : Pt) : Set Pt := nbhd x (k x)
  let M : Set Pt := {x ∈ minimal Q | ∀ y ∈ minimal Q, x ∈ B y → y = x}
  have hmax : ∀ (n : ℕ) (m : Pt), (node m).length = n → m ∈ minimal Q → ∃ x ∈ M, B m ⊆ B x := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro m hn hm
      by_cases h : m ∈ M
      · exact ⟨m, h, Subset.rfl⟩
      obtain ⟨y, hy, hmy, hne⟩ : ∃ y ∈ minimal Q, m ∈ B y ∧ y ≠ m := by
        by_contra! h'
        exact h ⟨hm, h'⟩
      have ht := mem_tail_of_minimal hm hy hne hmy
      obtain ⟨i, -, hi⟩ := id ht
      have hl := hi.length_le
      rw [List.length_cons, hn] at hl
      obtain ⟨x, hx, hyx⟩ := ih _ hl y rfl hy
      exact ⟨x, hx, ((nbhd_subset _ ht).trans subset_union_right).trans hyx⟩
  have hfin (x : Pt) (hx : x ∈ M) : {y ∈ M | (B x ∩ B y).Nonempty}.Finite := by
    refine ((finite_singleton x).union ((centers_finite x).biUnion fun u _ ↦
      finite_centered Q u)).subset ?_
    rintro y ⟨hy, z, hzx, hzy⟩
    rcases mem_nbhd hzx with rfl | ⟨u, hu, i, hzu, hux⟩
    · exact Or.inl (hx.2 y hy.1 hzy)
    rcases mem_nbhd hzy with rfl | ⟨v, hv, j, hzv, hvy⟩
    · exact Or.inl (hy.2 x hx.1 hzx).symm
    rcases core_inter hzu hzv with rfl | h | h
    · exact Or.inr (mem_iUnion₂.mpr ⟨u, hu, hy.1, hv⟩)
    · exact Or.inl (hy.2 x hx.1 (hux (Or.inr (mem_tail_of_center hv h)))).symm
    · exact Or.inl (hx.2 y hy.1 (hvy (Or.inr (mem_tail_of_center hu h))))
  have hcover (q : Q) : ∃ x ∈ M, q.val ∈ B x := by
    obtain ⟨m, hm, hq⟩ := exists_minimal q.property
    obtain ⟨x, hx, h⟩ := hmax _ m rfl hm
    exact ⟨x, hx, h (Or.inl hq)⟩
  refine ⟨M, fun x ↦ Subtype.val ⁻¹' B x.val, fun x ↦
    (isOpen_nbhd _ _).preimage continuous_subtypeVal, eq_univ_of_forall fun q ↦ ?_,
    fun q ↦ ?_, fun x ↦ hk _ x.property.1.1⟩
  · obtain ⟨x, hx, h⟩ := hcover q
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, h⟩
  · obtain ⟨x, hx, h⟩ := hcover q
    refine ⟨_, ((isOpen_nbhd x (k x)).preimage continuous_subtypeVal).mem_nhds h, ?_⟩
    refine ((hfin x hx).preimage Subtype.val_injective.injOn).subset ?_
    rintro y ⟨z, hz, hz'⟩
    exact ⟨y.property, z.val, hz', hz⟩

/-- TBE-OP-11430 holds: a Scott space all of whose subspaces are paracompact need not have a base
of compact open sets. -/
theorem op11430 : FrontierMined.RankedTriple0705 :=
  ⟨Pt, inferInstance, not_prespectral, ⟨paracompact⟩, scott⟩

end TopologyByExample.OpenProblems.Resolved.SequenceTops
