/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteRow
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OmegaLindelofPowers
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Covering properties of cofinite row extensions

The new row is dense. Over a separable metacompact base we lift a
countable point-finite refinement by attaching successively shorter tails.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CofiniteRow

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- The row is a countable dense set. -/
theorem separable : SeparableSpace (CofiniteRow X) := by
  refine ⟨range dot, countable_range _, ?_⟩
  rintro (x | n)
  · exact mem_closure_of_tendsto (tendsto_dot x) (.of_forall mem_range_self)
  exact subset_closure (mem_range_self n)

/-- A countable point-finite refinement lifts along the closed base. -/
theorem metacompact [SeparableSpace X] [MetacompactSpace X] :
    MetacompactSpace (CofiniteRow X) := by
  classical
  constructor
  intro U ho hc
  obtain ⟨V, hv, hvc, hvf, hvr⟩ := MetacompactSpace.pointFinite_refinement
    (preimage base '' U) (forall_mem_image.mpr fun u hu ↦ (ho _ hu).1)
    (eq_univ_of_forall fun b ↦ by
      obtain ⟨u, hu, hb⟩ := mem_sUnion.mp (show base b ∈ ⋃₀ U by rw [hc]; trivial)
      exact mem_sUnion_of_mem hb (mem_image_of_mem _ hu))
  let J := {v : V | v.val.Nonempty}
  have hj : J.Countable := countable_nonempty_of_pointFinite (fun v : V ↦ hv v v.property) hvf
  let : Encodable J := hj.toEncodable
  let e : J → ℕ := Encodable.encode
  have he : Function.Injective e := Encodable.encode_injective
  have aux (j : J) : ∃ u ∈ U, j.val.val ⊆ base ⁻¹' u := by
    obtain ⟨_, ⟨u, hu, rfl⟩, h⟩ := hvr _ j.val.property
    exact ⟨u, hu, h⟩
  choose W hw hs using aux
  let P (j : J) := {z : CofiniteRow X | match z with
    | base b => b ∈ j.val.val
    | dot d => dot d ∈ W j ∧ e j ≤ d}
  have hp (j : J) : IsOpen (P j) := by
    refine ⟨hv _ j.val.property, fun x hx ↦ ?_⟩
    exact ((ho _ (hw j)).2 x (hs j hx)).and (eventually_ge_atTop (e j))
  have hpf (x : CofiniteRow X) : {j | x ∈ P j}.Finite := by
    cases x with
    | base b => exact (hvf b).preimage Subtype.val_injective.injOn
    | dot d => exact ((finite_Iic d).preimage he.injOn).subset fun j hj ↦ hj.2
  let D (n : ℕ) := ({dot n} : Set (CofiniteRow X))
  have hdf (x : CofiniteRow X) : {d | x ∈ D d}.Finite := by
    apply Set.Subsingleton.finite
    exact fun _ hi _ hj ↦ dot.inj (Eq.trans (Eq.symm hi) hj)
  refine ⟨range D ∪ range P, forall_mem_union.mpr
    ⟨forall_mem_range.mpr fun n ↦ (clopen_dot n).isOpen, forall_mem_range.mpr hp⟩,
    eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro (b | d)
    · obtain ⟨v, hv', hb⟩ := mem_sUnion.mp (show b ∈ ⋃₀ V by rw [hvc]; trivial)
      let j : J := ⟨⟨v, hv'⟩, b, hb⟩
      exact mem_sUnion_of_mem (show base b ∈ P j from hb) (Or.inr (mem_range_self j))
    exact mem_sUnion_of_mem (show dot d ∈ D d from rfl) (Or.inl (mem_range_self d))
  · intro x
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (((hdf x).image D).union ((hpf x).image P)).subset
    rintro _ ⟨⟨u, ⟨d,rfl⟩ | ⟨j,rfl⟩⟩, hx, rfl⟩
    · exact Or.inl ⟨d,hx,rfl⟩
    exact Or.inr ⟨j,hx,rfl⟩
  rintro u (⟨d,rfl⟩ | ⟨j,rfl⟩)
  · obtain ⟨w,hw',hd⟩ := mem_sUnion.mp (show dot d ∈ ⋃₀ U by rw [hc]; trivial)
    exact ⟨w,hw',singleton_subset_iff.mpr hd⟩
  refine ⟨_,hw j,?_⟩
  rintro (x | n) hx
  · exact hs j hx
  exact hx.1

/-- Adjoining the entire row to each open set lets us thin ω-covers on the base. -/
theorem omegaLindelof (h : CountableSubcover .omega (CofiniteRow X)) :
    CountableSubcover .omega X := by
  refine ⟨fun U hu ↦ ?_⟩
  let V (i : U) := (base '' i.valᶜ : Set (CofiniteRow X))ᶜ
  have ho (i : U) : IsOpen (V i) :=
    (closed_base.isClosedMap _ (hu.2.1 _ i.property).isClosed_compl).isOpen_compl
  have cov (s : Set (CofiniteRow X)) (hs : s.Finite) : ∃ i : U, s ⊆ V i := by
    obtain ⟨u,hu,hsub⟩ := hu.2.2.2 _ (hs.preimage closed_base.injective.injOn)
    exact ⟨⟨u,hu⟩,fun _ hx ⟨x,hn,he⟩ ↦ hn (hsub (show base x ∈ s from he.symm ▸ hx))⟩
  obtain ⟨I,hi,hc⟩ := h.thin_omega V ho cov
  refine ⟨Subtype.val '' I, image_subset_iff.mpr fun i _ ↦ i.property, hi.image _, ?_⟩
  intro s hs
  obtain ⟨i,hI,hsub⟩ := hc _ ((show s.Finite from hs).image base)
  exact ⟨_,mem_image_of_mem _ hI,fun x hx ↦ by_contra fun hn ↦
    hsub (mem_image_of_mem _ hx) ⟨x,hn,rfl⟩⟩

end TopologyByExample.CofiniteRow
