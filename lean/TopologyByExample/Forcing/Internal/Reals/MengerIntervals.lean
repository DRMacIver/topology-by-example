/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerOften
import TopologyByExample.Forcing.CantorSpace.Basic
import TopologyByExample.Forcing.BorelConjecture.CodedFunctions

/-!
# A finite interval argument for Menger subspaces

For a given point and an infinite set `b`, choose successive intervals. An interval
starting at `n` ends at a bound `l` sufficient to cover the point in every row up
to some member of `b` between `n` and `l`. We separate successive intervals so
widely that no interval of the prescribed form `[i, f i]` meets two of them.

In particular, among the first `k + 1` some interval avoids any specified `k`
intervals of the prescribed form. This holds already for a single finite prefix
of the point, chosen before those `k` intervals are specified.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Menger

open TransitiveModel Cylinders BorelIn

private theorem intervals (k : ℕ) (l f : ℕ → ℕ) (hl : ∀ n, n ≤ l n) :
    ∃ d : ℕ, ∀ c : ℕ → ℕ, ∃ n ≥ k, l n ≤ d ∧ ∀ i < k, c i ≤ l n → f (c i) < n := by
  let step (n : ℕ) := max (l n) ((Finset.range (l n + 1)).sup f) + 1
  let a (j : ℕ) := step^[j] k
  have hs (j : ℕ) : a (j + 1) = step (a j) := Function.iterate_succ_apply' _ _ _
  have hstep (j) : l (a j) < a (j + 1) := by rw [hs]; exact Nat.lt_succ_of_le (le_max_left _ _)
  have hsep (j i) (hi : i ≤ l (a j)) : f i < a (j + 1) := by
    rw [hs]
    exact Nat.lt_succ_of_le ((Finset.le_sup (f := f) (Finset.mem_range.mpr
      (Nat.lt_succ_of_le hi))).trans (le_max_right _ _))
  have hmono : StrictMono a := strictMono_nat_of_lt_succ fun j ↦ (hl _).trans_lt (hstep j)
  refine ⟨a (k + 1), fun c ↦ ?_⟩
  by_contra! h
  have hex (j : Fin (k + 1)) : ∃ i : Fin k, c i ≤ l (a j) ∧ a j ≤ f (c i) := by
    have hk : k ≤ a j := hmono.monotone (Nat.zero_le _)
    obtain ⟨i, hi, hi', hi''⟩ := h (a j) hk
      ((hstep j).le.trans (hmono.monotone j.isLt))
    exact ⟨⟨i, hi⟩, hi', hi''⟩
  choose g hg hg' using hex
  have hne {i j : Fin (k + 1)} (hij : i < j) : g i ≠ g j := by
    intro he
    have hlt := (hsep i _ (hg i)).trans_le (hmono.monotone hij)
    rw [he] at hlt
    exact (hg' j).not_gt hlt
  have hinj : Function.Injective g := fun i j he ↦ le_antisymm
    (le_of_not_gt fun h ↦ hne h he.symm) (le_of_not_gt fun h ↦ hne h he)
  have hbad := Fintype.card_le_of_injective g hinj
  simp only [Fintype.card_fin] at hbad
  omega

/-- The interval contains a member `t` of `b` and its upper endpoint suffices for
all rows up to `t`. The point may also be a finite prefix. -/
@[expose] def Span (b U x n l : ZFSet.{u}) : Prop :=
  ∃ t ∈ b, n ⊆ t ∧ t ⊆ l ∧ ∀ i ∈ ZFSet.omega, i ⊆ t → Hits U x i l

/-- The prefix `s` witnesses a suitable interval starting at or beyond `k`, even
after excluding the intervals with the first `k` starting points in any sequence. -/
@[expose] def Prepared (M : Set ZFSet.{u}) [TransitiveModel M] (b U f k s : ZFSet.{u}) : Prop :=
  ∀ c ∈ omegaFunsIn M, ∃ n ∈ ZFSet.omega, k ⊆ n ∧ ∃ l ∈ ZFSet.omega,
    l ⊆ dom s ∧ Span b U s n l ∧ ∀ i ∈ k, apply c i ⊆ l → apply f (apply c i) ∈ n

variable {M : Set ZFSet.{u}} [TransitiveModel M] {b U X x s f n l : ZFSet.{u}}

/-- A finite prefix witnessing the span suffices for each of its extensions. -/
theorem Span.mono (h : Span b U s n l) (hs : s ⊆ x) : Span b U x n l := by
  obtain ⟨t, ht, hnt, htl, h⟩ := h
  refine ⟨t, ht, hnt, htl, fun i hi hit ↦ ?_⟩
  obtain ⟨r, hr, hru, hrs, hrl⟩ := h i hi hit
  exact ⟨r, hr, hru, hrs.trans hs, hrl⟩

private theorem Span.restrict (h : Span b U x n l) {d : ZFSet.{u}} (hl : l ⊆ d) :
    Span b U (Forcing.restrict x d) n l := by
  obtain ⟨t, ht, hnt, htl, h⟩ := h
  refine ⟨t, ht, hnt, htl, fun i hi hit ↦ ?_⟩
  obtain ⟨r, hr, hru, hrx, hrl⟩ := h i hi hit
  refine ⟨r, hr, hru, fun z hz ↦ ?_, hrl⟩
  obtain ⟨m, -, hrf⟩ := mem_finSeqs.mp hr
  obtain ⟨a, -, v, -, rfl⟩ := ZFSet.mem_prod.mp (hrf.1 hz)
  exact pair_mem_restrict.mpr ⟨hrx hz, hl (hrl (mem_dom.mpr ⟨v, hz⟩))⟩

private theorem exists_span (hb : IsInfiniteSubOmega b) (hc : Cylinders.Covers X U) (hx : x ∈ X)
    (n : ℕ) : ∃ l : ℕ, n ≤ l ∧ Span b U x (zfNat n) (zfNat l) := by
  obtain ⟨t, ht, hnt⟩ := hb.2 _ (zfNat_mem_omega n)
  obtain ⟨t, rfl⟩ := mem_omega_iff.mp (hb.1 ht)
  have h (i : ℕ) : ∃ k : ℕ, Hits U x (zfNat i) (zfNat k) := by
    obtain ⟨s, hs, hp, hsx⟩ := hc _ (zfNat_mem_omega i) x hx
    obtain ⟨k, hk⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs hs))
    exact ⟨k, s, hs, hp, hsx, fun _ hi ↦ hk ▸ hi⟩
  choose k hk using h
  let l := max t ((Finset.range (t + 1)).sup k)
  have htl : t ≤ l := le_max_left _ _
  have hnt' := (zfNat_mem_iff.mp hnt).le
  refine ⟨l, hnt'.trans htl, _, ht, zfNat_subset_iff.mpr hnt', zfNat_subset_iff.mpr htl,
    fun i hi hit ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨s, hs, hp, hsx, hsk⟩ := hk i
  have hkl : k i ≤ l := (Finset.le_sup (f := k) (Finset.mem_range.mpr
    (Nat.lt_succ_of_le (zfNat_subset_iff.mp hit)))).trans (le_max_right _ _)
  exact ⟨s, hs, hp, hsx, hsk.trans (zfNat_subset_iff.mpr hkl)⟩

/-- Every point of a covered subspace has a prefix prepared for any given row. -/
theorem exists_prepared (hb : IsInfiniteSubOmega b) (hc : Cylinders.Covers X U)
    (hX : X ⊆ cantorRealsIn M) (hx : x ∈ X) (hf : f ∈ omegaFunsIn M)
    {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) :
    ∃ s ∈ rndBinSeqs, Prepared M b U f k s ∧ s ⊆ x := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨f, rfl, -⟩ := exists_code_in hf
  choose l hl hl' using exists_span hb hc hx
  obtain ⟨d, hd⟩ := intervals k l f hl
  have hxf := (mem_cantorRealsIn.mp (hX hx)).2
  refine ⟨_, restrict_mem_rndBinSeqs_of_cantor hxf d, fun c hc ↦ ?_,
    fun _ hz ↦ (mem_restrict.mp hz).1⟩
  obtain ⟨c, rfl, -⟩ := exists_code_in hc
  obtain ⟨n, hkn, hld, hmiss⟩ := hd c
  have he := dom_eq_of_isFunc
    (isFunc_restrict_of_subset hxf (isOrdinal_omega.isTransitive _ (zfNat_mem_omega d)))
  have hld' := zfNat_subset_iff.{u}.mpr hld
  refine ⟨_, zfNat_mem_omega n, zfNat_subset_iff.mpr hkn, _, zfNat_mem_omega (l n),
    he.symm ▸ hld', (hl' n).restrict hld', fun i hi ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hk hi)
  rw [apply_code, apply_code, zfNat_subset_iff, zfNat_mem_iff]
  exact hmiss i (zfNat_mem_iff.mp hi)

end TopologyByExample.Forcing.Internal.Menger
