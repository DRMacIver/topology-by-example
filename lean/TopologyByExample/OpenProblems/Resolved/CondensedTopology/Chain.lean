/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CondensedTopology.Remainders
public import TopologyByExample.Axioms.Independence.CohenTwoColumns
import all TopologyByExample.Theorems.Consolidated.GeneralLayer025
import Mathlib.SetTheory.Cardinal.Cofinality.Basic

/-!
# A bound on almost disjoint families in the Cohen model

The two-column principle obstructs chains of clopens exhausting a noncompact open
set in the remainder. A boundary point provides the required filter. Applied to
representatives of the clopens and their complements, the principle produces
independent sets, whereas the chain forces one of each pair of differences to
be finite.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Cardinal Set

namespace TopologyByExample.OpenProblems.CondensedTopology

open CompactHausdorff.Cohen StoneCechRemainder

namespace RemainderChain

/-- In an independent family every one-sided difference of distinct members is infinite.
Otherwise the other members would all have distinct traces on a finite set. -/
private theorem infinite_difference (A : Set ℕ → Set ℕ)
    (h : ∀ F G : Finset (Set ℕ), Disjoint F G →
      ∃ n : ℕ, (∀ S ∈ F, n ∈ A S) ∧ ∀ S ∈ G, n ∈ (A S)ᶜ)
    {s t : Set ℕ} (hst : s ≠ t) : (A s \ A t).Infinite := by
  classical
  intro hf
  let D := A s \ A t
  let g (x : Set ℕ) := D ∩ A x
  have hi : (univ \ {s, t} : Set (Set ℕ)).Infinite :=
    infinite_univ.sdiff ((finite_singleton t).insert s)
  have hm : MapsTo g (univ \ {s, t}) (𝒫 D) := fun _ _ ↦ inter_subset_left
  obtain ⟨x, hx, y, hy, hxy, he⟩ := hi.exists_ne_map_eq_of_mapsTo hm hf.powerset
  have hxt : x ≠ t := fun hxt ↦ hx.2 (Or.inr hxt)
  have hsy : s ≠ y := fun hsy ↦ hy.2 (Or.inl hsy.symm)
  obtain ⟨n, hn, hn'⟩ := h {s, x} {t, y} (by
    simp [Finset.disjoint_left, hst, hxt, hsy, hxy])
  have hnx : n ∈ g x := ⟨⟨hn s (by simp), hn' t (by simp)⟩, hn x (by simp)⟩
  rw [he] at hnx
  exact hn' y (by simp) hnx.2

variable {I : Type} [LinearOrder I]

/-- If every term of a family is eventually contained in all later terms,
one can select a chain while moving each index only upwards. -/
private theorem select_chain {X : Type} (B : I → Set X)
    (h : ∀ i, ∃ k, ∀ j ≥ k, B i ⊆ B j) :
    ∃ g : I → I, (∀ i, i ≤ g i) ∧ ∀ i j, B (g i) ⊆ B (g j) ∨ B (g j) ⊆ B (g i) := by
  choose k hk using h
  obtain ⟨S, hS, hcard⟩ := Order.exists_cof_eq I
  let W := (Order.cof I).ord.ToType
  obtain ⟨e⟩ : Nonempty (W ≃ S) := Cardinal.eq.mp ((mk_ord_toType _).trans hcard.symm)
  have step (w : W) (r : ∀ v, v < w → I) :
      ∃ i : I, (e w).val ≤ i ∧ ∀ v (hv : v < w), k (r v hv) ≤ i := by
    let earlier (v : Iio w) := k (r v.val v.property)
    have hsmall : #(range earlier) < Order.cof I :=
      mk_range_le.trans_lt ((mk_Iio_lt w (by simp [W])).trans_eq (mk_ord_toType _))
    obtain ⟨a, ha⟩ := BddAbove.of_not_isCofinal (s := range earlier)
      (fun hc ↦ hsmall.not_ge (Order.cof_le hc))
    exact ⟨max (e w).val a, le_max_left _ _, fun v hv ↦
      (ha (mem_range_self (f := earlier) ⟨v, hv⟩)).trans (le_max_right _ _)⟩
  let r : W → I := wellFounded_lt.fix fun w old ↦ (step w old).choose
  have hr (w : W) : (e w).val ≤ r w ∧ ∀ v < w, k (r v) ≤ r w := by
    have he : r w = (step w fun v _ ↦ r v).choose := WellFounded.fix_eq _ _ _
    rw [he]
    exact (step w fun v _ ↦ r v).choose_spec
  have hcof (i : I) : ∃ w, i ≤ r w := by
    obtain ⟨x, hx, hix⟩ := hS i
    exact ⟨e.symm ⟨x, hx⟩, hix.trans (by simpa using (hr (e.symm ⟨x, hx⟩)).1)⟩
  choose w hw using hcof
  refine ⟨fun i ↦ r (w i), hw, fun i j ↦ ?_⟩
  rcases lt_trichotomy (w i) (w j) with hij | hij | hji
  · exact Or.inl (hk _ _ ((hr _).2 _ hij))
  · exact Or.inl (by simp [hij])
  · exact Or.inr (hk _ _ ((hr _).2 _ hji))

/-- Under the two-column principle, a chain of clopens whose members eventually
contain each point of their union has compact union. -/
theorem compact_of_chain (hI : TwoColumns I) {U : Set StoneCechRemainder}
    (B : I → Set StoneCechRemainder) (hb : ∀ i, IsClopen (B i)) (hs : ∀ i, B i ⊆ U)
    (ht : ∀ x ∈ U, ∃ i, ∀ j ≥ i, x ∈ B j)
    (hc : ∀ i j, B i ⊆ B j ∨ B j ⊆ B i) : IsCompact U := by
  by_contra hn
  obtain ⟨p, hp, hp'⟩ := not_subset.mp (show ¬ closure U ⊆ U from
    fun h ↦ hn (closure_subset_iff_isClosed.mp h).isCompact)
  choose A ha using fun i ↦ exists_basic_eq_of_isClopen (hb i)
  have hfilter (E : Set ℕ) (he : ∀ i, ∃ j ≥ i, A j ⊆ E ∨ (A j)ᶜ ⊆ E) :
      E ∈ p.val := by
    by_contra hnp
    have hsub : U ⊆ basicSet E := by
      intro x hx
      obtain ⟨i, hi⟩ := ht x hx
      obtain ⟨j, hij, h | h⟩ := he i
      · have hxj : x ∈ basicSet (A j) := (ha j).symm ▸ hi j hij
        exact Filter.mem_of_superset hxj h
      · have hnA : A j ∉ p.val := fun hA ↦ hp' (hs j ((ha j) ▸
          (show p ∈ basicSet (A j) from hA)))
        exact (hnp (Filter.mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr hnA) h)).elim
    exact hnp (closure_minimal hsub (isClopen_basicSet E).isClosed hp)
  obtain ⟨u, hu⟩ := hI A (fun i ↦ (A i)ᶜ) p.val inferInstance hfilter
  have hfin (s t) (h : B (u s) ⊆ B (u t)) : s = t := by
    by_contra hst
    apply infinite_difference (A ∘ u) hu hst
    exact (basic_subset_iff (A (u s)) (A (u t))).mp (by rwa [ha, ha])
  obtain ⟨s, t, hst⟩ := exists_pair_ne (Set ℕ)
  exact (hc (u s) (u t)).elim (fun h ↦ hst (hfin s t h)) (fun h ↦ hst (hfin t s h).symm)

omit [LinearOrder I] in
/-- A family larger than the continuum has a member which cannot be
distinguished from all other members by any one of the tests. -/
private theorem indistinguishable (C : I → Set (Set ℕ)) (e : (Σ i, Set (C i)) ↪ Set ℕ)
    {𝒜 : Set (Set StoneCechRemainder)} (h : ¬ #𝒜 ≤ 𝔠) :
    ∃ U : 𝒜, ∀ i, ∃ V : 𝒜, U ≠ V ∧
      ∀ E ∈ C i, basicSet E ⊆ U.val → basicSet E ⊆ V.val := by
  classical
  by_contra! hn
  choose i hi using hn
  let code (U : 𝒜) : Σ j, Set (C j) := ⟨i U, {E | basicSet E.val ⊆ U.val}⟩
  have hinj : Function.Injective code := by
    intro U V he
    by_contra hne
    obtain ⟨E, hE, hU, hV⟩ := hi U V hne
    have hp (p : Σ j, Set (C j)) (h : p = code V) (h' : E ∈ C p.1) :
        ⟨E, h'⟩ ∈ p.2 ↔ basicSet E ⊆ V.val := by
      subst p
      rfl
    exact hV ((hp _ he hE).mp hU)
  exact h (by simpa only [mk_set_nat] using mk_le_of_injective (e.injective.comp hinj))

end RemainderChain

open RemainderChain

/-- In the Cohen model any family of noncompact open subsets of ℕ* with
pairwise compact intersections has cardinality at most the continuum. -/
theorem remainderFamily_le_continuum_of_cohen (h : Hypothesis)
    {𝒜 : Set (Set StoneCechRemainder)} (ho : ∀ U ∈ 𝒜, IsOpen U ∧ ¬ IsCompact U)
    (hp : 𝒜.Pairwise fun U V ↦ IsCompact (U ∩ V)) : #𝒜 ≤ 𝔠 := by
  obtain ⟨I, _, C, hC, ⟨e⟩, hI⟩ := h
  by_contra hlarge
  obtain ⟨U, hU⟩ := indistinguishable C e hlarge
  choose V hne hV using hU
  let B (i : I) := U.val ∩ (V i).val
  have hb (i : I) : IsClopen (B i) :=
    ⟨(hp U.property (V i).property (fun he ↦ hne i (Subtype.ext he))).isClosed,
      (ho _ U.property).1.inter (ho _ (V i).property).1⟩
  have late (D : Set StoneCechRemainder) (hd : IsClopen D) (hs : D ⊆ U.val) :
      ∃ i, ∀ j ≥ i, D ⊆ B j := by
    obtain ⟨E, rfl⟩ := exists_basic_eq_of_isClopen hd
    obtain ⟨i, hi⟩ := hC E
    exact ⟨i, fun j hij ↦ subset_inter hs (hV j E (hi j hij) hs)⟩
  obtain ⟨g, hg, hchain⟩ :=
    select_chain B (fun i ↦ late _ (hb i) inter_subset_left)
  apply (ho _ U.property).2
  refine compact_of_chain hI (B ∘ g) (fun i ↦ hb _) (fun i ↦ inter_subset_left) ?_ hchain
  intro x hx
  obtain ⟨D, ⟨E, rfl⟩, hxE, hs⟩ :=
    isTopologicalBasis_basic.mem_nhds_iff.mp ((ho _ U.property).1.mem_nhds hx)
  obtain ⟨i, hi⟩ := late _ (isClopen_basicSet E) hs
  exact ⟨i, fun j hij ↦ hi _ (hij.trans (hg j)) hxE⟩

/-- The two-column hypothesis gives the negative direction of TBE-OP-11789.
Its consistency certificate is `Forcing.cohenTwoColumnsConsistent`. -/
theorem not_remainderFamilyTwoPowContinuum_of_cohen (h : Hypothesis) :
    ¬ RemainderFamilyTwoPowContinuum := by
  rintro ⟨𝒜, ⟨ho, hp⟩, hcard⟩
  have hle := remainderFamily_le_continuum_of_cohen h
    (fun U hU ↦ ⟨(ho U hU).1.isOpen, (ho U hU).2⟩) hp
  rw [hcard] at hle
  exact (Cardinal.cantor _).not_ge hle

end TopologyByExample.OpenProblems.CondensedTopology
