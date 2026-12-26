/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Basic
import TopologyByExample.OpenProblems.Resolved.CoherentFinite

/-!
# Countable algebras of sets and sets with many points in one block

Let `π : P → ℕ` be a map with finite fibres, the *blocks*, on a countable set `P`. A set is *big* if
it has arbitrarily many points in one block. This file has the countable steps of the construction
of a countable irresolvable space (TBE-OP-1754). Given are a countable algebra `𝓑` of subsets of `P`
and a set `A` which has a big intersection with every nonempty member of `𝓑`. We may

* replace countably many such sets by one which is almost contained in all of them;
* add to `𝓑` a set `C` contained in `A` and in a given member of `𝓑`;
* decide a set `E`: either `𝓑` gets a nonempty member disjoint from `E`, or `A` shrinks to a
  subset of `E` and `𝓑` gets a nonempty subset of `E`;
* given sets `D n` almost containing `A`, shrink `A` to a set of points `d n ∈ D n`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.BigSets

variable {P : Type}

/-- The set `S` has arbitrarily many points in one block. -/
@[expose] def Big (π : P → ℕ) (S : Set P) : Prop :=
  ∀ m : ℕ, ∃ k, ∃ c : Finset P, (c : Set P) ⊆ S ∧ m ≤ c.card ∧ ∀ x ∈ c, π x = k

/-- A countable algebra of sets. -/
structure Alg (𝓑 : Set (Set P)) : Prop where
  /-- The algebra is countable. -/
  countable : 𝓑.Countable
  /-- The whole set is a member. -/
  univ_mem : Set.univ ∈ 𝓑
  /-- Complements of members are members. -/
  compl_mem : ∀ B ∈ 𝓑, Bᶜ ∈ 𝓑
  /-- Intersections of members are members. -/
  inter_mem : ∀ B ∈ 𝓑, ∀ B' ∈ 𝓑, B ∩ B' ∈ 𝓑

/-- The set `A` has a big intersection with every nonempty member of `𝓑`. -/
@[expose] def Good (π : P → ℕ) (𝓑 : Set (Set P)) (A : Set P) : Prop :=
  ∀ B ∈ 𝓑, B.Nonempty → Big π (A ∩ B)

variable {π : P → ℕ} {𝓑 : Set (Set P)} {A : Set P}

theorem Big.mono {S T : Set P} (h : Big π S) (hST : S ⊆ T) : Big π T := fun m ↦
  let ⟨k, c, hc, h'⟩ := h m
  ⟨k, c, hc.trans hST, h'⟩

theorem Big.nonempty {S : Set P} (h : Big π S) : S.Nonempty := by
  obtain ⟨_, c, hc, h1, _⟩ := h 1
  obtain ⟨x, hx⟩ := Finset.card_pos.1 h1
  exact ⟨x, hc hx⟩

theorem Big.of_union {S T : Set P} (h : Big π (S ∪ T)) (hT : ¬ Big π T) : Big π S := by
  classical
  intro m
  simp only [Big, not_forall, not_exists, not_and] at hT
  obtain ⟨n, hn⟩ := hT
  obtain ⟨k, c, hc, h1, h2⟩ := h (m + n)
  have h3 := Finset.card_filter_add_card_filter_not (s := c) (p := fun x ↦ x ∈ S)
  have h4 : (c.filter fun x ↦ ¬ x ∈ S).card < n := by
    by_contra! h5
    have h7 : ((c.filter fun x ↦ ¬ x ∈ S : Finset P) : Set P) ⊆ T := fun x hx ↦
      (hc (Finset.mem_filter.1 hx).1).resolve_left (Finset.mem_filter.1 hx).2
    obtain ⟨x, hx, h6⟩ := hn k _ h7 h5
    exact h6 (h2 x (Finset.mem_filter.1 hx).1)
  exact ⟨k, c.filter fun x ↦ x ∈ S, fun x hx ↦ (Finset.mem_filter.1 hx).2, by omega,
    fun x hx ↦ h2 x (Finset.mem_filter.1 hx).1⟩

theorem not_big_of_finite {F : Set P} (hF : F.Finite) : ¬ Big π F := fun h ↦ by
  obtain ⟨_, c, hc, h1, _⟩ := h (hF.toFinset.card + 1)
  have := Finset.card_le_card (show c ⊆ hF.toFinset from fun x hx ↦ hF.mem_toFinset.2 (hc hx))
  omega

theorem Big.infinite {S : Set P} (h : Big π S) : S.Infinite := fun hF ↦ not_big_of_finite hF h

theorem Big.of_almost {S T : Set P} (h : Big π S) (hST : (S \ T).Finite) : Big π T :=
  Big.of_union (T := S \ T) (h.mono fun x hx ↦ (em (x ∈ T)).imp id fun h' ↦ ⟨hx, h'⟩)
    (not_big_of_finite hST)

/-- Disjoint finite pieces of countably many big sets. -/
theorem exists_pieces {ι : Type} [Countable ι] (S : ι → Set P) (hS : ∀ i, Big π (S i))
    (m : ι → ℕ) : ∃ c : ι → Finset P, (∀ i, (c i : Set P) ⊆ S i ∧ m i ≤ (c i).card ∧
      ∃ k, ∀ x ∈ c i, π x = k) ∧ ∀ i j, i ≠ j → Disjoint (c i) (c j) := by
  classical
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨fun _ ↦ ∅, fun i ↦ hι.elim i, fun i ↦ hι.elim i⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat ι
  obtain ⟨c, hc⟩ := CoherentFinite.exists_rec (I := ℕ) (T := Finset P)
    (fun n c ↦ ((c n : Set P) ⊆ S (f n) ∧ m (f n) ≤ (c n).card ∧ ∃ k, ∀ x ∈ c n, π x = k) ∧
      ∀ i < n, Disjoint (c i) (c n))
    (fun n c c' h ↦ by
      rintro ⟨h1, h2⟩
      rw [h n le_rfl] at h1
      exact ⟨h1, fun i hi ↦ by rw [← h n le_rfl, ← h i hi.le]; exact h2 i hi⟩)
    fun n c _ ↦ by
      have h1 : Big π (S (f n) \ ⋃ i ∈ Iio n, (c i : Set P)) := by
        refine (hS (f n)).of_almost
          (((finite_Iio n).biUnion fun i _ ↦ (c i).finite_toSet).subset fun x hx ↦ ?_)
        by_contra h
        exact hx.2 ⟨hx.1, h⟩
      obtain ⟨k, t, ht, htm, htk⟩ := h1 (m (f n))
      refine ⟨t, ?_⟩
      rw [Function.update_self]
      refine ⟨⟨ht.trans sdiff_subset, htm, k, htk⟩, fun i hi ↦ ?_⟩
      rw [Function.update_of_ne hi.ne]
      exact Finset.disjoint_left.2 fun x hx hx' ↦ (ht hx').2 (mem_iUnion₂.2 ⟨i, hi, hx⟩)
  choose g hg using hf
  refine ⟨fun i ↦ c (g i), fun i ↦ ?_, fun i j hij ↦ ?_⟩
  · have h1 := (hc (g i)).1
    rwa [hg i] at h1
  · have hne : g i ≠ g j := fun h ↦ hij (by rw [← hg i, h, hg j])
    rcases lt_or_gt_of_ne hne with h | h
    exacts [(hc _).2 _ h, ((hc _).2 _ h).symm]

theorem Good.mono {A' : Set P} (h : Good π 𝓑 A) (hA : A ⊆ A') : Good π 𝓑 A' :=
  fun B hB hne ↦ (h B hB hne).mono (inter_subset_inter_left B hA)

theorem Alg.empty_mem (h : Alg 𝓑) : ∅ ∈ 𝓑 := compl_univ (α := P) ▸ h.compl_mem _ h.univ_mem

/-- A set almost contained in countably many good sets. -/
theorem exists_pseudointersection (h𝓑 : Alg 𝓑) {𝒜 : Set (Set P)} (h𝒜 : 𝒜.Countable)
    (h : ∀ G ⊆ 𝒜, G.Finite → Good π 𝓑 (⋂₀ G)) :
    ∃ A, Good π 𝓑 A ∧ ∀ A' ∈ 𝒜, (A \ A').Finite := by
  classical
  have h1 := h𝓑.countable.to_subtype
  have h2 := h𝒜.to_subtype
  let ι := {B : 𝓑 // B.val.Nonempty} × ℕ
  obtain ⟨e, he⟩ := exists_injective_nat ι
  obtain ⟨e', he'⟩ := exists_injective_nat 𝒜
  let G (i : ι) : Set (Set P) := Subtype.val '' {A' : 𝒜 | e' A' ≤ e i}
  have hG (i : ι) : (G i).Finite := ((finite_Iic (e i)).preimage he'.injOn).image _
  have hGs (i : ι) : G i ⊆ 𝒜 := by
    rintro _ ⟨A', -, rfl⟩
    exact A'.property
  obtain ⟨c, hc, -⟩ := exists_pieces (π := π) (fun i : ι ↦ ⋂₀ G i ∩ i.1.val.val)
    (fun i ↦ h _ (hGs i) (hG i) _ i.1.val.property i.1.property) fun i ↦ i.2
  refine ⟨⋃ i, c i, fun B hB hne m ↦ ?_, fun A' hA' ↦ ?_⟩
  · obtain ⟨h3, h4, k, h5⟩ := hc (⟨⟨B, hB⟩, hne⟩, m)
    exact ⟨k, _, fun x hx ↦ ⟨mem_iUnion.2 ⟨_, hx⟩, (h3 hx).2⟩, h4, h5⟩
  · have h3 : {i : ι | e i < e' ⟨A', hA'⟩}.Finite := (finite_Iio _).preimage he.injOn
    refine (h3.biUnion fun i _ ↦ (c i).finite_toSet).subset fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx.1
    refine mem_iUnion₂.2 ⟨i, ?_, hi⟩
    by_contra h4
    exact hx.2 (((hc i).1 hi).1 A' ⟨⟨A', hA'⟩, show e' _ ≤ e i from not_lt.1 h4, rfl⟩)

/-- The algebra generated by `𝓑` and `C`. -/
def ext (𝓑 : Set (Set P)) (C : Set P) : Set (Set P) :=
  (fun p : Set P × Set P ↦ p.1 ∩ C ∪ p.2 \ C) '' 𝓑 ×ˢ 𝓑

theorem subset_ext (C : Set P) : 𝓑 ⊆ ext 𝓑 C := fun B hB ↦
  ⟨(B, B), ⟨hB, hB⟩, inter_union_sdiff B C⟩

theorem mem_ext (h : Alg 𝓑) (C : Set P) : C ∈ ext 𝓑 C :=
  ⟨(Set.univ, ∅), ⟨h.univ_mem, h.empty_mem⟩, by simp⟩

theorem alg_ext (h : Alg 𝓑) (C : Set P) : Alg (ext 𝓑 C) where
  countable := (h.countable.prod h.countable).image _
  univ_mem := subset_ext C h.univ_mem
  compl_mem := by
    rintro _ ⟨⟨B, B'⟩, ⟨hB, hB'⟩, rfl⟩
    refine ⟨(Bᶜ, B'ᶜ), ⟨h.compl_mem _ hB, h.compl_mem _ hB'⟩, ?_⟩
    ext x
    by_cases hx : x ∈ C <;> simp [hx]
  inter_mem := by
    rintro _ ⟨⟨B, B'⟩, ⟨hB, hB'⟩, rfl⟩ _ ⟨⟨D, D'⟩, ⟨hD, hD'⟩, rfl⟩
    refine ⟨(B ∩ D, B' ∩ D'), ⟨h.inter_mem _ hB _ hD, h.inter_mem _ hB' _ hD'⟩, ?_⟩
    ext x
    by_cases hx : x ∈ C <;> simp [hx]

/-- The closure of a point under the choice of finite sets. -/
inductive Reach {P : Type} (𝓑 : Set (Set P)) (c : P × 𝓑 × ℕ → Finset P) (x₀ : P) : P → Prop
  /-- The point itself is reached. -/
  | base : Reach 𝓑 c x₀ x₀
  /-- The points chosen for a reached point are reached. -/
  | step {x y : P} (B : 𝓑) (m : ℕ) : Reach 𝓑 c x₀ x → x ∈ B.val → y ∈ c (x, B, m) → Reach 𝓑 c x₀ y

/-- A new clopen set inside `A` and a given member of the algebra. -/
theorem exists_clopen [Countable P] (h𝓑 : Alg 𝓑) (hA : Good π 𝓑 A) {O : Set P} (hO : O ∈ 𝓑)
    (hne : O.Nonempty) : ∃ C, C.Nonempty ∧ C ⊆ A ∩ O ∧ Good π (ext 𝓑 C) A := by
  classical
  have := h𝓑.countable.to_subtype
  -- pieces for the points of the new set, and pieces outside it
  let S : (P × 𝓑 × ℕ) ⊕ ({B : 𝓑 // B.val.Nonempty} × ℕ) → Set P
    | .inl (x, B, _) => if x ∈ O ∩ B.val then A ∩ (O ∩ B.val) else A ∩ O
    | .inr (B, _) => A ∩ B.val.val
  have hS (i) : Big π (S i) := by
    rcases i with ⟨x, B, m⟩ | ⟨B, m⟩
    · change Big π (if x ∈ O ∩ B.val then A ∩ (O ∩ B.val) else A ∩ O)
      split_ifs with h
      exacts [hA _ (h𝓑.inter_mem _ hO _ B.property) ⟨x, h⟩, hA _ hO hne]
    · exact hA _ B.val.property B.property
  obtain ⟨c, hc, hd⟩ := exists_pieces S hS (Sum.elim (fun i ↦ i.2.2) fun i ↦ i.2 + 1)
  obtain ⟨x₀, hx₀⟩ := (hA _ hO hne).nonempty
  let C : Set P := {x | Reach 𝓑 (fun i ↦ c (.inl i)) x₀ x}
  have hCA : C ⊆ A ∩ O := by
    rintro x (- | ⟨B, m, -, -, h⟩)
    · exact hx₀
    · have h1 := (hc _).1 h
      change x ∈ if _ then _ else _ at h1
      split_ifs at h1
      exacts [⟨h1.1, h1.2.1⟩, h1]
  refine ⟨C, ⟨x₀, .base⟩, hCA, ?_⟩
  rintro _ ⟨⟨B, B'⟩, ⟨hB, hB'⟩, rfl⟩ ⟨x, hx⟩
  rcases hx with hx | hx
  · intro m
    obtain ⟨h1, h2, k, h3⟩ := hc (.inl (x, ⟨B, hB⟩, m))
    refine ⟨k, _, fun y hy ↦ ?_, h2, h3⟩
    have hyC : y ∈ C := Reach.step ⟨B, hB⟩ m hx.2 hx.1 hy
    have h4 := h1 hy
    have h5 : S (.inl (x, ⟨B, hB⟩, m)) = A ∩ (O ∩ B) := ite_eq_left ⟨(hCA hx.2).2, hx.1⟩
    rw [h5] at h4
    exact ⟨h4.1, Or.inl ⟨h4.2.2, hyC⟩⟩
  · intro m
    obtain ⟨h1, h2, k, h3⟩ := hc (.inr (⟨⟨B', hB'⟩, x, hx.1⟩, m))
    refine ⟨k, (c (.inr (⟨⟨B', hB'⟩, x, hx.1⟩, m))).erase x₀, fun y hy ↦ ?_, ?_, fun y hy ↦
      h3 y (Finset.mem_of_mem_erase hy)⟩
    · have hy' := Finset.mem_erase.1 hy
      refine ⟨(h1 hy'.2).1, Or.inr ⟨(h1 hy'.2).2, ?_⟩⟩
      rintro (- | ⟨D, n, -, -, h⟩)
      · exact hy'.1 rfl
      · exact Finset.disjoint_left.1 (hd _ _ (by simp)) h hy'.2
    · have h4 := Finset.pred_card_le_card_erase (s := c (.inr (⟨⟨B', hB'⟩, x, hx.1⟩, m)))
        (a := x₀)
      change m + 1 ≤ _ at h2
      omega

/-- Deciding a set. -/
theorem exists_decide [Countable P] (h𝓑 : Alg 𝓑) (hA : Good π 𝓑 A) (hP : Nonempty P)
    (E : Set P) : ∃ C A', C.Nonempty ∧ A' ⊆ A ∧ Good π (ext 𝓑 C) A' ∧
      (Disjoint C E ∨ C ⊆ E ∧ A' ⊆ E) := by
  by_cases h : ∃ O ∈ 𝓑, O.Nonempty ∧ ¬ Big π (A ∩ E ∩ O)
  · obtain ⟨O, hO, hne, hs⟩ := h
    have hA' : Good π 𝓑 (A \ (E ∩ O)) := by
      intro B hB hBne
      by_cases hBO : (B ∩ O).Nonempty
      · refine Big.of_union (T := A ∩ E ∩ O) ((hA _ (h𝓑.inter_mem _ hB _ hO) hBO).mono ?_) hs
        rintro x ⟨h1, h2, h3⟩
        by_cases h4 : x ∈ E
        exacts [Or.inr ⟨⟨h1, h4⟩, h3⟩, Or.inl ⟨⟨h1, fun h5 ↦ h4 h5.1⟩, h2⟩]
      · refine (hA B hB hBne).mono fun x hx ↦ ⟨⟨hx.1, fun h5 ↦ hBO ⟨x, hx.2, h5.2⟩⟩, hx.2⟩
    obtain ⟨C, h1, h2, h3⟩ := exists_clopen h𝓑 hA' hO hne
    exact ⟨C, _, h1, sdiff_subset, h3, Or.inl (disjoint_left.2 fun x hx hxE ↦
      (h2 hx).1.2 ⟨hxE, (h2 hx).2⟩)⟩
  · push Not at h
    have hA' : Good π 𝓑 (A ∩ E) := h
    obtain ⟨C, h1, h2, h3⟩ := exists_clopen h𝓑 hA' h𝓑.univ_mem univ_nonempty
    exact ⟨C, _, h1, inter_subset_left, h3, Or.inr ⟨fun x hx ↦ (h2 hx).1.2, inter_subset_right⟩⟩

/-- Shrinking to a set of points chosen from sets that almost contain `A`. -/
theorem exists_selection (h𝓑 : Alg 𝓑) (hA : Good π 𝓑 A) {D : ℕ → Set P}
    (hne : ∀ n, (D n).Nonempty) (hD : ∀ n, (A \ D n).Finite) :
    ∃ d : ℕ → P, (∀ n, d n ∈ D n) ∧ Good π 𝓑 (A ∩ range d) := by
  classical
  have := h𝓑.countable.to_subtype
  let ι := {B : 𝓑 // B.val.Nonempty} × ℕ
  obtain ⟨e, he⟩ := exists_injective_nat ι
  obtain ⟨c, hc, -⟩ := exists_pieces (π := π)
    (fun i : ι ↦ A ∩ i.1.val.val ∩ ⋂ r ∈ Iio i.2, D (Nat.pair (e i) r)) (fun i ↦ by
      refine (hA _ i.1.val.property i.1.property).of_almost
        (((finite_Iio i.2).biUnion fun r _ ↦ hD (Nat.pair (e i) r)).subset fun x hx ↦ ?_)
      by_contra h
      simp only [mem_iUnion, not_exists] at h
      exact hx.2 ⟨hx.1, mem_iInter₂.2 fun r hr ↦ by_contra fun h' ↦ h r hr ⟨hx.1.1, h'⟩⟩)
    fun i ↦ i.2
  choose t htc htm using fun i ↦ Finset.exists_subset_card_eq (hc i).2.1
  -- the points in order
  have hq (n : ℕ) : ∃ x ∈ D n, ∀ (i : ι) (r : Fin i.2), Nat.pair (e i) r = n →
      x = (t i).equivFin.symm (r.cast (htm i).symm) := by
    by_cases h : ∃ (i : ι) (r : Fin i.2), Nat.pair (e i) r = n
    · obtain ⟨i, r, rfl⟩ := h
      refine ⟨_, mem_iInter₂.1 ((hc i).1 (htc i
        ((t i).equivFin.symm (r.cast (htm i).symm)).property)).2 r r.isLt, fun j s hjs ↦ ?_⟩
      obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.1 hjs
      obtain rfl := he h1
      rw [Fin.ext h2]
    · push Not at h
      obtain ⟨x, hx⟩ := hne n
      exact ⟨x, hx, fun i r hr ↦ absurd hr (h i r)⟩
  choose d hd hdt using hq
  refine ⟨d, hd, fun B hB hBne m ↦ ?_⟩
  let i : ι := (⟨⟨B, hB⟩, hBne⟩, m)
  obtain ⟨h1, -, k, h2⟩ := hc i
  refine ⟨k, t i, fun x hx ↦ ?_, (htm i).ge, fun x hx ↦ h2 x (htc i hx)⟩
  have h3 := h1 (htc i hx)
  refine ⟨⟨h3.1.1, ?_⟩, h3.1.2⟩
  let r : Fin i.2 := ((t i).equivFin ⟨x, hx⟩).cast (htm i)
  refine ⟨Nat.pair (e i) r, (hdt _ i r rfl).trans ?_⟩
  simp [r]

end TopologyByExample.OpenProblems.Resolved.BigSets

end
