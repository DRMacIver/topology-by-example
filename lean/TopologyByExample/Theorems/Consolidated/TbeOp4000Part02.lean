/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

import TopologyByExample.Spaces.Polish.Bundle05
public import TopologyByExample.Theorems.Consolidated.TbeOp4000

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp4000Part02`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp4000/BernsteinCandidate.lean
section _Consolidated_001

/-!
# A planar Bernstein set with co-countable injective extensions

A continuous injection extends to a Gδ set. Each fiber of the extension is countable
since it meets the original Bernstein set at most once. Uncountably many collisions
would now yield a compact relation with an edge having both endpoints in the original set.
We remove the countably many remaining collision points outside the original domain.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Cardinal Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

private abbrev P := ℝ × ℝ
private abbrev Pairs (X : Set P) := ∀ R : NonemptyCompacts (P × P),
  HasFreshPair (R : Set (P × P)) → ∃ p ∈ R, p.1 ∈ X ∧ p.2 ∈ X

private theorem meets_continua {X : Set P} (hX : HitsCompact X)
    (C : BernsteinPlane.ClosedConnected) : (C.val ∩ X).Nonempty := by
  let : PolishSpace C.val := C.property.1.polishSpace
  have hu : ¬Countable C.val := by
    intro h
    have := mk_le_aleph0_iff.mpr h
    rw [BernsteinPlane.cardinal_member] at this
    exact aleph0_lt_continuum.not_ge this
  obtain ⟨K, hsub, hc⟩ := compact_of_uncountable (continuous_subtypeVal (p := (· ∈ C.val)))
    Subtype.val_injective hu
  obtain ⟨x, hx, hk⟩ := hX K hc
  obtain ⟨c, rfl⟩ := hsub hk
  exact ⟨c.val, c.property, hx⟩

private theorem countable_complement {X S : Set P} (hX : HitsCompact X) (hS : IsGδ S)
    (hs : X ⊆ S) : Sᶜ.Countable := by
  obtain ⟨U, hU, he⟩ := hS.eq_iInter_nat
  rw [he, compl_iInter]
  apply countable_iUnion
  intro n
  let : PolishSpace ↥((U n)ᶜ) := (hU n).isClosed_compl.polishSpace
  apply countable_of_hitsCompact hX (j := (Subtype.val : ↥((U n)ᶜ) → P))
    continuous_subtypeVal Subtype.val_injective
  apply countable_empty.mono
  intro x hx
  exact x.property (mem_iInter.mp (he ▸ hs hx) n)

private theorem countable_fibers {X S : Set P} (hX : HitsCompact X) (hS : IsGδ S)
    {g : S → P} (hg : Continuous g)
    (hinj : ∀ a b : S, a.val ∈ X → b.val ∈ X → g a = g b → a = b)
    (b : P) : (g ⁻¹' {b}).Countable := by
  let : PolishSpace S := hS.polishSpace
  let F := g ⁻¹' {b}
  let : PolishSpace F := (isClosed_singleton.preimage hg).polishSpace
  let j (p : F) : P := p.val.val
  apply countable_of_hitsCompact hX (j := j) (continuous_subtypeVal.comp continuous_subtypeVal)
    (Subtype.val_injective.comp Subtype.val_injective)
  apply Set.Subsingleton.countable
  intro u hu v hv
  apply Subtype.ext
  exact hinj u.val v.val hu hv (u.property.trans v.property.symm)

private theorem left_countable {S : Set P} {g : S → P} (hc : ∀ b, (g ⁻¹' {b}).Countable)
    {R : Set (P × P)} (hr : ∀ p ∈ R, ∃ a b : S, a.val = p.1 ∧ b.val = p.2 ∧ g a = g b)
    (x : P) : {p ∈ R | p.1 = x}.Countable := by
  by_cases hx : x ∈ S
  · let a : S := ⟨x, hx⟩
    apply ((hc (g a)).image (fun b : S ↦ (x, b.val))).mono
    rintro p ⟨hp, he⟩
    obtain ⟨a', b, ha', hb, hg⟩ := hr p hp
    have ha : a' = a := Subtype.ext (ha'.trans he)
    exact ⟨b, hg.symm.trans (congrArg g ha), Prod.ext he.symm hb⟩
  · apply countable_empty.mono
    rintro p ⟨hp, he⟩
    obtain ⟨a, _, ha, _⟩ := hr p hp
    exact hx ((ha.trans he) ▸ a.property)

private def collision {S : Set P} (g : S → P) :=
  {p : S × S | g p.1 = g p.2 ∧ p.1 ≠ p.2}

private theorem countable_collisions {X S : Set P} (hX : Pairs X) (hS : IsGδ S) {g : S → P}
    (hg : Continuous g) (hinj : ∀ a b : S, a.val ∈ X → b.val ∈ X → g a = g b → a = b) :
    (collision g).Countable := by
  let : PolishSpace S := hS.polishSpace
  have hp : IsGδ (collision g) :=
    (isClosed_eq (hg.comp continuous_fst) (hg.comp continuous_snd)).isGδ.inter
      (isOpen_ne_fun continuous_fst continuous_snd).isGδ
  let : PolishSpace (collision g) := hp.polishSpace
  have hc := countable_fibers (hitsCompact_of_pairs hX) hS hg hinj
  let j (z : collision g) : P × P := (z.val.1.val, z.val.2.val)
  have hj : Continuous j :=
    (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)).prodMk
      (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal))
  have hji : Injective j := fun _ _ he ↦ Subtype.ext (Prod.ext
    (Subtype.ext (congrArg Prod.fst he)) (Subtype.ext (congrArg Prod.snd he)))
  by_contra hn
  obtain ⟨R, hR, hcard⟩ := compact_of_uncountable hj hji hn
  have hrel (p : P × P) (hp : p ∈ R) :
      ∃ a b : S, a.val = p.1 ∧ b.val = p.2 ∧ g a = g b := by
    obtain ⟨z, rfl⟩ := hR hp
    exact ⟨_, _, rfl, rfl, z.property.1⟩
  have hRel' (p : P × P) (hp : p ∈ Prod.swap '' (R : Set (P × P))) :
      ∃ a b : S, a.val = p.1 ∧ b.val = p.2 ∧ g a = g b := by
    obtain ⟨p, hp, rfl⟩ := hp
    obtain ⟨a, b, ha, hb, he⟩ := hrel p hp
    exact ⟨b, a, hb, ha, he.symm⟩
  have hright x : {p ∈ (R : Set (P × P)) | p.2 = x}.Countable := by
    apply ((left_countable hc hRel' x).image Prod.swap).mono
    rintro p ⟨hp, hx⟩
    exact ⟨p.swap, ⟨⟨p, hp, rfl⟩, hx⟩, rfl⟩
  obtain ⟨p, hpR, h₁, h₂⟩ := hX R
    (freshPair_of_countable_sections hcard (left_countable hc hrel) hright)
  obtain ⟨z, hz⟩ := hR hpR
  subst p
  exact z.property.2 (hinj _ _ h₁ h₂ z.property.1)

private theorem clean_extension {X : Set P} (hX : Pairs X) (hd : Dense X) (f : X → P)
    (hf : Continuous f) (hi : Injective f) : ∃ (T : Set P) (k : T → P), Tᶜ.Countable ∧
      ∃ h : X ⊆ T, Continuous k ∧ Injective k ∧ ∀ x, k ⟨x.val, h x.property⟩ = f x := by
  obtain ⟨S, hS, hXS, g, hg, he⟩ := extend_dense_to_gdelta hd f hf
  have hinj (a b : S) (ha : a.val ∈ X) (hb : b.val ∈ X) (hab : g a = g b) : a = b := by
    apply Subtype.ext
    apply congrArg Subtype.val (hi (a₁ := ⟨a.val, ha⟩) (a₂ := ⟨b.val, hb⟩) _)
    exact (he ⟨a.val, ha⟩).symm.trans (hab.trans (he ⟨b.val, hb⟩))
  have hn := countable_collisions hX hS hg hinj
  let N := collision g
  let bad := range (fun z : N ↦ z.val.1.val)
  have hb : bad.Countable := by
    let : Countable N := hn
    exact countable_range _
  let T := S ∩ (X ∪ badᶜ)
  have hXT : X ⊆ T := fun x hx ↦ ⟨hXS hx, Or.inl hx⟩
  have hTS : T ⊆ S := inter_subset_left
  have ht : Tᶜ.Countable := ((countable_complement (hitsCompact_of_pairs hX) hS hXS).union hb).mono
    fun x hx ↦ by
      by_cases hs : x ∈ S
      · exact Or.inr (by by_contra h; exact hx ⟨hs, Or.inr h⟩)
      · exact Or.inl hs
  let i := inclusion hTS
  refine ⟨T, g ∘ i, ht, hXT, hg.comp (continuous_inclusion hTS), ?_, he⟩
  intro a b hab
  by_contra hn
  have hn' : i a ≠ i b := fun h ↦ hn (Subtype.ext (congrArg (Subtype.val : S → P) h))
  have ha : a.val ∈ bad := ⟨⟨(i a, i b), hab, hn'⟩, rfl⟩
  have hb' : b.val ∈ bad := ⟨⟨(i b, i a), hab.symm, hn'.symm⟩, rfl⟩
  apply hn'
  apply hinj _ _ _ _ hab
  · exact a.property.2.resolve_right (fun h ↦ h ha)
  · exact b.property.2.resolve_right (fun h ↦ h hb')

/-- A nonseparating planar set, neither open nor compact, on which continuous injections
to the plane have continuous injective extensions to co-countable supersets. -/
theorem exists_rigid_candidate : ∃ X : Set (ℝ × ℝ),
    IsConnected Xᶜ ∧ ¬ IsCompact X ∧ ¬ IsOpen X ∧
      ∀ f : X → ℝ × ℝ, Continuous f → Injective f →
        ∃ (S : Set (ℝ × ℝ)) (g : S → ℝ × ℝ), Sᶜ.Countable ∧
          ∃ h : X ⊆ S, Continuous g ∧ Injective g ∧ ∀ x, g ⟨x.val, h x.property⟩ = f x := by
  obtain ⟨X, hp, hneg⟩ := exists_pair_selection
  have pos := hitsCompact_of_pairs hp
  have neg : HitsCompact Xᶜ := by
    intro K hk
    obtain ⟨x, hx, hx'⟩ := hneg K hk
    exact ⟨x, hx', hx⟩
  have hd := BernsteinPlane.dense_of_meets (meets_continua pos)
  have hd' := BernsteinPlane.dense_of_meets (meets_continua neg)
  refine ⟨X, ⟨hd'.nonempty, BernsteinPlane.isPreconnected_of_meets (meets_continua neg)⟩,
    fun h ↦ ?_, fun h ↦ ?_, clean_extension hp hd⟩
  · obtain ⟨x, hx⟩ := hd'.nonempty
    exact hx ((h.isClosed.dense_iff.mp hd).symm ▸ mem_univ x)
  · obtain ⟨x, hx, hxc⟩ := hd'.inter_open_nonempty X h hd.nonempty
    exact hxc hx

end TopologyByExample.OpenProblems.Solutions.TbeOp4000

end
end _Consolidated_001
