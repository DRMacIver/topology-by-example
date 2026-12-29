/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DSeven.Pack
import all TopologyByExample.Theorems.AlmostPRemainder
import TopologyByExample.Spaces.TinyBundle006
import Mathlib.Topology.Compactness.Paracompact

/-!
# Open traces on the Stone–Čech remainder

An open set has nonempty trace precisely when it escapes every compact
set. A sequence escaping a compact exhaustion admits a remainder limit
which belongs to every trace containing the sequence, and avoids traces
missed by the sequence eventually.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.DSeven

open Set Filter Topology Cardinal Function

variable {X : Type} [TopologicalSpace X]

/-- The remainder of `X`. -/
abbrev Rem (X : Type) [TopologicalSpace X] := PearlTopologyProceedings2.StoneCechRemainder X

/-- The trace of the largest open extension of an open set. -/
def ext (U : Set X) : Set (Rem X) := Subtype.val ⁻¹' (closure (stoneCechUnit '' Uᶜ))ᶜ

theorem ext_open (U : Set X) : IsOpen (ext U) :=
  isClosed_closure.isOpen_compl.preimage continuous_subtypeVal

theorem ext_mono {U V : Set X} (h : U ⊆ V) : ext U ⊆ ext V :=
  preimage_mono (compl_subset_compl.mpr (closure_mono (image_mono (compl_subset_compl.mpr h))))

theorem ext_inter {U V : Set X} : ext (U ∩ V) = ext U ∩ ext V := by
  simp only [ext, compl_inter, image_union, closure_union, compl_union, preimage_inter]

theorem ext_closure {U : Set X} {p : Rem X} (hp : p ∈ ext U) :
    p.val ∈ closure (stoneCechUnit '' U) := by
  have hh : p.val ∈ closure (stoneCechUnit '' (U ∪ Uᶜ)) := by
    rw [union_compl_self, image_univ]
    exact denseRange_stoneCechUnit _
  rw [image_union, closure_union] at hh
  exact hh.resolve_right hp

theorem ext_basis {W : Set (Rem X)} (ho : IsOpen W) {p : Rem X} (hp : p ∈ W) :
    ∃ U : Set X, IsOpen U ∧ p ∈ ext U ∧ ext U ⊆ W := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨C, hc, hC, hsub⟩ :=
    exists_mem_nhds_isClosed_subset (hO.mem_nhds (show p.val ∈ O from hp))
  let V := interior C
  have hv : IsOpen V := isOpen_interior
  have hpv : p.val ∈ V := mem_interior_iff_mem_nhds.mpr hc
  have hvo : closure V ⊆ O := (closure_minimal interior_subset hC).trans hsub
  refine ⟨stoneCechUnit ⁻¹' V, hv.preimage continuous_stoneCechUnit, ?_, ?_⟩
  · have h : closure (stoneCechUnit '' (stoneCechUnit ⁻¹' V)ᶜ) ⊆ Vᶜ :=
      closure_minimal (by rintro _ ⟨x, hx, rfl⟩; exact hx) hv.isClosed_compl
    exact fun hmem => h hmem hpv
  · exact fun _ h => hvo (closure_mono (image_preimage_subset _ _) (ext_closure h))

variable (K : CompactExhaustion X)

/-- Unboundedness with respect to a compact exhaustion. -/
def Escapes (U : Set X) : Prop := ∀ n, ∃ x ∈ U, x ∉ K n

theorem escapes_of_ext {U : Set X} (h : (ext U).Nonempty) : Escapes K U := by
  obtain ⟨p, hp⟩ := h
  intro n
  by_contra! hn
  have hh := closure_minimal (image_mono (show U ⊆ K n from hn) (f := stoneCechUnit))
    ((K.isCompact n).image continuous_stoneCechUnit).isClosed (ext_closure hp)
  exact p.property (image_subset_range _ _ hh)

variable [T35Space X] [SigmaCompactSpace X]

theorem escape_limit {x : ℕ → X} (h : ∀ n, x n ∉ K n) :
    ∃ p : Rem X, (∀ U : Set X, IsOpen U → (∀ n, x n ∈ U) → p ∈ ext U) ∧
      ∀ V : Set X, (∀ᶠ n in atTop, x n ∉ V) → p ∉ ext V := by
  obtain ⟨hc, hn⟩ := closed_escaping K h
  obtain ⟨p, hp, hr⟩ := closure_meets_remainder hc hn
  refine ⟨⟨p, hr⟩, fun U hu hm => ?_, fun V hv => ?_⟩
  · have hd : Disjoint (range x) Uᶜ := disjoint_left.mpr (by
      rintro _ ⟨n, rfl⟩ hnot
      exact hnot (hm n))
    exact (disjoint_stoneCech_hulls hc hu.isClosed_compl hd).notMem_of_mem_left hp
  · obtain ⟨n, hn⟩ := eventually_atTop.1 hv
    let F := x '' Iio n
    have hf : IsClosed (stoneCechUnit '' F) :=
      (((finite_Iio n).image x).image stoneCechUnit).isClosed
    have hs : range x ⊆ F ∪ Vᶜ := by
      rintro _ ⟨i, rfl⟩
      rcases lt_or_ge i n with hlt | hge
      · exact Or.inl (mem_image_of_mem _ hlt)
      · exact Or.inr (hn _ hge)
    have hm := closure_mono (image_mono hs (f := stoneCechUnit)) hp
    rw [image_union, closure_union, hf.closure_eq] at hm
    exact fun he => hr (image_subset_range _ _ (hm.resolve_right he))

theorem ext_of_escapes {U : Set X} (ho : IsOpen U) (h : Escapes K U) :
    (ext U).Nonempty := by
  choose x hx hn using h
  obtain ⟨p, hp, -⟩ := escape_limit K hn
  exact ⟨p, hp U ho hx⟩

end TopologyByExample.OpenProblems.Resolved.DSeven
