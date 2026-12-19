/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.OrbitTranslates
import Mathlib.Tactic.TypeStar

/-!
# Translates under commuting periodic homeomorphisms

Countable spread bounds the size of a maximal family of translates
isolating points of an orbit. Finite products of the labels of this
family suffice to cover that orbit by translates. With countably many
orbits we obtain separability from countable π-character and Lindelöfness
from local covering conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OrbitRestrictions

universe u

variable {X : Type u} [TopologicalSpace X] [AbelianHomeomorphismGroup X]
  [TorsionHomeomorphismGroup X] [CountableSpread X]

/-- Every open neighbourhood has countably many translates covering the
orbit of its point. -/
theorem cover_orbit {B : Set X} (ho : IsOpen B) {p : X} (hp : p ∈ B) :
    ∃ H : Set (X ≃ₜ X), H.Countable ∧ ∀ f : X ≃ₜ X, ∃ t ∈ H, t (f p) ∈ B := by
  let P : Set (Set ((X ≃ₜ X) × (X ≃ₜ X))) :=
    {S | ∀ i ∈ S, ∀ j ∈ S, i.2 (j.1 p) ∈ B ↔ i = j}
  have hchain : ∀ c ⊆ P, IsChain (· ⊆ ·) c → ∃ S ∈ P, ∀ a ∈ c, a ⊆ S := by
    intro c hc ht
    refine ⟨⋃₀ c, fun i hi j hj ↦ ?_, fun _ ha ↦ subset_sUnion_of_mem ha⟩
    obtain ⟨a, ha, hia⟩ := mem_sUnion.mp hi
    obtain ⟨b, hb, hjb⟩ := mem_sUnion.mp hj
    rcases ht.total ha hb with h | h
    · exact hc hb i (h hia) j hjb
    · exact hc ha i hia j (h hjb)
  obtain ⟨S, hs, hmax⟩ := zorn_subset P hchain
  have : Countable S :=
    CountableSpread.countable_index (fun i : S ↦ i.val.1 p)
      (fun i ↦ i.val.2 ⁻¹' B) (fun i ↦ ho.preimage i.val.2.continuous)
      fun i j ↦ (hs _ i.property _ j.property).trans Subtype.val_inj
  let word (l : List S) (a : Option S) :=
    l.foldr (fun i t ↦ i.val.1.trans t) (a.elim (Homeomorph.refl X) fun i ↦ i.val.2)
  let H := range fun z : List S × Option S ↦ word z.1 z.2
  have he : Homeomorph.refl X ∈ H := ⟨([], none), rfl⟩
  have ht (i : S) : i.val.2 ∈ H := ⟨([], some i), rfl⟩
  have hm (i : S) {t : X ≃ₜ X} (h : t ∈ H) : i.val.1.trans t ∈ H := by
    obtain ⟨⟨l, a⟩, rfl⟩ := h
    exact ⟨(i :: l, a), rfl⟩
  let bad (x : X) := ∀ t ∈ H, t x ∉ B
  have step (f g : X ≃ₜ X) (hf : bad (f p)) (hg : bad (g p)) : bad (g (f p)) := by
    intro t hth hb
    let u := (f, g.trans t)
    have hnew : u ∉ S := fun hu ↦ hf _ (ht ⟨u, hu⟩) hb
    have hmore : insert u S ∈ P := by
      rintro i (rfl | hi) j (rfl | hj)
      · exact iff_of_true hb rfl
      · refine iff_of_false ?_ (fun h ↦ hnew (h.symm ▸ hj))
        change t (g (j.1 p)) ∉ B
        have hc : g (j.1 p) = j.1 (g p) :=
          congrArg (fun h : X ≃ₜ X ↦ h p) (AbelianHomeomorphismGroup.out j.1 g)
        rw [hc]
        exact hg _ (hm ⟨j, hj⟩ hth)
      · exact iff_of_false (hf _ (ht ⟨i, hi⟩)) (fun h ↦ hnew (h ▸ hi))
      · exact hs i hi j hj
    exact hnew (hmax hmore (subset_insert u S) (mem_insert _ _))
  refine ⟨H, countable_range _, fun f ↦ ?_⟩
  by_contra! hf
  have hi (n : ℕ) (hn : 0 < n) :
      ∃ g : X ≃ₜ X, (g : X → X) = (f : X → X)^[n] ∧ bad (g p) := by
    induction n with
    | zero => exact (lt_irrefl _ hn).elim
    | succ n ih =>
      rcases n.eq_zero_or_pos with rfl | h
      · exact ⟨f, rfl, hf⟩
      obtain ⟨g, hg, hbad⟩ := ih h
      refine ⟨f.trans g, ?_, step f g hf hbad⟩
      change (g : X → X) ∘ f = _
      rw [hg, Function.iterate_succ]
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out f
  obtain ⟨g, hg, hbad⟩ := hi n hn
  have hgp : g p = p := congrFun (hg.trans hiter) p
  exact hbad _ he (hgp.symm ▸ hp)

/-- A countable family of points meets every translate of a given nonempty
open set, independently of the number of orbits. -/
theorem meet_periodic (B : Set X) (ho : IsOpen B) (hne : B.Nonempty) :
    ∃ D : Set X, D.Countable ∧ ∀ g : X ≃ₜ X, (D ∩ g '' B).Nonempty := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨H, hc, hm⟩ := cover_orbit ho hp
  refine ⟨(fun t : X ≃ₜ X ↦ t p) '' H, hc.image _, fun g ↦ ?_⟩
  obtain ⟨t, ht, hb⟩ := hm g.symm
  refine ⟨t p, ⟨t, ht, rfl⟩, t (g.symm p), hb, ?_⟩
  have h : g (t (g.symm p)) = t (g (g.symm p)) :=
    congrArg (fun u : X ≃ₜ X ↦ u (g.symm p)) (AbelianHomeomorphismGroup.out t g)
  simpa using h

omit [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X] in
private theorem countable_orbits [OpenOrbitsSpace X] :
    Countable (Quotient (homeoOrbitSetoid X)) := by
  let Q := Quotient (homeoOrbitSetoid X)
  refine CountableSpread.countable_index (fun q : Q ↦ q.out) _
    (fun q ↦ OpenOrbitsSpace.out q.out) fun i j ↦ ?_
  refine ⟨fun h ↦ ?_, by rintro rfl; exact ⟨Homeomorph.refl X, rfl⟩⟩
  exact i.out_eq.symm.trans ((Quotient.sound (s := homeoOrbitSetoid X) h).trans j.out_eq)

section Separability

variable [CountablePiCharacter X]

/-- Local π-bases at countably many orbit representatives suffice. -/
theorem separable_periodic [Countable (Quotient (homeoOrbitSetoid X))] : SeparableSpace X := by
  let Q := Quotient (homeoOrbitSetoid X)
  choose B hb using fun q : Q ↦ PiBounds.local_family q.out
  choose D hd hm using fun (q : Q) (n : ℕ) ↦ meet_periodic (B q n)
    ((hb q).1 _ (mem_range_self n)).1 ((hb q).1 _ (mem_range_self n)).2
  refine ⟨⋃ q, ⋃ n, D q n, countable_iUnion fun q ↦ countable_iUnion (hd q),
    dense_iff_inter_open.mpr fun U hu hne ↦ ?_⟩
  obtain ⟨x, hx⟩ := hne
  let q : Q := Quotient.mk (homeoOrbitSetoid X) x
  obtain ⟨g, hg⟩ := Quotient.exact (Quotient.out_eq q)
  obtain ⟨_, ⟨n, rfl⟩, hs⟩ := (hb q).2 (g ⁻¹' U) (hu.preimage g.continuous)
    (show g q.out ∈ U from hg.symm ▸ hx)
  obtain ⟨y, hy, hz⟩ := hm q n g
  exact ⟨y, image_subset_iff.mpr hs hz, mem_iUnion₂.mpr ⟨q, n, hy⟩⟩

/-- The finite orbit case of the periodic action criterion. -/
theorem separable_periodic_finite [FinitelyManyOrbitsSpace X] : SeparableSpace X := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  exact separable_periodic

/-- Open orbits are automatically countable in number under countable spread. -/
theorem separable_periodic_open [OpenOrbitsSpace X] : SeparableSpace X := by
  have := countable_orbits (X := X)
  exact separable_periodic

end Separability

/-- For commuting periodic homeomorphisms, countable spread and countably many
orbits, it suffices that each point has a neighbourhood covered by countably
many members of any given ambient open cover. -/
theorem lindelof_periodic [Countable (Quotient (homeoOrbitSetoid X))]
    (hl : ∀ p : X, ∃ B ∈ 𝓝 p, ∀ {ι : Type u} (U : ι → Set X), (∀ i, IsOpen (U i)) →
      univ ⊆ ⋃ i, U i → ∃ J : Set ι, J.Countable ∧ B ⊆ ⋃ i ∈ J, U i) :
    LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hu hc ↦ ?_⟩
  have orbit (p : X) : ∃ J : Set ι, J.Countable ∧
      ∀ g : X ≃ₜ X, g p ∈ ⋃ i ∈ J, U i := by
    obtain ⟨B, hb, hs⟩ := hl p
    obtain ⟨H, hh, ht⟩ := cover_orbit isOpen_interior (mem_interior_iff_mem_nhds.mpr hb)
    have := hh.to_subtype
    choose J hj hcov using fun t : H ↦ hs (fun i ↦ t.val.symm ⁻¹' U i)
      (fun i ↦ (hu i).preimage t.val.symm.continuous)
      (by rw [← preimage_iUnion]; exact fun x _ ↦ hc (mem_univ (t.val.symm x)))
    refine ⟨⋃ t, J t, countable_iUnion hj, fun g ↦ ?_⟩
    obtain ⟨t, h, hm⟩ := ht g
    obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (hcov ⟨t, h⟩ (interior_subset hm))
    exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨⟨t, h⟩, hi⟩, by simpa using he⟩
  let Q := Quotient (homeoOrbitSetoid X)
  choose J hj hcov using fun q : Q ↦ orbit q.out
  refine ⟨⋃ q, J q, countable_iUnion hj, fun x _ ↦ ?_⟩
  let q : Q := Quotient.mk (homeoOrbitSetoid X) x
  obtain ⟨g, hg⟩ := Quotient.exact (Quotient.out_eq q)
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hcov q g)
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨q, hi⟩, hg ▸ h⟩

private theorem lindelof_core [Countable (Quotient (homeoOrbitSetoid X))]
    [CoreCompactSpace X] : LindelofSpace X := by
  apply lindelof_periodic
  intro x
  obtain ⟨B, ho, hx, hw⟩ :=
    CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
  refine ⟨B, ho.mem_nhds hx, fun {ι} U hu hc ↦ ?_⟩
  obtain ⟨A, ha, hf, hb⟩ := hw.2 (range U) (forall_mem_range.mpr hu)
    (by rwa [sUnion_range])
  choose i hi using fun a : A ↦ ha a.property
  have := hf.to_subtype
  refine ⟨range i, countable_range _, fun y hy ↦ ?_⟩
  obtain ⟨a, h, hya⟩ := mem_sUnion.mp (hb hy)
  exact mem_iUnion₂.mpr ⟨_, mem_range_self ⟨a, h⟩, (hi ⟨a, h⟩).symm ▸ hya⟩

private theorem lindelof_local [Countable (Quotient (homeoOrbitSetoid X))]
    (hl : ∀ x : X, ∃ B ∈ 𝓝 x, IsLindelof B) : LindelofSpace X := by
  apply lindelof_periodic
  intro x
  obtain ⟨B, hb, hlb⟩ := hl x
  exact ⟨B, hb, fun U hu hc ↦ hlb.elim_countable_subcover U hu ((subset_univ B).trans hc)⟩

section FiniteOrbits

variable [FinitelyManyOrbitsSpace X]

/-- Core compactness gives neighbourhoods way below the whole space. -/
theorem lindelof_core_finite [CoreCompactSpace X] : LindelofSpace X := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  exact lindelof_core

/-- Compact neighbourhoods give Lindelöfness with finitely many orbits. -/
theorem lindelof_compact_finite [WeaklyLocallyCompactSpace X] : LindelofSpace X := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  refine lindelof_local fun x ↦ ?_
  obtain ⟨B, hc, hb⟩ := exists_compact_mem_nhds x
  exact ⟨B, hb, hc.isLindelof⟩

/-- Countable neighbourhoods give Lindelöfness with finitely many orbits. -/
theorem lindelof_countable_finite [LocallyCountableSpace X] : LindelofSpace X := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  refine lindelof_local fun x ↦ ?_
  obtain ⟨B, hb, hc⟩ := LocallyCountableSpace.out x
  exact ⟨B, hb, hc.isLindelof⟩

end FiniteOrbits

section OpenOrbits

variable [OpenOrbitsSpace X]

/-- Core compactness gives Lindelöfness with open orbits. -/
theorem lindelof_core_open [CoreCompactSpace X] : LindelofSpace X := by
  have := countable_orbits (X := X)
  exact lindelof_core

/-- Compact neighbourhoods give Lindelöfness with open orbits. -/
theorem lindelof_compact_open [WeaklyLocallyCompactSpace X] : LindelofSpace X := by
  have := countable_orbits (X := X)
  refine lindelof_local fun x ↦ ?_
  obtain ⟨B, hc, hb⟩ := exists_compact_mem_nhds x
  exact ⟨B, hb, hc.isLindelof⟩

/-- Countable neighbourhoods give Lindelöfness with open orbits. -/
theorem lindelof_countable_open [LocallyCountableSpace X] : LindelofSpace X := by
  have := countable_orbits (X := X)
  refine lindelof_local fun x ↦ ?_
  obtain ⟨B, hb, hc⟩ := LocallyCountableSpace.out x
  exact ⟨B, hb, hc.isLindelof⟩

end OpenOrbits

end TopologyByExample.OrbitRestrictions
