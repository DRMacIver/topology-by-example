/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Logic.Equiv.List
public import Mathlib.Topology.Compactness.NhdsKer
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# `TopologyByExample.Theorems.SparseTwin081`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.NoetherianGames
section _Consolidated_001

/-!
# Cover selections in Noetherian spaces

Keep all finite intersections of the complements of earlier moves. At every
inning meet each nonempty intersection. For any point, a minimal
remaining closed set containing it cannot be shrunk again.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace Set Filter

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] [NoetherianSpace X]

omit [NoetherianSpace X] in
private theorem shrink {U : Set X} (ho : IsOpen U) (C : Closeds X)
    (hit : ∃ x ∈ C, x ∈ U) : C ⊓ Closeds.closure Uᶜ < C := by
  obtain ⟨x, hx, hu⟩ := hit
  refine lt_of_le_not_ge inf_le_left fun h ↦ ?_
  have ht : x ∈ closure Uᶜ := (h hx).2
  rw [ho.isClosed_compl.closure_eq] at ht
  exact ht hu

/-- Meet the remaining closed set until it is empty. -/
theorem noetherian_strategic : Wins .point .one .history X := by
  classical
  have choice (V : Set (Set X)) (C : Closeds X) (h : Legal .point V) :
      ∃ u ∈ V, ((C : Set X).Nonempty → ∃ x ∈ C, x ∈ u) := by
    by_cases he : (C : Set X).Nonempty
    · obtain ⟨x, hx⟩ := he
      obtain ⟨u, hu, hsub⟩ := h.2.2.2 {x} ⟨x, rfl⟩
      exact ⟨u, hu, fun _ ↦ ⟨x, hx, hsub rfl⟩⟩
    · obtain ⟨u, hu⟩ := h.1
      exact ⟨u, hu, fun hn ↦ (he hn).elim⟩
  choose! g hg hh using choice
  let T (U : ℕ → Set (Set X)) : ℕ → Closeds X :=
    Nat.rec ⊤ fun n C ↦ C ⊓ Closeds.closure (g (U n) C)ᶜ
  refine ⟨fun U n ↦ {g (U n) (T U n)}, ?_, ?_⟩
  · intro U V n he
    have aux (k : ℕ) (hk : k ≤ n) : T U k = T V k := by
      induction k with
      | zero => rfl
      | succ k ih =>
        change T U k ⊓ Closeds.closure (g (U k) (T U k))ᶜ =
          T V k ⊓ Closeds.closure (g (V k) (T V k))ᶜ
        rw [ih (Nat.le_of_succ_le hk), he k (Nat.le_of_succ_le hk)]
    dsimp only
    rw [aux n le_rfl, he n le_rfl]
  · intro U h
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hg _ _ (h n)), _, rfl⟩, ?_⟩
    rintro _ ⟨x, rfl⟩
    suffices ∃ n, x ∈ g (U n) (T U n) by
      obtain ⟨n, hn⟩ := this
      exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩
    by_contra! hmiss
    have hm (n : ℕ) : x ∈ T U n := by
      induction n with
      | zero => trivial
      | succ n ih => exact ⟨ih, subset_closure (hmiss n)⟩
    obtain ⟨_, ⟨n, rfl⟩, hmin⟩ := wellFounded_lt.has_min (range (T U)) (range_nonempty _)
    exact hmin (T U (n+1)) (mem_range_self (n+1)) (shrink ((h n).2.1 _ (hg _ _ (h n))) _
      (hh _ _ (h n) ⟨x, hm n⟩))

private theorem noetherian_selection (U : ℕ → Set (Set X)) (h : ∀ n, Legal .omega (U n)) :
    ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ ∀ x, ∀ᶠ n in atTop, x ∈ f n := by
  classical
  have choice (n : ℕ) (S : Finset (Closeds X)) :
      ∃ u ∈ U n, ∀ C ∈ S, (C : Set X).Nonempty → ∃ x ∈ C, x ∈ u := by
    let A : Set (Closeds X) := {C : Closeds X | C ∈ S ∧ (C : Set X).Nonempty}
    let pick (C : A) := C.property.2.choose
    have hfin : A.Finite := S.finite_toSet.subset fun _ he ↦ he.1
    let := hfin.fintype
    obtain ⟨u, hu, hsub⟩ := (h n).2.2.2 _ (finite_range pick)
    refine ⟨u, hu, fun C hC he ↦ ?_⟩
    let c : A := ⟨C, hC, he⟩
    exact ⟨pick c, c.property.2.choose_spec, hsub (mem_range_self c)⟩
  choose g hg hh using choice
  let T : ℕ → Finset (Closeds X) :=
    Nat.rec {⊤} fun n S ↦ S ∪ S.image (fun C ↦ C ⊓ Closeds.closure (g n S)ᶜ)
  have hm : Monotone T := monotone_nat_of_le_succ fun _ ↦ Finset.subset_union_left
  refine ⟨fun n ↦ g n (T n), fun n ↦ hg n _, fun x ↦ ?_⟩
  let A := {C : Closeds X | x ∈ C ∧ ∃ n, C ∈ T n}
  have ha : A.Nonempty := ⟨⊤, trivial, 0, Finset.mem_singleton_self _⟩
  obtain ⟨C, ⟨hx, n, hn⟩, hmin⟩ := wellFounded_lt.has_min A ha
  filter_upwards [eventually_ge_atTop n] with k hk
  by_contra hmiss
  have hc : C ∈ T k := hm hk hn
  refine hmin (C ⊓ Closeds.closure (g k (T k))ᶜ) ⟨⟨hx, subset_closure hmiss⟩, k+1,
    Finset.mem_union_right _ (Finset.mem_image_of_mem _ hc)⟩ ?_
  exact shrink ((h k).2.1 _ (hg k _)) _ (hh k _ _ hc ⟨x, hx⟩)

/-- Each point can be covered in all but finitely many innings. -/
theorem noetherian_omega : Wins .omega .one .sequence X := by
  classical
  choose! f hf he using noetherian_selection (X := X)
  refine ⟨fun U n ↦ {f U n}, ?_, ?_⟩
  · intro U V n h
    rw [show U = V from funext fun i ↦ h i trivial]
  · intro U h
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U h n), _, rfl⟩, fun s hs ↦ ?_⟩
    change s.Finite at hs
    have hc : ∀ᶠ n in atTop, ∀ x ∈ s, x ∈ f U n := hs.eventually_all.mpr fun x _ ↦ he U h x
    obtain ⟨n, hn⟩ := hc.exists
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, fun x hx ↦ hn x hx⟩

end TopologyByExample.CoverGames

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PointStrategies
section _Consolidated_002

/-!
# Point targets of a Markov strategy

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Every inning has a point whose neighbourhoods contain all points guaranteed at that turn. -/
theorem pointTargets [Nonempty X] (h : Wins .point .one .current X) :
    ∃ a : ℕ → X, ⋃ n, nhdsKer {a n} = univ := by
  obtain ⟨F, hg, hw⟩ := h.out
  let s (n : ℕ) := {x : X | ∀ U, Legal .point U → x ∈ ⋃₀ F (fun _ ↦ U) n}
  have bound (n : ℕ) : ∃ a : X, s n ⊆ nhdsKer {a} := by
    by_contra! hn
    let U := {u : Set X | IsOpen u ∧ ¬ s n ⊆ u}
    have cover (a : X) : ∃ u ∈ U, {a} ⊆ u := by
      by_contra! he
      apply hn a
      intro x hx
      refine mem_nhdsKer_singleton.mpr (specializes_iff_forall_open.mpr fun u hu ha ↦ ?_)
      by_contra hxu
      exact he u ⟨hu, fun hs ↦ hxu (hs hx)⟩ (singleton_subset_iff.mpr ha)
    obtain ⟨v, hv, _⟩ := cover (Classical.arbitrary X)
    have hl : Legal .point U := by
      refine ⟨⟨_, hv⟩, fun _ hu ↦ hu.1, fun hne ↦ (hne rfl).elim, ?_⟩
      rintro _ ⟨a, rfl⟩
      exact cover a
    obtain ⟨hsub, u, he⟩ := (hw (fun _ ↦ U) fun _ ↦ hl).1 n
    refine (hsub (he.symm ▸ mem_singleton u)).2 fun x hx ↦ ?_
    simpa only [he, sUnion_singleton] using hx U hl
  choose a ha using bound
  refine ⟨a, eq_univ_of_forall fun x ↦ ?_⟩
  suffices ∃ n, x ∈ s n by
    obtain ⟨n, hn⟩ := this
    exact mem_iUnion.mpr ⟨n, ha n hn⟩
  by_contra hx
  simp only [s, mem_ofPred_eq] at hx
  push Not at hx
  choose U hu hmiss using hx
  obtain ⟨u, hv, hxu⟩ := (hw U hu).2 {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  have he := hg U (fun _ ↦ U n) n fun i hi ↦ congrArg U hi
  exact hmiss n (mem_sUnion.mpr ⟨u, he ▸ hn, hxu (mem_singleton x)⟩)

/-- Each point target accounts for a compact set, even without separation. -/
theorem sigmaCompact_of_markovRothberger (h : Wins .point .one .current X) :
    SigmaCompactSpace X := by
  cases isEmpty_or_nonempty X with
  | inl he => exact ⟨isCompact_univ.isSigmaCompact⟩
  | inr he =>
    obtain ⟨a, ha⟩ := pointTargets h
    exact ⟨_, fun _ ↦ isCompact_singleton.nhdsKer, ha⟩

/-- Enumerating finite sets of point targets handles the omega game. -/
theorem omega_of_markovRothberger (h : Wins .point .one .current X) :
    Wins .omega .one .sequence X := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    refine ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hu ↦ ?_⟩
    obtain ⟨v, hv⟩ := (hu 0).1
    exact ((hu 0).2.2.1 (by intro hne; cases hne)
      ((eq_univ_of_forall (fun x ↦ isEmptyElim x) : v = _) ▸ hv)).elim
  | inr he =>
    obtain ⟨a, ha⟩ := pointTargets h
    obtain ⟨f, hf⟩ := exists_surjective_nat (Finset ℕ)
    let K (n : ℕ) := a '' (f n : Set ℕ)
    choose! g hg hs using fun n U (hu : Legal .omega U) ↦
      hu.2.2.2 (K n) ((f n).finite_toSet.image a)
    refine ⟨fun U n ↦ {g n (U n)}, fun U V n heq ↦ ?_, fun U hu ↦ ⟨?_, ?_⟩⟩
    · simp only [heq n trivial]
    · exact fun n ↦ ⟨singleton_subset_iff.mpr (hg n _ (hu n)), _, rfl⟩
    · intro s hfin
      obtain ⟨t, ht, hst⟩ := finite_subset_iUnion (t := fun i ↦ nhdsKer {a i}) hfin
        (by rw [ha]; exact subset_univ _)
      obtain ⟨n, hn⟩ := hf ht.toFinset
      refine ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, fun x hx ↦ ?_⟩
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hst hx)
      apply specializes_iff_forall_open.mp (mem_nhdsKer_singleton.mp hxi) _
        ((hu n).2.1 _ (hg n _ (hu n)))
      apply hs n _ (hu n)
      exact mem_image_of_mem _ (by rwa [hn, Finite.coe_toFinset])

end TopologyByExample.CoverGames

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.StrategicSelection
section _Consolidated_003

/-!
# Selecting from ω-covers using an ordinary winning strategy

For each history of an ordinary strategy, the intersections of the possible responses to
subcovers of an ω-cover form another ω-cover, possibly including the whole space. Select
from these to catch all sets of size at most n, and use a fresh block of innings for each
of the countably many resulting histories. Along a branch that keeps catching n prescribed
points the ordinary strategy must eventually catch the last point too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] {r : Size}

private abbrev Move (X : Type*) [TopologicalSpace X] :=
  {A : Set (Set X) // Legal .point A}

private def Large (A : Set (Set X)) : Prop := (∀ u ∈ A, IsOpen u) ∧ Covers .omega A

private def Selects (r : Size) (X : Type*) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∀ U : ℕ → Set (Set X), (∀ j, Large (U j)) →
    ∃ W : ℕ → Set (Set X), (∀ j, W j ⊆ U j ∧ r.allows (W j)) ∧
      ∀ s : Finset X, s.card ≤ n → ∃ j, ∃ u ∈ W j, ↑s ⊆ u

private theorem finiteResponse {α : Type*} {s : Set α} (h : r.allows s) : s.Finite := by
  cases r with
  | fin => exact h
  | one =>
    obtain ⟨a, rfl⟩ := h
    exact finite_singleton _

private theorem block {k : ℕ} (ih : Selects r X k)
    (F : Move X → Set (Set X)) (hf : ∀ A, F A ⊆ A.val ∧ r.allows (F A))
    (U : ℕ → Set (Set X)) (hU : ∀ j, Large (U j)) :
    ∃ (W : ℕ → Set (Set X)) (g : ℕ → Move X),
      (∀ j, W j ⊆ U j ∧ r.allows (W j)) ∧
      ∀ s : Finset X, s.card ≤ k → ∃ i j, F (g i) ⊆ W j ∧ ↑s ⊆ ⋂₀ F (g i) := by
  classical
  let B (j : ℕ) := {v | ∃ A : Move X, A.val ⊆ U j ∧ ⋂₀ F A = v}
  have hb (j : ℕ) : Large (B j) := by
    constructor
    · rintro _ ⟨A, hA, rfl⟩
      exact (finiteResponse (hf A).2).isOpen_sInter fun u hu ↦
        (hU j).1 _ (hA ((hf A).1 hu))
    intro s hs
    let V := {u ∈ U j | s ⊆ u}
    obtain ⟨a, ha, hsa⟩ := (hU j).2 s hs
    have hv : Legal .point V := by
      refine ⟨⟨a, ha, hsa⟩, fun u hu ↦ (hU j).1 u hu.1, fun h ↦ (h rfl).elim, ?_⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨b, hb, hsb⟩ := (hU j).2 _ (Set.Finite.insert x hs)
      exact ⟨b, ⟨hb, (subset_insert _ _).trans hsb⟩, singleton_subset_iff.mpr (hsb (by simp))⟩
    let A : Move X := ⟨V, hv⟩
    exact ⟨_, ⟨A, fun _ h ↦ h.1, rfl⟩, subset_sInter fun _ hu ↦ ((hf A).1 hu).2⟩
  obtain ⟨T, ht, hc⟩ := ih _ hb
  have pick (j : ℕ) (v : T j) : ∃ A : Move X, A.val ⊆ U j ∧ ⋂₀ F A = v.val :=
    (ht j).1 v.property
  choose a ha he using pick
  let W (j : ℕ) := ⋃ v : T j, F (a j v)
  have hfT (j : ℕ) := finiteResponse (ht j).2
  have hW (j : ℕ) : W j ⊆ U j ∧ r.allows (W j) := by
    refine ⟨iUnion_subset fun v ↦ (hf _).1.trans (ha j v), ?_⟩
    have hall := (ht j).2
    have hr (v : T j) := (hf (a j v)).2
    cases r with
    | fin =>
      have := (hfT j).to_subtype
      exact finite_iUnion fun v ↦ hr v
    | one =>
      obtain ⟨u, hu⟩ := hall
      let v : T j := ⟨u, hu.symm ▸ mem_singleton _⟩
      have eq : W j = F (a j v) := by
        refine Subset.antisymm (iUnion_subset fun w ↦ ?_) (subset_iUnion (fun z ↦ F (a j z)) v)
        have hw : w = v := Subtype.ext (show w.val ∈ ({u} : Set (Set X)) from hu ▸ w.property)
        exact hw ▸ Subset.rfl
      rw [eq]
      exact hr v
  let D := ⋃ j, range (a j)
  have hd : D.Countable := countable_iUnion fun j ↦ by
    have := (hfT j).to_subtype
    exact countable_range _
  obtain ⟨j, u, hu, -⟩ := hc ∅ (by simp)
  obtain ⟨g, hg⟩ := hd.exists_eq_range
    ⟨_, mem_iUnion.mpr ⟨j, mem_range_self (f := a j) ⟨u, hu⟩⟩⟩
  refine ⟨W, g, hW, fun s hs ↦ ?_⟩
  obtain ⟨l, w, hw, hsw⟩ := hc s hs
  let v : T l := ⟨w, hw⟩
  have hmem : a l v ∈ D := mem_iUnion.mpr ⟨l, mem_range_self v⟩
  obtain ⟨i, hi⟩ := show a l v ∈ range g from hg ▸ hmem
  exact ⟨i, l, hi.symm ▸ subset_iUnion (fun z ↦ F (a l z)) v, by rw [hi, he]; exact hsw⟩

private def node (g : List ℕ → (ℕ → Move X) → ℕ → Move X)
    (initial : ℕ → Move X) : List ℕ → ℕ → Move X
  | [] => initial
  | i :: a => Function.update (node g initial a) a.length (g a (node g initial a) i)

private def branch (next : List ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => next (branch next n) :: branch next n

private theorem along (g : List ℕ → (ℕ → Move X) → ℕ → Move X)
    (initial : ℕ → Move X) (next : List ℕ → ℕ) :
    ∃ P : ℕ → Move X, ∀ n, (branch next n).length = n ∧
      ∀ i, i ≤ n → P i = node g initial (branch next (n + 1)) i := by
  refine ⟨fun i ↦ node g initial (branch next (i + 1)) i, ?_⟩
  intro n
  induction n with
  | zero => exact ⟨rfl, fun i hi ↦ by rw [Nat.eq_zero_of_le_zero hi]⟩
  | succ n ih =>
    have hl : (branch next (n + 1)).length = n + 1 := by
      rw [branch, List.length_cons, ih.1]
    refine ⟨hl, fun i hi ↦ ?_⟩
    rcases hi.eq_or_lt with rfl | hlt
    · rfl
    rw [ih.2 i (Nat.le_of_lt_succ hlt), show branch next (n + 2) =
      next (branch next (n+1)) :: branch next (n+1) from by rw [branch], node, hl,
      Function.update_of_ne hlt.ne]

private theorem selects [Nonempty X] (h : Wins .point r .history X) (n : ℕ) : Selects r X n := by
  classical
  induction n with
  | zero =>
    intro U hU
    choose v hv _ using fun j ↦ (hU j).2 ∅ (finite_empty)
    refine ⟨fun j ↦ {v j}, fun j ↦ ⟨singleton_subset_iff.mpr (hv j), ?_⟩, fun s hs ↦ ?_⟩
    · cases r
      · exact ⟨_, rfl⟩
      · exact finite_singleton _
    · rw [Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hs)]
      exact ⟨0, _, mem_singleton _, by simp⟩
  | succ n ih =>
    intro U hU
    obtain ⟨F, agree, wins⟩ := h.out
    let e := Denumerable.eqv (List ℕ × ℕ)
    let response (a : List ℕ) (H : ℕ → Move X) (A : Move X) :=
      F (fun i ↦ (Function.update H a.length A i).val) a.length
    have valid (a : List ℕ) (H : ℕ → Move X) (A : Move X) :
        response a H A ⊆ A.val ∧ r.allows (response a H A) := by
      have hv := (wins (fun i ↦ (Function.update H a.length A i).val)
        (fun i ↦ (Function.update H a.length A i).property)).1 a.length
      exact ⟨by simpa only [Function.update_self] using hv.1, hv.2⟩
    choose W g hw catchSet using fun (a : List ℕ) (H : ℕ → Move X) ↦
      block ih _ (valid a H) (fun j ↦ U (e (a, j))) (fun j ↦ hU _)
    let initial (i : ℕ) : Move X :=
      ⟨{univ}, ⟨⟨_, mem_singleton _⟩, by simp, fun h ↦ (h rfl).elim,
        fun _ _ ↦ ⟨_, mem_singleton _, subset_univ _⟩⟩⟩
    let R (a : List ℕ) := W a (node g initial a)
    refine ⟨fun j ↦ R (e.symm j).1 (e.symm j).2, fun j ↦ ?_, fun s hs ↦ ?_⟩
    · simpa only [Prod.mk.eta, Equiv.apply_symm_apply, R] using
        hw (e.symm j).1 (node g initial (e.symm j).1) (e.symm j).2
    have hex : ∃ x : X, (s.erase x).card ≤ n := by
      by_cases he : s = ∅
      · exact ⟨Classical.arbitrary X, by simp [he]⟩
      obtain ⟨x, hx⟩ := Finset.ne_empty_iff_nonempty.mp he
      exact ⟨x, by rw [Finset.card_erase_of_mem hx]; omega⟩
    obtain ⟨x, hcard⟩ := hex
    choose next j sub hit using fun a ↦ catchSet a (node g initial a) (s.erase x) hcard
    obtain ⟨P, hp⟩ := along g initial next
    obtain ⟨u, hu, hxu⟩ := (wins (fun i ↦ (P i).val) (fun i ↦ (P i).property)).2
      {x} ⟨x, rfl⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp hu
    let a := branch next m
    have hresp : u ∈ response a (node g initial a) (g a (node g initial a) (next a)) := by
      have eq := agree (fun i ↦ (P i).val)
        (fun i ↦ (node g initial (branch next (m + 1)) i).val) m
        (fun i hi ↦ congrArg Subtype.val ((hp m).2 i hi))
      rw [eq] at hm
      unfold response
      rw [show a.length = m from (hp m).1]
      simpa only [branch, node, (hp m).1, a] using hm
    refine ⟨e (a, j a), u, by simp only [Equiv.symm_apply_apply]; exact sub a hresp, ?_⟩
    intro y hy
    by_cases hxy : y = x
    · exact hxu (by simp [hxy])
    exact mem_sInter.mp (hit a (Finset.mem_erase.mpr ⟨hxy, hy⟩)) u hresp

/-- An ordinary winning strategy gives selections capturing all finite sets. -/
theorem Wins.omegaSelection (h : Wins .point r .history X) : Wins .omega r .sequence X := by
  classical
  have pick (U : ℕ → Set (Set X)) (hU : ∀ j, Legal .omega (U j)) :
      ∃ W : ℕ → Set (Set X), (∀ j, W j ⊆ U j ∧ r.allows (W j)) ∧ Covers .omega (⋃ j, W j) := by
    have : Nonempty X := by
      by_contra! he
      obtain ⟨u, hu⟩ := (hU 0).1
      have heq : u = univ := eq_univ_of_forall fun x ↦ isEmptyElim x
      exact (hU 0).2.2.1 (by simp) (heq ▸ hu)
    let e := Denumerable.eqv (ℕ × ℕ)
    choose W hw cover using fun n ↦ selects h n (fun j ↦ U (e (n, j)))
      (fun _ ↦ ⟨(hU _).2.1, (hU _).2.2.2⟩)
    refine ⟨fun j ↦ W (e.symm j).1 (e.symm j).2, fun j ↦ ?_, fun s hs ↦ ?_⟩
    · simpa only [Prod.mk.eta, Equiv.apply_symm_apply] using hw (e.symm j).1 (e.symm j).2
    change s.Finite at hs
    obtain ⟨j, u, hu, hsu⟩ := cover hs.toFinset.card hs.toFinset le_rfl
    exact ⟨u, mem_iUnion.mpr ⟨e (hs.toFinset.card, j),
      by simp only [Equiv.symm_apply_apply]; exact hu⟩,
      by simpa using hsu⟩
  choose! W hw using pick
  refine ⟨W, fun U V n he ↦ ?_, hw⟩
  exact congrArg (fun Z ↦ W Z n) (funext fun i ↦ he i trivial)

end TopologyByExample.CoverGames

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.StrategicSelectionGames
section _Consolidated_004

/-!
# Strategically Rothberger spaces with `Gδ` points are countable

Galvin's theorem: if the second player has a winning strategy in the Rothberger game and every point
is a `Gδ`, then the space is countable. The proof builds a countable tree of histories of the
game, in which the nodes are indexed by finite sequences of natural numbers. The tree
construction (`node`, `path`, `play`) is stated for an arbitrary rule `c` choosing the next move
from the history so far, and is reused for the games theorem of Telgársky in
`TopologyByExample.Theorems.TelgarskyMenger`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.SatE

variable {X : Type*}

/-- The history `p` up to turn `n`, followed by the move `U` at every later turn. -/
def extend (p : ℕ → Set (Set X)) (n : ℕ) (U : Set (Set X)) : ℕ → Set (Set X) :=
  fun i ↦ if i < n then p i else U

theorem extend_of_lt {p : ℕ → Set (Set X)} {n i : ℕ} {U : Set (Set X)} (h : i < n) :
    extend p n U i = p i := by
  simp [extend, h]

theorem extend_of_le {p : ℕ → Set (Set X)} {n i : ℕ} {U : Set (Set X)} (h : n ≤ i) :
    extend p n U i = U := by
  simp [extend, not_lt.mpr h]

/-- The history reached by following the sequence of choices `s` (most recent choice first):
the choice `k` after the history `p` of length `n` is the move `c p n k`. -/
def node (c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)) : List ℕ → ℕ → Set (Set X)
  | [] => fun _ ↦ ∅
  | k :: s => Function.update (node c s) s.length (c (node c s) s.length k)

/-- The branch of choices determined by a rule `g` choosing the next number from the previous
ones (most recent first). -/
def path (g : List ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => g (path g n) :: path g n

/-- The sequence of moves along the branch `path g`. -/
def play (c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)) (g : List ℕ → ℕ) (n : ℕ) : Set (Set X) :=
  c (node c (path g n)) n (g (path g n))

theorem length_path (g : List ℕ → ℕ) (n : ℕ) : (path g n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [path, ih]

theorem node_cons_self {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)} {s : List ℕ} {k : ℕ} :
    node c (k :: s) s.length = c (node c s) s.length k := by
  simp [node]

theorem play_def {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)} {g : List ℕ → ℕ} {n : ℕ} :
    play c g n = c (node c (path g n)) n (g (path g n)) := by
  simp [play]

theorem node_cons_of_lt {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)} {s : List ℕ} {k i : ℕ}
    (h : i < s.length) : node c (k :: s) i = node c s i := by
  simp [node, Function.update_of_ne h.ne]

/-- The history along the branch agrees with the moves played. -/
theorem node_path_of_lt {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)} {g : List ℕ → ℕ}
    {i m : ℕ} (h : i < m) : node c (path g m) i = play c g i := by
  have h' : i + 1 ≤ m := h
  induction m, h' using Nat.le_induction with
  | base =>
    simp [path, node, play, length_path]
  | succ m hm ih =>
    rw [path, node_cons_of_lt (by rw [length_path]; omega)]
    exact ih (by omega)

/-- A history-dependent response to the branch only sees the history so far and the current move. -/
theorem response_play {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)}
    {F : (ℕ → Set (Set X)) → ℕ → Set (Set X)}
    (hF : ∀ U V n, (∀ i, i ≤ n → U i = V i) → F U n = F V n) (g : List ℕ → ℕ) (n : ℕ) :
    F (play c g) n = F (extend (node c (path g n)) n (play c g n)) n := by
  refine hF _ _ n fun i hi ↦ ?_
  rcases hi.lt_or_eq with hi | rfl
  · simp [extend, hi, node_path_of_lt hi]
  · simp [extend]

variable [TopologicalSpace X]

/-- The legal moves along the branch, if the rule always makes legal moves after legal
histories. -/
theorem play_legal {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)} (g : List ℕ → ℕ)
    (hc : ∀ p n k, (∀ i < n, CoverGames.Legal .point (p i)) → CoverGames.Legal .point (c p n k)) :
    ∀ n, CoverGames.Legal .point (play c g n) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    refine hc _ _ _ fun i hi ↦ ?_
    rw [node_path_of_lt hi]
    exact ih i hi

/-- **Galvin's theorem.** A strategically Rothberger space with `Gδ` points is countable. -/
theorem countable_of_strategicallyRothberger_gdeltaPoints
    (hG : ∀ x : X, IsGδ ({x} : Set X)) (h : CoverGames.Wins .point .one .history X) :
    Countable X := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  obtain ⟨F, hF, hw⟩ := h.out
  have hF' : ∀ U V n, (∀ i, i ≤ n → U i = V i) → F U n = F V n := fun U V n he ↦ hF U V n he
  choose V hVo hV using fun x : X ↦ (hG x).eq_iInter_nat
  have claim : ∀ (p : ℕ → Set (Set X)) (n : ℕ), ∃ (x : X) (c : ℕ → Set (Set X)),
      (∀ i < n, CoverGames.Legal .point (p i)) → ∀ k, CoverGames.Legal .point (c k) ∧
        ∃ w ∈ F (extend p n (c k)) n, w ⊆ V x k := by
    intro p n
    by_cases hp : ∀ i < n, CoverGames.Legal .point (p i)
    · have sub : ∃ x : X, ∀ W : Set X, IsOpen W → x ∈ W → ∃ U, CoverGames.Legal .point U ∧
          ∃ w ∈ F (extend p n U) n, w ⊆ W := by
        by_contra hcon
        push Not at hcon
        choose W hWo hxW hW using hcon
        have hL : CoverGames.Legal .point (range W) := by
          refine ⟨⟨_, ⟨hX.some, rfl⟩⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
          · rintro _ ⟨x, rfl⟩
            exact hWo x
          · rintro _ ⟨x, rfl⟩
            exact ⟨_, ⟨x, rfl⟩, singleton_subset_iff.mpr (hxW x)⟩
        have hLe : ∀ i, CoverGames.Legal .point (extend p n (range W) i) := by
          intro i
          by_cases hi : i < n
          · simpa [extend, hi] using hp i hi
          · simpa [extend, hi] using hL
        obtain ⟨hs, -⟩ := hw _ hLe
        obtain ⟨a, ha⟩ : ∃ a, F (extend p n (range W)) n = {a} := (hs n).2
        have hmem : a ∈ range W := by
          have := (hs n).1 (show a ∈ F (extend p n (range W)) n by rw [ha]; rfl)
          simpa [extend] using this
        obtain ⟨y, rfl⟩ := hmem
        exact hW y (range W) hL (W y) (by rw [ha]; rfl) subset_rfl
      obtain ⟨x, hx⟩ := sub
      have hxk : ∀ k, x ∈ V x k := fun k ↦ by
        have : x ∈ ({x} : Set X) := rfl
        rw [hV x] at this
        exact mem_iInter.mp this k
      choose c hc using fun k ↦ hx (V x k) (hVo x k) (hxk k)
      exact ⟨x, c, fun _ k ↦ hc k⟩
    · exact ⟨hX.some, fun _ ↦ ∅, fun hp' ↦ absurd hp' hp⟩
  choose xs cs hxc using claim
  refine Function.Surjective.countable (f := fun s : List ℕ ↦ xs (node cs s) s.length) ?_
  intro y
  by_contra hy
  push Not at hy
  have hk : ∀ s : List ℕ, ∃ k, y ∉ V (xs (node cs s) s.length) k := by
    intro s
    by_contra hcon
    push Not at hcon
    have : y ∈ ({xs (node cs s) s.length} : Set X) := by
      rw [hV]
      exact mem_iInter.mpr hcon
    exact hy s this.symm
  choose g hg using hk
  have hlegal : ∀ n, CoverGames.Legal .point (play cs g n) :=
    play_legal g fun p n k hp ↦ (hxc p n hp k).1
  obtain ⟨hs, hcov⟩ := hw (play cs g) hlegal
  obtain ⟨u, hu, hyu⟩ := hcov {y} ⟨y, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  have hpre : ∀ i < n, CoverGames.Legal .point (node cs (path g n) i) := fun i hi ↦ by
    rw [node_path_of_lt hi]
    exact hlegal i
  obtain ⟨w, hw1, hw2⟩ := (hxc _ n hpre (g (path g n))).2
  have hplay : play cs g n = cs (node cs (path g n)) n (g (path g n)) := rfl
  rw [← hplay, ← response_play hF'] at hw1
  obtain ⟨a, ha⟩ : ∃ a, F (play cs g) n = {a} := (hs n).2
  rw [ha] at hn hw1
  have hua : u = a := hn
  have hwa : w = a := hw1
  have := hg (path g n)
  rw [length_path] at this
  exact this (hw2 (hwa.trans hua.symm ▸ hyu rfl))

end TopologyByExample.SatE

end
end _Consolidated_004
