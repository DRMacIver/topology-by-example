/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BetaNatPermutations
public import TopologyByExample.Theorems.TowerUltrafilters

/-!
# Tower-generated ultrafilters as points of `ℕ*`

A tower-generated ultrafilter (`TowerUltrafilter.IsTowerGenerated`) is a point of the remainder
`ℕ*` with two properties used to study its autohomeomorphisms.

* It is a `P_𝔠`-point when `𝔱 = 𝔠` (`TowerUltrafilter.IsTowerGenerated.pContinuumPoint`): every
  intersection of fewer than `𝔠` neighbourhoods of the point is a neighbourhood.
* It is the intersection of a strictly decreasing well-ordered chain of length `𝔱` of clopen
  sets (`TowerUltrafilter.IsTowerGenerated.exists_chain`), namely the sets `A α*`.

Combined with `TowerUltrafilter.exists_pair`, under `𝔱 = 𝔠` there are two such points `p, q` of
`ℕ*` such that `q` is not the image of `p` under any map `ℕ → ℕ`
(`TowerUltrafilter.exists_pair_points`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal Filter TopologicalSpace

namespace TopologyByExample.TowerUltrafilter

open TopologyByExample.OpenProblems TopologyByExample.SetTheory

/-- The basic clopen set `A*` of free ultrafilters containing `A`. -/
def basicClopen (A : Set ℕ) : Set BetaNatRemainder := {V | A ∈ V.val}

theorem isOpen_basicClopen (A : Set ℕ) : IsOpen (basicClopen A) :=
  (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal

/-- A free ultrafilter containing `A` contains every set almost containing `A`. -/
theorem mem_of_almostSubset {V : BetaNatRemainder} {A B : Set ℕ} (hA : A ∈ V.val)
    (h : A ⊆* B) : B ∈ V.val := by
  have hfin : (A \ B)ᶜ ∈ V.val :=
    V.property (Filter.mem_cofinite.2 (by simpa using (almostSubset_iff.1 h)))
  exact mem_of_superset (inter_mem hA hfin) fun x hx => by
    by_contra hxB
    exact hx.2 ⟨hx.1, hxB⟩

theorem basicClopen_subset_of_almostSubset {A B : Set ℕ} (h : A ⊆* B) :
    basicClopen A ⊆ basicClopen B := fun _ hV => mem_of_almostSubset hV h

/-- Every neighbourhood of a point `p` contains a basic clopen set of `p`. -/
theorem exists_basicClopen_subset {U : Set BetaNatRemainder} (hU : IsOpen U)
    {p : BetaNatRemainder} (hp : p ∈ U) : ∃ S ∈ p.val, basicClopen S ⊆ U := by
  have hb := ultrafilterBasis_is_basis.induced (Subtype.val : BetaNatRemainder → Ultrafilter ℕ)
  obtain ⟨_, ⟨_, ⟨S, rfl⟩, rfl⟩, hpv, hvU⟩ := hb.exists_subset_of_mem_open hp hU
  exact ⟨S, hpv, hvU⟩

variable {q : Ultrafilter ℕ} {A : Idx → Set ℕ}

/-- The point of `ℕ*` given by a tower-generated ultrafilter. -/
def IsTowerGenerated.point (h : IsTowerGenerated q A) : BetaNatRemainder := ⟨q, h.le_cofinite⟩

/-- Under `𝔱 = 𝔠`, a tower-generated ultrafilter is a `P_𝔠`-point of `ℕ*`. -/
theorem IsTowerGenerated.pContinuumPoint (hT : 𝔱 = 𝔠) (h : IsTowerGenerated q A)
    (𝒰 : Set (Set BetaNatRemainder)) (h𝒰 : #𝒰 < (Cardinal.continuum : Cardinal.{0}))
    (hU : ∀ U ∈ 𝒰, IsOpen U ∧ h.point ∈ U) : h.point ∈ interior (⋂₀ 𝒰) := by
  have hex : ∀ i : 𝒰, ∃ S ∈ q, basicClopen S ⊆ i.val := fun i =>
    exists_basicClopen_subset (hU i.val i.property).1 (hU i.val i.property).2
  choose S hSq hSU using hex
  obtain ⟨R, hRq, hR⟩ := h.exists_pseudoIntersection S (hT ▸ h𝒰) hSq
  refine mem_interior.2 ⟨basicClopen R, ?_, isOpen_basicClopen R, hRq⟩
  intro V hV U hUm
  exact hSU ⟨U, hUm⟩ (mem_of_almostSubset hV (hR ⟨U, hUm⟩))

/-- A tower-generated ultrafilter is the intersection of the strictly decreasing well-ordered
chain `A α*` of clopen sets, of length `𝔱`. -/
theorem IsTowerGenerated.chain (h : IsTowerGenerated q A) :
    (∀ α, IsOpen (basicClopen (A α))) ∧
    (∀ β α : Idx, β < α → basicClopen (A α) ⊂ basicClopen (A β)) ∧
    (⋂ α, basicClopen (A α)) = {h.point} := by
  refine ⟨fun α => isOpen_basicClopen _, fun β α hβα => ?_, ?_⟩
  · refine (Set.ssubset_iff_of_subset
      (basicClopen_subset_of_almostSubset (h.decreasing hβα).1)).2 ?_
    obtain ⟨V, hV⟩ := BetaNatPerm.exists_mem_of_infinite (h.decreasing hβα).2
    refine ⟨V, mem_of_almostSubset hV (almostSubset_of_subset Set.sdiff_subset), fun hVα => ?_⟩
    exact V.val.empty_notMem (by simpa using inter_mem hVα hV)
  · ext V
    simp only [mem_iInter, mem_singleton_iff]
    constructor
    · intro hV
      exact Subtype.ext (h.eq_of_forall_mem V.property hV)
    · rintro rfl α
      exact (h.mem_iff _).2 ⟨α, AlmostSubset.refl _⟩

/-- **Two `P_𝔠`-points that are tower-chain points, the second not an image of the first.**
Assuming `𝔱 = 𝔠`, there are points `p, q` of `ℕ*`, each a `P_𝔠`-point and the intersection of a
strictly decreasing well-ordered chain of length `𝔠` of clopen sets, such that `q` is not the
image of `p` under any map `ℕ → ℕ`. -/
theorem exists_pair_points (hT : 𝔱 = 𝔠) :
    ∃ p q : BetaNatRemainder,
      (∀ 𝒰 : Set (Set BetaNatRemainder), #𝒰 < (Cardinal.continuum : Cardinal.{0}) →
        (∀ U ∈ 𝒰, IsOpen U ∧ p ∈ U) → p ∈ interior (⋂₀ 𝒰)) ∧
      (∀ 𝒰 : Set (Set BetaNatRemainder), #𝒰 < (Cardinal.continuum : Cardinal.{0}) →
        (∀ U ∈ 𝒰, IsOpen U ∧ q ∈ U) → q ∈ interior (⋂₀ 𝒰)) ∧
      (∃ (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I),
        #I = (Cardinal.continuum : Cardinal.{0}) ∧
        ∃ U : I → Set BetaNatRemainder, (∀ i, IsOpen (U i)) ∧ (∀ i j, i < j → U j ⊂ U i) ∧
          (⋂ i, U i) = {p}) ∧
      (∃ (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I),
        #I = (Cardinal.continuum : Cardinal.{0}) ∧
        ∃ U : I → Set BetaNatRemainder, (∀ i, IsOpen (U i)) ∧ (∀ i j, i < j → U j ⊂ U i) ∧
          (⋂ i, U i) = {q}) ∧
      ∀ f : ℕ → ℕ, q.val ≠ p.val.map f := by
  obtain ⟨p, q, A, B, hp, hq, hpq⟩ := exists_pair hT
  have hI : #Idx = (Cardinal.continuum : Cardinal.{0}) := by
    rw [mk_toType_towerLength, hT]
  refine ⟨hp.point, hq.point, hp.pContinuumPoint hT, hq.pContinuumPoint hT,
    ⟨Idx, inferInstance, inferInstance, hI, fun α => basicClopen (A α), hp.chain⟩,
    ⟨Idx, inferInstance, inferInstance, hI, fun α => basicClopen (B α), hq.chain⟩, hpq⟩

end TopologyByExample.TowerUltrafilter
