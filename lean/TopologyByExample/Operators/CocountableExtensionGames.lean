/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableExtension
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.GroupableSubcovers
import all TopologyByExample.Theorems.CoverGames

/-!
# Cover games on extensions by uncountably many copies

The co-countable extension of a nonempty space `X` by a space `N` has the same cover games and
countable subcover properties as the disjoint sum of `X` and `N`.

For a finite set `G` of copies and a cover of the extension we consider the open sets of the sum
that are caught by a member of the cover: the member contains the trace on `X`, the trace on `N` in
each of the copies in `G`, and all but countably many of the copies over the trace on `X`. These
sets form a cover of the sum. The countably many exceptional copies are recorded, and every finite
set of recorded copies is used as the set `G` in infinitely many rounds.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

namespace CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {k : Kind} {r : Size} {m : Memory}

private theorem closed_sim {i : X → Y} (hi : IsClosedEmbedding i) (U : Set (Set X))
    (hU : Legal k U) : ∃ V : Set (Set Y), Legal k V ∧ ∃ ρ : Set Y → Set X, MapsTo ρ V U ∧
      ∀ s, k.target s → ∀ v ∈ V, i '' s ⊆ v → s ⊆ ρ v := by
  have hr (u : Set X) : i ⁻¹' (i '' uᶜ)ᶜ = u := by
    rw [preimage_compl, preimage_image_eq _ hi.injective, compl_compl]
  refine ⟨(fun u ↦ (i '' uᶜ)ᶜ) '' U, ⟨hU.1.image _, ?_, fun hk ⟨u, hu, he⟩ ↦ hU.2.2.1 hk ?_, ?_⟩,
    preimage i, ?_, fun s _ v _ ↦ image_subset_iff.mp⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (hi.isClosedMap _ (hU.2.1 u hu).isClosed_compl).isOpen_compl
  · have := hr u
    beta_reduce at he
    rw [he, preimage_univ] at this
    exact this ▸ hu
  · intro t ht
    obtain ⟨u, hu, hs⟩ : ∃ u ∈ U, i ⁻¹' t ⊆ u := by
      cases k with
      | point =>
        obtain ⟨y, rfl⟩ := ht
        by_cases hy : ∃ x, i x = y
        · obtain ⟨x, rfl⟩ := hy
          obtain ⟨u, hu, hs⟩ := hU.2.2.2 {x} ⟨x, rfl⟩
          exact ⟨u, hu, fun z hz ↦ hi.injective hz ▸ singleton_subset_iff.mp hs⟩
        · obtain ⟨u, hu⟩ := hU.1
          exact ⟨u, hu, fun z hz ↦ (hy ⟨z, hz⟩).elim⟩
      | omega => exact hU.2.2.2 _ (Set.Finite.preimage hi.injective.injOn ht)
      | compact => exact hU.2.2.2 _ (hi.isCompact_preimage ht)
    refine ⟨_, mem_image_of_mem _ hu, ?_⟩
    rintro y hy ⟨x, hx, rfl⟩
    exact hx (hs hy)
  · rintro _ ⟨u, hu, rfl⟩
    rwa [hr]

/-- Closed subspaces inherit winning strategies for the cover games. -/
theorem Wins.of_isClosedEmbedding (h : Wins k r m Y) {i : X → Y} (hi : IsClosedEmbedding i) :
    Wins k r m X :=
  h.simulate (image i) (fun _ ↦ Kind.target_image hi.continuous) (closed_sim hi)

/-- Closed subspaces inherit the countable subcover properties. -/
theorem CountableSubcover.of_isClosedEmbedding (h : CountableSubcover k Y) {i : X → Y}
    (hi : IsClosedEmbedding i) : CountableSubcover k X :=
  h.simulate (image i) (fun _ ↦ Kind.target_image hi.continuous) (closed_sim hi)

/-- A winning strategy may also be used if the whole space is allowed as a member of the covers. -/
private theorem Wins.exists_weak (h : Wins k r m X) (hm : ∀ n, m.sees n n) :
    ∃ F : (ℕ → Set (Set X)) → ℕ → Set (Set X),
      (∀ U V n, (∀ i, m.sees n i → U i = V i) → F U n = F V n) ∧
      ∀ U, (∀ n, (U n).Nonempty ∧ (∀ u ∈ U n, IsOpen u) ∧ Covers k (U n)) →
        (∀ n, F U n ⊆ U n ∧ r.allows (F U n)) ∧ Covers k (⋃ n, F U n) := by
  classical
  obtain ⟨F, hF, hw⟩ := h.out
  let D : Set (Set X) := if h : ∃ L : Set (Set X), Legal k L then h.choose else ∅
  let c (U : Set (Set X)) : Set (Set X) := if univ ∈ U then D else U
  have hc (U : Set (Set X)) (hD : ∃ L : Set (Set X), Legal k L)
      (hU : U.Nonempty ∧ (∀ u ∈ U, IsOpen u) ∧ Covers k U) : Legal k (c U) := by
    by_cases h : univ ∈ U
    · simp only [c, h, ite_true, D, hD, dite_true]
      exact hD.choose_spec
    · simp only [c, h, ite_false]
      exact ⟨hU.1, hU.2.1, fun _ ↦ h, hU.2.2⟩
  have hone : r.allows ({univ} : Set (Set X)) := by
    cases r with
    | one => exact ⟨_, rfl⟩
    | fin => exact finite_singleton _
  refine ⟨fun U n ↦ if univ ∈ U n then {univ} else F (c ∘ U) n, fun U V n h ↦ ?_, fun U hU ↦ ?_⟩
  · beta_reduce
    rw [h n (hm n), hF (c ∘ U) (c ∘ V) n fun i hi ↦ congrArg c (h i hi)]
  by_cases hD : ∃ L : Set (Set X), Legal k L
  · obtain ⟨hs, hcov⟩ := hw (c ∘ U) fun n ↦ hc _ hD (hU n)
    refine ⟨fun n ↦ ?_, fun s hst ↦ ?_⟩
    · beta_reduce
      split_ifs with h
      · exact ⟨singleton_subset_iff.mpr h, hone⟩
      · refine ⟨(hs n).1.trans ?_, (hs n).2⟩
        simp [c, h]
    · by_cases hall : ∃ n, univ ∈ U n
      · obtain ⟨n, hn⟩ := hall
        exact ⟨univ, mem_iUnion.mpr ⟨n, by simp [hn]⟩, subset_univ s⟩
      · push Not at hall
        simpa only [hall, ite_false] using hcov s hst
  · have h (n) : univ ∈ U n := by
      by_contra h
      exact hD ⟨U n, (hU n).1, (hU n).2.1, fun _ ↦ h, (hU n).2.2⟩
    simp only [h, ite_true]
    exact ⟨fun n ↦ ⟨singleton_subset_iff.mpr (h n), hone⟩, fun s _ ↦
      ⟨univ, mem_iUnion.mpr ⟨0, rfl⟩, subset_univ s⟩⟩

end CoverGames

namespace CocountableExtension

open CoverGames
open LadderTree (I)

universe u v

variable {X : Type u} {N : Type v}

/-- A set of the extension catches a set of the disjoint sum, with exceptional copies listed by the
sequence `e`. -/
structure Catch (G : Finset (Index X)) (v : Set (X ⊕ N)) (u : Set (CocountableExtension X N))
    (e : ℕ → Index X) : Prop where
  /-- The trace on `X` is contained. -/
  base : ∀ x, .inl x ∈ v → base x ∈ u
  /-- The trace on `N` is contained in the given copies. -/
  copy : ∀ j ∈ G, ∀ n, .inr n ∈ v → copy j n ∈ u
  /-- The copies over the trace on `X` are contained, except for the listed ones. -/
  rest : ∀ x, .inl x ∈ v → ∀ j ∈ over (Sum.inl ⁻¹' v), j ∉ range e → ∀ n, .copy j n ∈ u

variable [TopologicalSpace X] [TopologicalSpace N]

/-- The open sets of the disjoint sum caught by members of a family. -/
def catches (G : Finset (Index X)) (U : Set (Set (CocountableExtension X N))) :
    Set (Set (X ⊕ N)) := {v | IsOpen v ∧ ∃ u ∈ U, ∃ e, Catch G v u e}

private theorem exists_open {u : Set (CocountableExtension X N)} (hu : IsOpen u) {K : Set X}
    (hK : IsCompact K) (h : ∀ x ∈ K, base x ∈ u) : ∃ W : Set X, IsOpen W ∧ K ⊆ W ∧
      (∀ x ∈ W, base x ∈ u) ∧ ∃ D : Set (Index X), D.Countable ∧
        ∀ x ∈ W, ∀ j ∈ over W, j ∈ missed u → j ∈ D := by
  refine hK.induction_on (p := fun S ↦ ∃ W : Set X, IsOpen W ∧ S ⊆ W ∧
      (∀ x ∈ W, base x ∈ u) ∧ ∃ D : Set (Index X), D.Countable ∧
        ∀ x ∈ W, ∀ j ∈ over W, j ∈ missed u → j ∈ D) ?_ ?_ ?_ fun x hx ↦ ?_
  · exact ⟨∅, isOpen_empty, Subset.rfl, by simp, ∅, countable_empty, by simp⟩
  · rintro S T hST ⟨W, hW, hT, h⟩
    exact ⟨W, hW, hST.trans hT, h⟩
  · rintro S T ⟨W, hW, hS, hWu, D, hD, hWD⟩ ⟨V, hV, hT, hVu, E, hE, hVE⟩
    refine ⟨W ∪ V, hW.union hV, union_subset_union hS hT,
      fun x hx ↦ hx.elim (hWu x) (hVu x), D ∪ E, hD.union hE, ?_⟩
    rintro x hx ⟨_ | y, a⟩ hj hm
    · exact hx.imp (fun h ↦ hWD x h _ mem_over_none hm) fun h ↦ hVE x h _ mem_over_none hm
    · exact (mem_over_some.mp hj).imp (fun h ↦ hWD y h _ (mem_over_some.mpr h) hm)
        fun h ↦ hVE y h _ (mem_over_some.mpr h) hm
  · obtain ⟨W, hW, hxW, hc⟩ := hu.2.2 x (h x hx)
    refine ⟨W ∩ base ⁻¹' u, mem_nhdsWithin_of_mem_nhds ((hW.inter hu.1).mem_nhds ⟨hxW, h x hx⟩),
      _, hW.inter hu.1, Subset.rfl, fun _ h ↦ h.2, _, hc, fun _ _ j hj hm ↦
        ⟨hm, over_mono inter_subset_left hj⟩⟩

private theorem exists_catch (G : Finset (Index X)) {u : Set (CocountableExtension X N)}
    (hu : IsOpen u) {s : Set (X ⊕ N)} (hs : IsCompact (Sum.inl ⁻¹' s))
    (h₁ : ∀ x, .inl x ∈ s → base x ∈ u) (h₂ : ∀ j ∈ G, ∀ n, .inr n ∈ s → copy j n ∈ u) :
    ∃ v e, IsOpen v ∧ s ⊆ v ∧ Catch G v u e := by
  obtain ⟨W, hW, hsW, hWu, D, hD, hWD⟩ := exists_open hu hs h₁
  obtain ⟨e, he⟩ : ∃ e : ℕ → Index X, D ⊆ range e := by
    have : Nonempty (Index X) := ⟨(none, Classical.arbitrary I)⟩
    exact countable_iff_exists_subset_range.mp hD
  let O : Set N := ⋂ j ∈ G, copy j ⁻¹' u
  have hO : IsOpen O := G.finite_toSet.isOpen_biInter fun j _ ↦ hu.preimage (continuous_copy j)
  refine ⟨Sum.inl '' W ∪ Sum.inr '' O, e, (isOpenMap_inl _ hW).union (isOpenMap_inr _ hO), ?_,
    ?_, ?_, ?_⟩
  · rintro (x | n) hx
    · exact Or.inl (mem_image_of_mem _ (hsW hx))
    · exact Or.inr (mem_image_of_mem _ (mem_iInter₂.mpr fun j hj ↦ h₂ j hj n hx))
  · intro x hx
    exact hWu x (by simpa using hx)
  · intro j hj n hn
    exact mem_iInter₂.mp (show n ∈ O by simpa using hn) j hj
  · intro x hx j hj hje n
    have hx : x ∈ W := by simpa using hx
    have hj : j ∈ over W := by
      convert hj using 2
      ext
      simp
    by_contra hn
    exact hje (he (hWD x hx j hj ⟨n, hn⟩))

variable {k : Kind} {r : Size} {m : Memory}

/-- The sets caught by the members of a cover form a cover. For covers of points the finite set of
copies has at most one element. -/
theorem catches_covers {G : Finset (Index X)} (hG : k = .point → G.card ≤ 1)
    {U : Set (Set (CocountableExtension X N))} (hU : Legal k U) :
    (catches G U).Nonempty ∧ (∀ v ∈ catches G U, IsOpen v) ∧ Covers k (catches G U) := by
  have key (s : Set (X ⊕ N)) (hs : k.target s) : ∃ v ∈ catches G U, s ⊆ v := by
    obtain ⟨u, hu, h1, h2⟩ : ∃ u ∈ U, (∀ x, .inl x ∈ s → base x ∈ u) ∧
        ∀ j ∈ G, ∀ n, .inr n ∈ s → copy j n ∈ u := by
      have hgen (hf : k.target (base '' (Sum.inl ⁻¹' s) ∪
          ⋃ j ∈ G, copy j '' (Sum.inr ⁻¹' s) : Set (CocountableExtension X N))) :
          ∃ u ∈ U, (∀ x, .inl x ∈ s → base x ∈ u) ∧
            ∀ j ∈ G, ∀ n, .inr n ∈ s → copy j n ∈ u := by
        obtain ⟨u, hu, hs⟩ := hU.2.2.2 _ hf
        exact ⟨u, hu, fun x hx ↦ hs (Or.inl (mem_image_of_mem _ hx)), fun j hj n hn ↦
          hs (Or.inr (mem_biUnion hj (mem_image_of_mem _ hn)))⟩
      cases k with
      | point =>
        obtain ⟨x | n, rfl⟩ := hs
        · obtain ⟨u, hu, hs⟩ := hU.2.2.2 {base x} ⟨_, rfl⟩
          exact ⟨u, hu, by simpa using hs, by simp⟩
        · rcases G.eq_empty_or_nonempty with rfl | ⟨j, hj⟩
          · obtain ⟨u, hu⟩ := hU.1
            exact ⟨u, hu, by simp, by simp⟩
          · obtain ⟨u, hu, hs⟩ := hU.2.2.2 {copy j n} ⟨_, rfl⟩
            refine ⟨u, hu, by simp, fun i hi l hl ↦ ?_⟩
            obtain rfl := Finset.card_le_one.mp (hG rfl) i hi j hj
            obtain rfl : l = n := by simpa using hl
            exact hs rfl
      | omega =>
        have hs : s.Finite := hs
        exact hgen (((hs.preimage Sum.inl_injective.injOn).image _).union
          (G.finite_toSet.biUnion fun j _ ↦ (hs.preimage Sum.inr_injective.injOn).image _))
      | compact =>
        exact hgen (((IsClosedEmbedding.inl.isCompact_preimage hs).image continuous_base).union
          (G.isCompact_biUnion fun j _ ↦
            (IsClosedEmbedding.inr.isCompact_preimage hs).image (continuous_copy j)))
    have hc : IsCompact (Sum.inl ⁻¹' s : Set X) := by
      cases k with
      | point =>
        obtain ⟨z, rfl⟩ := hs
        exact ((finite_singleton z).preimage Sum.inl_injective.injOn).isCompact
      | omega => exact (Set.Finite.preimage Sum.inl_injective.injOn hs).isCompact
      | compact => exact IsClosedEmbedding.inl.isCompact_preimage hs
    obtain ⟨v, e, hv, hs, h⟩ := exists_catch G (hU.2.1 u hu) hc h1 h2
    exact ⟨v, ⟨hv, u, hu, e, h⟩, hs⟩
  refine ⟨?_, fun v hv ↦ hv.1, key⟩
  obtain ⟨u, hu⟩ := hU.1
  obtain ⟨v, e, hv, -, h⟩ := exists_catch G (hU.2.1 u hu) (s := ∅) (by simp) (by simp) (by simp)
  exact ⟨v, hv, u, hu, e, h⟩

/-- Every target in the extension is caught by a target in the disjoint sum, relative to a finite
subset of a given set of copies. -/
theorem exists_target [Nonempty X] {t : Set (CocountableExtension X N)} (ht : k.target t)
    (B : Set (Index X)) : ∃ G : Finset (Index X), ↑G ⊆ B ∧ (k = .point → G.card ≤ 1) ∧
      ∃ s : Set (X ⊕ N), k.target s ∧ ∀ v u e, Catch G v u e → range e ⊆ B → s ⊆ v → t ⊆ u := by
  classical
  obtain ⟨x₀⟩ := ‹Nonempty X›
  have hgen (hk : k ≠ .point) (hf : (met t).Finite) (ht' : k.target (Sum.inl ''
      (base ⁻¹' t ∪ {x | ∃ j ∈ met t, j.1 = some x} ∪ {x₀}) ∪
        ⋃ j ∈ met t, Sum.inr '' (copy j ⁻¹' t) : Set (X ⊕ N))) :
      ∃ G : Finset (Index X), ↑G ⊆ B ∧ (k = .point → G.card ≤ 1) ∧
        ∃ s : Set (X ⊕ N), k.target s ∧ ∀ v u e, Catch G v u e → range e ⊆ B → s ⊆ v → t ⊆ u := by
    refine ⟨(hf.inter_of_left B).toFinset, by simp, fun h ↦ (hk h).elim, _, ht',
      fun v u e h he hs p hp ↦ ?_⟩
    cases p with
    | base x => exact h.base x (hs (Or.inl (mem_image_of_mem _ (Or.inl (Or.inl hp)))))
    | copy j n =>
      by_cases hj : j ∈ B
      · exact h.copy j (by simpa using ⟨⟨n, hp⟩, hj⟩) n
          (hs (Or.inr (mem_biUnion (show j ∈ met t from ⟨n, hp⟩) (mem_image_of_mem _ hp))))
      · exact h.rest x₀ (hs (Or.inl (mem_image_of_mem _ (Or.inr rfl)))) j
          (fun x hx ↦ hs (Or.inl (mem_image_of_mem _ (Or.inl (Or.inr ⟨j, ⟨n, hp⟩, hx⟩)))))
          (fun h ↦ hj (he h)) n
  have hproj (hf : (met t).Finite) : {x | ∃ j ∈ met t, j.1 = some x}.Finite := by
    refine ((hf.image Prod.fst).preimage (Option.some_injective X).injOn).subset ?_
    rintro x ⟨j, hj, h⟩
    exact ⟨j, hj, h⟩
  cases k with
  | point =>
    obtain ⟨p, rfl⟩ := ht
    cases p with
    | base x =>
      exact ⟨∅, by simp, by simp, {.inl x}, ⟨_, rfl⟩, fun v u e h _ hs ↦
        singleton_subset_iff.mpr (h.base x (singleton_subset_iff.mp hs))⟩
    | copy j n =>
      by_cases hj : j ∈ B
      · exact ⟨{j}, by simpa using hj, by simp, {.inr n}, ⟨_, rfl⟩, fun v u e h _ hs ↦
          singleton_subset_iff.mpr (h.copy j (by simp) n (singleton_subset_iff.mp hs))⟩
      · refine ⟨∅, by simp, by simp, {.inl (j.1.getD x₀)}, ⟨_, rfl⟩, fun v u e h he hs ↦
          singleton_subset_iff.mpr (h.rest _ (singleton_subset_iff.mp hs) j (fun x hx ↦ ?_)
            (fun h ↦ hj (he h)) n)⟩
        simpa [hx] using hs
  | omega =>
    have ht : t.Finite := ht
    have hf : (met t).Finite := finite_met ht.isCompact
    exact hgen (by simp) hf (((((ht.preimage fun _ _ _ _ h ↦ by cases h; rfl).union
      (hproj hf)).union (finite_singleton _)).image _).union (hf.biUnion fun j _ ↦
        (ht.preimage fun _ _ _ _ h ↦ by cases h; rfl).image _))
  | compact =>
    obtain ⟨h1, h2, h3⟩ := isCompact_iff.mp (show IsCompact t from ht)
    exact hgen (by simp) h2 ((((h1.union (hproj h2).isCompact).union isCompact_singleton).image
      continuous_inl).union (h2.isCompact_biUnion fun j _ ↦ (h3 j).image continuous_inr))

/-! ### Winning strategies -/

private theorem lt_of_pair_lt {a a' b : ℕ} (h : Nat.pair a' b < Nat.pair a 0) : a' < a := by
  by_contra! hle
  have h1 : Nat.pair a 0 ≤ Nat.pair a' 0 :=
    hle.eq_or_lt.elim (fun h ↦ h ▸ le_rfl) fun h ↦ (Nat.pair_lt_pair_left 0 h).le
  have h2 : Nat.pair a' 0 ≤ Nat.pair a' b :=
    b.eq_zero_or_pos.elim (fun h ↦ h ▸ le_rfl) fun h ↦ (Nat.pair_lt_pair_right a' h).le
  exact (h1.trans h2).not_gt h

private theorem exists_code : ∃ c : ℕ → Finset (ℕ × ℕ × ℕ × ℕ), ∀ l n, ∃ a ≥ n, c a = l := by
  refine ⟨fun a ↦ (Encodable.decode (α := Finset (ℕ × ℕ × ℕ × ℕ)) a.unpair.1).getD ∅,
    fun l n ↦ ⟨Nat.pair (Encodable.encode l) n, Nat.right_le_pair _ _, ?_⟩⟩
  simp

private theorem exists_enum (α : Type*) [Nonempty α] :
    ∃ f : Set α → ℕ → α, ∀ S, S.Countable → S ⊆ range (f S) := by
  have (S : Set α) : ∃ f : ℕ → α, S.Countable → S ⊆ range f := by
    by_cases h : S.Countable
    · obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp h
      exact ⟨f, fun _ ↦ hf⟩
    · exact ⟨fun _ ↦ Classical.arbitrary α, fun h' ↦ (h h').elim⟩
  choose f hf using this
  exact ⟨f, hf⟩

private theorem wins_lift [Nonempty X] (hrefl : ∀ n, m.sees n n)
    (hmono : ∀ n n' i, n ≤ n' → m.sees n i → m.sees n' i)
    (hpair : ∀ a b b', m.sees b b' → m.sees (Nat.pair a b) (Nat.pair a b'))
    (h : Wins k r m (X ⊕ N)) : Wins k r m (CocountableExtension X N) := by
  classical
  obtain ⟨F, hF, hw⟩ := h.exists_weak hrefl
  obtain ⟨code, hcode⟩ := exists_code
  obtain ⟨enum, henum⟩ := exists_enum (Set (X ⊕ N))
  have hchoose (G : Finset (Index X)) (U : Set (Set (CocountableExtension X N)))
      (v : Set (X ⊕ N)) : ∃ p : Set (CocountableExtension X N) × (ℕ → Index X),
        v ∈ catches G U → p.1 ∈ U ∧ Catch G v p.1 p.2 := by
    by_cases hv : v ∈ catches G U
    · obtain ⟨-, u, hu, e, h⟩ := hv
      exact ⟨(u, e), fun _ ↦ ⟨hu, h⟩⟩
    · exact ⟨(∅, fun _ ↦ (none, Classical.arbitrary I)), fun h ↦ (hv h).elim⟩
  choose w hwc using hchoose
  let Play := ℕ → Set (Set (CocountableExtension X N))
  -- the selection in round `b` of block `a`, played with the finite set `G` of copies
  let P (U : Play) (G : Finset (Index X)) (a b : ℕ) : Set (Set (X ⊕ N)) :=
    F (fun b' ↦ catches G (U (Nat.pair a b'))) b
  -- the exceptional copies recorded in block `q.1`
  let item (U : Play) (G : Finset (Index X)) (q : ℕ × ℕ × ℕ × ℕ) : Index X :=
    (w G (U (Nat.pair q.1 q.2.1)) (enum (P U G q.1 q.2.1) q.2.2.1)).2 q.2.2.2
  let cap (G : Finset (Index X)) : Finset (Index X) := if k = .point ∧ 1 < G.card then ∅ else G
  let step (U : Play) (a : ℕ) (ih : ∀ a' < a, Finset (Index X)) : Finset (Index X) :=
    cap ((code a).biUnion fun q ↦ if h : Nat.pair q.1 q.2.1 < Nat.pair a 0 then
      {item U (ih q.1 (lt_of_pair_lt h)) q} else ∅)
  let Gs (U : Play) : ℕ → Finset (Index X) := wellFounded_lt.fix (step U)
  have hGs (U : Play) (a : ℕ) : Gs U a = step U a fun a' _ ↦ Gs U a' :=
    wellFounded_lt.fix_eq (step U) a
  have hcard (U : Play) (a : ℕ) (hk : k = .point) : (Gs U a).card ≤ 1 := by
    rw [hGs]
    simp only [step, cap]
    split_ifs with h
    · simp
    · exact not_lt.mp fun hc ↦ h ⟨hk, hc⟩
  have hPloc (U V : Play) (G : Finset (Index X)) (a b : ℕ)
      (h : ∀ i, m.sees (Nat.pair a b) i → U i = V i) : P U G a b = P V G a b :=
    hF _ _ b fun b' hb ↦ congrArg (catches G) (h _ (hpair a b b' hb))
  have hloc (U V : Play) (a : ℕ) : ∀ b, (∀ i, m.sees (Nat.pair a b) i → U i = V i) →
      Gs U a = Gs V a := by
    induction a using Nat.strong_induction_on with
    | _ a ih =>
      intro b h
      rw [hGs, hGs]
      refine congrArg cap (Finset.biUnion_congr rfl fun q _ ↦ ?_)
      by_cases hq : Nat.pair q.1 q.2.1 < Nat.pair a 0
      · have hle : Nat.pair q.1 q.2.1 ≤ Nat.pair a b := hq.le.trans
          (b.eq_zero_or_pos.elim (fun h ↦ h ▸ le_rfl) fun h ↦ (Nat.pair_lt_pair_right a h).le)
        have h' (i) (hi : m.sees (Nat.pair q.1 q.2.1) i) : U i = V i := h i (hmono _ _ i hle hi)
        simp only [hq, dite_true]
        rw [ih q.1 (lt_of_pair_lt hq) q.2.1 h']
        simp only [item]
        rw [hPloc U V _ _ _ h', h' _ (hrefl _)]
      · simp only [hq, dite_false]
  refine ⟨fun U n ↦ (fun v ↦ (w (Gs U n.unpair.1) (U n) v).1) ''
    P U (Gs U n.unpair.1) n.unpair.1 n.unpair.2, fun U V n h ↦ ?_, fun U hU ↦ ?_⟩
  · have h' (i) (hi : m.sees (Nat.pair n.unpair.1 n.unpair.2) i) : U i = V i := by
      rw [Nat.pair_unpair] at hi
      exact h i hi
    beta_reduce
    rw [hloc U V _ _ h', hPloc U V _ _ _ h', h n (hrefl n)]
  have hplay (a : ℕ) := hw (fun b ↦ catches (Gs U a) (U (Nat.pair a b))) fun b ↦
    catches_covers (hcard U a) (hU _)
  have hPc (a b : ℕ) : P U (Gs U a) a b ⊆ catches (Gs U a) (U (Nat.pair a b)) :=
    ((hplay a).1 b).1
  refine ⟨fun n ↦ ⟨?_, ?_⟩, fun t ht ↦ ?_⟩
  · refine image_subset_iff.mpr fun v hv ↦ (hwc _ _ v ?_).1
    simpa only [Nat.pair_unpair] using hPc _ _ hv
  · have := ((hplay n.unpair.1).1 n.unpair.2).2
    cases r with
    | one =>
      obtain ⟨v, hv⟩ := this
      exact ⟨_, (congrArg (image _) hv).trans image_singleton⟩
    | fin => exact Set.Finite.image _ this
  let B : Set (Index X) := range fun q ↦ item U (Gs U q.1) q
  have hB (a b : ℕ) (v) (hv : v ∈ P U (Gs U a) a b) :
      range (w (Gs U a) (U (Nat.pair a b)) v).2 ⊆ B := by
    have hc : (P U (Gs U a) a b).Countable := by
      have := ((hplay a).1 b).2
      cases r with
      | one =>
        obtain ⟨v, hv⟩ := this
        exact (countable_singleton v).mono hv.subset
      | fin => exact Set.Finite.countable this
    obtain ⟨l, rfl⟩ := henum _ hc hv
    rintro _ ⟨i, rfl⟩
    exact ⟨(a, b, l, i), rfl⟩
  obtain ⟨G, hG, hGk, s, hs, hcatch⟩ := exists_target ht B
  obtain ⟨a, ha⟩ : ∃ a, Gs U a = G := by
    obtain ⟨l, -, hl⟩ := Finset.subset_set_image_iff.mp
      (show (G : Set (Index X)) ⊆ (fun q ↦ item U (Gs U q.1) q) '' univ from
        hG.trans image_univ.symm.subset)
    obtain ⟨a, ha, hac⟩ := hcode l (l.sup (fun q ↦ Nat.pair q.1 q.2.1) + 1)
    refine ⟨a, ?_⟩
    have : ((code a).biUnion fun q ↦ if h : Nat.pair q.1 q.2.1 < Nat.pair a 0 then
        {item U (Gs U q.1) q} else ∅) = G := by
      rw [← hl, hac, ← Finset.biUnion_singleton]
      refine Finset.biUnion_congr rfl fun q hq ↦ dite_eq_left ?_
      have h1 := Finset.le_sup (f := fun q : ℕ × ℕ × ℕ × ℕ ↦ Nat.pair q.1 q.2.1) hq
      have h2 := Nat.left_le_pair a 0
      beta_reduce at h1
      omega
    rw [hGs]
    simp only [step]
    rw [this]
    simp only [cap]
    exact ite_eq_right fun h ↦ h.2.not_ge (hGk h.1)
  obtain ⟨v, hv, hsv⟩ := (hplay a).2 s hs
  obtain ⟨b, hb⟩ := mem_iUnion.mp hv
  refine ⟨_, mem_iUnion.mpr ⟨Nat.pair a b, v, ?_, rfl⟩, ?_⟩
  · simpa only [Nat.unpair_pair] using hb
  · simp only [Nat.unpair_pair]
    exact hcatch v _ _ (ha ▸ (hwc _ _ v (hPc a b hb)).2) (hB a b v hb) hsv

/-- The closed embedding of the disjoint sum in the extension. -/
theorem isClosedEmbedding_sum :
    IsClosedEmbedding (Sum.elim base (copy (none, Classical.arbitrary I)) :
      X ⊕ N → CocountableExtension X N) := by
  have hb := isClosedEmbedding_base (X := X) (N := N)
  have hc := isClosedEmbedding_copy (X := X) (N := N) (none, Classical.arbitrary I)
  refine .of_continuous_injective_isClosedMap (hb.continuous.sumElim hc.continuous) ?_ ?_
  · rintro (x | n) (y | l) h <;> simp_all
  · refine isClosedMap_sum.mpr ⟨?_, ?_⟩
    · exact hb.isClosedMap
    · exact hc.isClosedMap

/-- The selection principles for covers of the extension agree with those for the disjoint sum. -/
theorem wins_sequence_iff [Nonempty X] :
    Wins k r .sequence (CocountableExtension X N) ↔ Wins k r .sequence (X ⊕ N) :=
  ⟨fun h ↦ h.of_isClosedEmbedding isClosedEmbedding_sum, wins_lift (fun _ ↦ trivial)
    (fun _ _ _ _ _ ↦ trivial) fun _ _ _ _ ↦ trivial⟩

/-- The cover games with full memory agree for the extension and the disjoint sum. -/
theorem wins_history_iff [Nonempty X] :
    Wins k r .history (CocountableExtension X N) ↔ Wins k r .history (X ⊕ N) :=
  ⟨fun h ↦ h.of_isClosedEmbedding isClosedEmbedding_sum, wins_lift (fun n ↦ le_refl n)
    (fun _ _ _ h hi ↦ le_trans hi h) fun a _ _ h ↦
      (Nat.eq_or_lt_of_le h).elim (fun h ↦ h ▸ le_refl _) fun h ↦ (Nat.pair_lt_pair_right a h).le⟩

/-! ### Countable subcovers -/

private theorem exists_closed {ι : Type*} (D : Finset ι → Set ι) (hD : ∀ G, (D G).Countable) :
    ∃ B : Set ι, B.Countable ∧ ∀ G : Finset ι, ↑G ⊆ B → D G ⊆ B := by
  classical
  let Φ (B : Set ι) : Set ι := B ∪ ⋃ G ∈ {G : Finset ι | ↑G ⊆ B}, D G
  let B (n : ℕ) : Set ι := Φ^[n] ∅
  have hsucc (n) : B (n + 1) = Φ (B n) := Function.iterate_succ_apply' _ _ _
  have hc (n) : (B n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih =>
      rw [hsucc]
      refine ih.union (Set.Countable.biUnion ?_ fun G _ ↦ hD G)
      refine ((countable_ofPred_finite_subset ih).preimage Finset.coe_injective).mono
        fun G hG ↦ ?_
      exact ⟨G.finite_toSet, hG⟩
  have hmono : Monotone B := monotone_nat_of_le_succ fun n ↦ by
    rw [hsucc]
    exact subset_union_left
  refine ⟨⋃ n, B n, countable_iUnion hc, fun G hG ↦ ?_⟩
  obtain ⟨n, hn⟩ : ∃ n, ↑G ⊆ B n := by
    exact hmono.directed_le.exists_mem_subset_of_finset_subset_biUnion hG
  refine Subset.trans ?_ (subset_iUnion B (n + 1))
  rw [hsucc]
  exact (subset_biUnion_of_mem (u := D) hn).trans subset_union_right

private theorem countableSubcover_lift [Nonempty X] (h : CountableSubcover k (X ⊕ N)) :
    CountableSubcover k (CocountableExtension X N) := by
  classical
  refine ⟨fun U hU ↦ ?_⟩
  have key (G : Finset (Index X)) : ∃ S : Set (Set (CocountableExtension X N)), S ⊆ U ∧
      S.Countable ∧ ∃ D : Set (Index X), D.Countable ∧ ((k = .point → G.card ≤ 1) →
        ∀ s : Set (X ⊕ N), k.target s → ∃ u ∈ S, ∃ v e, s ⊆ v ∧ Catch G v u e ∧ range e ⊆ D) := by
    by_cases hG : k = .point → G.card ≤ 1
    swap
    · exact ⟨∅, empty_subset _, countable_empty, ∅, countable_empty, fun h ↦ (hG h).elim⟩
    obtain ⟨h1, h2, h3⟩ := catches_covers hG hU
    obtain ⟨T, hT, hTc, hcov⟩ : ∃ T ⊆ catches G U, T.Countable ∧ Covers k T := by
      by_cases hu : univ ∈ catches G U
      · exact ⟨{univ}, singleton_subset_iff.mpr hu, countable_singleton _, fun s _ ↦
          ⟨_, rfl, subset_univ s⟩⟩
      · exact h.out _ ⟨h1, h2, fun _ ↦ hu, h3⟩
    choose! u hu e he using fun v (hv : v ∈ T) ↦ (hT hv).2
    refine ⟨u '' T, image_subset_iff.mpr hu, hTc.image u, ⋃ v ∈ T, range (e v),
      hTc.biUnion fun v _ ↦ countable_range _, fun _ s hs ↦ ?_⟩
    obtain ⟨v, hv, hsv⟩ := hcov s hs
    exact ⟨_, mem_image_of_mem _ hv, v, e v, hsv, he v hv,
      subset_biUnion_of_mem (u := fun v ↦ range (e v)) hv⟩
  choose S hSU hSc D hD hS using key
  obtain ⟨B, hB, hBD⟩ := exists_closed D hD
  refine ⟨⋃ G ∈ {G : Finset (Index X) | ↑G ⊆ B}, S G, iUnion₂_subset fun G _ ↦ hSU G,
    Set.Countable.biUnion ?_ fun G _ ↦ hSc G, fun t ht ↦ ?_⟩
  · refine ((countable_ofPred_finite_subset hB).preimage Finset.coe_injective).mono fun G hG ↦ ?_
    exact ⟨G.finite_toSet, hG⟩
  · obtain ⟨G, hG, hGk, s, hs, hc⟩ := exists_target ht B
    obtain ⟨u, hu, v, e, hsv, hv, he⟩ := hS G hGk s hs
    exact ⟨u, mem_biUnion (show G ∈ {G : Finset (Index X) | ↑G ⊆ B} from hG) hu,
      hc v u e hv (he.trans (hBD G hG)) hsv⟩

/-- The countable subcover properties agree for the extension and the disjoint sum. -/
theorem countableSubcover_iff [Nonempty X] :
    CountableSubcover k (CocountableExtension X N) ↔ CountableSubcover k (X ⊕ N) :=
  ⟨fun h ↦ h.of_isClosedEmbedding isClosedEmbedding_sum, countableSubcover_lift⟩

private theorem lindelofSpace_iff_subcover {Y : Type*} [TopologicalSpace Y] :
    LindelofSpace Y ↔ CountableSubcover .point Y := by
  refine ⟨fun h ↦ ⟨fun U hU ↦ ?_⟩, fun h ↦ ⟨isLindelof_of_countable_subcover
    fun {ι} U ho hc ↦ ?_⟩⟩
  · obtain ⟨T, hT, hTc, hcov⟩ := (isLindelof_univ (X := Y)).elim_countable_subcover_image
      (b := U) (c := id) hU.2.1 fun y _ ↦ by
        obtain ⟨u, hu, hs⟩ := hU.2.2.2 {y} ⟨y, rfl⟩
        exact mem_biUnion hu (singleton_subset_iff.mp hs)
    refine ⟨T, hT, hTc, ?_⟩
    rintro _ ⟨y, rfl⟩
    obtain ⟨u, hu, hy⟩ := mem_iUnion₂.mp (hcov (mem_univ y))
    exact ⟨u, hu, singleton_subset_iff.mpr hy⟩
  · rcases isEmpty_or_nonempty Y with _ | ⟨⟨y₀⟩⟩
    · exact ⟨∅, countable_empty, fun y _ ↦ isEmptyElim y⟩
    have hcov (y : Y) : ∃ i, y ∈ U i := mem_iUnion.mp (hc (mem_univ y))
    obtain ⟨V, hV, hVc, h⟩ := h.out (range U) ⟨(hcov y₀).elim fun i _ ↦ ⟨_, mem_range_self i⟩,
      forall_mem_range.mpr ho, fun h ↦ (h rfl).elim, by
        rintro _ ⟨y, rfl⟩
        obtain ⟨i, hi⟩ := hcov y
        exact ⟨_, mem_range_self i, singleton_subset_iff.mpr hi⟩⟩
    have : Nonempty ι := (hcov y₀).nonempty
    choose! i hi using fun v (hv : v ∈ V) ↦ hV hv
    refine ⟨i '' V, hVc.image i, fun y _ ↦ ?_⟩
    obtain ⟨v, hv, hy⟩ := h {y} ⟨y, rfl⟩
    exact mem_biUnion (mem_image_of_mem i hv) ((hi v hv).symm ▸ singleton_subset_iff.mp hy)

/-- The extension is Lindelöf if and only if the disjoint sum is. -/
theorem lindelofSpace_iff [Nonempty X] :
    LindelofSpace (CocountableExtension X N) ↔ LindelofSpace (X ⊕ N) := by
  rw [lindelofSpace_iff_subcover, lindelofSpace_iff_subcover, countableSubcover_iff]

/-! ### Groupable covers -/

open SelectionPrinciples

private theorem legal_of_mem_omegaCovers {Y : Type*} [TopologicalSpace Y] {U : Set (Set Y)}
    (hU : U ∈ omegaCovers Y) : Legal .omega U := by
  obtain ⟨u, hu, -⟩ := hU.2.finite_subset ∅
  refine ⟨⟨u, hu⟩, hU.1.isOpen, fun _ ↦ hU.1.not_univ, fun s hs ↦ ?_⟩
  have hs : s.Finite := hs
  simpa using hU.2.finite_subset hs.toFinset

private theorem mem_omegaCovers_of_legal {Y : Type*} [TopologicalSpace Y] {U : Set (Set Y)}
    (hU : Legal .omega U) : U ∈ omegaCovers Y :=
  mem_omegaCovers_of_forall_finset_subset hU.2.1 (hU.2.2.1 (by simp))
    fun s ↦ hU.2.2.2 s s.finite_toSet

private theorem legal_sdiff {Y : Type*} [TopologicalSpace Y] {U : Set (Set Y)}
    (hU : Legal .omega U) {A : Set (Set Y)} (hA : A.Finite) : Legal .omega (U \ A) := by
  classical
  have key (s : Set Y) (hs : s.Finite) : ∃ u ∈ U \ A, s ⊆ u := by
    have hmiss (u) (hu : u ∈ U ∩ A) : ∃ y, y ∉ u := by
      by_contra! h
      exact hU.2.2.1 (by simp) (eq_univ_of_forall h ▸ hu.1)
    have : Nonempty Y := by
      by_contra h
      rw [not_nonempty_iff] at h
      obtain ⟨u, hu⟩ := hU.1
      exact hU.2.2.1 (by simp) (eq_univ_of_forall (s := u) (fun y ↦ isEmptyElim y) ▸ hu)
    choose! y hy using hmiss
    obtain ⟨u, hu, hsu⟩ := hU.2.2.2 (s ∪ y '' (U ∩ A)) (hs.union ((hA.inter_of_right U).image y))
    exact ⟨u, ⟨hu, fun h ↦ hy u ⟨hu, h⟩ (hsu (Or.inr (mem_image_of_mem _ ⟨hu, h⟩)))⟩,
      subset_union_left.trans hsu⟩
  obtain ⟨u, hu, -⟩ := key ∅ finite_empty
  exact ⟨⟨u, hu⟩, fun u hu ↦ hU.2.1 u hu.1, fun h hu ↦ hU.2.2.1 h hu.1, key⟩

/-- For each finite set of copies there are finite subfamilies of an ω-cover, each member of the
cover belonging to finitely many of them, such that each finite subset of the disjoint sum is
caught by almost all of them. -/
private theorem exists_blocks (hM : Wins .omega .fin .sequence (X ⊕ N))
    (hG : OmegaChooseGroupable (X ⊕ N)) (G : Finset (Index X))
    {U : Set (Set (CocountableExtension X N))} (hU : Legal .omega U)
    {V : ℕ → Set (CocountableExtension X N)} (hV : U ⊆ range V) :
    ∃ C : ℕ → Set (Set (CocountableExtension X N)), (∀ j, C j ⊆ U ∧ (C j).Finite) ∧
      (∀ u, {j | u ∈ C j}.Finite) ∧ ∃ D : Set (Index X), D.Countable ∧
        ∀ s : Set (X ⊕ N), s.Finite → ∀ᶠ j in atTop, ∃ u ∈ C j, ∃ v e,
          s ⊆ v ∧ Catch G v u e ∧ range e ⊆ D := by
  classical
  let T (n : ℕ) : Set (Set (CocountableExtension X N)) := U \ V '' Iic n
  have hT (n) : Legal .omega (T n) := legal_sdiff hU ((finite_Iic n).image V)
  have hTanti {n l : ℕ} (h : n ≤ l) : T l ⊆ T n :=
    sdiff_subset_sdiff_right (image_mono (Iic_subset_Iic.mpr h))
  have hcov (n) := catches_covers (G := G) (by simp) (hT n)
  by_cases hall : ∀ n, univ ∈ catches G (T n)
  · choose _ u hu e he using hall
    refine ⟨fun j ↦ {u j}, fun j ↦ ⟨singleton_subset_iff.mpr (hu j).1, finite_singleton _⟩,
      fun w ↦ ?_, ⋃ j, range (e j), countable_iUnion fun j ↦ countable_range _, fun s _ ↦
        Eventually.of_forall fun j ↦ ⟨u j, rfl, univ, e j, subset_univ s, he j,
          subset_iUnion (fun j ↦ range (e j)) j⟩⟩
    by_cases hw : w ∈ U
    · obtain ⟨i, rfl⟩ := hV hw
      refine (finite_Iio i).subset fun j hj ↦ mem_Iio.mpr (not_le.mp fun h ↦ (hu j).2 ?_)
      exact (show V i = u j from hj) ▸ mem_image_of_mem V h
    · refine finite_empty.subset fun j hj ↦ hw ?_
      exact (show w = u j from hj) ▸ (hu j).1
  push Not at hall
  obtain ⟨n₀, hn₀⟩ := hall
  have hleg (n : ℕ) : Legal .omega (catches G (T (n₀ + n))) := by
    refine ⟨(hcov _).1, (hcov _).2.1, fun _ h ↦ hn₀ ?_, (hcov _).2.2⟩
    obtain ⟨ho, u, hu, h⟩ := h
    exact ⟨ho, u, hTanti (Nat.le_add_right _ _) hu, h⟩
  obtain ⟨F, -, hw⟩ := hM.out
  obtain ⟨hs, hc⟩ := hw _ hleg
  have hS : (⋃ n, F (fun n ↦ catches G (T (n₀ + n))) n) ∈ omegaCovers (X ⊕ N) := by
    refine mem_omegaCovers_of_legal ⟨?_, ?_, ?_, hc⟩
    · obtain ⟨v, hv, -⟩ := hc ∅ finite_empty
      exact ⟨v, hv⟩
    · intro v hv
      obtain ⟨n, hn⟩ := mem_iUnion.mp hv
      exact (hleg n).2.1 v ((hs n).1 hn)
    · intro h hv
      obtain ⟨n, hn⟩ := mem_iUnion.mp hv
      exact (hleg n).2.2.1 h ((hs n).1 hn)
  obtain ⟨W, hW, -, A, hA, hAd, hAW, hAe⟩ := hG _ hS
  have hAs (j) : A j ⊆ W := hAW ▸ subset_iUnion A j
  choose! n hn using fun v (hv : v ∈ W) ↦ mem_iUnion.mp (hW hv)
  choose! u hu e he using fun v (hv : v ∈ W) ↦ ((hs (n v)).1 (hn v hv)).2
  refine ⟨fun j ↦ u '' A j, fun j ↦ ⟨image_subset_iff.mpr fun v hv ↦ (hu v (hAs j hv)).1,
    (hA j).1.image u⟩, fun w ↦ ?_, ⋃ v ∈ W, range (e v), ?_, fun s hs' ↦ ?_⟩
  · by_cases hw : w ∈ U
    · obtain ⟨i, rfl⟩ := hV hw
      have hfin : (⋃ l ∈ Iic i, F (fun n ↦ catches G (T (n₀ + n))) l).Finite :=
        (finite_Iic i).biUnion fun l _ ↦ (hs l).2
      have hex (j) (hj : V i ∈ u '' A j) :
          ∃ v ∈ A j, v ∈ ⋃ l ∈ Iic i, F (fun n ↦ catches G (T (n₀ + n))) l := by
        obtain ⟨v, hv, h⟩ := hj
        refine ⟨v, hv, mem_biUnion (x := n v) (mem_Iic.mpr (by_contra fun hle ↦ ?_))
          (hn v (hAs j hv))⟩
        exact (hu v (hAs j hv)).2 (h ▸ mem_image_of_mem V (by rw [mem_Iic]; omega))
      choose! g hg hg' using hex
      refine Set.Finite.of_finite_image (f := g) (hfin.subset (image_subset_iff.mpr hg'))
        fun j hj l hl h ↦ ?_
      by_contra hne
      exact Set.disjoint_left.mp (hAd hne) (hg j hj) (h ▸ hg l hl)
    · refine finite_empty.subset ?_
      rintro j ⟨v, hv, rfl⟩
      exact hw (hu v (hAs j hv)).1
  · refine Set.Countable.biUnion ?_ fun v _ ↦ countable_range _
    exact (countable_iUnion fun n ↦ (hs n).2.countable).mono hW
  · filter_upwards [hAe hs'.toFinset] with j ⟨v, hv, hsv⟩
    exact ⟨_, mem_image_of_mem _ hv, v, e v, by simpa using hsv, he v (hAs j hv),
      subset_biUnion_of_mem (u := fun v ↦ range (e v)) (hAs j hv)⟩

/-- If the disjoint sum is ω-Menger and has groupable ω-subcovers, then the extension has groupable
ω-subcovers. -/
theorem omegaChooseGroupable_lift [Nonempty X] (hM : Wins .omega .fin .sequence (X ⊕ N))
    (hG : OmegaChooseGroupable (X ⊕ N)) : OmegaChooseGroupable (CocountableExtension X N) := by
  classical
  intro U₀ hU₀
  obtain ⟨U, hUU, hUc, hcov⟩ := (countableSubcover_lift hG.omegaLindelof).out U₀
    (legal_of_mem_omegaCovers hU₀)
  have hU : Legal .omega U := by
    obtain ⟨u, hu, -⟩ := hcov ∅ finite_empty
    exact ⟨⟨u, hu⟩, fun u hu ↦ hU₀.1.isOpen u (hUU hu), fun _ h ↦ hU₀.1.not_univ (hUU h), hcov⟩
  obtain ⟨V, hV⟩ := countable_iff_exists_subset_range.mp hUc
  choose C hC hCf D hD hcatch using fun G ↦ exists_blocks hM hG G hU hV
  obtain ⟨B, hB, hBD⟩ := exists_closed D hD
  obtain ⟨g, hg⟩ : ∃ g : ℕ → Finset (Index X), {G : Finset (Index X) | ↑G ⊆ B} ⊆ range g := by
    refine countable_iff_exists_subset_range.mp
      (((countable_ofPred_finite_subset hB).preimage Finset.coe_injective).mono fun G hG ↦ ?_)
    exact ⟨G.finite_toSet, hG⟩
  let E (j : ℕ) : Set (Set (CocountableExtension X N)) := ⋃ i ∈ Iic j, C (g i) j \ V '' Iic i
  have hEf (j) : (E j).Finite := (finite_Iic j).biUnion fun i _ ↦ (hC (g i) j).2.subset sdiff_subset
  have hEU (j) : E j ⊆ U := iUnion₂_subset fun i _ ↦ sdiff_subset.trans (hC (g i) j).1
  have hEm (u) : {j | u ∈ E j}.Finite := by
    by_cases hu : u ∈ U
    · obtain ⟨l, rfl⟩ := hV hu
      refine ((finite_Iio l).biUnion fun i _ ↦ hCf (g i) (V l)).subset fun j hj ↦ ?_
      obtain ⟨i, -, hi, hi'⟩ := mem_iUnion₂.mp hj
      exact mem_biUnion (mem_Iio.mpr (not_le.mp fun h ↦ hi' (mem_image_of_mem V h))) hi
    · exact finite_empty.subset fun j hj ↦ hu (hEU j hj)
  have hEe (t : Set (CocountableExtension X N)) (ht : t.Finite) :
      ∀ᶠ j in atTop, ∃ u ∈ E j, t ⊆ u := by
    obtain ⟨G, hGB, -, s, hs, hc⟩ := exists_target (k := .omega) ht B
    obtain ⟨i, rfl⟩ := hg hGB
    have h1 : ∀ᶠ j in atTop, ∀ u ∈ V '' Iic i, u ∉ C (g i) j := by
      refine (((finite_Iic i).image V).eventually_all).mpr fun u _ ↦ ?_
      rw [← Nat.cofinite_eq_atTop]
      simpa [Filter.eventually_cofinite] using hCf (g i) u
    filter_upwards [h1, hcatch (g i) s hs, eventually_ge_atTop i] with j h1 h2 h3
    obtain ⟨u, hu, v, e, hsv, hv, he⟩ := h2
    exact ⟨u, mem_biUnion (mem_Iic.mpr h3) ⟨hu, fun h ↦ h1 u h hu⟩,
      hc v u e hv (he.trans (hBD _ hGB)) hsv⟩
  have hdisj (j) : ∀ᶠ l in atTop, Disjoint (E j) (E l) := by
    have : ∀ᶠ l in atTop, ∀ u ∈ E j, u ∉ E l := by
      refine (hEf j).eventually_all.mpr fun u _ ↦ ?_
      rw [← Nat.cofinite_eq_atTop]
      simpa [Filter.eventually_cofinite] using hEm u
    exact this.mono fun l hl ↦ Set.disjoint_left.mpr hl
  have hsymm : Std.Symm fun j l ↦ j ≠ l ∧ Disjoint (E j) (E l) :=
    ⟨fun j l h ↦ ⟨h.1.symm, h.2.symm⟩⟩
  obtain ⟨f, hf, hfd⟩ := exists_seq_of_forall_finset_exists' (fun j ↦ (E j).Nonempty)
    (fun j l ↦ j ≠ l ∧ Disjoint (E j) (E l)) fun s _ ↦ by
      have h1 : ∀ᶠ l in atTop, ∀ j ∈ s, j ≠ l ∧ Disjoint (E j) (E l) :=
        (Filter.eventually_all_finset s).mpr fun j _ ↦
          ((eventually_gt_atTop j).mono fun l h ↦ h.ne).and (hdisj j)
      obtain ⟨l, h1, u, hu, -⟩ := (h1.and (hEe ∅ finite_empty)).exists
      exact ⟨l, ⟨u, hu⟩, h1⟩
  have hinj : Function.Injective f := fun a b h ↦ by_contra fun hne ↦ (hfd hne).1 h
  have htend : Tendsto f atTop atTop := by
    rw [← Nat.cofinite_eq_atTop]
    exact hinj.tendsto_cofinite
  exact omegaGroupable_of_blocks hU₀ (fun n ↦ E (f n)) (fun n ↦
    ⟨hEf _, hf n, (hEU _).trans hUU⟩) (fun a b h ↦ (hfd h).2) fun s ↦
      htend.eventually (hEe s s.finite_toSet)

end CocountableExtension

end TopologyByExample
