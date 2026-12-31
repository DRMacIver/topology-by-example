/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaProperties

/-!
# From tests to a countable neighbourhood base

Countable control of convergence recognizes all the sets missing a
neighbourhood, up to finite errors. In a Fréchet–Urysohn space it yields
a countable base if the intersection of all neighbourhoods is already
the intersection of countably many. This includes countable spaces and
points of countable pseudocharacter. No separation axiom is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X} {E : ℕ → Set X}

/-- Any set orthogonal to the converging subsets of D is covered on D
by finitely many of the tests up to a finite set. -/
theorem TestedBy.finite_cover (h : TestedBy x D E) {B : Set X}
    (hb : ∀ A ⊆ D, Converges x A → (A ∩ B).Finite) :
    ∃ n, ((D ∩ B) \ ⋃ j ≤ n, E j).Finite := by
  by_contra! hn
  obtain ⟨f, hf, hm⟩ := choose_distinct (fun n ↦ (D ∩ B) \ ⋃ j ≤ n, E j) hn
  have hd : range f ⊆ D := by
    rintro _ ⟨n, rfl⟩
    exact (hm n).1.1
  have ha : Converges x (range f) := by
    refine (h _ hd).mpr fun j ↦ ((finite_Iio j).image f).subset ?_
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    exact ⟨i, mem_Iio.mpr (lt_of_not_ge fun hji ↦
      (hm i).2 (mem_iUnion₂.mpr ⟨j, hji, hi⟩)), rfl⟩
  refine infinite_range_of_injective hf ((hb _ hd ha).subset ?_)
  rintro _ ⟨i, rfl⟩
  exact ⟨mem_range_self _, (hm i).1.2⟩

/-- A countable neighbourhood base supplies tests by complementation. -/
theorem countablyTested_of_first (h : (𝓝 x).IsCountablyGenerated) :
    CountablyTested x univ := by
  obtain ⟨V, hv⟩ := (𝓝 x).exists_antitone_basis
  refine ⟨fun n ↦ (V n)ᶜ, fun A _ ↦ ⟨fun ha n ↦ ha _ (hv.mem n), fun ha U hU ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := hv.mem_iff.mp hU
  exact (ha n).subset fun _ hz ↦ ⟨hz.1, fun h ↦ hz.2 (hn h)⟩

/-- A countable list of neighbourhoods excludes all points which
some neighbourhood can exclude. -/
def CountableIntersectionAt (x : X) : Prop :=
  ∃ V : ℕ → Set X, (∀ n, V n ∈ 𝓝 x) ∧ ∀ U ∈ 𝓝 x, (⋂ n, V n) ⊆ U

/-- Countability of the underlying set suffices. -/
theorem countableIntersectionAt_of_countable [Countable X] (x : X) :
    CountableIntersectionAt x := by
  have hex (z : X) : ∃ U ∈ 𝓝 x, ∀ V ∈ 𝓝 x, z ∈ U → z ∈ V := by
    by_cases hz : ∀ V ∈ 𝓝 x, z ∈ V
    · exact ⟨univ, univ_mem, fun V hv _ ↦ hz V hv⟩
    push Not at hz
    obtain ⟨V, hv, hn⟩ := hz
    exact ⟨V, hv, fun _ _ h ↦ (hn h).elim⟩
  choose V hv hh using hex
  obtain ⟨v, he⟩ := (countable_range V).exists_eq_range ⟨V x, mem_range_self _⟩
  refine ⟨v, fun n ↦ ?_, fun U hu z hz ↦ hh z U hu ?_⟩
  · obtain ⟨z, hz⟩ := he.symm.subset (mem_range_self n)
    exact hz ▸ hv z
  obtain ⟨n, hn⟩ := he.subset (mem_range_self z)
  exact hn ▸ mem_iInter.mp hz n

/-- A test avoids an actual neighbourhood outside the unavoidable points. -/
private theorem test_mem [FrechetUrysohnSpace X] (V : ℕ → Set X)
    (hv : ∀ n, V n ∈ 𝓝 x) {B : Set X}
    (hb : ∀ A, Converges x A → (A ∩ B).Finite) :
    Bᶜ ∪ (⋂ n, V n) ∈ 𝓝 x := by
  let W := Bᶜ ∪ (⋂ n, V n)
  by_contra hn
  have hx : x ∈ closure Wᶜ := by
    rw [closure_compl, mem_compl_iff, mem_interior_iff_mem_nhds]
    exact hn
  obtain ⟨f, hf, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure Wᶜ hx
  have hlim : Converges x (range f) := by
    intro U hu
    have hfin : (f ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact ht hu)
    refine (hfin.image f).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, hn, rfl⟩
  have hfin : (range f).Finite := by
    refine (hb _ hlim).subset ?_
    rintro _ ⟨i, rfl⟩
    exact ⟨mem_range_self _, by_contra fun h ↦ hf i (.inl h)⟩
  have hev : ∀ᶠ n in atTop, ∀ z ∈ range f, f n ≠ z := by
    refine (eventually_all_finite hfin).mpr ?_
    rintro _ ⟨i, rfl⟩
    obtain ⟨j, hj⟩ := not_forall.mp (mt mem_iInter.mpr (fun h ↦ hf i (.inr h)))
    filter_upwards [ht.eventually (hv j)] with n hn
    exact fun he ↦ hj (he ▸ hn)
  obtain ⟨n, hn⟩ := hev.exists
  exact hn _ (mem_range_self n) rfl

/-- Countable control plus the countable intersection condition recovers
a countable base on Fréchet–Urysohn spaces. -/
theorem CountablyTested.first [FrechetUrysohnSpace X] (h : CountablyTested x univ)
    (hp : CountableIntersectionAt x) : (𝓝 x).IsCountablyGenerated := by
  obtain ⟨E, he⟩ := h
  obtain ⟨V, hv, hV⟩ := hp
  let B n := ⋂ i ≤ n, V i ∩ ((E i)ᶜ ∪ ⋂ j, V j)
  have hB (n : ℕ) : B n ∈ 𝓝 x :=
    (biInter_mem (finite_Iic n)).mpr fun i _ ↦ inter_mem (hv i)
      (test_mem V hv fun A ha ↦ (he _ (subset_univ _)).mp ha i)
  suffices (𝓝 x).HasBasis (fun _ ↦ True) B from this.isCountablyGenerated
  rw [hasBasis_iff]
  intro U
  refine ⟨fun hU ↦ ?_, fun ⟨n, _, hn⟩ ↦ mem_of_superset (hB n) hn⟩
  obtain ⟨m, hm⟩ := he.finite_cover (B := Uᶜ) fun A _ ha ↦ ha U hU
  have hev : ∀ᶠ n in atTop, ∀ z ∈ (univ ∩ Uᶜ) \ ⋃ i ≤ m, E i, z ∉ B n := by
    refine (eventually_all_finite hm).mpr fun z hz ↦ ?_
    have hn : z ∉ ⋂ j, V j := fun hh ↦ hz.1.2 (hV U hU hh)
    obtain ⟨j, hj⟩ := not_forall.mp (mt mem_iInter.mpr hn)
    filter_upwards [eventually_ge_atTop j] with n hn
    exact fun hz ↦ hj (mem_iInter₂.mp hz j hn).1
  obtain ⟨n, hn, hmn⟩ := (hev.and (eventually_ge_atTop m)).exists
  refine ⟨n, trivial, fun z hz ↦ by_contra fun hu ↦ hn z ⟨⟨mem_univ _, hu⟩, ?_⟩ hz⟩
  intro h
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp h
  exact (mem_iInter₂.mp hz i (hi.trans hmn)).2.elim (fun hh ↦ hh he)
    (fun hh ↦ hu (hV U hU hh))

/-- The precise first countability criterion at a Fréchet point. -/
theorem first_iff_countablyTested [FrechetUrysohnSpace X] :
    (𝓝 x).IsCountablyGenerated ↔ CountablyTested x univ ∧ CountableIntersectionAt x := by
  refine ⟨fun h ↦ ⟨countablyTested_of_first h, ?_⟩, fun h ↦ h.1.first h.2⟩
  obtain ⟨V, hv⟩ := (𝓝 x).exists_antitone_basis
  refine ⟨V, hv.mem, fun U hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := hv.mem_iff.mp hu
  exact (iInter_subset V n).trans hn

/-- In countable Fréchet–Urysohn spaces no further condition is needed. -/
theorem countable_first_iff_countablyTested [Countable X] [FrechetUrysohnSpace X] :
    (𝓝 x).IsCountablyGenerated ↔ CountablyTested x univ :=
  ⟨countablyTested_of_first, fun h ↦ h.first (countableIntersectionAt_of_countable x)⟩

end TopologyByExample.Alpha
