/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import Mathlib.Data.List.GetD

/-!
# The selection principle `S₁(𝒟_Ω, 𝒟_Ω)` and its game

For every space, `S₁(𝒟_Ω, 𝒟_Ω)` implies that player ONE has no winning strategy in the game
`G₁(𝒟_Ω, 𝒟_Ω)`. The countable subfamilies of ONE's moves form a tree of open sets. The selection
principle is applied twice, first to bound the lengths of finite sequences of answers and then to
guess such sequences on sparse blocks, following the method of Pawlikowski's theorem on the
Rothberger game. It refutes the existence statement TBE-OP-2605.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OmegaDenseGame

open Opit2Ch01To17

variable {X : Type}

/-- A finite family of nonempty open sets. -/
def Good [TopologicalSpace X] (F : Finset (Set X)) : Prop := ∀ V ∈ F, IsOpen V ∧ V.Nonempty

/-- `O` meets every member of `F`. -/
def Hits (O : Set X) (F : Finset (Set X)) : Prop := ∀ V ∈ F, (O ∩ V).Nonempty

theorem Hits.mono {O O' : Set X} {F : Finset (Set X)} (h : Hits O F) (hs : O ⊆ O') : Hits O' F :=
  fun V hV => (h V hV).mono (inter_subset_inter_left V hs)

open Classical in
/-- If `O` hits `F`, the traces on `O` form a good family, and what hits them hits `F` inside `O`.
-/
theorem Hits.trace [TopologicalSpace X] {O : Set X} {F : Finset (Set X)} (h : Hits O F)
    (hO : IsOpen O) (hF : Good F) :
    ∃ G : Finset (Set X), Good G ∧ ∀ O', Hits O' G → Hits (O ∩ O') F := by
  refine ⟨F.image fun V => O ∩ V, ?_, fun O' h' V hV => ?_⟩
  · intro W hW
    obtain ⟨V, hV, rfl⟩ := Finset.mem_image.1 hW
    exact ⟨hO.inter (hF V hV).1, h V hV⟩
  · have := h' (O ∩ V) (Finset.mem_image_of_mem _ hV)
    refine this.mono ?_
    rintro x ⟨h1, h2, h3⟩
    exact ⟨⟨h2, h1⟩, h3⟩

theorem mem_families [TopologicalSpace X] {𝒰 : Set (Set X)}
    (h1 : ∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty ∧ ¬ Dense U)
    (h2 : ∀ F, Good F → ∃ U ∈ 𝒰, Hits U F) : 𝒰 ∈ omegaOpenDenseFamilies X := by
  refine ⟨⟨h1, ?_⟩, h2⟩
  refine dense_iff_inter_open.2 fun V hV hne => ?_
  obtain ⟨U, hU, hUV⟩ := h2 {V} (by simpa [Good] using ⟨hV, hne⟩)
  obtain ⟨x, hx, hxV⟩ := hUV V (Finset.mem_singleton_self V)
  exact ⟨x, hxV, U, hU, hx⟩

/-- The form of the selection principle which is used: every good family is hit infinitely often. -/
theorem select [TopologicalSpace X] [Nonempty X]
    (hS : SelectionS1 (omegaOpenDenseFamilies X) (omegaOpenDenseFamilies X))
    (𝒰 : ℕ → Set (Set X)) (h1 : ∀ n, ∀ U ∈ 𝒰 n, IsOpen U ∧ ¬ Dense U)
    (h2 : ∀ n F, Good F → ∃ U ∈ 𝒰 n, Hits U F) :
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰 n) ∧ ∀ F, Good F → ∀ N, ∃ n ≥ N, Hits (U n) F := by
  classical
  have hmem : ∀ n, {U ∈ 𝒰 n | U.Nonempty} ∈ omegaOpenDenseFamilies X := fun n => by
    refine mem_families (fun U hU => ⟨(h1 n U hU.1).1, hU.2, (h1 n U hU.1).2⟩) fun F hF => ?_
    obtain ⟨U, hU, hUF⟩ := h2 n (insert univ F) (by
      intro V hV
      rcases Finset.mem_insert.1 hV with rfl | hV
      · exact ⟨isOpen_univ, univ_nonempty⟩
      · exact hF V hV)
    exact ⟨U, ⟨hU, (hUF univ (Finset.mem_insert_self _ _)).mono inter_subset_left⟩,
      fun V hV => hUF V (Finset.mem_insert_of_mem hV)⟩
  have hsel := fun k => hS (fun m => {U ∈ 𝒰 (Nat.pair k m) | U.Nonempty}) fun m => hmem _
  choose U hU hUD using hsel
  refine ⟨fun n => U n.unpair.1 n.unpair.2, fun n => ?_, fun F hF N => ?_⟩
  · simpa using (hU n.unpair.1 n.unpair.2).1
  · obtain ⟨_, ⟨m, rfl⟩, hm⟩ := (hUD N).2 F hF
    refine ⟨Nat.pair N m, Nat.left_le_pair N m, ?_⟩
    dsimp only
    rw [Nat.unpair_pair]
    exact hm

section Tree

/-- The answers of TWO coded by `f` when ONE's families are enumerated by `pick`. -/
def play (pick : ∀ n : ℕ, (Fin n → Set X) → ℕ → Set X) (f : ℕ → ℕ) (n : ℕ) : Set X :=
  pick n (fun i : Fin n => play pick f i.val) (f n)
termination_by n
decreasing_by exact i.isLt

theorem play_eq (pick : ∀ n : ℕ, (Fin n → Set X) → ℕ → Set X) (f : ℕ → ℕ) (n : ℕ) :
    play pick f n = pick n (fun i : Fin n => play pick f i.val) (f n) := by
  rw [play]

theorem play_congr (pick : ∀ n : ℕ, (Fin n → Set X) → ℕ → Set X) {f g : ℕ → ℕ} (n : ℕ)
    (h : ∀ i ≤ n, f i = g i) : play pick f n = play pick g n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rw [play_eq, play_eq, h n le_rfl]
    congr 1
    funext i
    exact ih i.val i.isLt fun j hj => h j (hj.trans i.isLt.le)

/-- The open set at a nonempty node of the tree. -/
def node (pick : ∀ n : ℕ, (Fin n → Set X) → ℕ → Set X) (s : List ℕ) : Set X :=
  play pick (fun i => s.getD i 0) (s.length - 1)

theorem node_eq_play (pick : ∀ n : ℕ, (Fin n → Set X) → ℕ → Set X) {s : List ℕ} (hs : s ≠ [])
    {f : ℕ → ℕ} (hf : ∀ i < s.length, s.getD i 0 = f i) :
    node pick s = play pick f (s.length - 1) := by
  have := List.length_pos_iff.2 hs
  exact play_congr pick _ fun i hi => hf i (by omega)

theorem exists_node_hits [TopologicalSpace X]
    {pick : ∀ n : ℕ, (Fin n → Set X) → ℕ → Set X}
    (hpick : ∀ n h, range (pick n h) ∈ omegaOpenDenseFamilies X) (s : List ℕ)
    {F : Finset (Set X)} (hF : Good F) : ∃ i, Hits (node pick (s ++ [i])) F := by
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ :=
    (hpick s.length fun j => play pick (fun i => s.getD i 0) j.val).2 F hF
  refine ⟨i, ?_⟩
  have : node pick (s ++ [i]) =
      pick s.length (fun j => play pick (fun i => s.getD i 0) j.val) i := by
    rw [node, List.length_append, List.length_singleton, Nat.add_sub_cancel, play_eq]
    have h1 : (s ++ [i]).getD s.length 0 = i := by simp
    rw [h1]
    congr 1
    funext j
    refine play_congr pick _ fun a ha => ?_
    exact List.getD_append _ _ _ _ (ha.trans_lt j.isLt)
  rw [this]
  exact hi

theorem isOpen_node [TopologicalSpace X] {pick : ∀ n : ℕ, (Fin n → Set X) → ℕ → Set X}
    (hpick : ∀ n h, range (pick n h) ∈ omegaOpenDenseFamilies X) (s : List ℕ) :
    IsOpen (node pick s) ∧ ¬ Dense (node pick s) := by
  rw [node, play_eq]
  have := (hpick _ _).1.1 _ (mem_range_self (f := pick (s.length - 1) fun i =>
    play pick (fun i => s.getD i 0) i.val) (s.getD (s.length - 1) 0))
  exact ⟨this.1, this.2.2⟩

/-- The intersection of the nodes obtained by prolonging the members of `S` by initial segments of
`τ`. -/
def block (pick : ∀ n : ℕ, (Fin n → Set X) → ℕ → Set X) (S : Finset (List ℕ)) (τ : List ℕ)
    (j : List ℕ → ℕ) : Set X :=
  ⋂ s ∈ S, node pick (s ++ τ.take (j s))

/-- The lengths `j` are positive and at most the length of `τ`. -/
def Fits (S : Finset (List ℕ)) (τ : List ℕ) (j : List ℕ → ℕ) : Prop :=
  ∀ s ∈ S, 1 ≤ j s ∧ j s ≤ τ.length

theorem isOpen_block [TopologicalSpace X] {pick : ∀ n : ℕ, (Fin n → Set X) → ℕ → Set X}
    (hpick : ∀ n h, range (pick n h) ∈ omegaOpenDenseFamilies X) (S : Finset (List ℕ))
    (τ : List ℕ) (j : List ℕ → ℕ) : IsOpen (block pick S τ j) :=
  isOpen_biInter_finset fun _ _ => (isOpen_node hpick _).1

theorem block_subset_node (pick : ∀ n : ℕ, (Fin n → Set X) → ℕ → Set X) {S : Finset (List ℕ)}
    (τ : List ℕ) (j : List ℕ → ℕ) {s : List ℕ} (hs : s ∈ S) :
    block pick S τ j ⊆ node pick (s ++ τ.take (j s)) := biInter_subset_of_mem hs

theorem block_anti (pick : ∀ n : ℕ, (Fin n → Set X) → ℕ → Set X) {S S' : Finset (List ℕ)}
    (h : S ⊆ S') (τ : List ℕ) (j : List ℕ → ℕ) : block pick S' τ j ⊆ block pick S τ j :=
  biInter_subset_biInter_left h

theorem exists_block_hits [TopologicalSpace X]
    {pick : ∀ n : ℕ, (Fin n → Set X) → ℕ → Set X}
    (hpick : ∀ n h, range (pick n h) ∈ omegaOpenDenseFamilies X) (S : Finset (List ℕ))
    {F : Finset (Set X)} (hF : Good F) : ∃ τ j, Fits S τ j ∧ Hits (block pick S τ j) F := by
  classical
  induction S using Finset.induction_on with
  | empty =>
    refine ⟨[], fun _ => 0, fun s hs => absurd hs (Finset.notMem_empty s), fun V hV => ?_⟩
    simpa [block] using (hF V hV).2
  | insert s S hs ih =>
    obtain ⟨τ, j, hfit, hhit⟩ := ih
    obtain ⟨G, hG, hGF⟩ := hhit.trace (isOpen_block hpick S τ j) hF
    obtain ⟨i, hi⟩ := exists_node_hits hpick (s ++ τ) hG
    refine ⟨τ ++ [i], Function.update j s (τ.length + 1), ?_, (hGF _ hi).mono ?_⟩
    · intro t ht
      by_cases hts : t = s
      · subst hts
        simp
      · have := hfit t ((Finset.mem_insert.1 ht).resolve_left hts)
        rw [Function.update_of_ne hts, List.length_append]
        omega
    · refine subset_iInter₂ fun t ht => ?_
      by_cases hts : t = s
      · subst hts
        rw [Function.update_self, List.take_of_length_le (by simp), ← List.append_assoc]
        exact inter_subset_right
      · have htS := (Finset.mem_insert.1 ht).resolve_left hts
        rw [Function.update_of_ne hts, List.take_append_of_le_length (hfit t htS).2]
        exact inter_subset_left.trans (block_subset_node pick τ j htS)

end Tree

section Sparse

/-- Recursive choice with memory of the earlier values. -/
private def recChoice (ch : ℕ → Finset ℕ → ℕ) (m : ℕ) : ℕ :=
  ch m (Finset.univ.image fun i : Fin m => recChoice ch i.val)
termination_by m
decreasing_by exact i.isLt

/-- From sets of `3m + 1` numbers one can choose numbers which are pairwise at distance at least
two. -/
theorem exists_sparse (I : ℕ → Finset ℕ) (hI : ∀ m, (I m).card = 3 * m + 1) :
    ∃ e : ℕ → ℕ, (∀ m, e m ∈ I m) ∧ ∀ m' m, m' < m → e m' + 2 ≤ e m ∨ e m + 2 ≤ e m' := by
  have hch : ∀ (m : ℕ) (S : Finset ℕ), ∃ a, S.card ≤ m →
      a ∈ I m ∧ ∀ b ∈ S, b + 2 ≤ a ∨ a + 2 ≤ b := by
    intro m S
    by_cases hS : S.card ≤ m
    · have hcard : (S.biUnion fun b => {b - 1, b, b + 1}).card < (I m).card := by
        have h1 : (S.biUnion fun b => ({b - 1, b, b + 1} : Finset ℕ)).card ≤ S.card * 3 :=
          Finset.card_biUnion_le_card_mul _ _ _ fun b _ => Finset.card_le_three
        rw [hI]
        omega
      obtain ⟨a, ha, haS⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard
      refine ⟨a, fun _ => ⟨ha, fun b hb => ?_⟩⟩
      have : a ∉ ({b - 1, b, b + 1} : Finset ℕ) := fun h => haS (Finset.mem_biUnion.2 ⟨b, hb, h⟩)
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at this
      omega
    · exact ⟨0, fun h => absurd h hS⟩
  choose ch hch using hch
  have key : ∀ m, recChoice ch m ∈ I m ∧
      ∀ b ∈ Finset.univ.image (fun i : Fin m => recChoice ch i.val),
        b + 2 ≤ recChoice ch m ∨ recChoice ch m + 2 ≤ b := by
    intro m
    have h := hch m (Finset.univ.image fun i : Fin m => recChoice ch i.val)
      (Finset.card_image_le.trans (by simp))
    have he : recChoice ch m =
        ch m (Finset.univ.image fun i : Fin m => recChoice ch i.val) := by
      rw [recChoice]
    rw [he]
    exact h
  exact ⟨recChoice ch, fun m => (key m).1, fun m' m h =>
    (key m).2 _ (Finset.mem_image.2 ⟨⟨m', h⟩, Finset.mem_univ _, rfl⟩)⟩

end Sparse

open Classical in
/-- An increasing exhaustion of the finite sequences by finite sets containing the empty sequence.
-/
private noncomputable def Q (n : ℕ) : Finset (List ℕ) :=
  insert [] ((Finset.range n).biUnion fun i => (Encodable.decode (α := List ℕ) i).toFinset)

private theorem nil_mem_Q (n : ℕ) : [] ∈ Q n := Finset.mem_insert_self _ _

private theorem Q_mono {m n : ℕ} (h : m ≤ n) : Q m ⊆ Q n :=
  Finset.insert_subset_insert _
    (Finset.biUnion_subset_biUnion_of_subset_left _ (Finset.range_mono h))

private theorem exists_mem_Q (s : List ℕ) : ∃ n, s ∈ Q n :=
  ⟨Encodable.encode s + 1, Finset.mem_insert_of_mem (Finset.mem_biUnion.2
    ⟨Encodable.encode s, Finset.mem_range.2 (Nat.lt_succ_self _), by simp⟩)⟩

private theorem exists_subset_Q (S : Finset (List ℕ)) : ∃ n, S ⊆ Q n := by
  classical
  induction S using Finset.induction_on with
  | empty => exact ⟨0, Finset.empty_subset _⟩
  | insert s S _ ih =>
    obtain ⟨n, hn⟩ := ih
    obtain ⟨m, hm⟩ := exists_mem_Q s
    exact ⟨max m n, Finset.insert_subset (Q_mono (le_max_left _ _) hm)
      (hn.trans (Q_mono (le_max_right _ _)))⟩

/-- A branch through a sequence of nonempty blocks. -/
theorem exists_branch (T : ℕ → List ℕ) (hT : ∀ l, T l ≠ []) (s : ℕ → List ℕ)
    (hs : ∀ l, s (l + 1) = s l ++ T l) :
    ∃ f : ℕ → ℕ, ∀ l, ∀ i < (s l).length, (s l).getD i 0 = f i := by
  have hlen : ∀ l, l ≤ (s l).length := fun l => by
    induction l with
    | zero => exact Nat.zero_le _
    | succ l ih =>
      have := List.length_pos_iff.2 (hT l)
      rw [hs, List.length_append]
      omega
  have hstep : ∀ l l', l ≤ l' → ∀ i < (s l).length,
      i < (s l').length ∧ (s l').getD i 0 = (s l).getD i 0 := by
    intro l l' h i hi
    induction h with
    | refl => exact ⟨hi, rfl⟩
    | step _ ih =>
      rw [hs, List.getD_append _ _ _ _ ih.1, List.length_append]
      exact ⟨by omega, ih.2⟩
  refine ⟨fun i => (s (i + 1)).getD i 0, fun l i hi => ?_⟩
  rcases le_total l (i + 1) with h | h
  · exact (hstep l (i + 1) h i hi).2.symm
  · exact (hstep (i + 1) l h i (hlen (i + 1))).2

/-- The combinatorial core: some branch of the tree belongs to `𝒟_Ω`. -/
theorem exists_play_hits [TopologicalSpace X] [Nonempty X]
    (hS : SelectionS1 (omegaOpenDenseFamilies X) (omegaOpenDenseFamilies X))
    {pick : ∀ n : ℕ, (Fin n → Set X) → ℕ → Set X}
    (hpick : ∀ n h, range (pick n h) ∈ omegaOpenDenseFamilies X) :
    ∃ f : ℕ → ℕ, ∀ F, Good F → ∃ n, Hits (play pick f n) F := by
  classical
  have hnd : ∀ n τ j, ¬ Dense (block pick (Q n) τ j) := fun n τ j hd =>
    (isOpen_node hpick _).2 (hd.mono (block_subset_node pick τ j (nil_mem_Q n)))
  -- the first selection
  obtain ⟨O, hO, hOF⟩ := select hS (fun n => {O | ∃ τ j, Fits (Q n) τ j ∧ block pick (Q n) τ j = O})
    (by
      rintro n _ ⟨τ, j, -, rfl⟩
      exact ⟨isOpen_block hpick _ _ _, hnd n τ j⟩)
    (by
      intro n F hF
      obtain ⟨τ, j, h1, h2⟩ := exists_block_hits hpick (Q n) hF
      exact ⟨_, ⟨τ, j, h1, rfl⟩, h2⟩)
  choose τ j hfit hOe using hO
  have hN : ∀ n, ∃ N, n < N ∧ ∀ m ≤ n, ∀ s ∈ Q n, s ++ τ m ∈ Q N := by
    intro n
    obtain ⟨N, hN⟩ := exists_subset_Q
      (((Finset.range (n + 1)) ×ˢ Q n).image fun p => p.2 ++ τ p.1)
    refine ⟨max N (n + 1), by omega, fun m hm s hs => Q_mono (le_max_left _ _) (hN ?_)⟩
    exact Finset.mem_image.2 ⟨(m, s), Finset.mem_product.2
      ⟨Finset.mem_range.2 (by omega), hs⟩, rfl⟩
  choose N hN hNQ using hN
  let k : ℕ → ℕ := fun i => Nat.rec 0 (fun _ a => N a) i
  have hk : StrictMono k := strictMono_nat_of_lt_succ fun i => hN (k i)
  -- suitable triples
  let Suit : ℕ → List ℕ → (List ℕ → ℕ) → Prop := fun i σ g =>
    Fits (Q (k i)) σ g ∧ ∀ s ∈ Q (k i), s ++ σ ∈ Q (k (i + 2))
  have h4 : ∀ F, Good F → ∀ i₀, ∃ i ≥ i₀, ∃ σ g, Suit i σ g ∧
      Hits (block pick (Q (k i)) σ g) F := by
    intro F hF i₀
    obtain ⟨n, hn, hnF⟩ := hOF F hF (k i₀)
    have hex : ∃ i, n < k (i + 1) := ⟨n, (Nat.lt_succ_self n).trans_le (hk.id_le (n + 1))⟩
    obtain ⟨i, hi', hmin⟩ : ∃ i, n < k (i + 1) ∧ ∀ a < i, ¬ n < k (a + 1) :=
      ⟨Nat.find hex, Nat.find_spec hex, fun a ha => Nat.find_min hex ha⟩
    have hi : k i ≤ n := by
      cases i with
      | zero => exact Nat.zero_le n
      | succ i => exact not_lt.1 (hmin i (Nat.lt_succ_self i))
    have hi₀ : i₀ ≤ i := Nat.lt_succ_iff.1 (hk.lt_iff_lt.1 (hn.trans_lt hi'))
    refine ⟨i, hi₀, τ n, j n, ⟨fun s hs => hfit n s (Q_mono hi hs), fun s hs => ?_⟩, ?_⟩
    · exact hNQ (k (i + 1)) n hi'.le s (Q_mono (hk.monotone (Nat.le_succ i)) hs)
    · refine Hits.mono hnF ?_
      rw [← hOe n]
      exact block_anti pick (Q_mono hi) _ _
  -- many suitable triples at once
  have h5 : ∀ F, Good F → ∀ n, ∃ (I : Finset ℕ) (σ : ℕ → List ℕ) (g : ℕ → List ℕ → ℕ),
      I.card = n ∧ (∀ i ∈ I, Suit i (σ i) (g i)) ∧
      Hits (⋂ i ∈ I, block pick (Q (k i)) (σ i) (g i)) F := by
    intro F hF n
    induction n with
    | zero =>
      refine ⟨∅, fun _ => [], fun _ _ => 0, rfl, fun i hi => absurd hi (Finset.notMem_empty i),
        fun V hV => ?_⟩
      simpa using (hF V hV).2
    | succ n ih =>
      obtain ⟨I, σ, g, hcard, hsuit, hhit⟩ := ih
      obtain ⟨G, hG, hGF⟩ := hhit.trace
        (isOpen_biInter_finset fun i _ => isOpen_block hpick _ _ _) hF
      obtain ⟨i, hi, σ', g', hsuit', hhit'⟩ := h4 G hG (I.sup id + 1)
      have hiI : i ∉ I := fun h => by
        have : i ≤ I.sup id := Finset.le_sup (f := id) h
        omega
      have hne : ∀ a ∈ I, a ≠ i := fun a ha h => hiI (h ▸ ha)
      refine ⟨insert i I, Function.update σ i σ', Function.update g i g',
        by rw [Finset.card_insert_of_notMem hiI, hcard], ?_, (hGF _ hhit').mono ?_⟩
      · intro a ha
        rcases Finset.mem_insert.1 ha with rfl | ha
        · simpa using hsuit'
        · rw [Function.update_of_ne (hne a ha), Function.update_of_ne (hne a ha)]
          exact hsuit a ha
      · refine subset_iInter₂ fun a ha => ?_
        rcases Finset.mem_insert.1 ha with rfl | ha
        · rw [Function.update_self, Function.update_self]
          exact inter_subset_right
        · rw [Function.update_of_ne (hne a ha), Function.update_of_ne (hne a ha)]
          exact inter_subset_left.trans (iInter₂_subset a ha)
  -- the second selection
  obtain ⟨P, hP, hPF⟩ := select hS (fun m => {P | ∃ (I : Finset ℕ) (σ : ℕ → List ℕ)
      (g : ℕ → List ℕ → ℕ), (I.card = 3 * m + 1 ∧ ∀ i ∈ I, Suit i (σ i) (g i)) ∧
      (⋂ i ∈ I, block pick (Q (k i)) (σ i) (g i)) = P})
    (by
      rintro m _ ⟨I, σ, g, ⟨hI, -⟩, rfl⟩
      refine ⟨isOpen_biInter_finset fun i _ => isOpen_block hpick _ _ _, fun hd => ?_⟩
      obtain ⟨i, hi⟩ : I.Nonempty := Finset.card_pos.1 (by omega)
      exact hnd _ _ _ (hd.mono (iInter₂_subset i hi)))
    (by
      intro m F hF
      obtain ⟨I, σ, g, h1, h2, h3⟩ := h5 F hF (3 * m + 1)
      exact ⟨_, ⟨I, σ, g, ⟨h1, h2⟩, rfl⟩, h3⟩)
  choose I σ g hI hPe using hP
  obtain ⟨e, heI, he⟩ := exists_sparse I fun m => (hI m).1
  have heinj : Function.Injective e := by
    intro a b hab
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have := he a b h
      omega
    · have := he b a h
      omega
  have hinf : (range e).Infinite := infinite_range_of_injective heinj
  let ν : ℕ → ℕ := Nat.nth (· ∈ range e)
  have hν : StrictMono ν := Nat.nth_strictMono hinf
  have hνe : ∀ l, ∃ m, e m = ν l := fun l => Nat.nth_mem_of_infinite hinf l
  choose μ hμ using hνe
  have hgap : ∀ l, ν l + 2 ≤ ν (l + 1) := by
    intro l
    have h1 := hν (Nat.lt_succ_self l)
    rw [← hμ l, ← hμ (l + 1)] at h1 ⊢
    have hne : μ l ≠ μ (l + 1) := fun h => by
      rw [h] at h1
      exact lt_irrefl _ h1
    rcases lt_or_gt_of_ne hne with h | h
    · have := he _ _ h
      omega
    · have := he _ _ h
      omega
  let T : ℕ → List ℕ := fun l => σ (μ l) (ν l)
  let G : ℕ → List ℕ → ℕ := fun l => g (μ l) (ν l)
  have hsuit : ∀ l, Suit (ν l) (T l) (G l) := fun l =>
    (hI (μ l)).2 _ (by rw [← hμ l]; exact heI _)
  have hTne : ∀ l, T l ≠ [] := fun l h => by
    have := (hsuit l).1 [] (nil_mem_Q _)
    rw [h, List.length_nil] at this
    omega
  let s : ℕ → List ℕ := fun l => Nat.rec [] (fun l a => a ++ T l) l
  have hs : ∀ l, s (l + 1) = s l ++ T l := fun _ => rfl
  have hsQ : ∀ l, s l ∈ Q (k (ν l)) := by
    intro l
    induction l with
    | zero => exact nil_mem_Q _
    | succ l ih => exact Q_mono (hk.monotone (hgap l)) ((hsuit l).2 _ ih)
  obtain ⟨f, hf⟩ := exists_branch T hTne s hs
  refine ⟨f, fun F hF => ?_⟩
  obtain ⟨m, -, hm⟩ := hPF F hF 0
  obtain ⟨l, hl⟩ : ∃ l, ν l = e m := by
    have := Nat.range_nth_of_infinite (p := (· ∈ range e)) hinf
    exact this.ge (mem_range_self m)
  have hμm : μ l = m := heinj ((hμ l).trans hl)
  have hsub : P m ⊆ node pick (s l ++ (T l).take (G l (s l))) := by
    rw [← hPe m]
    have h1 : ν l ∈ I m := by
      rw [hl]
      exact heI m
    refine (iInter₂_subset (ν l) h1).trans ?_
    have h2 := block_subset_node pick (T l) (G l) (hsQ l)
    simpa only [T, G, hμm] using h2
  have hbd := (hsuit l).1 _ (hsQ l)
  have hne : s l ++ (T l).take (G l (s l)) ≠ [] := by
    refine List.append_ne_nil_of_right_ne_nil _ fun h => ?_
    have := congrArg List.length h
    rw [List.length_take, List.length_nil] at this
    omega
  refine ⟨(s l ++ (T l).take (G l (s l))).length - 1, ?_⟩
  rw [← node_eq_play pick hne (f := f) ?_]
  · exact hm.mono hsub
  · intro i hi
    have hpre : s (l + 1) = (s l ++ (T l).take (G l (s l))) ++ (T l).drop (G l (s l)) := by
      rw [hs, List.append_assoc, List.take_append_drop]
    have h1 := hf (l + 1) i (by rw [hpre, List.length_append]; omega)
    rw [hpre, List.getD_append _ _ _ _ hi] at h1
    exact h1

/-- `S₁(𝒟_Ω, 𝒟_Ω)` excludes winning strategies of ONE. -/
theorem not_oneWins [TopologicalSpace X]
    (hS : SelectionS1 (omegaOpenDenseFamilies X) (omegaOpenDenseFamilies X)) :
    ¬ OneWinsG1 (omegaOpenDenseFamilies X) (omegaOpenDenseFamilies X) := by
  rintro ⟨σ, hσ, hwin⟩
  have : Nonempty X := by
    obtain ⟨U, hU, -⟩ := (hσ 0 finZeroElim).2 ∅ (by simp)
    obtain ⟨x, -⟩ := ((hσ 0 finZeroElim).1.1 U hU).2.1
    exact ⟨x⟩
  have hpick : ∀ (n : ℕ) (h : Fin n → Set X), ∃ U : ℕ → Set X,
      (∀ i, U i ∈ σ n h) ∧ range U ∈ omegaOpenDenseFamilies X := fun n h =>
    hS (fun _ => σ n h) fun _ => hσ n h
  choose pick hpσ hpD using hpick
  obtain ⟨f, hf⟩ := exists_play_hits hS hpD
  refine hwin (play pick f) (fun n => ?_) (mem_families ?_ fun F hF => ?_)
  · rw [play_eq]
    exact hpσ n _ _
  · rintro _ ⟨n, rfl⟩
    rw [play_eq]
    exact (hpD n _).1.1 _ (mem_range_self _)
  · obtain ⟨n, hn⟩ := hf F hF
    exact ⟨_, mem_range_self n, hn⟩

/-- **TBE-OP-2605**, refuted. -/
theorem op2605 : ¬ ScheepersOmegaOpenDenseSelectionWithOneStrategy := by
  rintro ⟨X, _, hS, hone⟩
  exact not_oneWins hS hone

end TopologyByExample.OpenProblems.Resolved.OmegaDenseGame
