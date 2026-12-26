/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Skolem
import TopologyByExample.Forcing.Boolean.Elementary.SkolemHull
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.Internal.Club
import TopologyByExample.Forcing.Examples.PFADefs

/-!
# Heights of Skolem hulls

For a countable set of parameters take the Skolem hull after adjoining
all ordinals below a countable ordinal. Its height is the starting
ordinal on a club, by continuity of Skolem hulls at directed unions.
Thus we may prescribe a stationary condition on the height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ R X δ S : ZFSet.{u}}

namespace HThetaSize

variable (h : HThetaSize V θ) (hr : R ∈ V) (hw : IsStrictWellOrder (heredCardLtIn V θ) R)
  (hx : X ∈ V) (hs : X ⊆ heredCardLtIn V θ) (hc : IsCountableIn V X)
  (hne : ∅ ∈ X)

include h hs

/-- The parameters and the added countable ordinal remain in the structure. -/
theorem union_sub (hd : δ ∈ aleph1In V) : X ∪ δ ⊆ heredCardLtIn V θ :=
  fun _ hz ↦ (ZFSet.mem_union.mp hz).elim (fun hz ↦ hs hz)
    (fun hz ↦ h.down (h.down h.aleph1_mem hd) hz)

include hr hw hx hc hne

/-- The hull of the parameters and all smaller ordinals. -/
theorem hull_model (hd : δ ∈ aleph1In V) :
    CountableElemModel V θ (skolemHull (heredCardLtIn V θ) R (X ∪ δ)) := by
  have hm := union_mem hx (trans aleph1In_mem hd)
  have hb := h.union_sub hs hd
  have hn := isCountableIn_union hx (trans aleph1In_mem hd) hc
    (isCountableIn_of_mem_aleph1In hd)
  exact CountableElemModel.ofIsCountableElemSubmodel h
    ⟨skolemHull_mem_general h.space_mem hr hm, isCountableIn_skolemHull h.space_mem hr hm hb hw hn,
      skolemHull_subset_ambient, fun φ ρ hρ ↦ skolemHull_realize_iff hw φ ρ hρ⟩
    ⟨∅, skolemHull_subset_base hb (ZFSet.mem_union.mpr (.inl hne))⟩

/-- On a club the height of the hull is exactly the ordinal used. -/
theorem hull_heights :
    ∃ C ∈ V, IsClubIn V C ∧ ∀ δ ∈ C,
      skolemHull (heredCardLtIn V θ) R (X ∪ δ) ∩ aleph1In V = δ := by
  let H := heredCardLtIn V θ
  let P (α β : ZFSet.{u}) := ∃ Y ∈ V, (∀ z ∈ V, z ∈ Y ↔ z ∈ X ∨ z ∈ α) ∧
    ∃ K ∈ V, K = skolemHull H R Y ∧ ∀ ξ ∈ K, ξ ∈ aleph1In V → ξ ∈ β
  have ho := aleph1In_mem (M := V)
  have hd : Definable2 V P := by
    have hk : Definable2 V (fun Y K ↦ K = skolemHull H R Y) :=
      definable2_skolemHull h.space_mem hr
    unfold P
    zfdef [hk]
  have hp (α) (hα : α ∈ aleph1In V) : ∃ β ∈ aleph1In V, P α β := by
    have hK := h.hull_model hr hw hx hs hc hne hα
    exact ⟨_, hK.inter_aleph1_isOrdinal.2, X ∪ α, union_mem hx (trans ho hα),
      fun _ _ ↦ ZFSet.mem_union, _, hK.internal, rfl, fun _ hi hi' ↦ ZFSet.mem_inter.mpr ⟨hi, hi'⟩⟩
  obtain ⟨C, hm, hC, hg⟩ := exists_club_closed hd hp
  refine ⟨_, hm, hC, fun δ hδ ↦ ?_⟩
  obtain ⟨hz, hcl⟩ := hg δ hδ
  have hd' := hC.1 hδ
  have hu := (isOrdinal_aleph1In.mem hd').isTransitive
  let ι := {α // α ∈ δ}
  let : Nonempty ι := ⟨⟨_, hz⟩⟩
  let A (a : ι) := X ∪ a.val
  have hA (a : ι) : A a ⊆ H := h.union_sub hs (isOrdinal_aleph1In.isTransitive _ hd' a.property)
  have hd (a b : ι) : ∃ c : ι, A a ⊆ A c ∧ A b ⊆ A c := by
    have hm {a b : ι} (he : a.val ⊆ b.val) : A a ⊆ A b :=
      fun _ hy ↦ ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hy).imp id (fun hi ↦ he hi))
    have o := isOrdinal_aleph1In.mem hd'
    rcases (o.mem a.property).mem_trichotomous (o.mem b.property) with he | he | he
    · exact ⟨b, hm ((o.mem b.property).isTransitive _ he), fun _ h ↦ h⟩
    · exact ⟨b, hm (he ▸ fun _ h ↦ h), fun _ h ↦ h⟩
    exact ⟨a, fun _ h ↦ h, hm ((o.mem a.property).isTransitive _ he)⟩
  have hU (x) : x ∈ X ∪ δ ↔ ∃ a : ι, x ∈ A a := by
    rw [ZFSet.mem_union]
    constructor
    · rintro (h | h)
      · exact ⟨⟨_, hz⟩, ZFSet.mem_union.mpr (.inl h)⟩
      obtain ⟨α, hα, h', -⟩ := hcl x h
      exact ⟨⟨_, hα⟩, ZFSet.mem_union.mpr (.inr h')⟩
    rintro ⟨a, ha⟩
    exact (ZFSet.mem_union.mp ha).imp id (fun h ↦ hu _ a.property h)
  ext ξ
  rw [ZFSet.mem_inter, skolemHull_directed_union A hA hd hU]
  constructor
  · rintro ⟨⟨a, ha⟩, hi⟩
    obtain ⟨β, hb, -, β', hb', Y, hy, he, K, -, rfl, ht⟩ := hcl a.val a.property
    have eq : A a = Y := by
      ext z
      rw [show A a = X ∪ a.val from rfl, ZFSet.mem_union]
      exact ⟨fun hz ↦ (he _ (hz.elim (trans hx) (trans (trans (trans ho hd') a.property)))).mpr hz,
        fun hz ↦ (he _ (trans hy hz)).mp hz⟩
    exact hu _ (hu _ hb hb') (ht _ (eq ▸ ha) hi)
  intro hi
  obtain ⟨a, ha⟩ := (hU ξ).mp (ZFSet.mem_union.mpr (.inr hi))
  exact ⟨⟨a, skolemHull_subset_base (hA a) ha⟩, isOrdinal_aleph1In.isTransitive _ hd' hi⟩

end HThetaSize

end TopologyByExample.Forcing.Elementary
