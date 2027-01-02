/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.ClosedImages
public import Mathlib.Analysis.Normed.Module.Connected

/-!
# A closed discrete matching between planes

Each endpoint gets its own natural height. The identifications are isolated
in the source, even when the indices of the planes accumulate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

noncomputable section

open Filter
namespace AlternatingRows

namespace Planes

variable {S E : Type} [Countable E] (p : E → Bool → S)

/-- Assign distinct heights to individual endpoints. -/
def height (E : Type) [Countable E] := (exists_injective_nat (E × Bool)).choose

theorem inj_height : Function.Injective (height E) := (exists_injective_nat (E × Bool)).choose_spec

/-- The source plane at s is the fibre over s. -/
abbrev Source (S : Type) := S × ℝ × ℝ

/-- One point of a plane for each endpoint of an edge. -/
def port (e : E) (a : Bool) : Source S := (p e a, height E (e, a), 0)

theorem port_inj {e d : E} {a b : Bool} (h : port p e a = port p d b) : e = d ∧ a = b := by
  have hh := congrArg (fun x : Source S ↦ x.2.1) h
  have hn : height E (e, a) = height E (d, b) := Nat.cast_injective (R := ℝ) hh
  exact Prod.mk.inj (inj_height hn)

/-- Identify just the two endpoints belonging to a common edge. -/
def rel (x y : Source S) : Prop :=
  x = y ∨ ∃ e a b, x = port p e a ∧ y = port p e b

/-- Equivalence classes are individual points or matched pairs of ports. -/
def matching : Setoid (Source S) where
  r := rel p
  iseqv := by
    refine ⟨fun _ ↦ .inl rfl, ?_, ?_⟩
    · rintro x y (rfl | ⟨e, a, b, rfl, rfl⟩)
      · exact .inl rfl
      · exact .inr ⟨e, b, a, rfl, rfl⟩
    · rintro x y z (rfl | ⟨e, a, b, rfl, rfl⟩) h
      · exact h
      rcases h with rfl | ⟨d, c, f, he, rfl⟩
      · exact .inr ⟨e, a, b, rfl, rfl⟩
      obtain ⟨rfl, -⟩ := port_inj p he
      exact .inr ⟨e, a, f, rfl, rfl⟩

/-- The matching quotient. -/
abbrev Space := Quotient (matching p)

/-- Collapse the two ports of each edge to their common joint. -/
def project : Source S → Space p := Quotient.mk (matching p)

theorem surj : Function.Surjective (project p) := Quotient.mk_surjective

theorem equal {x y : Source S} : project p x = project p y ↔ rel p x y :=
  ⟨Quotient.exact, fun h ↦ Quotient.sound (s := matching p) h⟩

/-- The common image of the two ports. -/
def joint (e : E) := project p (port p e false)

theorem project_port (e : E) (a : Bool) : project p (port p e a) = joint p e :=
  (equal p).mpr (.inr ⟨e, a, false, rfl, rfl⟩)

theorem inj_joint : Function.Injective (joint p) := by
  intro e d h
  rcases (equal p).mp h with he | ⟨i, a, b, he, hd⟩
  · exact (port_inj p he).1
  · exact (port_inj p he).1.trans (port_inj p hd).1.symm

theorem finite_fibre (y : Space p) : (project p ⁻¹' {y}).Finite := by
  obtain ⟨x, rfl⟩ := surj p y
  by_cases h : ∃ e a, x = port p e a
  · obtain ⟨e, a, rfl⟩ := h
    refine (finite_range (port p e)).subset fun z hz ↦ ?_
    rcases (equal p).mp hz with rfl | ⟨d, b, c, rfl, he⟩
    · exact mem_range_self a
    · obtain ⟨rfl, -⟩ := port_inj p he
      exact mem_range_self b
  · refine (finite_singleton x).subset fun z hz ↦ ?_
    rcases (equal p).mp hz with he | ⟨e, _, a, -, he⟩
    · exact he
    · exact (h ⟨e, a, he⟩).elim

variable [TopologicalSpace S]

theorem quotient : IsQuotientMap (project p) := isQuotientMap_quotient_mk'

theorem continuous_project : Continuous (project p) := (quotient p).continuous

private theorem closed_ports [T1Space S] (A : Set (Source S))
    (ha : ∀ x ∈ A, ∃ e a, x = port p e a) : IsClosed A := by
  let H (x : Source S) := x.2.1
  have hc : Continuous H := continuous_fst.comp continuous_snd
  have hs (x : Source S) (hx : x ∈ A) : H x ∈ range (Nat.cast : ℕ → ℝ) := by
    obtain ⟨e, a, rfl⟩ := ha x hx
    exact ⟨height E (e, a), rfl⟩
  have hi : InjOn H A := by
    intro x hx y hy h
    obtain ⟨e, a, rfl⟩ := ha x hx
    obtain ⟨d, b, rfl⟩ := ha y hy
    have he : height E (e, a) = height E (d, b) := Nat.cast_injective (R := ℝ) h
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (inj_height he)
    rfl
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  let B := {n : ℕ | (n : ℝ) ≠ H x}
  have hb : IsClosed (H ⁻¹' ((Nat.cast : ℕ → ℝ) '' B)) :=
    (Nat.isClosedEmbedding_coe_real.isClosedMap _ (isClosed_discrete B)).preimage hc
  have hxb : x ∉ H ⁻¹' ((Nat.cast : ℕ → ℝ) '' B) := by
    rintro ⟨n, hn, h⟩
    exact hn h
  have he : (A ∩ H ⁻¹' {H x}).Subsingleton :=
    fun _ ha _ hb ↦ hi ha.1 hb.1 ((show H _ = H x from ha.2).trans (show H _ = H x from hb.2).symm)
  have hxe : x ∉ A ∩ H ⁻¹' {H x} := fun h ↦ hx h.1
  filter_upwards [hb.isOpen_compl.mem_nhds hxb,
    he.finite.isClosed.isOpen_compl.mem_nhds hxe] with y hy hy' h
  obtain ⟨n, hn⟩ := hs y h
  exact hy ⟨n, fun h' ↦ hy' ⟨h, hn.symm.trans h'⟩, hn⟩

theorem closed_project [T1Space S] : IsClosedMap (project p) := by
  intro A ha
  rw [← (quotient p).isCoinducing.isClosed_preimage]
  let B := project p ⁻¹' (project p '' A) \ A
  have he : project p ⁻¹' (project p '' A) = A ∪ B :=
    (union_sdiff_cancel (subset_preimage_image (project p) A)).symm
  rw [he]
  refine ha.union (closed_ports p B ?_)
  rintro x ⟨⟨y, hy, hy'⟩, hx⟩
  rcases (equal p).mp hy' with rfl | ⟨e, _, b, -, h⟩
  · exact (hx hy).elim
  · exact ⟨e, b, h⟩

/-- Every subset of the joints is closed. -/
theorem closed_joints [T1Space S] {A : Set (Space p)} (ha : A ⊆ range (joint p)) :
    IsClosed A := by
  rw [← (quotient p).isCoinducing.isClosed_preimage]
  apply closed_ports p
  intro x hx
  obtain ⟨e, he⟩ := ha hx
  rcases (equal p).mp he with he' | ⟨d, _, b, -, hd⟩
  · exact ⟨e, false, he'.symm⟩
  · exact ⟨d, b, hd⟩

/-- The ambient matching space is already locally compact and Polish. -/
theorem polish [T2Space S] [LocallyCompactSpace S] [SecondCountableTopology S] :
    LocallyCompactSpace (Space p) ∧ PolishSpace (Space p) := by
  have := metrizableSpace_of_t3_secondCountable S
  exact polish_image (continuous_project p) (closed_project p) (surj p) (finite_fibre p)

end Planes

end AlternatingRows
end
end TopologyByExample.LiphamComplexity
