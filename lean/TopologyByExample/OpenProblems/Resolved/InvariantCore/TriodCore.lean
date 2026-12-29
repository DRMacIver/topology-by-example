/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Theorems.SparseTwin007

/-!
# A common invariant continuum for two commuting maps

Intersect the successive images of the space under the composite. The
restrictions of both maps to this compact connected set are surjective.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TriodCoincidence

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Two commuting continuous self-maps without a coincidence point. -/
structure Pair (f g : X → X) : Prop where
  left : Continuous f
  right : Continuous g
  comm : Function.Commute f g
  apart : ∀ x, f x ≠ g x

variable {f g : X → X}

/-- Transfer one self-map. -/
def move (e : X ≃ₜ Y) (f : X → X) (y : Y) : Y := e (f (e.symm y))

theorem Pair.move (h : Pair f g) (e : X ≃ₜ Y) :
    Pair (move e f) (move e g) where
  left := e.continuous.comp (h.left.comp e.symm.continuous)
  right := e.continuous.comp (h.right.comp e.symm.continuous)
  comm := fun y ↦ by
    change e (f (e.symm (e (g (e.symm y))))) = e (g (e.symm (e (f (e.symm y)))))
    rw [Homeomorph.symm_apply_apply, Homeomorph.symm_apply_apply, h.comm _]
  apart := fun y hh ↦ h.apart _ (e.injective hh)

theorem move_onto (e : X ≃ₜ Y) (hf : Surjective f) : Surjective (move e f) :=
  e.surjective.comp (hf.comp e.symm.surjective)

/-- Even one surjection forces a coincidence on a compact connected space
admitting a continuous injection into the line. -/
theorem Pair.no_inj [CompactSpace X] [ConnectedSpace X] (p : Pair f g)
    (hf : Surjective f) (r : X → ℝ) (hr : Continuous r) (hi : Injective r) : False := by
  obtain ⟨a, _, ha⟩ := isCompact_univ.exists_isMinOn univ_nonempty hr.continuousOn
  obtain ⟨b, _, hb⟩ := isCompact_univ.exists_isMaxOn univ_nonempty hr.continuousOn
  obtain ⟨x, rfl⟩ := hf a
  obtain ⟨y, rfl⟩ := hf b
  obtain ⟨z, hz⟩ := intermediate_value_univ₂ (hr.comp p.left) (hr.comp p.right)
    (a := x) (b := y) (ha (mem_univ _)) (hb (mem_univ _))
  exact p.apart z (hi hz)

theorem Pair.core [CompactSpace X] [T2Space X] [ConnectedSpace X] (p : Pair f g) :
    ∃ K : Set X, IsCompact K ∧ IsConnected K ∧
      ∃ u v : K → K, Pair u v ∧ Surjective u ∧ Surjective v := by
  let h := f ∘ g
  have hc : Continuous h := p.left.comp p.right
  let L (n : ℕ) := range (h^[n])
  let K := ⋂ n, L n
  have hL (n) : IsCompact (L n) := isCompact_range (hc.iterate n)
  have hmono : Antitone L :=
    antitone_nat_of_succ_le fun _ _ ⟨x, hx⟩ ↦ ⟨h x, hx⟩
  have hK : IsConnected K := CompactLimits.isConnected_iInter L hmono hL
    (fun n ↦ (hL n).isClosed) fun n ↦ isConnected_range (hc.iterate n)
  have hm (a : X → X) (ha : Function.Commute a h) : MapsTo a K K := by
    intro x hx
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨z, rfl⟩ := mem_iInter.mp hx n
    exact ⟨a z, (ha.iterate_right n z).symm⟩
  have hf : MapsTo f K K := hm _ fun x ↦ congrArg f (p.comm x)
  have hg : MapsTo g K K := hm _ fun x ↦ (p.comm (g x)).symm
  have hsur (x : K) : ∃ y ∈ K, h y = x.val := by
    let B (n : ℕ) := L n ∩ h ⁻¹' {x.val}
    have hb (n : ℕ) : (B n).Nonempty := by
      obtain ⟨z, hz⟩ := mem_iInter.mp x.property (n + 1)
      exact ⟨h^[n] z, ⟨z, rfl⟩, (iterate_succ_apply' h n z).symm.trans hz⟩
    have hclosed (n : ℕ) : IsClosed (B n) :=
      (hL n).isClosed.inter (isClosed_singleton.preimage hc)
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed B
      (fun n ↦ inter_subset_inter_left _ (hmono (Nat.le_succ n))) hb
      (hclosed 0).isCompact hclosed
    exact ⟨y, mem_iInter.mpr fun n ↦ (mem_iInter.mp hy n).1, (mem_iInter.mp hy 0).2⟩
  refine ⟨K, (isClosed_iInter fun n ↦ (hL n).isClosed).isCompact, hK,
    fun x ↦ ⟨f x.val, hf x.property⟩, fun x ↦ ⟨g x.val, hg x.property⟩,
    ⟨(p.left.comp continuous_subtypeVal).subtype_mk _,
      (p.right.comp continuous_subtypeVal).subtype_mk _, fun x ↦ Subtype.ext (p.comm _),
      fun x he ↦ p.apart _ (congrArg Subtype.val he)⟩, ?_, ?_⟩
  · intro x
    obtain ⟨y, hy, hxy⟩ := hsur x
    exact ⟨⟨g y, hg hy⟩, Subtype.ext hxy⟩
  · intro x
    obtain ⟨y, hy, hxy⟩ := hsur x
    exact ⟨⟨f y, hf hy⟩, Subtype.ext ((p.comm y).symm.trans hxy)⟩

end TopologyByExample.OpenProblems.Resolved.TriodCoincidence
