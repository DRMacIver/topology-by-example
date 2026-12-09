/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.OpenProblems.GeneralAndOrdered

/-!
# Property `(a)` for Ψ-spaces of size `ℵ₁` under `MA(ℵ₁)`

For an almost disjoint family `𝒜` of infinite subsets of `ℕ` with `#𝒜 ≤ ℵ₁`, Martin's axiom for
`ℵ₁` makes the Ψ-space `PsiSpace 𝒜` satisfy Matveev's property `(a)`: for every open cover `𝒰`
and every dense set `D` there is a closed discrete `E ⊆ D` whose star with respect to `𝒰` is the
whole space.

The combinatorial core (`exists_finite_inter_and_meets`) is a set `C ⊆ ℕ` that is almost
disjoint from every member `a` of `𝒜` and still meets a prescribed cofinite part `T a` of each
member. It comes from a `σ`-centred forcing whose conditions are a finite set of naturals and a
finite subfamily of `𝒜`, each member of which the finite set already meets inside `T`; a stronger
condition may add only numbers outside the members of the subfamily.

## Main results

* `exists_finite_inter_and_meets`: the combinatorial core, from `MA(ℵ₁)`.
* `hasPropertyA_psiSpace`: under `MA(ℵ₁)`, `PsiSpace 𝒜` has property `(a)` when `#𝒜 ≤ ℵ₁`.
* `exists_almostDisjointFamily_mk_eq_aleph_one`: an almost disjoint family of size `ℵ₁` (in ZFC).

## References

That `Ψ(𝒜)` has property `(a)` whenever `|𝒜| < 𝔭` is Proposition 1.3 of S. Gomes da Silva,
*Closed discrete subsets of separable spaces and relative versions of normality, countable
paracompactness and property (a)*, Comment. Math. Univ. Carolin. 52 (2011), no. 3, 435–444,
where it is quoted from the literature without proof. The direct forcing argument here, for
`|𝒜| ≤ ℵ₁` under `MA(ℵ₁)`, is the agents' own and has not been checked by a human; it is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4756

open TopologyByExample.SetTheory TopologyByExample.OpenProblems.GeneralAndOrdered

variable {𝒜 : Set (Set ℕ)}

/-- Conditions of the forcing: a finite set of naturals `s` and a finite subfamily `F` of `𝒜`,
such that `s` meets `T a` for every `a ∈ F`. -/
structure MeetCond (𝒜 : Set (Set ℕ)) (T : 𝒜 → Set ℕ) where
  /-- The finite approximation of the generic set. -/
  s : Finset ℕ
  /-- The members of `𝒜` that the generic set must henceforth avoid. -/
  F : Finset 𝒜
  /-- The approximation already meets `T a` for each promised member `a`. -/
  meets : ∀ a ∈ F, ((s : Set ℕ) ∩ T a).Nonempty

/-- A condition `q` extends `p` when it enlarges both parts and adds only numbers lying outside
every member of `p`'s subfamily. -/
instance (T : 𝒜 → Set ℕ) : Preorder (MeetCond 𝒜 T) where
  le p q := p.s ⊆ q.s ∧ p.F ⊆ q.F ∧ ∀ n ∈ q.s, n ∉ p.s → ∀ a ∈ p.F, n ∉ (a : Set ℕ)
  le_refl _ := ⟨subset_rfl, subset_rfl, fun _ hn hn' ↦ absurd hn hn'⟩
  le_trans _ q _ h1 h2 :=
    ⟨h1.1.trans h2.1, h1.2.1.trans h2.2.1, fun n hn hnp a ha ↦ by
      by_cases hnq : n ∈ q.s
      · exact h1.2.2 n hnq hnp a ha
      · exact h2.2.2 n hn hnq a (h1.2.1 ha)⟩

instance (T : 𝒜 → Set ℕ) : Nonempty (MeetCond 𝒜 T) :=
  ⟨⟨∅, ∅, fun a ha ↦ absurd ha (Finset.notMem_empty a)⟩⟩

/-- The forcing is `σ`-centred: conditions with the same finite set are compatible. -/
theorem meetCond_sigmaCentred (T : 𝒜 → Set ℕ) : IsSigmaCentred (MeetCond 𝒜 T) := by
  classical
  refine ⟨range (fun s : Finset ℕ ↦ {p : MeetCond 𝒜 T | p.s = s}), countable_range _, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩ G hG
    have hqs : ∀ q ∈ G, q.s = s := fun q hq ↦ hG (Finset.mem_coe.2 hq)
    refine ⟨⟨s, G.biUnion (fun q ↦ q.F), fun a ha ↦ ?_⟩, fun q hq ↦
      ⟨(hqs q hq).subset, Finset.subset_biUnion_of_mem _ hq, ?_⟩⟩
    · obtain ⟨q, hq, haq⟩ := Finset.mem_biUnion.1 ha
      simpa [hqs q hq] using q.meets a haq
    · intro m hm hmq _ _; exact (hmq (by rw [hqs q hq]; exact hm)).elim
  · exact eq_univ_of_forall fun p ↦
      mem_sUnion.2 ⟨{q : MeetCond 𝒜 T | q.s = p.s}, ⟨p.s, rfl⟩, rfl⟩

/-- **The combinatorial core.** Under `MA(ℵ₁)`, for an almost disjoint family `𝒜` with
`#𝒜 ≤ ℵ₁` and cofinite parts `T a` of its members, there is a set of naturals almost disjoint
from every member `a` and meeting every `T a`. -/
theorem exists_finite_inter_and_meets (hMA : MartinsAxiomKappa ℵ₁)
    (h𝒜 : IsAlmostDisjointFamily 𝒜) (hcard : #𝒜 ≤ ℵ₁) (T : 𝒜 → Set ℕ)
    (hT : ∀ a : 𝒜, ((a : Set ℕ) \ T a).Finite) :
    ∃ C : Set ℕ, ∀ a : 𝒜, (C ∩ a).Finite ∧ (C ∩ T a).Nonempty := by
  classical
  let D : Set (Set (MeetCond 𝒜 T)) := range (fun a : 𝒜 ↦ {p : MeetCond 𝒜 T | a ∈ p.F})
  have hD : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨a, rfl⟩
    refine ⟨fun p q hpq hp ↦ hpq.2.1 hp, fun p ↦ ?_⟩
    by_cases hap : a ∈ p.F
    · exact ⟨p, hap, le_rfl⟩
    -- Choose `n ∈ T a` outside every member of `p.F`.
    have hfin : (((a : Set ℕ) \ T a) ∪ ⋃ b ∈ p.F, ((a : Set ℕ) ∩ b)).Finite := by
      refine (hT a).union (p.F.finite_toSet.biUnion fun b hb ↦ ?_)
      have hba : b ≠ a := fun h ↦ hap (h ▸ hb)
      exact h𝒜.finite_inter a.property b.property fun h ↦ hba (Subtype.ext h.symm)
    obtain ⟨n, hna, hn⟩ := ((h𝒜.infinite_members a a.property).sdiff hfin).nonempty
    have hnT : n ∈ T a := by
      by_contra h; exact hn (Or.inl ⟨hna, h⟩)
    have hnb : ∀ b ∈ p.F, n ∉ (b : Set ℕ) := fun b hb hnb ↦
      hn (Or.inr (mem_iUnion₂.2 ⟨b, hb, hna, hnb⟩))
    refine ⟨⟨insert n p.s, insert a p.F, fun b hb ↦ ?_⟩, Finset.mem_insert_self _ _,
      Finset.subset_insert _ _, Finset.subset_insert _ _, fun m hm hmp b hb ↦ ?_⟩
    · rcases Finset.mem_insert.1 hb with rfl | hb
      · exact ⟨n, by simp, hnT⟩
      · obtain ⟨k, hk, hkT⟩ := p.meets b hb
        exact ⟨k, by simp [Finset.mem_coe.1 hk], hkT⟩
    · rcases Finset.mem_insert.1 hm with rfl | hm
      · exact hnb b hb
      · exact (hmp hm).elim
  have hDcard : #D ≤ ℵ₁ := Cardinal.mk_range_le.trans hcard
  obtain ⟨G, ⟨-, hGdir, -⟩, hmeet⟩ :=
    hMA (MeetCond 𝒜 T) (isSigmaCentred_ccc (meetCond_sigmaCentred T)) D hD hDcard
  refine ⟨{n | ∃ p ∈ G, n ∈ p.s}, fun a ↦ ?_⟩
  obtain ⟨p, hpG, hpa⟩ := hmeet _ ⟨a, rfl⟩
  constructor
  · refine p.s.finite_toSet.subset fun n ⟨⟨r, hrG, hnr⟩, hna⟩ ↦ ?_
    by_contra hnp
    obtain ⟨q, -, hpq, hrq⟩ := hGdir p hpG r hrG
    exact hpq.2.2 n (hrq.1 hnr) (fun h ↦ hnp (Finset.mem_coe.2 h)) a hpa hna
  · obtain ⟨n, hn, hnT⟩ := p.meets a hpa
    exact ⟨n, ⟨p, hpG, hn⟩, hnT⟩

/-- **Property `(a)` for small Ψ-spaces under `MA(ℵ₁)`.** If `𝒜` is an almost disjoint family
with `#𝒜 ≤ ℵ₁`, then under `MA(ℵ₁)` the space `PsiSpace 𝒜` has property `(a)`. -/
theorem hasPropertyA_psiSpace (hMA : MartinsAxiomKappa ℵ₁) (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (hcard : #𝒜 ≤ ℵ₁) : HasPropertyA (PsiSpace 𝒜) := by
  classical
  intro 𝒰 hopen hcover D hD
  have hcov : ∀ x : PsiSpace 𝒜, ∃ U ∈ 𝒰, x ∈ U := fun x ↦
    mem_sUnion.1 (hcover.symm ▸ mem_univ x)
  choose U hU𝒰 haU using fun a : 𝒜 ↦ hcov (PsiSpace.point a)
  obtain ⟨C, hC⟩ := exists_finite_inter_and_meets hMA h𝒜 hcard
    (fun a ↦ PsiSpace.nat ⁻¹' U a) (fun a ↦ hopen _ (hU𝒰 a) a (haU a))
  let W : Set ℕ := {n | ∀ a : 𝒜, PsiSpace.nat n ∉ U a}
  let E : Set (PsiSpace 𝒜) := PsiSpace.nat '' (C ∪ W)
  have hmemE : ∀ n, PsiSpace.nat n ∈ E ↔ n ∈ C ∪ W := fun n ↦
    ⟨fun ⟨m, hm, hmn⟩ ↦ PsiSpace.nat.inj hmn ▸ hm, fun h ↦ ⟨n, h, rfl⟩⟩
  -- Each `U a` meets `E`.
  have hUE : ∀ a : 𝒜, (E ∩ U a).Nonempty := fun a ↦ by
    obtain ⟨n, hnC, hnU⟩ := (hC a).2
    exact ⟨PsiSpace.nat n, ⟨n, Or.inl hnC, rfl⟩, hnU⟩
  refine ⟨E, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨n, -, rfl⟩
    obtain ⟨y, hy, hyD⟩ := hD.inter_open_nonempty {PsiSpace.nat n}
      (PsiSpace.isOpen_singleton_nat n) ⟨_, rfl⟩
    exact (mem_singleton_iff.1 hy) ▸ hyD
  · rw [← isOpen_compl_iff, PsiSpace.isOpen_iff]
    intro a _
    refine ((hC a).1.union ((hopen _ (hU𝒰 a) a (haU a)))).subset ?_
    rintro n ⟨hna, hnE⟩
    have hnE' : n ∈ C ∪ W := (hmemE n).1 (not_not.1 hnE)
    rcases hnE' with hnC | hnW
    · exact Or.inl ⟨hnC, hna⟩
    · exact Or.inr ⟨hna, hnW a⟩
  · refine isDiscrete_iff_discreteTopology.2 (discreteTopology_iff_isOpen_singleton.2 ?_)
    rintro ⟨_, n, -, rfl⟩
    have := (PsiSpace.isOpen_singleton_nat (𝒜 := 𝒜) n).preimage
      (continuous_subtypeVal (p := (· ∈ E)))
    convert this using 1
    ext ⟨y, hy⟩
    simp [Subtype.ext_iff]
  · refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | point a => exact mem_sUnion.2 ⟨U a, ⟨hU𝒰 a, hUE a⟩, haU a⟩
    | nat n =>
      by_cases hnW : n ∈ W
      · obtain ⟨V, hV, hnV⟩ := hcov (PsiSpace.nat n)
        exact mem_sUnion.2 ⟨V, ⟨hV, PsiSpace.nat n, (hmemE n).2 (Or.inr hnW), hnV⟩, hnV⟩
      · obtain ⟨a, ha⟩ : ∃ a : 𝒜, PsiSpace.nat n ∈ U a := by
          by_contra h; push Not at h; exact hnW h
        exact mem_sUnion.2 ⟨U a, ⟨hU𝒰 a, hUE a⟩, ha⟩

/-- There is an almost disjoint family of infinite subsets of `ℕ` of cardinality exactly `ℵ₁`:
a subfamily of the continuum-sized family of binary-branch codes. -/
theorem exists_almostDisjointFamily_mk_eq_aleph_one :
    ∃ 𝒜 : Set (Set ℕ), IsAlmostDisjointFamily 𝒜 ∧ #𝒜 = ℵ₁ := by
  have hc : #binaryBranchFamily = 𝔠 := by
    rw [binaryBranchFamily, Cardinal.mk_range_eq _ injective_binaryBranch]
    simp
  obtain ⟨𝒜, h𝒜, hcard⟩ := Cardinal.le_mk_iff_exists_subset.1
    (hc.symm ▸ Cardinal.aleph_one_le_continuum : ℵ₁ ≤ #binaryBranchFamily)
  exact ⟨𝒜, ⟨fun A hA ↦ almostDisjoint_binaryBranchFamily.infinite_members A (h𝒜 hA),
    almostDisjoint_binaryBranchFamily.finite_inter.mono h𝒜⟩, hcard⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4756
