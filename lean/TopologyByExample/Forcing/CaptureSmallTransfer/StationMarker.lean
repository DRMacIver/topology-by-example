/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmallTransfer.LabelProjection
public import TopologyByExample.Forcing.CaptureSmallTransfer.CoeffTransfer
public import TopologyByExample.Forcing.CaptureSmallTransfer.Splitting
public import TopologyByExample.Forcing.CaptureSmall.StationTransfer
public import TopologyByExample.Forcing.CaptureSmall.Origin
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
import Mathlib.Tactic.Linarith

/-!
# Stationary marker transfer and `SplittingNumberEqAleph1In`

We connect the stationary sign-transfer theorems of
`CaptureSmall.{StationTransfer,StationSigns,Origin}` to the abstract
`SignBalanced` and `SplitsInfinite` invariants in `Splitting.lean`,
and deduce `SplittingNumberEqAleph1In`:

1. `chart_transfers_tail_bound`: a `Station.Chart` transfers both the
   `Probe` degree/cost/budget bounds and any eventual upper bound on
   evaluations at `signs Z v t` to the projected series at `signs Z u t`.
2. `chart_reflects_no_neg_tail`: contrapositive form preserving the
   absence of a strictly negative tail bound across a single guide step.
3. `origin_rows_graded_at`: unpacks `Origin.Rows` at any row
   `δ ∈ aleph1In V`.
4. `signBalanced_of_transfer`: transfers `SignBalanced` from an earlier
   cut to a later cut along any transfer operator preserving `PolyBound`
   and reflecting negative tail bounds (covering both successor steps
   and countable/uncountable limits).
5. `signBalanced_of_wf_chain`: well-founded ordinal induction propagating
   `SignBalanced` up an iteration from the initial stage.
6. `splittingNumberEqAleph1In_of_signBalanced_family`: deduces
   `SplittingNumberEqAleph1In M` from an `aleph1In M`-indexed family of
   `SignBalanced` sign assignments covering all infinite subsets of `ω`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open TransitiveModel PartitionForcing Capture.Trace Filter Topology
open CaptureSmall CaptureSmall.Germ CaptureSmall.Levels CaptureSmall.Walsh
open CaptureSmall.Program CaptureSmall.Language CaptureSmall.Station

section ChartTransfer

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}
  {W f b u v t δ Z e : ZFSet.{u}}
  {F : ZFSet.{u} → ℕ → ℕ → Series ℕ} {d : ℕ} {C L : ℝ}
  {p : Station V S X B}

/-- Across a `Station.Chart`, both the `Probe` bounds (degree, cost, finite column
budget) and any eventual upper bound `≤ L` on evaluations transfer to `signs Z u t`. -/
theorem chart_transfers_tail_bound (h : p.Chart v f b u F)
    (ht : t ∈ S) (hc : p.Clear W) (hv : Basis S B W v)
    (hg : p.Good δ W Z) (ha : p.Available δ f) (ha' : p.Available δ v)
    (hw : ∀ n, ∀ᶠ i in p.filter, Weight (F t i n) d C)
    (hL : ∀ s : Finset ℕ, ∀ᶠ i in p.filter, ∀ m, ∑ n ∈ s, |F t i n m| ≤ L)
    (he : ∀ n, ∃ e_n, p.Known δ e_n ∧
      ∀ i, series e_n (joinArg t i) = residual p.ultra F (replace F b u) t i n)
    {M : ℝ} (hupper : ∀ n, ∀ᶠ i in p.filter, value (F t i n) (signs Z v t) ≤ M) :
    (∃ g : Probe ℕ, g.tests = projected p.ultra F (replace F b u) t ∧
      g.degree = d ∧ g.cost = C ∧ g.budget = L) ∧
    ∀ n, value (projected p.ultra F (replace F b u) t n) (signs Z u t) ≤ M := by
  refine ⟨h.transfer ht hw hL, fun n ↦ ?_⟩
  obtain ⟨e_n, hke, hre⟩ := he n
  exact h.upper ht hc hv hg ha ha' (hw n) hke hre (hupper n)

/-- Contrapositive form: if the projected sequence at `signs Z u t` has no tail
bounded above by `-ε`, then the input sequence at `signs Z v t` cannot be forced
eventually below `-ε` on a tail. -/
theorem chart_reflects_no_neg_tail (h : p.Chart v f b u F)
    (ht : t ∈ S) (hc : p.Clear W) (hv : Basis S B W v)
    (hg : p.Good δ W Z) (ha : p.Available δ f) (ha' : p.Available δ v)
    (hw : ∀ n, ∀ᶠ i in p.filter, Weight (F t i n) d C)
    (he : ∀ n, ∃ e_n, p.Known δ e_n ∧
      ∀ i, series e_n (joinArg t i) = residual p.ultra F (replace F b u) t i n)
    {ε : ℝ} {N₀ : ℕ}
    (hgood : ∃ n ≥ N₀, -(ε) < value (projected p.ultra F (replace F b u) t n) (signs Z u t)) :
    ∃ n ≥ N₀, ¬ (∀ᶠ i in p.filter, value (F t i n) (signs Z v t) ≤ -(ε)) := by
  obtain ⟨n, hn, hgt⟩ := hgood
  obtain ⟨e_n, hke, hre⟩ := he n
  refine ⟨n, hn, fun hle ↦ ?_⟩
  exact not_lt_of_ge (h.upper ht hc hv hg ha ha' (hw n) hke hre hle) hgt

/-- Unpack an `Origin.Rows` witness at any countable ordinal row `δ`. -/
theorem origin_rows_graded_at {S B r Z δ : ZFSet.{u}}
    (h : Origin.Rows V S B r Z) (hδ : δ ∈ aleph1In V) :
    Check.Graded S B (early B r δ) S (apply Z δ) :=
  h.graded δ hδ

end ChartTransfer

section AbstractMarkerTransfer

/-- If a transfer operator `K` maps degree-1 `(1, 1)` centered sequences to
degree-1 `(1, 1)` centered sequences and reflects strict negative tail bounds,
then `SignBalanced` transfers from `z₀` to `z₁`. -/
theorem signBalanced_of_transfer {z₀ z₁ : ℕ → Bool}
    (K : (ℕ → Series ℕ) → (ℕ → Series ℕ))
    (hbound : ∀ F, (∀ n, PolyBound (F n) 1 1 1 ∧ F n ∅ = 0) →
      ∀ n, PolyBound (K F n) 1 1 1 ∧ K F n ∅ = 0)
    (htail : ∀ F, (∀ n, PolyBound (F n) 1 1 1 ∧ F n ∅ = 0) →
      ∀ (ε : ℝ), 0 < ε → ∀ N : ℕ,
        (∀ n ≥ N, value (F n) z₁ ≤ -ε) →
        ∀ n ≥ N, value (K F n) z₀ ≤ -ε)
    (hz₀ : SignBalanced z₀) : SignBalanced z₁ := by
  intro F hF ε hε N
  by_contra! hall
  obtain ⟨n, hn, hgt⟩ := hz₀ (K F) (hbound F hF) ε hε N
  exact not_lt_of_ge (htail F hF ε hε N hall n hn) hgt

/-- Well-founded ordinal induction propagating `SignBalanced` across cuts:
handles successor steps, countable-cofinality limits, and uncountable-cofinality
limits uniformly via `transfer_rank_ind`. -/
theorem signBalanced_of_wf_chain {α : Type*} (lt : α → α → Prop) (hwf : WellFounded lt)
    (z : α → ℕ → Bool)
    (hstep : ∀ i, (∀ j, lt j i → SignBalanced (z j)) → SignBalanced (z i))
    (i : α) : SignBalanced (z i) :=
  transfer_rank_ind lt hwf (fun a ↦ SignBalanced (z a)) hstep i

/-- Uncountable-cofinality limit step: if every sequence of bounded degree-1 series
at the limit already lives at some earlier cut `j < i` with agreeing signs, then
`SignBalanced` holds at `i`. -/
theorem signBalanced_of_reflection {z : ℕ → Bool} {α : Type*} {z_early : α → ℕ → Bool}
    (hrefl : ∀ F : ℕ → Series ℕ, (∀ n, PolyBound (F n) 1 1 1 ∧ F n ∅ = 0) →
      ∃ j : α, ∀ n, value (F n) z = value (F n) (z_early j))
    (hearly : ∀ j : α, SignBalanced (z_early j)) : SignBalanced z := by
  intro F hF ε hε N
  obtain ⟨j, hj⟩ := hrefl F hF
  obtain ⟨n, hn, hgt⟩ := hearly j F hF ε hε N
  exact ⟨n, hn, by rwa [hj n]⟩

end AbstractMarkerTransfer

section SplittingDeduction

/-- Any infinite subset of `ZFSet.omega` yields an infinite `Set ℕ` of indices. -/
theorem set_nat_infinite_of_isInfiniteSubOmega {A : ZFSet.{u}} (hA : IsInfiniteSubOmega A) :
    { n : ℕ | zfNat.{u} n ∈ A }.Infinite := by
  apply Set.infinite_of_forall_exists_gt
  intro k
  obtain ⟨x, hxA, hkx⟩ := hA.2 (zfNat.{u} k) (zfNat_mem_omega k)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hA.1 hxA)
  exact ⟨n, hxA, zfNat_mem_iff.mp hkx⟩

/-- Conversely, an infinite set of naturals maps to an `IsInfiniteSubOmega` subset of `ω`. -/
theorem isInfiniteSubOmega_of_set_nat_infinite {S : ZFSet.{u}}
    (hsub : S ⊆ ZFSet.omega)
    (hinf : { n : ℕ | zfNat.{u} n ∈ S }.Infinite) :
    IsInfiniteSubOmega S := by
  refine ⟨hsub, fun N hN ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
  obtain ⟨n, hnS, hkn⟩ := hinf.exists_gt k
  exact ⟨zfNat.{u} n, hnS, zfNat_mem_iff.mpr hkn⟩

/-- The `ZFSet` subset of `ω` encoded by a Boolean assignment `Z : ℕ → Bool`. -/
def zfSetOfBool (Z : ℕ → Bool) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ n : ℕ, x = zfNat.{u} n ∧ Z n = true) ZFSet.omega

/-- Membership characterization for `zfSetOfBool`. -/
theorem zfNat_mem_zfSetOfBool (Z : ℕ → Bool) (n : ℕ) :
    zfNat.{u} n ∈ zfSetOfBool.{u} Z ↔ Z n = true := by
  simp only [zfSetOfBool, ZFSet.mem_sep, zfNat_mem_omega, true_and]
  constructor
  · rintro ⟨m, he, hm⟩
    rw [zfNat_injective he]; exact hm
  · intro hn; exact ⟨n, rfl, hn⟩

/-- If `Z : ℕ → Bool` satisfies `SignBalanced Z`, then `zfSetOfBool Z` splits every
infinite subset `A ⊆ ZFSet.omega` into two `IsInfiniteSubOmega` pieces. -/
theorem splits_zfSet_of_signBalanced {Z : ℕ → Bool} (hZ : SignBalanced Z)
    {A : ZFSet.{u}} (hA : IsInfiniteSubOmega A) :
    IsInfiniteSubOmega (A ∩ zfSetOfBool.{u} Z) ∧
    IsInfiniteSubOmega (A \ zfSetOfBool.{u} Z) := by
  have hS := splits_set_of_splitsInfinite (splitsInfinite_of_signBalanced hZ)
    (set_nat_infinite_of_isInfiniteSubOmega hA)
  constructor
  · refine isInfiniteSubOmega_of_set_nat_infinite (fun _ h ↦ hA.1 (ZFSet.mem_inter.mp h).1) ?_
    refine hS.1.mono fun n hn ↦ ?_
    have hn' : zfNat.{u} n ∈ A ∧ Z n = true := hn
    exact ZFSet.mem_inter.mpr ⟨hn'.1, (zfNat_mem_zfSetOfBool Z n).mpr hn'.2⟩
  · refine isInfiniteSubOmega_of_set_nat_infinite (fun _ h ↦ hA.1 (ZFSet.mem_sdiff.mp h).1) ?_
    refine hS.2.mono fun n hn ↦ ?_
    have hn' : zfNat.{u} n ∈ A ∧ ¬ Z n = true := hn
    exact ZFSet.mem_sdiff.mpr ⟨hn'.1, fun hmem ↦ hn'.2 ((zfNat_mem_zfSetOfBool Z n).mp hmem)⟩

/-- Final `𝔰 = ℵ₁` deduction: if `M` contains a family `𝒮` of size `≤ ℵ₁^M` of
infinite subsets of `ω` such that every infinite `A ∈ 𝒫^M(ω)` is split by some
`S ∈ 𝒮` represented by a `SignBalanced` Boolean indicator `Z`, then
`SplittingNumberEqAleph1In M` holds. -/
theorem splittingNumberEqAleph1In_of_signBalanced_family
    {M : Set ZFSet.{u}} [TransitiveModel M]
    {𝒮 : ZFSet.{u}} (h𝒮_mem : 𝒮 ∈ M)
    (h𝒮_inf : ∀ S ∈ 𝒮, IsInfiniteSubOmega S)
    (h𝒮_inj : HasInjectionIn M 𝒮 (aleph1In M))
    (hcover : ∀ A ∈ TransitiveModel.powersetIn M ZFSet.omega, IsInfiniteSubOmega A →
      ∃ Z : ℕ → Bool, SignBalanced Z ∧ zfSetOfBool.{u} Z ∈ 𝒮) :
    SplittingNumberEqAleph1In M := by
  refine ⟨𝒮, h𝒮_mem, h𝒮_inf, h𝒮_inj, fun A hAM hAinf ↦ ?_⟩
  obtain ⟨Z, hZ, hZmem⟩ := hcover A hAM hAinf
  exact ⟨zfSetOfBool.{u} Z, hZmem, splits_zfSet_of_signBalanced hZ hAinf⟩

end SplittingDeduction

end TopologyByExample.Forcing.CaptureSmallTransfer
