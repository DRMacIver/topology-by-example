/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.SharpGraphs.PrimePieces
import TopologyByExample.Theorems.HomeomorphismPieces.SumOrbits
import TopologyByExample.Spaces.SharpGraphs.SharpAlgebra

/-!
# The sum of uniquely homogeneous graphs over all prime exponents

We take the topological sum of uniquely homogeneous graphs `A p` of exponent `p`, one for each prime
number `p`. The pieces are connected and pairwise not homeomorphic, so the homeomorphism group is
the product of the groups of the pieces. It is abelian and not periodic, the orbits are the pieces,
and the sum is not countable dense homogeneous because the pieces are not.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PrimeSums

open PrimePieces SumPieces FrontierMined

private theorem not_cdh_sum {ι : Type} [Countable ι] {A : ι → Type} [∀ i, TopologicalSpace (A i)]
    [∀ i, SeparableSpace (A i)] (i : ι) (h : ¬CountableDenseHomogeneousSpace (A i))
    (hr : ∀ f : (Σ i, A i) ≃ₜ Σ i, A i, ∃ r : ∀ i, A i ≃ₜ A i, ∀ i x, f ⟨i, x⟩ = ⟨i, r i x⟩) :
    ¬CountableDenseHomogeneousSpace (Σ i, A i) := by
  classical
  refine fun hX ↦ h ⟨fun D₁ D₂ hD₁ hd₁ hD₂ hd₂ ↦ ?_⟩
  choose E hE hdE using fun i ↦ exists_countable_dense (A i)
  let T (D : Set (A i)) (j : ι) : Set (A j) := Function.update E i D j
  let U (D : Set (A i)) : Set (Σ i, A i) := {x | x.2 ∈ T D x.1}
  have hUc {D : Set (A i)} (hD : D.Countable) : (U D).Countable := by
    have : U D = ⋃ j, Sigma.mk j '' T D j := by
      ext ⟨j, x⟩
      constructor
      · intro hx
        exact mem_iUnion.2 ⟨j, x, hx, rfl⟩
      · intro hx
        obtain ⟨k, y, hy, hyx⟩ := mem_iUnion.1 hx
        cases hyx
        exact hy
    rw [this]
    refine countable_iUnion fun j ↦ Countable.image ?_ _
    by_cases hj : j = i
    · subst hj
      simpa only [T, Function.update_self] using hD
    · simpa only [T, Function.update_of_ne hj] using hE j
  have hUd {D : Set (A i)} (hD : Dense D) : Dense (U D) := by
    rw [dense_iff_inter_open]
    rintro V hV ⟨⟨j, x⟩, hx⟩
    have h1 : Dense (T D j) := by
      by_cases hj : j = i
      · subst hj
        simpa only [T, Function.update_self] using hD
      · simpa only [T, Function.update_of_ne hj] using hdE j
    obtain ⟨y, hy, hy'⟩ := h1.inter_open_nonempty _ (isOpen_sigma_iff.1 hV j) ⟨x, hx⟩
    exact ⟨⟨j, y⟩, hy, hy'⟩
  obtain ⟨f, hf⟩ := hX.out (U D₁) (U D₂) (hUc hD₁) (hUd hd₁) (hUc hD₂) (hUd hd₂)
  obtain ⟨r, hr⟩ := hr f
  have h1 (D : Set (A i)) (x : A i) : (⟨i, x⟩ : Σ i, A i) ∈ U D ↔ x ∈ D := by
    change x ∈ Function.update E i D i ↔ _
    rw [Function.update_self]
  refine ⟨r i, ?_⟩
  ext y
  rw [(r i).image_eq_preimage_symm]
  change (r i).symm y ∈ D₁ ↔ _
  rw [← h1, ← h1, ← hf, ← f.injective.mem_set_image, hr, (r i).apply_symm_apply]

/-- **TBE-OP-11555**: some Hausdorff space has infinitely many orbits, which are all open, it is
not countable dense homogeneous, and its homeomorphism group is abelian and not torsion. -/
theorem op11555 : HomeomorphismObstructionRowMUA11555 := by
  choose A mA hA using fun p : Nat.Primes ↦ exists_piece p p.property
  have (p : Nat.Primes) := (hA p).conn
  have (p : Nat.Primes) := (hA p).sep
  have (p : Nat.Primes) := (hA p).unc
  have hh (p : Nat.Primes) (q : Nat.Primes) (h : Nonempty (A p ≃ₜ A q)) : p = q :=
    Subtype.ext ((hA p).unique p.property q.property (hA q) h.some)
  have hr := exists_restrict hh
  have hH (p : Nat.Primes) : HomogeneousSpace (A p) := ⟨fun x y ↦ ((hA p).uh.out x y).exists⟩
  refine ⟨Σ p, A p, inferInstance, inferInstance, ⟨fun f g ↦ ?_⟩, fun h ↦ ?_,
    not_finitelyManyOrbits hh hH, openOrbits hh hH, ?_, inferInstance⟩
  · obtain ⟨s, hs⟩ := hr g
    obtain ⟨r, hr⟩ := hr f
    ext1 ⟨p, x⟩
    change g (f ⟨p, x⟩) = f (g ⟨p, x⟩)
    rw [hr, hs, hs, hr]
    exact congrArg (Sigma.mk p) (DFunLike.congr_fun ((hA p).abel.out (r p) (s p)) x)
  · choose x y hxy using fun p ↦ exists_pair_ne (A p)
    choose g hg using fun p ↦ ((hA p).uh.out (x p) (y p)).exists
    obtain ⟨n, hn, h⟩ := h.out (sumMap g)
    obtain ⟨p, hnp, hp⟩ := Nat.exists_infinite_primes (n + 1)
    let p' : Nat.Primes := ⟨p, hp⟩
    have h1 (m : ℕ) (z : A p') : (sumMap g)^[m] ⟨p', z⟩ = ⟨p', (g p')^[m] z⟩ := by
      induction m with
      | zero => rfl
      | succ m ih => rw [iterate_succ_apply', iterate_succ_apply', ih, sumMap_apply]
    have h2 : IsPeriodicPt (g p') n (x p') := by
      have := congrFun h ⟨p', x p'⟩
      rw [h1] at this
      exact sigma_mk_injective this
    have h3 : IsPeriodicPt (g p') p (x p') := congrFun ((hA p').exponent (g p')) (x p')
    have h4 := h2.gcd h3
    rw [Nat.Coprime.symm ((hp.coprime_iff_not_dvd).2 (Nat.not_dvd_of_pos_of_lt hn hnp))] at h4
    exact hxy p' (h4.symm.trans (hg p'))
  · let p : Nat.Primes := ⟨2, Nat.prime_two⟩
    exact not_cdh_sum p (SharpGraphs.not_cdh_of_uniquelyHomogeneous (hA p).uh (hA p).unc) hr

end TopologyByExample.OpenProblems.Resolved.PrimeSums
