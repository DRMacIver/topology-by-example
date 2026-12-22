/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorontoOrder
public import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.TorontoOrder

/-!
# Hereditarily connected scattered spaces

These are exactly the well-orders with the lower set topology, or equivalently
the hereditarily connected Artinian T₀ spaces. The sizes of proper initial
segments characterise the Toronto property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ
open Ordinal hiding univ

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace HereditarilyConnectedSpace

variable [HereditarilyConnectedSpace X]

/-- The saturated subsets of a hereditarily connected space are linearly ordered. -/
theorem coherent : CoherentSpace X := by
  refine ⟨fun K L hk hs hl ht ↦ ?_⟩
  by_cases h : K ⊆ L
  · rwa [inter_eq_left.mpr h]
  obtain ⟨x, hx, hn⟩ := not_subset.mp h
  have h' : L ⊆ K := by
    intro y hy
    rcases specializes_or_specializes x y with hxy | hyx
    · exact (hn (isSaturated_iff_forall_specLE.mp ht y hy x hxy.mem_closure)).elim
    · exact isSaturated_iff_forall_specLE.mp hs x hx y hyx.mem_closure
  rwa [inter_eq_right.mpr h']

/-- In a hereditarily connected space a countable cover by proper open sets
would supply countable subcovers of all open covers. -/
theorem countablyCompact_of_not_lindelof (h : ¬LindelofSpace X) :
    CountablyCompactSpace X := by
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_countable_open_cover]
  intro U ho hc
  by_cases hfull : ∃ n, univ ⊆ U n
  · obtain ⟨n, hn⟩ := hfull
    exact ⟨{n}, fun x hx ↦ mem_iUnion₂.mpr ⟨n, by simp, hn hx⟩⟩
  exfalso
  apply h
  refine isLindelof_univ_iff.mp (isLindelof_of_countable_subcover ?_)
  intro ι V hv hV
  have hsub (n : ℕ) : ∃ i, U n ⊆ V i := by
    obtain ⟨x, hx, hn⟩ := not_subset.mp (not_exists.mp hfull n)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hV hx)
    exact ⟨i, (subset_or_subset (ho n) (hv i)).resolve_right fun he ↦ hn (he hi)⟩
  choose f hf using hsub
  refine ⟨range f, countable_range f, fun x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hc hx)
  exact mem_iUnion₂.mpr ⟨f n, mem_range_self n, hf n hn⟩

/-- A scattered hereditarily connected space carries the lower set topology
of a well-order. -/
theorem exists_wellOrder [ScatteredSpace X] :
    ∃ o : LinearOrder X, letI := o
      WellFoundedLT X ∧ Topology.IsLowerSet X := by
  let : LinearOrder X :=
    { le := Specializes
      le_refl := specializes_refl
      le_trans := fun _ _ _ h k ↦ h.trans k
      le_antisymm := fun _ _ h k ↦ (h.antisymm k).eq
      le_total := specializes_or_specializes
      toDecidableLE := Classical.decRel _ }
  have hw : WellFoundedLT X := by
    refine WellFounded.wellFounded_iff_has_min.mpr fun s hs ↦ ?_
    obtain ⟨x, hx, U, hu, hU⟩ :=
      scatteredSpace_iff_exists_isolated.mp (inferInstance : ScatteredSpace X) s hs
    refine ⟨x, hx, fun y hy hlt ↦ ?_⟩
    have h : y ⤳ x := hlt.le
    exact hlt.ne (hU ⟨h.pure_le_nhds hu, hy⟩)
  refine ⟨‹LinearOrder X›, hw, ⟨TopologicalSpace.ext_iff.mpr fun s ↦ ?_⟩⟩
  change IsOpen s ↔ IsLowerSet s
  refine ⟨fun h {_ _} hxy hy ↦ (show _ ⤳ _ from hxy).mem_open h hy, fun h ↦ ?_⟩
  rcases sᶜ.eq_empty_or_nonempty with he | hn
  · rw [compl_empty_iff.mp he]
    exact isOpen_univ
  obtain ⟨m, hm, hmin⟩ := wellFounded_lt.has_min sᶜ hn
  have he : s = (closure ({m} : Set X))ᶜ := by
    ext y
    rw [mem_compl_iff, ← specializes_iff_mem_closure]
    exact ⟨fun hy hmy ↦ hm (h hmy hy), fun hn ↦
      Classical.byContradiction fun hy ↦ hn (not_lt.mp (hmin y hy))⟩
  rw [he]
  exact isClosed_closure.isOpen_compl

/-- Under hereditary connectedness scatteredness forces the descending
chain condition on open sets. -/
theorem artinian_of_scattered [ScatteredSpace X] : ArtinianSpace X := by
  obtain ⟨_, _, _⟩ := exists_wellOrder (X := X)
  exact TorontoOrder.lower_artinian

/-- Every self-homeomorphism preserves the well-order and is the identity. -/
theorem rigid_of_scattered [ScatteredSpace X] : RigidSpace X := by
  obtain ⟨_, _, _⟩ := exists_wellOrder (X := X)
  have h (e : X ≃ₜ X) : StrictMono e :=
    (Topology.IsLowerSet.monotone_iff_continuous.mpr e.continuous).strictMono_of_injective
      e.injective
  refine ⟨fun e ↦ ?_⟩
  ext x
  exact le_antisymm (by simpa using (h e.symm).le_apply (x := e x)) (h e).le_apply

end HereditarilyConnectedSpace

namespace OrdinalLower

section Order

variable [LinearOrder X] [Topology.IsLowerSet X]

/-- Lower sets of a linear order form a chain, giving hereditary connectedness. -/
theorem hereditarilyConnected : HereditarilyConnectedSpace X := by
  apply hereditarilyConnectedSpace_iff_isChain_isOpen.mpr
  intro U hu V hv _
  by_cases h : U ⊆ V
  · exact Or.inl h
  obtain ⟨x, hx, hn⟩ := not_subset.mp h
  refine Or.inr fun y hy ↦ ?_
  have hxy : ¬x ≤ y := fun he ↦ hn (Topology.IsLowerSet.isOpen_iff_isLowerSet.mp hv he hy)
  exact Topology.IsLowerSet.isOpen_iff_isLowerSet.mp hu (le_of_not_ge hxy) hx

variable [WellFoundedLT X]

/-- The lower set topology of a well-order is Artinian. -/
theorem artinian : ArtinianSpace X := TorontoOrder.lower_artinian

/-- The lower set topology of a well-order is Toronto precisely for initial ordinals. -/
theorem toronto_iff : TorontoSpace X ↔ ∀ x : X, #(Iio x) < #X := by
  refine ⟨fun _ ↦ TorontoOrder.initial (Or.inr fun _ _ ↦
    Topology.IsLowerSet.specializes_iff_le.symm), fun hs ↦ ?_⟩
  refine TorontoOrder.of_initial (le_antisymm (ord_le.mpr le_rfl) ?_) (Or.inr inferInstance)
  refine le_of_forall_lt fun b hb ↦ ?_
  obtain ⟨x, rfl⟩ := (Ordinal.mem_range_typein_iff (α := X) (· < ·)).mpr hb
  exact Cardinal.lt_ord.mpr (hs x)

end Order

/-- A scattered hereditarily connected space is precisely a well-order
with the lower set topology. -/
theorem characterization :
    (HereditarilyConnectedSpace X ∧ ScatteredSpace X) ↔
      ∃ o : LinearOrder X, letI := o
        WellFoundedLT X ∧ Topology.IsLowerSet X := by
  constructor
  · rintro ⟨_, _⟩
    exact HereditarilyConnectedSpace.exists_wellOrder
  · rintro ⟨_, _, _⟩
    have : ArtinianSpace X := artinian
    exact ⟨hereditarilyConnected, ArtinianSpace.scattered⟩

end OrdinalLower

namespace HereditarilyConnectedSpace

variable [HereditarilyConnectedSpace X]

/-- Local finiteness forces every proper initial segment to be finite. -/
theorem toronto_of_locallyFinite [T0Space X] [LocallyFiniteSpace X] : TorontoSpace X := by
  rcases finite_or_infinite X with hf | hi
  · exact TorontoSpace.of_finite
  have : ScatteredSpace X := LocallyFiniteSpace.scattered
  obtain ⟨_, _, _⟩ := exists_wellOrder (X := X)
  apply OrdinalLower.toronto_iff.mpr
  intro x
  obtain ⟨U, hu, hf⟩ := LocallyFiniteSpace.out x
  rw [Topology.IsLowerSet.nhds_eq_principal_Iic, Filter.mem_principal] at hu
  exact (mk_le_mk_of_subset (Iio_subset_Iic_self.trans hu)).trans_lt
    ((lt_aleph0_iff_subtype_finite.mpr hf).trans_le (aleph0_le_mk X))

/-- In the uncountable locally countable case every proper initial segment
is countable. -/
theorem toronto_of_locallyCountable [ScatteredSpace X] [LocallyCountableSpace X]
    (h : ¬Countable X) : TorontoSpace X := by
  obtain ⟨_, _, _⟩ := exists_wellOrder (X := X)
  apply OrdinalLower.toronto_iff.mpr
  intro x
  obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out x
  rw [Topology.IsLowerSet.nhds_eq_principal_Iic, Filter.mem_principal] at hu
  exact (mk_le_mk_of_subset (Iio_subset_Iic_self.trans hu)).trans
    (mk_le_aleph0_iff.mpr hc.to_subtype) |>.trans_lt (lt_of_not_ge (mt mk_le_aleph0_iff.mp h))

end HereditarilyConnectedSpace

end TopologyByExample
