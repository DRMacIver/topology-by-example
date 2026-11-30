/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.RingTheory.Spectrum.Prime.Topology
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.Data.Nat.Prime.Int
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Theorems.SmallClasses

/-!
# Closed extensions, the prime ideal topology and the square of `OnePoint ℚ`

This file collects the facts about three spaces that their constructions do not give, together with
two general statements they use.

* `TopologyByExample.baireSpace_of_forall_specializes`: a space with a point whose closure is the
  whole space is a Baire space.
* `TopologyByExample.ClosedExtension.hereditarilyConnectedSpace_iff`: the closed extension of `X`
  is hereditarily connected if and only if `X` is
  (`TopologyByExample.ClosedExtension.instHereditarilyConnectedSpace` for one direction). With the
  hereditary connectedness of the two-point indiscrete space, it shows that the closed extension of
  that space, the three points with open sets `∅`, `{p}` and the whole space, is hereditarily
  connected, and so completely normal.
* The prime ideal topology `PrimeSpectrum ℤ`, the prime ideals of `ℤ` with the Zariski topology:
  it has a generic point, the zero ideal (`TopologyByExample.PrimeIdealTopology.generic`), so it is
  locally path connected and Baire; it is second countable; it is not R₀, not normal and has no
  isolated point. It is *not* the closed extension of the cofinite topology on `ℕ`: in a closed
  extension the new point is isolated, while here no point is.
* `TopologyByExample.OpcRationalsSquare.not_semiregularSpace`: the square of the one-point
  compactification of `ℚ` is not semiregular, since every neighbourhood of `(∞, ∞)` is dense.

## Tags

closed extension, prime spectrum, Zariski topology, generic point, Baire space, semiregular,
hereditarily connected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ### Spaces with a generic point -/

section Generic

variable {X : Type*} [TopologicalSpace X]

/-- A space with a point whose closure is the whole space is a Baire space: every dense open set
contains that point, so a countable intersection of dense open sets contains it too, and is dense
because the point is. -/
theorem baireSpace_of_forall_specializes (p : X) (h : ∀ x, p ⤳ x) : BaireSpace X where
  baire_property f hfo hfd := by
    have hp : p ∈ ⋂ n, f n := mem_iInter.2 fun n ↦ by
      obtain ⟨x, hx⟩ := (hfd n).nonempty_iff.2 ⟨p⟩
      exact (h x).mem_open (hfo n) hx
    refine dense_iff_closure_eq.2 (eq_univ_of_forall fun x ↦ ?_)
    exact closure_mono (singleton_subset_iff.2 hp) (specializes_iff_mem_closure.1 (h x))

end Generic

/-! ### Hereditary connectedness of closed extensions -/

namespace ClosedExtension

variable {X : Type*} [TopologicalSpace X]

/-- The closed extension of a hereditarily connected space is hereditarily connected: its open
sets are `∅` and the open sets of `X` with the new point added, and these form a chain when the open
sets of `X` do. -/
instance instHereditarilyConnectedSpace [HereditarilyConnectedSpace X] :
    HereditarilyConnectedSpace (ClosedExtension X) := by
  rw [hereditarilyConnectedSpace_iff_isChain_isOpen]
  have hX := (hereditarilyConnectedSpace_iff_isChain_isOpen (X := X)).1 inferInstance
  have key : ∀ u v : Set (ClosedExtension X), IsOpen u → IsOpen v → v.Nonempty →
      some ⁻¹' u ⊆ some ⁻¹' v → u ⊆ v := by
    intro u v _ hv hvne huv z hz
    cases z with
    | point => exact point_mem_of_isOpen hv hvne
    | coe x => exact huv hz
  intro u hu v hv _
  rcases v.eq_empty_or_nonempty with rfl | hvne
  · exact Or.inr (empty_subset _)
  rcases u.eq_empty_or_nonempty with rfl | hune
  · exact Or.inl (empty_subset _)
  by_cases htr : some ⁻¹' u = some ⁻¹' v
  · exact Or.inl (key u v hu hv hvne htr.le)
  rcases hX (isOpen_iff.1 hu).1 (isOpen_iff.1 hv).1 htr with h | h
  · exact Or.inl (key u v hu hv hvne h)
  · exact Or.inr (key v u hv hu hune h)

/-- The closed extension of `X` is hereditarily connected if and only if `X` is: `X` is a subspace
of its closed extension, and conversely the open sets of the extension form a chain when those of
`X` do. -/
theorem hereditarilyConnectedSpace_iff :
    HereditarilyConnectedSpace (ClosedExtension X) ↔ HereditarilyConnectedSpace X :=
  ⟨fun _ ↦ ⟨fun s ↦ isEmbedding_some.isInducing.isPreconnected_image.1
    (HereditarilyConnectedSpace.isPreconnected (some '' s))⟩, fun _ ↦ inferInstance⟩

end ClosedExtension

/-! ### The prime ideal topology -/

namespace PrimeIdealTopology

/-- The zero ideal of `ℤ`, as a point of the prime spectrum: its generic point. -/
def generic : PrimeSpectrum ℤ := ⟨⊥, Ideal.isPrime_bot⟩

/-- The prime ideal generated by a prime number. -/
def ofPrime (p : ℕ) (hp : p.Prime) : PrimeSpectrum ℤ :=
  ⟨Ideal.span {(p : ℤ)}, (Ideal.span_singleton_prime (by exact_mod_cast hp.ne_zero)).2
    (Nat.prime_iff_prime_int.1 hp)⟩

/-- The zero ideal specialises to every prime ideal: every point lies in its closure. -/
theorem generic_specializes (x : PrimeSpectrum ℤ) : generic ⤳ x :=
  (PrimeSpectrum.le_iff_specializes _ _).1 (show (⊥ : Ideal ℤ) ≤ x.asIdeal from bot_le)

/-- The ideal generated by a prime number is maximal, so it is a closed point. -/
theorem isClosed_singleton_ofPrime (p : ℕ) (hp : p.Prime) :
    IsClosed ({ofPrime p hp} : Set (PrimeSpectrum ℤ)) :=
  (PrimeSpectrum.isClosed_singleton_iff_isMaximal _).2
    (PrincipalIdealRing.isMaximal_of_irreducible (Nat.prime_iff_prime_int.1 hp).irreducible)

/-- The ideal generated by a prime number is not the zero ideal. -/
theorem ofPrime_ne_generic (p : ℕ) (hp : p.Prime) : ofPrime p hp ≠ generic := fun h ↦ by
  have hmem : (p : ℤ) ∈ (ofPrime p hp).asIdeal := Ideal.subset_span rfl
  rw [h] at hmem
  exact (by exact_mod_cast hp.ne_zero : (p : ℤ) ≠ 0) ((Submodule.mem_bot ℤ).1 hmem)

/-- The prime ideal topology is second countable: the basic open sets `D(n)`, `n ∈ ℤ`, form a
countable base. -/
theorem secondCountableTopology : SecondCountableTopology (PrimeSpectrum ℤ) :=
  PrimeSpectrum.isTopologicalBasis_basic_opens.secondCountableTopology (countable_range _)

/-- The prime ideal topology is locally path connected, since it has a point whose closure is the
whole space. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (PrimeSpectrum ℤ) :=
  locallyPathConnectedSpace_of_forall_specializes generic generic_specializes

/-- The prime ideal topology is a Baire space, since it has a point whose closure is the whole
space. -/
theorem baireSpace : BaireSpace (PrimeSpectrum ℤ) :=
  baireSpace_of_forall_specializes generic generic_specializes

/-- The prime ideal topology is not R₀: the zero ideal specialises to the ideal `(2)`, but not
conversely. -/
theorem not_r0Space : ¬R0Space (PrimeSpectrum ℤ) := fun _ ↦
  ofPrime_ne_generic 2 Nat.prime_two
    ((generic_specializes _).symm.antisymm (generic_specializes _)).eq

/-- The prime ideal topology is not normal: `{(2)}` and `{(3)}` are disjoint closed sets, while
any two nonempty open sets meet, since both contain the zero ideal. -/
theorem not_normalSpace : ¬NormalSpace (PrimeSpectrum ℤ) := fun _ ↦ by
  have h23 : ofPrime 2 Nat.prime_two ≠ ofPrime 3 Nat.prime_three := fun h ↦ by
    have hmem : (2 : ℤ) ∈ (ofPrime 3 Nat.prime_three).asIdeal := h ▸ Ideal.subset_span rfl
    obtain ⟨k, hk⟩ := Ideal.mem_span_singleton.1 hmem
    omega
  obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ := normal_separation
    (isClosed_singleton_ofPrime 2 Nat.prime_two) (isClosed_singleton_ofPrime 3 Nat.prime_three)
    (disjoint_singleton.2 h23)
  have hgU := (generic_specializes _).mem_open hU (hsU rfl)
  have hgV := (generic_specializes _).mem_open hV (htV rfl)
  exact hUV.ne_of_mem hgU hgV rfl

/-- A nonzero integer lies outside the ideal generated by some prime number. -/
theorem exists_notMem_ofPrime {n : ℤ} (hn : n ≠ 0) :
    ∃ (p : ℕ) (hp : p.Prime), n ∉ (ofPrime p hp).asIdeal := by
  obtain ⟨p, hle, hp⟩ := Nat.exists_infinite_primes (n.natAbs + 1)
  refine ⟨p, hp, fun hmem ↦ ?_⟩
  have hdvd : p ∣ n.natAbs := Int.natCast_dvd.1 (Ideal.mem_span_singleton.1 hmem)
  have := Nat.le_of_dvd (Int.natAbs_pos.2 hn) hdvd
  omega

/-- The prime ideal topology has no isolated point. An open point would be the zero ideal, which
lies in every nonempty open set; but the zero ideal lies in the closure of the nonzero prime ideals,
since only `0` belongs to every ideal `(p)` with `p` prime. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint (PrimeSpectrum ℤ) := by
  rintro ⟨x, hx⟩
  have hgx : generic = x := (generic_specializes x).mem_open hx rfl
  subst hgx
  obtain ⟨s, hs⟩ := (PrimeSpectrum.isClosed_iff_zeroLocus _).1 hx.isClosed_compl
  have hsub : s ⊆ (generic : PrimeSpectrum ℤ).asIdeal := by
    intro n hn
    by_contra hn0
    obtain ⟨p, hp, hnp⟩ := exists_notMem_ofPrime (n := n) (fun h ↦ hn0 (h ▸ Submodule.zero_mem _))
    have hpmem : ofPrime p hp ∈ ({generic}ᶜ : Set (PrimeSpectrum ℤ)) := ofPrime_ne_generic p hp
    rw [hs, PrimeSpectrum.mem_zeroLocus] at hpmem
    exact hnp (hpmem hn)
  have hgen : generic ∈ ({generic}ᶜ : Set (PrimeSpectrum ℤ)) := by
    rw [hs, PrimeSpectrum.mem_zeroLocus]
    exact hsub
  exact hgen rfl

end PrimeIdealTopology

/-! ### The square of the one-point compactification of the rationals -/

namespace OpcRationalsSquare

open _root_.OnePoint

/-- Every neighbourhood of `(∞, ∞)` in the square of `OnePoint ℚ` is dense: it contains a product
of two neighbourhoods of `∞`, each of them dense. -/
theorem dense_of_mem_nhds_infty {s : Set (OnePoint ℚ × OnePoint ℚ)} (hs : s ∈ 𝓝 (∞, ∞)) :
    Dense s := by
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 hs
  exact ((OpcRationals.dense_of_mem_nhds_infty hu).prod
    (OpcRationals.dense_of_mem_nhds_infty hv)).mono huv

/-- The square of `OnePoint ℚ` is not semiregular: every neighbourhood of `(∞, ∞)` is dense, and
the complement of the closed point `(0, 0)` is a neighbourhood of `(∞, ∞)` other than the whole
space. -/
theorem not_semiregularSpace : ¬SemiregularSpace (OnePoint ℚ × OnePoint ℚ) :=
  not_semiregularSpace_of_forall_mem_nhds_dense (x := (∞, ∞)) (fun _ ↦ dense_of_mem_nhds_infty)
    (isOpen_compl_singleton.mem_nhds (show ((∞ : OnePoint ℚ), (∞ : OnePoint ℚ)) ≠
      (((0 : ℚ) : OnePoint ℚ), ((0 : ℚ) : OnePoint ℚ)) by simp [Prod.ext_iff]))
    (compl_ne_univ.2 (singleton_nonempty _))

end OpcRationalsSquare

end TopologyByExample
