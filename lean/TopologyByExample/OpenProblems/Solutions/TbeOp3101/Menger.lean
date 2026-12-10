/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Solutions.TbeOp3101.MichaelSpace

/-!
# Productively Lindelöf spaces of cardinality at most `ℵ₁` are Menger

The main result, `menger_of_productivelyLindelof_of_mk_le_aleph_one`, says that a productively
Lindelöf space `X` of cardinality at most `ℵ₁` is Menger. No separation axiom is used.

Suppose the open covers `𝒰 n` witness that `X` is not Menger. Since `X` is Lindelöf, each `𝒰 n`
has a countable subcover `U n 0, U n 1, …`; let `h x n` be the least `k` with `x ∈ U n k`. The
failure of the Menger property says that no `g : ℕ → ℕ` bounds every `h x` at some coordinate:
for every `g` some `x` has `g n < h x n` for all `n`. Order `X` by an injection into the initial
ordinal of `ℵ₁`, so that every initial segment is countable, and choose for each `x` a function
`s x` eventually above `h x'` for all `x'` up to `x`. The family `S` of the `s x` meets each
pointwise bounded set in a countable set, so the Michael-type space over `S` is Lindelöf
(`MichaelSpace.lindelofSpace`). In the product of `X` with that space, the set of pairs `(x, y)`
with `y n ≤ h x n` for all `n` is closed and projects onto the isolated points of `S`; hence `S` is
countable. But a countable `S` is eventually dominated by a single function, against the choice of
`h`.

The result is Corollary 8 of F. D. Tall, "Productively Lindelöf spaces may all be D", Canad. Math.
Bull. 56 (2013) 203–212 (numbering and statement read in the arXiv version, arXiv:1104.2794v1),
whose proof goes through a theorem of Alas, Aurichi, Junqueira and Tall on spaces of countable
type. The argument formalized here is a different, direct one. It was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) and checked by the agents and by Lean; the Michael-type space
resembles the one in Tall's proof of his Lemma 1. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Cardinal
open TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3101

/-- Countably many functions `ℕ → ℕ` are eventually bounded by a single function. -/
theorem exists_eventuallyLE_of_countable {F : Set (ℕ → ℕ)} (hF : F.Countable) :
    ∃ g : ℕ → ℕ, ∀ f ∈ F, f ≤ᶠ[atTop] g := by
  obtain ⟨φ, hφ⟩ := (hF.insert 0).exists_eq_range (insert_nonempty _ _)
  refine ⟨fun n => ∑ j ∈ Finset.range (n + 1), φ j n, fun f hf => ?_⟩
  obtain ⟨i, rfl⟩ : f ∈ range φ := hφ ▸ mem_insert_of_mem _ hf
  filter_upwards [eventually_ge_atTop i] with n hn
  exact Finset.single_le_sum (f := fun j => φ j n) (fun _ _ => Nat.zero_le _)
    (Finset.mem_range.2 (Nat.lt_succ_of_le hn))

/-- A Lindelöf set all of whose points are isolated is countable. -/
theorem countable_of_isLindelof_of_isOpen_singleton {Y : Type*} [TopologicalSpace Y]
    {A : Set Y} (hA : IsLindelof A) (h : ∀ y ∈ A, IsOpen ({y} : Set Y)) : A.Countable := by
  obtain ⟨r, hr, hAr⟩ := hA.elim_countable_subcover (fun y : A => ({y.val} : Set Y))
    (fun y => h y.val y.property) (fun y hy => mem_iUnion.2 ⟨⟨y, hy⟩, rfl⟩)
  refine (hr.image Subtype.val).mono fun y hy => ?_
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 (hAr hy)
  exact ⟨j, hj, (mem_singleton_iff.1 hyj).symm⟩

/-- A productively Lindelöf space is Lindelöf. -/
theorem lindelofSpace_of_isProductivelyLindelof {X : Type} [TopologicalSpace X]
    (hX : IsProductivelyLindelof X) : LindelofSpace X := by
  have := hX PUnit inferInstance
  refine ⟨?_⟩
  have h := (isLindelof_univ (X := X × PUnit)).image continuous_fst
  rwa [image_univ_of_surjective Prod.fst_surjective] at h

/-- An open cover of a Lindelöf space has a subcover indexed by `ℕ`. -/
theorem exists_seq_subcover {X : Type*} [TopologicalSpace X] [LindelofSpace X]
    {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰) :
    ∃ U : ℕ → Set X, (∀ k, U k ∈ 𝒰) ∧ ∀ x, ∃ k, x ∈ U k := by
  obtain ⟨r, hr, hcov⟩ := isLindelof_univ.elim_countable_subcover (fun u : 𝒰 => (u : Set X))
    (fun u => h𝒰.isOpen u u.property) fun x _ => by
      obtain ⟨u, hu, hx⟩ := h𝒰.covers x
      exact mem_iUnion.2 ⟨⟨u, hu⟩, hx⟩
  obtain ⟨u₀, hu₀⟩ := h𝒰.nonempty
  obtain ⟨U, hU⟩ := ((hr.image Subtype.val).insert u₀).exists_eq_range (insert_nonempty _ _)
  refine ⟨U, fun k => ?_, fun x => ?_⟩
  · have hk : U k ∈ insert u₀ (Subtype.val '' r) := hU ▸ mem_range_self k
    rcases hk with hk | ⟨u, -, hu⟩
    · exact hk ▸ hu₀
    · exact hu ▸ u.property
  · obtain ⟨u, hu, hx⟩ := mem_iUnion₂.1 (hcov (mem_univ x))
    obtain ⟨k, hk⟩ : (u : Set X) ∈ range U := hU ▸ mem_insert_of_mem _ ⟨u, hu, rfl⟩
    exact ⟨k, hk ▸ hx⟩

/-- Every productively Lindelöf space of cardinality at most `ℵ₁` is Menger. -/
theorem menger_of_productivelyLindelof_of_mk_le_aleph_one {X : Type} [TopologicalSpace X]
    (hX : IsProductivelyLindelof X) (hcard : #X ≤ ℵ₁) : IsMengerSpace X := by
  classical
  have := lindelofSpace_of_isProductivelyLindelof hX
  intro 𝒰 h𝒰
  by_contra hno
  choose U hU𝒰 hUcov using fun n => exists_seq_subcover (h𝒰 n)
  -- `h x n` is the first index of a member of the subcover `U n` containing `x`
  let h : X → ℕ → ℕ := fun x n => Nat.find (hUcov n x)
  have hmem : ∀ x n, x ∈ U n (h x n) := fun x n => Nat.find_spec (hUcov n x)
  have hopen : ∀ n k, IsOpen {x | h x n ≤ k} := by
    intro n k
    have heq : {x | h x n ≤ k} = ⋃ j ∈ Iic k, U n j := by
      ext x
      simp only [mem_ofPred_eq, h, Nat.find_le_iff, mem_iUnion, mem_Iic, exists_prop]
    rw [heq]
    exact isOpen_biUnion fun j _ => (h𝒰 n).isOpen _ (hU𝒰 n j)
  -- the failure of the Menger property
  have key : ∀ g : ℕ → ℕ, ∃ x, ∀ n, g n < h x n := by
    intro g
    by_contra hg
    push Not at hg
    apply hno
    refine ⟨fun n => U n '' Iic (g n),
      fun n => ⟨(finite_Iic _).image _, image_subset_iff.2 fun j _ => hU𝒰 n j⟩, ?_⟩
    refine ⟨⟨⟨U 0 0, mem_iUnion.2 ⟨0, 0, Nat.zero_le _, rfl⟩⟩, fun x => ?_, fun huniv => ?_⟩, ?_⟩
    · obtain ⟨n, hn⟩ := hg x
      exact ⟨U n (h x n), mem_iUnion.2 ⟨n, h x n, hn, rfl⟩, hmem x n⟩
    · obtain ⟨n, j, -, hj⟩ := mem_iUnion.1 huniv
      exact (h𝒰 n).not_univ (hj ▸ hU𝒰 n j)
    · intro V hV
      obtain ⟨n, j, -, rfl⟩ := mem_iUnion.1 hV
      exact (h𝒰 n).isOpen _ (hU𝒰 n j)
  -- an order on `X` with countable initial segments
  obtain ⟨e⟩ : Nonempty (X ↪ (ℵ₁ : Cardinal.{0}).ord.ToType) := by
    rw [← Cardinal.le_def]
    simpa using hcard
  have hIio : ∀ x, {x' | e x' < e x}.Countable := by
    intro x
    have hc : (Iio (e x)).Countable := by
      rw [← le_aleph0_iff_set_countable, ← lt_aleph_one_iff]
      simpa using Cardinal.mk_Iio_lt (e x) (by simp)
    exact hc.preimage e.injective
  have hIic : ∀ x, {x' | e x' ≤ e x}.Countable := by
    intro x
    refine ((hIio x).insert x).mono fun x' hx' => ?_
    rcases (show e x' ≤ e x from hx').lt_or_eq with hlt | heq
    · exact mem_insert_of_mem _ hlt
    · exact mem_insert_iff.2 (Or.inl (e.injective heq))
  have hdom : ∀ x, ∃ σ : ℕ → ℕ, ∀ x', e x' ≤ e x → h x' ≤ᶠ[atTop] σ := by
    intro x
    obtain ⟨σ, hσ⟩ := exists_eventuallyLE_of_countable ((hIic x).image h)
    exact ⟨σ, fun x' hx' => hσ _ ⟨x', hx', rfl⟩⟩
  choose s hs using hdom
  -- only countably many `s x` lie below a given function
  have hS : ∀ g : ℕ → ℕ, {σ ∈ range s | ∀ n, σ n ≤ g n}.Countable := by
    intro g
    obtain ⟨x₀, hx₀⟩ := key g
    refine ((hIio x₀).image s).mono ?_
    rintro _ ⟨⟨x, rfl⟩, hxg⟩
    refine ⟨x, ?_, rfl⟩
    by_contra hlt
    obtain ⟨n, hn⟩ := (hs x x₀ (not_lt.1 hlt)).exists
    exact lt_irrefl _ ((hn.trans (hxg n)).trans_lt (hx₀ n))
  have := MichaelSpace.lindelofSpace hS
  have : LindelofSpace (X × MichaelSpace (range s)) := hX _ inferInstance
  let E : Set (X × MichaelSpace (range s)) := {p | ∀ n, p.2.val n ≤ (h p.1 n : ℕ∞)}
  have hE : IsClosed E := by
    have heq : Eᶜ = ⋃ n, ⋃ k : ℕ,
        {x | h x n ≤ k} ×ˢ {y : MichaelSpace (range s) | (k : ℕ∞) < y.val n} := by
      ext ⟨x, y⟩
      simp only [E, mem_compl_iff, mem_ofPred_eq, not_forall, not_le, mem_iUnion, mem_prod]
      constructor
      · rintro ⟨n, hn⟩
        exact ⟨n, h x n, le_rfl, hn⟩
      · rintro ⟨n, k, hk, hlt⟩
        exact ⟨n, lt_of_le_of_lt (by exact_mod_cast hk) hlt⟩
    rw [← isOpen_compl_iff, heq]
    exact isOpen_iUnion fun n => isOpen_iUnion fun k => (hopen n k).prod
      (isOpen_lt continuous_const ((continuous_apply n).comp MichaelSpace.continuous_val))
  have hA : (Prod.snd '' E).Countable := by
    refine countable_of_isLindelof_of_isOpen_singleton (hE.isLindelof.image continuous_snd) ?_
    rintro _ ⟨⟨x, y⟩, hxy, rfl⟩
    refine MichaelSpace.isOpen_singleton ?_
    rcases y.val_mem with ⟨n, hn⟩ | hy
    · have := hxy n
      simp only [hn, top_le_iff] at this
      exact absurd this (ENat.natCast_ne_top _)
    · exact hy
  -- hence `range s` is countable
  have hcinj : Function.Injective fun (σ : ℕ → ℕ) (n : ℕ) => (σ n : ℕ∞) := by
    intro σ τ hστ
    funext n
    simpa using congrFun hστ n
  have hScount : (range s).Countable := by
    refine ((hA.image MichaelSpace.val).preimage hcinj).mono ?_
    rintro σ hσ
    obtain ⟨x, hx⟩ := key σ
    refine ⟨MichaelSpace.mk (fun n => (σ n : ℕ∞)) (Or.inr ⟨σ, hσ, rfl⟩),
      ⟨⟨x, MichaelSpace.mk (fun n => (σ n : ℕ∞)) (Or.inr ⟨σ, hσ, rfl⟩)⟩, fun n => ?_, rfl⟩, rfl⟩
    change ((σ n : ℕ) : ℕ∞) ≤ (h x n : ℕ∞)
    exact_mod_cast (hx n).le
  obtain ⟨g, hg⟩ := exists_eventuallyLE_of_countable hScount
  obtain ⟨x, hx⟩ := key g
  obtain ⟨n, hn⟩ := ((hs x x le_rfl).trans (hg _ (mem_range_self x))).exists
  exact lt_irrefl _ (hn.trans_lt (hx n))

end TopologyByExample.OpenProblems.Solutions.TbeOp3101
