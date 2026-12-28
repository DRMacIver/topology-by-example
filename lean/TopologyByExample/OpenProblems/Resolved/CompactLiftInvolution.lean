/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.LiftInvolution
public import Mathlib.Topology.Algebra.Group.Subgroup
import TopologyByExample.Theorems.HereditaryNss.Iwasawa
import TopologyByExample.Theorems.Consolidated.TbeOp0322
import Mathlib.Topology.Algebra.Group.OpenMapping
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Central involutions above connected compact quotients

A continuous epimorphism onto a connected compact group is still surjective
when restricted to the identity component. Inside this component apply the
centralizer theorem to the restricted kernel. The resulting centralizer is
normal even in the full group, so the algebraic lifting lemma applies.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Function
open scoped commutatorElement

namespace TopologyByExample.OpenProblems.Resolved.MinimalRetracts

variable {K L : Type} [Group K] [Group L]
  [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K] [T2Space K]
  [TopologicalSpace L] [IsTopologicalGroup L] [CompactSpace L] [T2Space L] [ConnectedSpace L]

private theorem component_lift (p : K →* L) (hp : Continuous p) (hs : Surjective p)
    (a : L) : ∃ k ∈ Subgroup.connectedComponentOfOne K, p k = a := by
  let I := {s : Set K // IsClopen s ∧ 1 ∈ s}
  have : Nonempty I := ⟨⟨univ, isClopen_univ, mem_univ _⟩⟩
  let T (s : I) := s.val ∩ p ⁻¹' {a}
  have hdir : Directed (· ⊇ ·) T := by
    intro s t
    refine ⟨⟨s.val ∩ t.val, s.property.1.inter t.property.1, s.property.2, t.property.2⟩,
      fun _ h ↦ ⟨h.1.1, h.2⟩, fun _ h ↦ ⟨h.1.2, h.2⟩⟩
  have hne (s : I) : (T s).Nonempty := by
    have hc : IsClopen (p '' s.val) :=
      ⟨(s.property.1.1.isCompact.image hp).isClosed,
        (p.isOpenMap_of_sigmaCompact hs hp) _ s.property.1.2⟩
    obtain ⟨x, hx, he⟩ : a ∈ p '' s.val := by
      rw [hc.eq_univ ⟨p 1, 1, s.property.2, rfl⟩]
      exact mem_univ _
    exact ⟨x, hx, he⟩
  have hcl (s : I) : IsClosed (T s) :=
    s.property.1.1.inter (isClosed_singleton.preimage hp)
  obtain ⟨k, hk⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    T hdir hne (fun s ↦ (hcl s).isCompact) hcl
  refine ⟨k, ?_, (mem_iInter.mp hk ⟨univ, isClopen_univ, mem_univ _⟩).2⟩
  change k ∈ connectedComponent (1 : K)
  rw [connectedComponent_eq_iInter_isClopen, mem_iInter]
  exact fun s ↦ (mem_iInter.mp hk s).1

/-- In a compact group, a central involution in the connected quotient with
quaternion witnesses lifts to a central involution if the quotient is
divisible by two. -/
public theorem compact_lift_involution (p : K →* L) (hp : Continuous p) (hs : Surjective p)
    (hr : ∀ x : L, ∃ y : L, y ^ 2 = x)
    {a b t : L} (ha : a ^ 2 = t) (hb : b ^ 2 = t) (hab : ⁅a, b⁆ = t)
    (ht : ∀ x, Commute x t) :
    ∃ c : K, p c = t ∧ c ^ 2 = 1 ∧ ∀ g : K, Commute g c := by
  let D := Subgroup.connectedComponentOfOne K
  have : D.Normal := Solutions.TbeOp0322.normal_component
  have : CompactSpace D := isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact
  have : ConnectedSpace D := isConnected_iff_connectedSpace.mp isConnected_connectedComponent
  let H := D ⊓ p.ker
  let C := D ⊓ Subgroup.centralizer (H : Set K)
  have : H.Normal := inferInstanceAs (D ⊓ p.ker).Normal
  have : C.Normal := inferInstanceAs (D ⊓ Subgroup.centralizer (H : Set K)).Normal
  refine lift_involution C p ?_ ?_ hr ha hb hab ht
  · intro x
    obtain ⟨g, hg, he⟩ := component_lift p hp hs x
    let q := p.comp D.subtype
    have hq : Continuous q := hp.comp continuous_subtypeVal
    obtain ⟨k, hk, hm⟩ := HereditaryNss.centralizer_lift q.ker
      (isClosed_eq hq continuous_const) ⟨g, hg⟩
    refine ⟨g * k, ⟨D.mul_mem hg k.property, Subgroup.mem_centralizer_iff.mpr ?_⟩, ?_⟩
    · intro b hb
      exact congrArg D.subtype (hm ⟨b, hb.1⟩ hb.2)
    · have hpk : p (k : K) = 1 := MonoidHom.mem_ker.mp hk
      rw [map_mul, he, hpk, mul_one]
  · intro x hx hpx y hy
    exact Subgroup.mem_centralizer_iff.mp hy.2 x ⟨hx.1, hpx⟩

end TopologyByExample.OpenProblems.Resolved.MinimalRetracts
