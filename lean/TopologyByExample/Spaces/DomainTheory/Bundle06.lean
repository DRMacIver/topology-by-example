/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DomainTheory.Bundle03
public import TopologyByExample.Spaces.General.Bundle31
public import TopologyByExample.Spaces.GroupsAndActions.Bundle04
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DomainTheory.Bundle01
public import TopologyByExample.Theorems.DomainTheory.Bundle02

/-!
# `TopologyByExample.Spaces.DomainTheory.Bundle06`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.ChenDcpo
section _Consolidated_001

/-!
# A compact second-countable core-compact non-sober Scott dcpo

This variant of Yuxu Chen's construction in *A non-sober core-compact
meet-continuous dcpo* gives the separation of core compactness and local
compactness for Scott spaces. We use the second-countability theorem of
Zhengmao He and Yujing Zhang for the last step.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology TopologicalSpace

namespace TopologyByExample.ChenDcpo

open Chen

private theorem high_point (n : ℕ) (t : ℝ) (ht : t < 1) :
    ∃ x : ChenDcpo, t < x.val.h ∧ ∀ j < n, x.val.A j = ∅ := by
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (max_lt ht zero_lt_one)
  have hf : Fits 1 (fun _ ↦ ∅) := fun j ↦ by simpa using cap_pos 1 j
  obtain ⟨p, hp, _, hm⟩ := realize n ((le_max_right _ _).trans_lt hq) hq' le_rfl hf
  exact ⟨p, ((le_max_left _ _).trans_lt hq).trans_eq hp.symm, hm⟩

instance : PreirreducibleSpace ChenDcpo where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨t, ht, n, hn⟩ := hu x hx
    obtain ⟨u, hu, m, hm⟩ := hv y hy
    obtain ⟨z, hz, he⟩ := high_point (max n m) (max t u)
      (max_lt (ht.trans x.val.high) (hu.trans y.val.high))
    exact ⟨z, trivial, hn ⟨(le_max_left _ _).trans_lt hz,
      fun j hj ↦ by simp [he j (hj.trans_le (le_max_left _ _))]⟩,
      hm ⟨(le_max_right _ _).trans_lt hz,
        fun j hj ↦ by simp [he j (hj.trans_le (le_max_right _ _))]⟩⟩

instance : CompactSpace ChenDcpo where
  isCompact_univ := by
    let p := ground fun _ ↦ Finset.univ
    have he : saturation {p} = univ := by
      apply eq_univ_of_forall
      intro x
      exact mem_saturation_iff.mpr ⟨p, rfl, spec_iff.mpr
        ⟨x.val.low, fun _ ↦ Finset.subset_univ _⟩⟩
    rw [← he]
    exact IsCompact.saturation isCompact_singleton

/-- Any prospective generic point is too low. -/
theorem not_soberSpace : ¬SoberSpace ChenDcpo := by
  intro h
  have hi : IsIrreducible (univ : Set ChenDcpo) :=
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hi isClosed_univ
  obtain ⟨y, hy, _⟩ := high_point 0 _ x.val.high
  have hle : y ≤ x := spec_iff.mp (specLE_iff_specializes.mpr (hx.specializes trivial))
  exact hy.not_ge hle.1

/-- Approaching height one gives countably many dense open sets with empty intersection. -/
theorem not_baireSpace : ¬BaireSpace ChenDcpo := by
  intro h
  obtain ⟨u, _, hu, ht⟩ := exists_seq_strictMono_tendsto (1 : ℝ)
  let U := fun n ↦ {x : ChenDcpo | u n < x.val.h}
  have ho (n) : IsOpen (U n) := fun _ hx ↦ ⟨_,hx,0,fun _ hy ↦ hy.1⟩
  have hd (n) : Dense (U n) := by
    obtain ⟨x, hx, _⟩ := high_point 0 _ (hu n)
    exact (ho n).dense ⟨x,hx⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  obtain ⟨n, hn⟩ := ((tendsto_order.mp ht).1 _ x.val.high).exists
  exact hn.not_ge (show u n < x.val.h from mem_iInter.mp hx n).le

/-- First countability and non-sobriety rule out well-filteredness. -/
theorem not_wellFilteredSpace : ¬WellFilteredSpace ChenDcpo := by
  intro h
  have : QuasiSober ChenDcpo :=
    FirstCountableWellFilteredSober.quasiSober_of_firstCountable_of_wellFiltered
  exact not_soberSpace {}

/-- Second countability and non-sobriety rule out local compactness. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace ChenDcpo := by
  intro h
  exact not_soberSpace SecondScott.soberSpace

end TopologyByExample.ChenDcpo

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.DomainFullT4
section _Consolidated_002

/-!
# Intersecting closed and open sets in domains

The least point, when present, witnesses ultraconnectedness. When there
are two minimal points on separate branches, testing hyperconnectedness
and normality distinguishes the resulting spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem least_point (p : X) (h : ∀ x, SpecLE p x) : UltraconnectedSpace X :=
  ⟨fun x y ↦ ⟨p, h x, h y⟩⟩

private theorem directed_points (h : ∀ x y : X, ∃ z, SpecLE x z ∧ SpecLE y z) :
    PreirreducibleSpace X := by
  constructor
  rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
  obtain ⟨z, ha, hb⟩ := h x y
  exact ⟨z, trivial, specLE_iff_forall_isOpen.mp ha U hu hx,
    specLE_iff_forall_isOpen.mp hb V hv hy⟩

private theorem greatest_point (p : X) (h : ∀ x, SpecLE x p) : PreirreducibleSpace X :=
  directed_points fun x y ↦ ⟨p, h x, h y⟩

/-- The point omitting all letters at height zero lies below every point. -/
theorem ChenDcpo.ultraconnectedSpace : UltraconnectedSpace ChenDcpo :=
  least_point (ground fun _ ↦ Finset.univ) fun x ↦
    spec_iff.mpr ⟨x.val.low, fun _ ↦ Finset.subset_univ _⟩

/-- Zero lies in all singleton closures. -/
theorem NatUpperSpace.ultraconnectedSpace : UltraconnectedSpace NatUpperSpace :=
  least_point ⟨0⟩ fun _ ↦ specLE_iff.mpr (Nat.zero_le _)

/-- Intersect two rays by taking a maximum. -/
theorem NatUpperSpace.preirreducibleSpace : PreirreducibleSpace NatUpperSpace :=
  directed_points fun x y ↦ ⟨⟨max x.val y.val⟩, specLE_iff.mpr (le_max_left _ _),
    specLE_iff.mpr (le_max_right _ _)⟩

/-- Zero lies in all singleton closures. -/
theorem NatTopScottSpace.ultraconnectedSpace : UltraconnectedSpace NatTopScottSpace :=
  least_point ⟨⊥⟩ fun _ ↦ specLE_iff.mpr bot_le

/-- The top belongs to every nonempty open. -/
theorem NatTopScottSpace.preirreducibleSpace : PreirreducibleSpace NatTopScottSpace :=
  greatest_point ⟨⊤⟩ fun _ ↦ specLE_iff.mpr le_top

/-- Zero lies in all singleton closures. -/
theorem NatTwoTopsAlexSpace.ultraconnectedSpace : UltraconnectedSpace NatTwoTopsAlexSpace := by
  apply least_point ⟨Sum.inl 0⟩
  rintro ⟨n | b⟩
  · exact specLE_iff.mpr (Or.inr (Or.inr ⟨0, n, rfl, rfl, Nat.zero_le _⟩))
  · exact specLE_iff.mpr (Or.inr (Or.inl ⟨rfl, rfl⟩))

/-- Zero lies in all singleton closures. -/
theorem OmegaOneSuccScottSpace.ultraconnectedSpace : UltraconnectedSpace OmegaOneSuccScottSpace :=
  least_point ⟨⊥⟩ fun _ ↦ specLE_iff.mpr bot_le

/-- The top belongs to every nonempty open. -/
theorem OmegaOneSuccScottSpace.preirreducibleSpace : PreirreducibleSpace OmegaOneSuccScottSpace :=
  greatest_point ⟨⊤⟩ fun _ ↦ specLE_iff.mpr le_top

/-- The empty set lies in all singleton closures. -/
theorem PowerNatScottSpace.ultraconnectedSpace : UltraconnectedSpace PowerNatScottSpace :=
  least_point ⟨∅⟩ fun _ ↦ specLE_iff.mpr (empty_subset _)

/-- The full set belongs to every nonempty open. -/
theorem PowerNatScottSpace.preirreducibleSpace : PreirreducibleSpace PowerNatScottSpace :=
  greatest_point ⟨univ⟩ fun _ ↦ specLE_iff.mpr (subset_univ _)

/-- Zero lies in all singleton closures. -/
theorem UnitIntervalScottSpace.ultraconnectedSpace : UltraconnectedSpace UnitIntervalScottSpace :=
  least_point zero fun x ↦ specLE_iff.mpr x.val.property.1

/-- One belongs to every nonempty open. -/
theorem UnitIntervalScottSpace.preirreducibleSpace : PreirreducibleSpace UnitIntervalScottSpace :=
  greatest_point one fun x ↦ specLE_iff.mpr x.val.property.2

namespace SierpinskiCube

private theorem spec {x y : SierpinskiCube} (h : ∀ i, x i → y i) : SpecLE x y := by
  rw [specLE_iff_forall_isOpen]
  intro U hu hx
  obtain ⟨I, u, hh, hsub⟩ := isOpen_pi_iff.mp hu x hx
  exact hsub fun i hi ↦ IsUpper.isUpperSet_of_isOpen (hh i hi).1 (h i) (hh i hi).2

/-- The all-false point lies in all singleton closures. -/
theorem ultraconnectedSpace : UltraconnectedSpace SierpinskiCube :=
  least_point (fun _ ↦ False) fun _ ↦ spec fun _ ↦ False.elim

/-- The all-true point belongs to every nonempty open. -/
theorem preirreducibleSpace : PreirreducibleSpace SierpinskiCube :=
  greatest_point (fun _ ↦ True) fun _ ↦ spec fun _ _ ↦ trivial

end SierpinskiCube

namespace SpecRealSpace

/-- The generic point belongs to every nonempty open. -/
theorem preirreducibleSpace : PreirreducibleSpace SpecRealSpace :=
  greatest_point ⟨none⟩ fun _ ↦ specLE_iff.mpr (Or.inr rfl)

/-- Two distinct reals give disjoint singleton closures. -/
theorem not_ultraconnectedSpace : ¬ UltraconnectedSpace SpecRealSpace := by
  intro h
  obtain ⟨z, ha, hb⟩ := h.closure_inter_closure_nonempty ⟨some 0⟩ ⟨some 1⟩
  have a := (specLE_iff.mp ha).resolve_right (by simp)
  have b := (specLE_iff.mp hb).resolve_right (by simp)
  simpa using a.symm.trans b

end SpecRealSpace

namespace OmegaOneTwoCopiesAlexSpace

/-- A point of strictly larger height lies above both given points. -/
theorem preirreducibleSpace : PreirreducibleSpace OmegaOneTwoCopiesAlexSpace := by
  apply directed_points
  intro x y
  let α := max x.val.1 y.val.1
  exact ⟨⟨Order.succ α, false⟩, specLE_iff.mpr (Or.inr
    (lt_of_le_of_lt (le_max_left _ _) (Order.lt_succ _))),
    specLE_iff.mpr (Or.inr (lt_of_le_of_lt (le_max_right _ _) (Order.lt_succ _)))⟩

/-- No point lies below both copies of zero. -/
theorem not_ultraconnectedSpace : ¬ UltraconnectedSpace OmegaOneTwoCopiesAlexSpace := by
  intro h
  obtain ⟨z, ha, hb⟩ := h.closure_inter_closure_nonempty ⟨⊥, false⟩ ⟨⊥, true⟩
  have a := (specLE_iff.mp ha).resolve_right (not_lt.mpr bot_le)
  have b := (specLE_iff.mp hb).resolve_right (not_lt.mpr bot_le)
  cases a.symm.trans b

end OmegaOneTwoCopiesAlexSpace

namespace TwoChainsTopScottSpace

/-- The common top belongs to every nonempty open. -/
theorem preirreducibleSpace : PreirreducibleSpace TwoChainsTopScottSpace :=
  greatest_point ⟨Sum.inr ()⟩ fun _ ↦ specLE_iff.mpr (Or.inl rfl)

/-- The two chains have no common lower bound. -/
theorem not_ultraconnectedSpace : ¬ UltraconnectedSpace TwoChainsTopScottSpace := by
  intro h
  obtain ⟨z, ha, hb⟩ := h.closure_inter_closure_nonempty
    ⟨Sum.inl (0, false)⟩ ⟨Sum.inl (0, true)⟩
  obtain ⟨_, _, _, hz, he, -⟩ := (specLE_iff.mp ha).resolve_left (by simp)
  obtain ⟨_, _, _, hz', he', -⟩ := (specLE_iff.mp hb).resolve_left (by simp)
  simp only [Sum.inl.injEq, Prod.mk.injEq] at he he'
  have hd := hz.symm.trans hz'
  simp [← he.2, ← he'.2] at hd

end TwoChainsTopScottSpace

namespace TwoOmegaOneTopScottSpace

/-- The common top belongs to every nonempty open. -/
theorem preirreducibleSpace : PreirreducibleSpace TwoOmegaOneTopScottSpace :=
  greatest_point ⟨Sum.inr ()⟩ fun _ ↦ specLE_iff.mpr (Or.inl rfl)

/-- The two chains have no common lower bound. -/
theorem not_ultraconnectedSpace : ¬ UltraconnectedSpace TwoOmegaOneTopScottSpace := by
  intro h
  obtain ⟨z, ha, hb⟩ := h.closure_inter_closure_nonempty
    ⟨Sum.inl (⊥, false)⟩ ⟨Sum.inl (⊥, true)⟩
  obtain ⟨_, _, _, hz, he, -⟩ := (specLE_iff.mp ha).resolve_left (by simp)
  obtain ⟨_, _, _, hz', he', -⟩ := (specLE_iff.mp hb).resolve_left (by simp)
  simp only [Sum.inl.injEq, Prod.mk.injEq] at he he'
  have hd := hz.symm.trans hz'
  simp [← he.2, ← he'.2] at hd

end TwoOmegaOneTopScottSpace

namespace NonCoherentAlexandrovSpace

/-- The two minimal points are closed, but their neighbourhoods share every natural. -/
theorem not_normalSpace : ¬ NormalSpace NonCoherentAlexandrovSpace := by
  intro h
  let p (b : Bool) : NonCoherentAlexandrovSpace := ⟨Sum.inl b⟩
  have cl (b) : IsClosed ({p b} : Set NonCoherentAlexandrovSpace) := by
    apply isClosed_of_closure_subset
    intro x hx
    exact (specLE_iff.mp hx).resolve_right (by simp [p])
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ :=
    normal_separation (cl false) (cl true) (by simp [p])
  have below (b) : SpecLE (p b) ⟨Sum.inr 0⟩ := specLE_iff.mpr (Or.inr ⟨rfl, rfl⟩)
  exact disjoint_left.mp hd
    (specLE_iff_forall_isOpen.mp (below false) U hu (ha rfl))
    (specLE_iff_forall_isOpen.mp (below true) V hv (hb rfl))

/-- Each natural number is isolated. -/
theorem isolated (n : ℕ) : IsOpen ({⟨Sum.inr n⟩} : Set NonCoherentAlexandrovSpace) := by
  apply isOpen_iff.mpr
  rintro x rfl y (rfl | h)
  · rfl
  · simp at h

/-- A maximal point is isolated. -/
theorem hasIsolatedPoint : HasIsolatedPoint NonCoherentAlexandrovSpace :=
  ⟨_, isolated 0⟩

/-- Distinct natural numbers have disjoint singleton neighbourhoods. -/
theorem not_preirreducibleSpace : ¬ PreirreducibleSpace NonCoherentAlexandrovSpace := by
  intro h
  obtain ⟨z, -, rfl, hz⟩ := h.isPreirreducible_univ _ _ (isolated 0) (isolated 1)
    ⟨_, trivial, rfl⟩ ⟨_, trivial, rfl⟩
  cases hz

/-- Join all points to the natural number zero by paths through a minimal point. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace NonCoherentAlexandrovSpace := by
  let p : NonCoherentAlexandrovSpace := ⟨Sum.inr 0⟩
  have aux (x : NonCoherentAlexandrovSpace) : Joined x p := by
    obtain ⟨b, hb⟩ : ∃ b : Bool, SpecLE ⟨Sum.inl b⟩ x := by
      rcases x with ⟨b | n⟩
      · exact ⟨b, specLE_iff.mpr (Or.inl rfl)⟩
      · exact ⟨false, specLE_iff.mpr (Or.inr ⟨rfl, rfl⟩)⟩
    have hp : SpecLE ⟨Sum.inl b⟩ p := specLE_iff.mpr (Or.inr ⟨rfl, rfl⟩)
    exact ((specLE_iff_specializes.mp hb).joinedIn (F := univ) trivial trivial).joined.trans
      ((specLE_iff_specializes.mp hp).joinedIn (F := univ) trivial trivial).joined.symm
  exact ⟨fun x y ↦ (aux x).trans (aux y).symm⟩

end NonCoherentAlexandrovSpace

namespace NatTwoTopsAlexSpace

/-- Each top point is isolated. -/
theorem isolated (b : Bool) : IsOpen ({⟨Sum.inr b⟩} : Set NatTwoTopsAlexSpace) := by
  apply isOpen_iff.mpr
  rintro x rfl y (rfl | h | ⟨_, _, h, -⟩)
  · rfl
  · simp at h
  · cases h

/-- A top point is isolated. -/
theorem hasIsolatedPoint : HasIsolatedPoint NatTwoTopsAlexSpace :=
  ⟨_, isolated false⟩

/-- The two top points have disjoint singleton neighbourhoods. -/
theorem not_preirreducibleSpace : ¬ PreirreducibleSpace NatTwoTopsAlexSpace := by
  intro h
  obtain ⟨z, -, rfl, hz⟩ := h.isPreirreducible_univ _ _ (isolated false) (isolated true)
    ⟨_, trivial, rfl⟩ ⟨_, trivial, rfl⟩
  cases hz

end NatTwoTopsAlexSpace

end TopologyByExample

end

end _Consolidated_002
