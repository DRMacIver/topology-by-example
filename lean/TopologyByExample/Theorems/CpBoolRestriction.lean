/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpSeparable
public import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Topology.Piecewise

/-!
# Restricting Boolean-valued functions to compact subspaces

In a totally separated space, clopens separate disjoint compact sets.
A Boolean function on a compact subspace can therefore be extended while
prescribing its values at any finitely many additional points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TotallySeparatedSpace X] [TopologicalSpace Y]

/-- In a totally separated space, any two disjoint compact sets are
separated by a clopen set. -/
theorem exists_isClopen_of_disjoint_compact {A B : Set X} (ha : IsCompact A)
    (hb : IsCompact B) (hd : Disjoint A B) : ∃ U, IsClopen U ∧ A ⊆ U ∧ B ⊆ Uᶜ := by
  have aux (x : A) : ∃ V, IsClopen V ∧ x.val ∈ V ∧ B ⊆ Vᶜ := by
    choose U hu hx hy using fun y : B ↦
      exists_isClopen_of_totally_separated (show x.val ≠ y.val from fun h ↦
        disjoint_left.mp hd x.property (h.symm ▸ y.property))
    obtain ⟨t, ht⟩ := hb.elim_finite_subcover (fun i ↦ (U i)ᶜ)
      (fun i ↦ (hu i).compl.isOpen) fun y h ↦ mem_iUnion.mpr ⟨⟨y, h⟩, hy ⟨y, h⟩⟩
    refine ⟨⋂ i ∈ t, U i, isClopen_biInter_finset fun i _ ↦ hu i,
      mem_iInter₂.mpr fun i _ ↦ hx i, fun y h he ↦ ?_⟩
    obtain ⟨i, hi, h'⟩ := mem_iUnion₂.mp (ht h)
    exact h' (mem_iInter₂.mp he i hi)
  choose V hv hx hB using aux
  obtain ⟨t, ht⟩ := ha.elim_finite_subcover V (fun i ↦ (hv i).isOpen)
    fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx ⟨x, h⟩⟩
  refine ⟨⋃ i ∈ t, V i, isClopen_biUnion_finset fun i _ ↦ hv i, ht, fun y h he ↦ ?_⟩
  obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp he
  exact hB i h hi

namespace PointwiseFunctionSpace

/-- Prescribe two constant values on disjoint compact sets. -/
theorem exists_clopen_interpolant {A B : Set X} (ha : IsCompact A)
    (hb : IsCompact B) (hd : Disjoint A B) (a b : Y) :
    ∃ g : PointwiseFunctionSpace X Y, (∀ x ∈ A, g.toFun x = a) ∧ ∀ x ∈ B, g.toFun x = b := by
  classical
  obtain ⟨U, hu, hA, hB⟩ := exists_isClopen_of_disjoint_compact ha hb hd
  let f (x : X) := if x ∈ U then a else b
  have hf : Continuous f :=
    continuous_if (fun x hx ↦ by simp [hu.frontier_eq] at hx) continuousOn_const continuousOn_const
  exact ⟨⟨⟨f, hf⟩⟩, fun x h ↦ ite_eq_left (hA h), fun x h ↦ ite_eq_right (hB h)⟩

/-- Extend a Boolean-valued map on a compact subspace, agreeing with
prescribed values on a finite set wherever these prescriptions are compatible. -/
theorem exists_bool_extension {K F : Set X} (hk : IsCompact K) (hf : F.Finite)
    (f : PointwiseFunctionSpace K Bool) (g : X → Bool)
    (he : ∀ x : K, x.val ∈ F → f.toFun x = g x.val) :
    ∃ h : PointwiseFunctionSpace X Bool,
      (∀ x : K, h.toFun x.val = f.toFun x) ∧ EqOn h.toFun g F := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let A (b : Bool) := Subtype.val '' (f.toFun ⁻¹' {b}) ∪ (F ∩ g ⁻¹' {b})
  have ha (b : Bool) : IsCompact (A b) :=
    ((isClosed_singleton.preimage f.toContinuousMap.continuous).isCompact.image
      continuous_subtypeVal).union (hf.inter_of_left _).isCompact
  have hd : Disjoint (A true) (A false) := by
    rw [disjoint_left]
    have hne : true ≠ false := by decide
    rintro x (⟨y, hy, rfl⟩ | ⟨hx, hg⟩) (⟨z, hz, eq⟩ | ⟨hx', hg'⟩)
    · obtain rfl : z = y := Subtype.ext eq
      exact hne ((show f.toFun z = true from hy).symm.trans hz)
    · exact hne
        (((show f.toFun y = true from hy).symm.trans (he y hx')).trans hg')
    · subst x
      exact hne
        (((show g z.val = true from hg).symm.trans (he z hx).symm).trans hz)
    · exact hne ((show g x = true from hg).symm.trans hg')
  obtain ⟨h, h1, h0⟩ := exists_clopen_interpolant (ha true) (ha false) hd true false
  have hval (x : X) (b : Bool) (hx : x ∈ A b) : h.toFun x = b := by
    cases b
    · exact h0 x hx
    · exact h1 x hx
  exact ⟨h, fun x ↦ hval _ _ (.inl ⟨x, rfl, rfl⟩), fun x hx ↦ hval _ _ (.inr ⟨hx, rfl⟩)⟩

/-- Restriction of Boolean functions to a compact subspace of a totally
separated space is an open continuous surjection. -/
theorem bool_restriction {K : Set X} (hk : IsCompact K) :
    let p := precomp (Y := Bool) (⟨Subtype.val, continuous_subtypeVal⟩ : C(K, X))
    Continuous p ∧ IsOpenMap p ∧ Function.Surjective p := by
  let i : C(K, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  refine ⟨continuous_precomp i, ?_, ?_⟩
  · intro U hu
    apply isOpen_iff_mem_nhds.mpr
    rintro _ ⟨g, hg, rfl⟩
    obtain ⟨F, V, hv, hF⟩ := exists_finset_nhds (hu.mem_nhds hg)
    let D := (Subtype.val : K → X) ⁻¹' (F : Set X)
    let E (x : K) := {f : PointwiseFunctionSpace K Bool | f.toFun x = g.toFun x.val}
    have hd : D.Finite := F.finite_toSet.preimage Subtype.val_injective.injOn
    have ho : IsOpen (⋂ x ∈ D, E x) :=
      hd.isOpen_biInter fun x _ ↦ (isOpen_discrete {g.toFun x.val}).preimage (continuous_eval x)
    refine Filter.mem_of_superset (ho.mem_nhds (show precomp i g ∈ ⋂ x ∈ D, E x from
      mem_iInter₂.mpr fun _ _ ↦ rfl)) fun f hf ↦ ?_
    obtain ⟨h, hh, he⟩ := exists_bool_extension hk F.finite_toSet f g.toFun
      (fun x hx ↦ mem_iInter₂.mp hf x hx)
    refine ⟨h, hF h (fun x hx ↦ ?_), isEmbedding_toFun.injective (funext hh)⟩
    rw [he hx]
    exact mem_of_mem_nhds (hv x)
  · intro f
    obtain ⟨h, hh, -⟩ := exists_bool_extension hk finite_empty f (fun _ ↦ false)
      (fun _ hx ↦ (notMem_empty _ hx).elim)
    exact ⟨h, isEmbedding_toFun.injective (funext hh)⟩

end PointwiseFunctionSpace

end TopologyByExample
