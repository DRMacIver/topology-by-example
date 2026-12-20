/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TargetSums
import all TopologyByExample.Theorems.TargetSums
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Data.Nat.Pairing

/-!
# A tree of product plays

One factor has a full-history strategy. The other can have a strategy, a selection
principle or just a countable subcover property. Run one play on the second factor
at each address. Each selected neighbourhood spawns a child address with one more
simulated offer in the first factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {r : Size} {q : Quota} {m : Memory} {H : ℕ → ℕ → Prop}

/-- The union of an allowed family of allowed replies still fits the quota. -/
theorem Quota.biUnion {α β : Type*} {S : Set α} {f : α → Set β}
    (h : q.allows S) (hf : ∀ a ∈ S, q.allows (f a)) : q.allows (⋃ a ∈ S, f a) := by
  rcases q with (_ | _) | _
  · obtain ⟨a, rfl⟩ := h
    simpa only [biUnion_singleton] using hf a (mem_singleton _)
  · exact Set.Finite.biUnion h hf
  · exact Set.Countable.biUnion h hf

/-- With finite choices there are always only finitely many responses, including
in the single-choice case. -/
theorem Size.finite {α : Type*} {S : Set α} (h : r.allows S) : S.Finite := by
  cases r with
  | one =>
    obtain ⟨a, rfl⟩ := h
    exact finite_singleton _
  | fin => exact h

namespace Rule

/-- A nonempty open cover. -/
abbrev Offer (X : Type*) [TopologicalSpace X] := {U : Set (Set X) // Legal .point U}

/-- The one-element cover, used for padding a partial play. -/
def trivialOffer (X : Type*) [TopologicalSpace X] : Offer X :=
  ⟨{univ}, singleton_nonempty _, by
    rintro _ rfl
    exact isOpen_univ, fun h ↦ (h rfl).elim,
    fun _ _ ↦ ⟨_, mem_singleton _, subset_univ _⟩⟩

/-- A point rule can equivalently be specified just on legal plays. -/
theorem typed :
    Rule .point q H X ↔ ∃ F : (ℕ → Offer X) → ℕ → Set (Set X),
      (∀ U V n, (∀ i, H n i → U i = V i) → F U n = F V n) ∧
      (∀ U n, F U n ⊆ (U n).val ∧ q.allows (F U n)) ∧
      ∀ U x, ∃ n, x ∈ ⋃₀ (F U n) := by
  classical
  constructor
  · rintro ⟨F, hg, hf⟩
    let A (U : ℕ → Offer X) := fun i ↦ (U i).val
    have h (U : ℕ → Offer X) := hf (A U) fun n ↦ (U n).property
    refine ⟨fun U ↦ F (A U), fun U V n he ↦
      hg _ _ n (fun i hi ↦ congrArg Subtype.val (he i hi)), fun U ↦ (h U).1, fun U x ↦ ?_⟩
    obtain ⟨u, hu, hx⟩ := (h U).2 {x} ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact ⟨n, mem_sUnion.mpr ⟨u, hn, hx rfl⟩⟩
  rintro ⟨F, hg, hf, ht⟩
  let norm (U : Set (Set X)) : Offer X :=
    if h : Legal .point U then ⟨U, h⟩ else trivialOffer X
  refine ⟨fun U ↦ F (norm ∘ U), fun U V n he ↦
    hg _ _ n (fun i hi ↦ congrArg norm (he i hi)), fun U hU ↦ ⟨fun n ↦ ?_, ?_⟩⟩
  · have h : (norm (U n)).val = U n := by simp only [norm, dite_eq_left (hU n)]
    exact ⟨(hf _ _).1.trans (subset_of_eq h), (hf _ _).2⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := ht (norm ∘ U) x
  obtain ⟨u, hu, hx⟩ := mem_sUnion.mp hn
  exact ⟨u, mem_iUnion.mpr ⟨n, hu⟩, singleton_subset_iff.mpr hx⟩

/-- At a fixed history of the first factor each product offer gives a cover of
the second factor. Each vertical open is tagged with a horizontal offer and a reply
in the product which covers the corresponding rectangle. -/
private theorem vertical [Nonempty Y] (f : Offer X → Set (Set X))
    (hf : ∀ U, f U ⊆ U.val ∧ r.allows (f U)) (W : Offer (X × Y)) :
    ∃ (B : Offer Y) (A : Set Y → Offer X) (D : Set Y → Set (Set (X × Y))),
      ∀ v ∈ B.val, D v ⊆ W.val ∧ r.allows (D v) ∧ (⋃₀ f (A v)) ×ˢ v ⊆ ⋃₀ D v := by
  classical
  let U (y : Y) := {u : Set X | IsOpen u ∧
    ∃ v : Set Y, IsOpen v ∧ y ∈ v ∧ ∃ w ∈ W.val, u ×ˢ v ⊆ w}
  have legal (y : Y) : Legal .point (U y) := by
    refine ⟨?_, fun _ h ↦ h.1, fun h ↦ (h rfl).elim, ?_⟩
    · obtain ⟨w, hw⟩ := W.property.1
      exact ⟨∅, isOpen_empty, univ, isOpen_univ, mem_univ _, w, hw,
        fun _ h ↦ (notMem_empty _ h.1).elim⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨w, hw, hx⟩ := pick (x, y) _ W.property
    obtain ⟨u, v, hu, hv, hx', hy, hs⟩ := isOpen_prod_iff.mp (W.property.2.1 _ hw) x y hx
    exact ⟨u, ⟨hu, v, hv, hy, w, hw, hs⟩, singleton_subset_iff.mpr hx'⟩
  let C (y : Y) : Offer X := ⟨_, legal y⟩
  choose! V ho hm D hd hs using fun y u (hu : u ∈ f (C y)) ↦
    (show u ∈ U y from (hf _).1 hu).2
  let B (y : Y) := ⋂ u ∈ f (C y), V y u
  have openB (y) : IsOpen (B y) := (Size.finite (hf _).2).isOpen_biInter (ho y)
  have hB : Legal .point (range B) := by
    refine ⟨range_nonempty _, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ ⟨y, rfl⟩
      exact openB y
    rintro _ ⟨y, rfl⟩
    exact ⟨_, mem_range_self y, singleton_subset_iff.mpr (mem_iInter₂.mpr (hm y))⟩
  choose! y hy using fun v (hv : v ∈ range B) ↦ hv
  refine ⟨⟨_, hB⟩, C ∘ y, fun v ↦ D (y v) '' f (C (y v)), fun v hv ↦
    ⟨image_subset_iff.mpr (fun u hu ↦ hd _ _ hu), push_size _ (hf _).2, ?_⟩⟩
  rintro ⟨x, z⟩ ⟨hx, hz⟩
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp hx
  have hz' : z ∈ B (y v) := by rw [hy _ hv]; exact hz
  exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hu,
    hs _ _ hu ⟨hxu, mem_iInter₂.mp hz' _ hu⟩⟩

private noncomputable def states {S : Type*} (root : S) (child : S → ℕ → ℕ → S) (a : ℕ) : S :=
  Nat.strongRecOn a fun b prev ↦
    match b with
    | 0 => root
    | n + 1 =>
      child (prev n.unpair.1.unpair.1
        (Nat.lt_succ_of_le ((Nat.unpair_left_le _).trans (Nat.unpair_left_le _))))
        n.unpair.1 n.unpair.2

private theorem states_zero {S : Type*} (root : S) (child : S → ℕ → ℕ → S) :
    states root child 0 = root := by
  rw [states, Nat.strongRecOn_eq]

private theorem states_step {S : Type*} (root : S) (child : S → ℕ → ℕ → S) (n i : ℕ) :
    states root child (Nat.pair n i + 1) = child (states root child n.unpair.1) n i := by
  unfold states
  rw [Nat.strongRecOn_eq]
  simp only [Nat.unpair_pair]

private theorem states_agree {S : Type*} (root : S) (f g : S → ℕ → ℕ → S) (n : ℕ)
    (hf : ∀ s k i, k ≤ n → f s k i = g s k i) (a : ℕ) (ha : a ≤ n) :
    states root f a = states root g a := by
  induction a using Nat.strong_induction_on with
  | ind a ih =>
    cases a with
    | zero => rw [states_zero, states_zero]
    | succ a =>
      have h := (Nat.unpair_left_le a).trans (Nat.le_of_succ_le ha)
      conv_lhs => arg 3; rw [← Nat.pair_unpair a]
      conv_rhs => arg 3; rw [← Nat.pair_unpair a]
      rw [states_step, states_step, hf _ _ _ h,
        ih _ (Nat.lt_succ_of_le ((Nat.unpair_left_le _).trans (Nat.unpair_left_le _)))
          ((Nat.unpair_left_le _).trans h)]

private abbrev State (X : Type*) [TopologicalSpace X] := ℕ × (ℕ → Offer X)

private def advance (s : State X) (u : Offer X) : State X :=
  (s.1 + 1, Function.update s.2 s.1 u)

/-- Along a branch the stored histories are exactly the prefixes of one play. -/
private theorem branch (s : ℕ → State X) (U : ℕ → Offer X)
    (h0 : (s 0).1 = 0) (hs : ∀ i, s (i + 1) = advance (s i) (U i)) :
    ∀ n, (s n).1 = n ∧ ∀ i ≤ n, (s (n + 1)).2 i = U i := by
  have hd (n) : (s n).1 = n := by
    induction n with
    | zero => exact h0
    | succ n ih => rw [hs]; exact congrArg Nat.succ ih
  refine fun n ↦ ⟨hd n, fun i hi ↦ ?_⟩
  induction n, hi using Nat.le_induction with
  | base => rw [hs]; simp only [advance, hd, Function.update_self]
  | succ n hn ih =>
    rw [hs]
    exact (Function.update_of_ne
      (show i ≠ (s (n + 1)).1 by rw [hd]; exact Nat.ne_of_lt (Nat.lt_succ_of_le hn))
      _ _).trans ih

private theorem cover_of_branch (F : (ℕ → Offer X) → ℕ → Set (Set X))
    (hg : ∀ U V n, (∀ i ≤ n, U i = V i) → F U n = F V n)
    (ht : ∀ U x, ∃ n, x ∈ ⋃₀ F U n)
    (s : ℕ → State X) (h0 : (s 0).1 = 0) (x : X) (P : Prop)
    (step : ∀ a, ∃ b u, s b = advance (s a) u ∧
      (x ∈ ⋃₀ F (advance (s a) u).2 (s a).1 → P)) : P := by
  choose b u hb hp using step
  let p : ℕ → ℕ := Nat.rec 0 (fun _ a ↦ b a)
  have hs := branch (s ∘ p) (u ∘ p) h0 (fun n ↦ hb (p n))
  obtain ⟨n, hn⟩ := ht (u ∘ p) x
  apply hp (p n)
  rw [← hb, show (s (p n)).1 = n from (hs n).1,
    hg (s (b (p n))).2 (u ∘ p) n (hs n).2]
  exact hn

/-- Full information in the first factor permits full information or a fixed
sequence in the second. In the latter case the product rule also sees the sequence.
Countable responses on the second factor are allowed. -/
theorem tree (hX : Wins .point r .history X) (hY : Rule .point q m.sees Y)
    (hq : q = .bounded r ∨ q = .countable) (hm : m = .history ∨ m = .sequence) :
    Rule .point q m.sees (X × Y) := by
  classical
  rw [typed]
  rcases isEmpty_or_nonempty Y with h | h
  · exact ⟨fun W n ↦ {(W n).property.1.some}, fun W V n he ↦
      congrArg (fun A : Offer (X × Y) ↦ {A.property.1.some}) (he n (m.self n)),
      fun W n ↦ ⟨singleton_subset_iff.mpr (W n).property.1.some_mem, q.singleton _⟩,
      fun _ z ↦ isEmptyElim z.2⟩
  obtain ⟨F, hg, hf, ht⟩ := typed.mp (wins.mpr hX)
  obtain ⟨G, hg', hf', ht'⟩ := typed.mp hY
  let R (s : State X) (u : Offer X) := F (advance s u).2 s.1
  have hR (s u) : R s u ⊆ u.val ∧ r.allows (R s u) := by
    have h := hf (advance s u).2 s.1
    rw [show (advance s u).2 s.1 = u from Function.update_self _ _ _] at h
    exact h
  choose B A D hD using fun s ↦ vertical (R s) (hR s) (Y := Y)
  let Play := ℕ → Offer (X × Y)
  let T (W : Play) (s : State X) (a j : ℕ) := B s (W (Nat.pair a j))
  let L (W : Play) (s : State X) (n : ℕ) := G (T W s n.unpair.1) n.unpair.2
  have valid (W s n) : L W s n ⊆ (B s (W n)).val ∧ q.allows (L W s n) := by
    have h := hf' (T W s n.unpair.1) n.unpair.2
    simpa only [L, T, Nat.pair_unpair] using h
  choose! e he using fun V (hv : Set.Countable (α := Set Y) V) ↦
    countable_iff_exists_subset_range.mp hv
  let root : State X := (0, fun _ ↦ trivialOffer X)
  let child (W : Play) (s : State X) (n i : ℕ) :=
    advance s (A s (W n) (e (L W s n) i))
  let S (W : Play) := states root (child W)
  let output (W : Play) (s : State X) (n : ℕ) := ⋃ v ∈ L W s n, D s (W n) v
  refine ⟨fun W n ↦ output W (S W n.unpair.1) n, fun W V n heq ↦ ?_, ?_, ?_⟩
  · rcases hm with rfl | rfl
    · have same (s k) (hk : k ≤ n) : L W s k = L V s k := by
        apply hg'
        intro i hi
        have hle : Nat.pair k.unpair.1 i ≤ k := by
          conv_rhs => rw [← Nat.pair_unpair k]
          exact (strictMono_nat_of_lt_succ (fun j ↦
            Nat.pair_lt_pair_right k.unpair.1 (Nat.lt_succ_self j))).monotone hi
        exact congrArg (B s) (heq _ (hle.trans hk))
      have hs : S W n.unpair.1 = S V n.unpair.1 := by
        refine states_agree root _ _ n (fun s k i hk ↦ ?_) _ (Nat.unpair_left_le _)
        dsimp only [child]
        rw [same s k hk, heq k hk]
      dsimp only [output]
      rw [hs, same _ n le_rfl, heq n le_rfl]
    rw [show W = V from funext fun i ↦ heq i trivial]
  · intro W n
    let s := S W n.unpair.1
    have good (v) (hv : v ∈ L W s n) := hD s (W n) v ((valid _ _ _).1 hv)
    refine ⟨iUnion₂_subset (fun v hv ↦ (good v hv).1),
      Quota.biUnion (valid W s n).2 (fun v hv ↦ ?_)⟩
    have h := (good v hv).2.1
    rcases hq with rfl | rfl
    · exact h
    exact (Size.finite h).countable
  rintro W ⟨x, y⟩
  refine cover_of_branch F hg ht (S W) (congrArg Prod.fst (states_zero _ _)) x _ (fun a ↦ ?_)
  let s := S W a
  obtain ⟨j, hj⟩ := ht' (T W s a) y
  obtain ⟨v, hv, hy⟩ := mem_sUnion.mp hj
  let n := Nat.pair a j
  have hn : n.unpair.1 = a := by simp only [n, Nat.unpair_pair]
  have hl : v ∈ L W s n := by simpa only [L, n, Nat.unpair_pair] using hv
  obtain ⟨i, hi⟩ := he _ (Quota.countable_of_allows (valid W s n).2) hl
  refine ⟨Nat.pair n i + 1, A s (W n) v, ?_, fun hx ↦ ⟨n, ?_⟩⟩
  · unfold S
    rw [states_step, hn]
    exact congrArg (fun z ↦ advance s (A s (W n) z)) hi
  change (x, y) ∈ ⋃₀ output W (S W n.unpair.1) n
  rw [hn]
  have h := (hD s (W n) v ((valid _ _ _).1 hl)).2.2
  obtain ⟨w, hw, hw'⟩ := mem_sUnion.mp (h (show (x, y) ∈ _ from ⟨hx, hy⟩))
  exact mem_sUnion.mpr ⟨w, mem_iUnion₂.mpr ⟨v, hl, hw⟩, hw'⟩

end Rule

end TopologyByExample.CoverGames
