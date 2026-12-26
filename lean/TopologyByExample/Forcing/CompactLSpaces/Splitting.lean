/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Tuples
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Splitting nodes

We describe finite sequences of nodes by functions on the natural numbers, and collect properties of
nodes which split: each node has extensions at all larger countable ordinals, and for each `e` there
is `e'` such that each node at an ordinal after `e'` has a companion at the same ordinal which
agrees with it up to `e` and on a given finite set, but differs from it at some ordinal up to `e'`.
From a sequence of nodes we obtain several sequences which agree with it on a finite set and up to a
fixed ordinal, and whose nodes are separated from each other by a finite set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel Runs SubOstaszewski PPointLimit TreePoset

local notation "Seqs" => finSeqs ZFSet.omega

/-- The nodes in `S` are coherent, extend to all larger ordinals, and split below bounds which
depend only on the ordinal up to which they are to agree. -/
structure IsSplittingNodes (V : Set ZFSet.{u}) [TransitiveModel V] (S : ZFSet.{u}) : Prop where
  mem : S ∈ V
  coherent : ∀ d ∈ aleph1In V, ∀ e ∈ d, ∀ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    ∀ x ∈ aleph1In V, x ∈ e ∨ x = e → Same S d n e k x
  extend : ∀ d ∈ aleph1In V, ∀ e ∈ d, ∀ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    ∀ x ∈ aleph1In V, x ∈ e ∨ x = e → Same S d k e n x
  split : ∀ e ∈ aleph1In V, ∃ e' ∈ aleph1In V, e ∈ e' ∧ ∀ d ∈ aleph1In V, e' ∈ d →
    ∀ n ∈ ZFSet.omega.{u}, ∀ a ∈ finSets V, ∃ k ∈ ZFSet.omega.{u},
      (∀ x ∈ aleph1In V, x ∈ e ∨ x = e → Same S d k d n x) ∧
      (∀ x ∈ a, x ∈ d ∨ x = d → Same S d k d n x) ∧
        ∃ x ∈ aleph1In V, (x ∈ e' ∨ x = e') ∧ ¬ Same S d k d n x

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {S a b d h f x β γ n k p d' d'' : ZFSet.{u}} {m m' N : ℕ} {r z s : ℕ → ℕ}

theorem Same.symm (h : Same S d n d' k x) : Same S d' k d n x := Iff.symm h

theorem Same.trans (h : Same S d n d' k x) (h' : Same S d' k d'' p x) : Same S d n d'' p x :=
  Iff.trans h h'

/-- Splitting of nodes is kept in extensions with the same `ω₁`. -/
theorem IsSplittingNodes.mono (h : IsSplittingNodes V S) (hVW : V ⊆ W)
    (h1 : aleph1In W = aleph1In V) : IsSplittingNodes W S where
  mem := hVW h.mem
  coherent := by rw [h1]; exact h.coherent
  extend := by rw [h1]; exact h.extend
  split := by rw [h1, finSets_congr h1]; exact h.split

/-! ### Sequences given by functions -/

/-- The sequence of length `m` with values `r i`. -/
@[expose] noncomputable def tup (m : ℕ) (r : ℕ → ℕ) : ZFSet.{u} :=
  ZFSet.pairSep (fun i n ↦ ∃ j < m, i = zfNat j ∧ n = zfNat (r j)) ZFSet.omega ZFSet.omega

theorem pair_mem_tup {i n : ZFSet.{u}} : ZFSet.pair i n ∈ tup m r ↔
    ∃ j < m, i = zfNat j ∧ n = zfNat (r j) := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨_, -, _, -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · obtain ⟨j, hj, rfl, rfl⟩ := h
    exact ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, rfl, j, hj, rfl, rfl⟩

theorem pair_zfNat_mem_tup {i : ℕ} {n : ZFSet.{u}} : ZFSet.pair (zfNat i) n ∈ tup m r ↔
    i < m ∧ n = zfNat (r i) := by
  rw [pair_mem_tup]
  refine ⟨?_, fun h ↦ ⟨i, h.1, rfl, h.2⟩⟩
  rintro ⟨j, hj, he, rfl⟩
  obtain rfl := zfNat_injective he
  exact ⟨hj, rfl⟩

theorem tup_mem (m : ℕ) (r : ℕ → ℕ) : tup.{u} m r ∈ Seqs := by
  refine mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m, fun z hz ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨i, -, n, -, rfl, j, hj, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hj, zfNat_mem_omega _⟩
  · obtain ⟨i, him, rfl⟩ := mem_zfNat_nat_iff.mp hi
    exact ⟨_, pair_zfNat_mem_tup.mpr ⟨him, rfl⟩, fun y hy ↦ (pair_zfNat_mem_tup.mp hy).2⟩

theorem exists_tup {t : ZFSet.{u}} (ht : t ∈ Seqs) : ∃ m r, t = tup m r := by
  obtain ⟨m, hm, hF⟩ := mem_finSeqs.mp ht
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have key (i : ℕ) : ∃ n : ℕ, i < m → ZFSet.pair (zfNat i) (zfNat n) ∈ t := by
    by_cases hi : i < m
    · obtain ⟨n, hn, -⟩ := hF.2 _ (zfNat_mem_iff.mpr hi)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hF.1 hn)).2
      exact ⟨n, fun _ ↦ hn⟩
    · exact ⟨0, fun h ↦ (hi h).elim⟩
  choose r hr using key
  refine ⟨m, r, ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩⟩
  · obtain ⟨i, hi, n, -, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hz)
    have hi' := hi
    obtain ⟨i, him, rfl⟩ := mem_zfNat_nat_iff.mp hi
    exact pair_zfNat_mem_tup.mpr ⟨him, (hF.2 _ hi').unique hz (hr i him)⟩
  · obtain ⟨_, -, _, -, rfl, j, hj, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hz
    exact hr j hj

theorem sameDom_tup : SameDom.{u} (tup m r) (tup m' z) ↔ m = m' := by
  constructor
  · intro h
    have key (i : ℕ) : i < m ↔ i < m' := by
      have := h (zfNat i) (zfNat_mem_omega i)
      simp only [pair_zfNat_mem_tup] at this
      exact ⟨fun hi ↦ (this.mp ⟨_, zfNat_mem_omega _, hi, rfl⟩).choose_spec.2.1,
        fun hi ↦ (this.mpr ⟨_, zfNat_mem_omega _, hi, rfl⟩).choose_spec.2.1⟩
    exact le_antisymm (not_lt.mp fun h' ↦ (lt_irrefl _ ((key m').mp h')))
      (not_lt.mp fun h' ↦ (lt_irrefl _ ((key m).mpr h')))
  · rintro rfl i -
    constructor <;> rintro ⟨_, -, h⟩ <;> obtain ⟨j, hj, rfl, rfl⟩ := pair_mem_tup.mp h <;>
      exact ⟨_, zfNat_mem_omega _, pair_mem_tup.mpr ⟨j, hj, rfl, rfl⟩⟩

/-- Statements about the entries of two sequences. -/
theorem forall_tup {Q : ZFSet.{u} → ZFSet.{u} → Prop} :
    (∀ i ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      ZFSet.pair i n ∈ tup m r → ZFSet.pair i k ∈ tup m z → Q n k) ↔
        ∀ i < m, Q (zfNat (r i)) (zfNat (z i)) := by
  constructor
  · exact fun h i hi ↦ h _ (zfNat_mem_omega i) _ (zfNat_mem_omega _) _ (zfNat_mem_omega _)
      (pair_zfNat_mem_tup.mpr ⟨hi, rfl⟩) (pair_zfNat_mem_tup.mpr ⟨hi, rfl⟩)
  · rintro h _ - _ - _ - h₁ h₂
    obtain ⟨i, hi, rfl, rfl⟩ := pair_mem_tup.mp h₁
    obtain ⟨-, rfl⟩ := pair_zfNat_mem_tup.mp h₂
    exact h i hi

theorem tr_lefts_tup (ho : ZFSet.pair d (ZFSet.pair (tup m r) a) ∈ objects V S b) :
    Tr (lefts V S b) (ZFSet.pair d (ZFSet.pair (tup m r) a)) h (tup m z) ↔ h ∈ aleph1In V ∧
      d ∈ h ∧ ∀ i < m, ∀ x ∈ a, Same S h (zfNat (z i)) d (zfNat (r i)) x := by
  rw [tr_lefts ho, sameDom_tup, forall_tup (Q := fun n k ↦ ∀ x ∈ a, Same S h k d n x)]
  exact ⟨fun ⟨h₁, _, h₂, _, h₃⟩ ↦ ⟨h₁, h₂, h₃⟩, fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, tup_mem _ _, h₂, rfl, h₃⟩⟩

theorem tr_rights_tup (ho : ZFSet.pair d (ZFSet.pair (tup m r) a) ∈ objects V S b) :
    Tr (rights V S b) (ZFSet.pair d (ZFSet.pair (tup m r) a)) β (tup m z) ↔ β ∈ aleph1In V ∧
      (β ∈ d ∨ β = d) ∧ ∀ i < m, ∀ x ∈ aleph1In V, x ∈ β ∨ x = β →
        Same S d (zfNat (r i)) β (zfNat (z i)) x := by
  rw [tr_rights ho, sameDom_tup, forall_tup (Q := fun n k ↦ ∀ x ∈ aleph1In V, x ∈ β ∨ x = β →
    Same S d n β k x)]
  exact ⟨fun ⟨h₁, _, h₂, _, h₃⟩ ↦ ⟨h₁, h₂, h₃⟩, fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, tup_mem _ _, h₂, rfl, h₃⟩⟩

/-- Related sequences have the same length. -/
theorem length_eq (ho : ZFSet.pair d (ZFSet.pair (tup m r) a) ∈ objects V S b) :
    (Tr (lefts V S b) (ZFSet.pair d (ZFSet.pair (tup m r) a)) h (tup m' z) → m = m') ∧
      (Tr (rights V S b) (ZFSet.pair d (ZFSet.pair (tup m r) a)) h (tup m' z) → m = m') :=
  ⟨fun h' ↦ sameDom_tup.mp ((tr_lefts ho).mp h').2.2.2.1,
    fun h' ↦ sameDom_tup.mp ((tr_rights ho).mp h').2.2.2.1⟩

theorem apart_tup : Apart V S b d (tup m r) ↔ ∀ i < m, ∀ j < m, i ≠ j → ∃ x ∈ aleph1In V,
    (x ∈ b ∨ x = b) ∧ ¬ Same S d (zfNat (r i)) d (zfNat (r j)) x := by
  constructor
  · exact fun h i hi j hj hij ↦ h _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) _
      (zfNat_mem_omega _) _ (zfNat_mem_omega _) (pair_zfNat_mem_tup.mpr ⟨hi, rfl⟩)
        (pair_zfNat_mem_tup.mpr ⟨hj, rfl⟩) fun h ↦ hij (zfNat_injective h)
  · rintro h _ - _ - _ - _ - h₁ h₂ hij
    obtain ⟨i, hi, rfl, rfl⟩ := pair_mem_tup.mp h₁
    obtain ⟨j, hj, rfl, rfl⟩ := pair_mem_tup.mp h₂
    exact h i hi j hj fun h ↦ hij (h ▸ rfl)

/-! ### Extensions and restrictions of sequences -/

namespace IsSplittingNodes

variable (hS : IsSplittingNodes V S)
include hS

/-- Sequences of nodes extend to larger ordinals. -/
theorem exists_lift (hγ : γ ∈ aleph1In V) (hh : h ∈ γ ∨ h = γ) (z : ℕ → ℕ) : ∃ z' : ℕ → ℕ, ∀ i,
    ∀ x ∈ aleph1In V, x ∈ h ∨ x = h → Same S γ (zfNat (z' i)) h (zfNat (z i)) x := by
  rcases hh with hh | rfl
  · have key i := hS.extend γ hγ h hh _ (zfNat_mem_omega (z i))
    have key i : ∃ k : ℕ, ∀ x ∈ aleph1In V, x ∈ h ∨ x = h →
        Same S γ (zfNat k) h (zfNat (z i)) x := by
      obtain ⟨k, hk, h⟩ := key i
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨k, h⟩
    choose z' hz' using key
    exact ⟨z', hz'⟩
  · exact ⟨z, fun _ _ _ _ ↦ Iff.rfl⟩

/-- Sequences of nodes have restrictions to smaller ordinals. -/
theorem exists_drop (hh : h ∈ aleph1In V) (hγ : γ ∈ h ∨ γ = h) (z : ℕ → ℕ) : ∃ z' : ℕ → ℕ, ∀ i,
    ∀ x ∈ aleph1In V, x ∈ γ ∨ x = γ → Same S h (zfNat (z i)) γ (zfNat (z' i)) x := by
  rcases hγ with hγ | rfl
  · have key i : ∃ k : ℕ, ∀ x ∈ aleph1In V, x ∈ γ ∨ x = γ →
        Same S h (zfNat (z i)) γ (zfNat k) x := by
      obtain ⟨k, hk, h⟩ := hS.coherent h hh γ hγ _ (zfNat_mem_omega (z i))
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨k, h⟩
    choose z' hz' using key
    exact ⟨z', hz'⟩
  · exact ⟨z, fun _ _ _ _ ↦ Iff.rfl⟩

/-- **Separated copies of a sequence.** There is a countable ordinal `e` such that for each sequence
`r` of `m` nodes at an ordinal `d` after `e`, which are separated up to `b`, and for each finite set
`a` there are `N` sequences of nodes at `d` which agree with `r` on `a` and up to `b` and whose
nodes are all separated from each other by a finite set of ordinals up to `e`. -/
theorem exists_spread (hb : b ∈ aleph1In V) (N : ℕ) : ∃ e ∈ aleph1In V, (b ∈ e ∨ b = e) ∧
    ∀ d ∈ aleph1In V, e ∈ d → ∀ (m : ℕ) (r : ℕ → ℕ), Apart V S b d (tup m r) →
      ∀ a ∈ finSets V, (∀ x ∈ a, x ∈ d ∨ x = d) → ∃ s : ℕ → ℕ → ℕ, ∃ g ∈ finSets V,
        (∀ x ∈ g, x ∈ e ∨ x = e) ∧ (∀ j < N, ∀ i, (∀ x ∈ aleph1In V, x ∈ b ∨ x = b →
          Same S d (zfNat (s j i)) d (zfNat (r i)) x) ∧
            ∀ x ∈ a, Same S d (zfNat (s j i)) d (zfNat (r i)) x) ∧
        ∀ j < N, ∀ j' < N, ∀ i < m, ∀ i' < m, (j, i) ≠ (j', i') →
          ∃ x ∈ g, ¬ Same S d (zfNat (s j i)) d (zfNat (s j' i')) x := by
  have ho := isOrdinal_aleph1In (M := V)
  choose! u hu heu hsp using hS.split
  let ε (j : ℕ) : ZFSet.{u} := u^[j] b
  have hεs (j) : ε (j + 1) = u (ε j) := Function.iterate_succ_apply' _ _ _
  have hε (j) : ε j ∈ aleph1In V := by
    induction j with
    | zero => exact hb
    | succ j ih => rw [hεs]; exact hu _ ih
  have hlt (j) : ε j ∈ ε (j + 1) := by rw [hεs]; exact heu _ (hε j)
  have hmono : Monotone ε := monotone_nat_of_le_succ fun j ↦ (ho.mem (hε _)).isTransitive _ (hlt j)
  have hle {j k} (hjk : j ≤ k) {x} (hx : x ∈ ε j ∨ x = ε j) : x ∈ ε k ∨ x = ε k := by
    rcases hx with hx | rfl
    · exact .inl (hmono hjk hx)
    · rcases hjk.lt_or_eq with h | rfl
      exacts [.inl (hmono (Nat.succ_le_of_lt h) (hlt j)), .inr rfl]
  refine ⟨ε N, hε N, hle (Nat.zero_le N) (.inr rfl), fun d hd hed m r hr a ha had ↦ ?_⟩
  have hεd {j} (hj : j ≤ N) : ε j ∈ d := by
    rcases hle hj (.inr rfl) with h | h
    exacts [(ho.mem hd).isTransitive.mem_trans h hed, h ▸ hed]
  have key (j i : ℕ) : ∃ k : ℕ, j < N → (∀ x ∈ aleph1In V, x ∈ ε j ∨ x = ε j →
      Same S d (zfNat k) d (zfNat (r i)) x) ∧ (∀ x ∈ a, Same S d (zfNat k) d (zfNat (r i)) x) ∧
        ∃ x ∈ aleph1In V, (x ∈ ε (j + 1) ∨ x = ε (j + 1)) ∧
          ¬ Same S d (zfNat k) d (zfNat (r i)) x := by
    by_cases hj : j < N
    · obtain ⟨k, hk, h₁, h₂, h₃⟩ := hsp _ (hε j) d hd (hεs j ▸ hεd (Nat.succ_le_of_lt hj)) _
        (zfNat_mem_omega (r i)) a ha
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨k, fun _ ↦ ⟨h₁, fun x hx ↦ h₂ x hx (had x hx), (hεs j).symm ▸ h₃⟩⟩
    · exact ⟨0, fun h ↦ (hj h).elim⟩
  choose s hs using key
  -- a separating ordinal for each two nodes
  have hdiff {j k i} (hjk : j < k) (hk : k < N) : ∃ x ∈ aleph1In V, (x ∈ ε N ∨ x = ε N) ∧
      ¬ Same S d (zfNat (s j i)) d (zfNat (s k i)) x := by
    obtain ⟨x, hx, hxe, h⟩ := (hs j i (hjk.trans hk)).2.2
    exact ⟨x, hx, hle (hjk.trans hk) hxe, fun h' ↦ h (h'.trans ((hs k i hk).1 x hx
      (hle (Nat.succ_le_of_lt hjk) hxe)))⟩
  have hsep (q : (ℕ × ℕ) × ℕ × ℕ) : ∃ x ∈ aleph1In V, (x ∈ ε N ∨ x = ε N) ∧ (q.1.1 < N →
      q.2.1 < N → q.1.2 < m → q.2.2 < m → q.1 ≠ q.2 →
        ¬ Same S d (zfNat (s q.1.1 q.1.2)) d (zfNat (s q.2.1 q.2.2)) x) := by
    obtain ⟨⟨j, i⟩, j', i'⟩ := q
    by_cases hq : j < N ∧ j' < N ∧ i < m ∧ i' < m ∧ (j, i) ≠ (j', i')
    · obtain ⟨hj, hj', hi, hi', hne⟩ := hq
      by_cases hii : i = i'
      · subst hii
        rcases lt_trichotomy j j' with h | rfl | h
        · obtain ⟨x, hx, hxe, h⟩ := hdiff (i := i) h hj'
          exact ⟨x, hx, hxe, fun _ _ _ _ _ ↦ h⟩
        · exact (hne rfl).elim
        · obtain ⟨x, hx, hxe, h⟩ := hdiff (i := i) h hj
          exact ⟨x, hx, hxe, fun _ _ _ _ _ h' ↦ h h'.symm⟩
      · obtain ⟨x, hx, hxb, h⟩ := apart_tup.mp hr i hi i' hi' hii
        exact ⟨x, hx, hle (Nat.zero_le N) hxb, fun _ _ _ _ _ h' ↦ h (((hs j i hj).1 x hx
          (hle (Nat.zero_le j) hxb)).symm.trans (h'.trans ((hs j' i' hj').1 x hx
            (hle (Nat.zero_le j') hxb))))⟩
    · exact ⟨ε N, hε N, .inr rfl, fun h₁ h₂ h₃ h₄ h₅ ↦ (hq ⟨h₁, h₂, h₃, h₄, h₅⟩).elim⟩
  choose g hg1 hge hg using hsep
  have hfin : (g '' (((Set.Iio N) ×ˢ (Set.Iio m)) ×ˢ ((Set.Iio N) ×ˢ (Set.Iio m)))).Finite :=
    ((((Set.finite_Iio N).prod (Set.finite_Iio m)).prod
      ((Set.finite_Iio N).prod (Set.finite_Iio m)))).image g
  obtain ⟨g', hg', -, hgg⟩ := CohenSymmetry.realise_finite (M := V) hfin (by
    rintro _ ⟨q, -, rfl⟩
    exact TransitiveModel.trans aleph1In_mem (hg1 q))
  refine ⟨s, g', mem_finSets.mpr ⟨fun x hx ↦ ?_, hfin.subset fun x hx ↦ (hgg x).mp hx⟩,
    fun x hx ↦ ?_, fun j hj i ↦ ⟨fun x hx hxb ↦ (hs j i hj).1 x hx (hle (Nat.zero_le j) hxb),
      (hs j i hj).2.1⟩, fun j hj j' hj' i hi i' hi' hne ↦ ⟨g ((j, i), j', i'), (hgg _).mpr
        ⟨((j, i), j', i'), ⟨⟨hj, hi⟩, hj', hi'⟩, rfl⟩, hg _ hj hj' hi hi' hne⟩⟩
  · obtain ⟨q, -, rfl⟩ := (hgg x).mp hx
    exact hg1 q
  · obtain ⟨q, -, rfl⟩ := (hgg x).mp hx
    exact hge q

end IsSplittingNodes

/-- There are countable ordinals after a given one outside a countable set. -/
theorem exists_above {Q : ZFSet.{u}} (hQ : Q ∈ V) (hQc : IsCountableIn V Q)
    (hγ : γ ∈ aleph1In V) : ∃ h ∈ aleph1In V, γ ∈ h ∧ h ∉ Q := by
  obtain ⟨θ, K, hK, hl⟩ := exists_model_list (V := V) [Q, γ] (by
    simp [hQ, TransitiveModel.trans aleph1In_mem hγ])
  refine ⟨_, hK.height_mem, mem_height (hl γ (by simp)) hγ, fun h ↦ ?_⟩
  exact ZFSet.mem_irrefl _ (mem_height (hK.countable_subset (hl Q (by simp)) hQc h) hK.height_mem)

end TopologyByExample.Forcing.CompactLSpaces
