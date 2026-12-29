/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Collapsing the closed points of Sierpiński pairs

The disjoint sum of uncountably many pairs has only finite compact sets.
Identify all their closed points. The resulting compact quotient has
uncountably many isolated points. This uses the absence of separation
axioms in the closed image question.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SierpinskiPairs

open SpmAndArxivSurveys

@[instance_reducible] private def source : TopologicalSpace (ℝ × Bool) where
  IsOpen U := ∀ r, (r, false) ∈ U → (r, true) ∈ U
  isOpen_univ := by simp
  isOpen_inter := fun _ _ h k r hr ↦ ⟨h r hr.1, k r hr.2⟩
  isOpen_sUnion := by
    rintro _ h r ⟨V, hv, hr⟩
    exact ⟨V, hv, h V hv r hr⟩

@[instance_reducible] private def target : TopologicalSpace (Option ℝ) where
  IsOpen U := none ∈ U → ∀ r, some r ∈ U
  isOpen_univ := by simp
  isOpen_inter := fun _ _ h k hr r ↦ ⟨h hr.1 r, k hr.2 r⟩
  isOpen_sUnion := by
    rintro _ h ⟨V, hv, hr⟩ r
    exact ⟨V, hv, h V hv hr r⟩

private def f (z : ℝ × Bool) : Option ℝ := if z.2 then some z.1 else none

section

attribute [local instance] source target

private theorem compact_finite {K : Set (ℝ × Bool)} (hk : IsCompact K) : K.Finite := by
  let U (r : ℝ) := ({r} : Set ℝ) ×ˢ (univ : Set Bool)
  have ho (r) : IsOpen (U r) := fun _ h ↦ ⟨h.1, trivial⟩
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover U ho fun z _ ↦
    mem_iUnion.mpr ⟨z.1, rfl, trivial⟩
  exact (F.finite_toSet.biUnion fun r _ ↦
    (finite_singleton r).prod (finite_univ : (univ : Set Bool).Finite)).subset hf

private theorem source_k : IsKSpace (ℝ × Bool) := by
  intro D hd
  apply isOpen_compl_iff.mp
  intro r hr h
  let K : Set (ℝ × Bool) := {(r, false), (r, true)}
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp
    (hd K ((finite_singleton _).insert _).isCompact).isOpen_compl
  let a : K := ⟨(r, false), .inl rfl⟩
  let b : K := ⟨(r, true), .inr rfl⟩
  have ha : a ∈ Subtype.val ⁻¹' U := by rw [he]; exact hr
  have hb : b ∈ Subtype.val ⁻¹' U := hu r ha
  rw [he] at hb
  exact hb h

private theorem closed_f : IsClosedMap f := by
  intro D hd
  apply isOpen_compl_iff.mp
  intro hn r h
  obtain ⟨⟨x, b⟩, hx, he⟩ := h
  have h' : (x, false) ∈ Dᶜ := fun h ↦ hn ⟨_, h, rfl⟩
  cases b with
  | false => contradiction
  | true => exact hd.isOpen_compl x h' hx

private theorem target_compact : IsCompact (univ : Set (Option ℝ)) := by
  apply isCompact_iff_finite_subcover.mpr
  intro ι U ho hu
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hu (mem_univ none))
  refine ⟨{i}, fun x _ ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  cases x with
  | none => exact hi
  | some r => exact ho i hi r

private theorem network : ∃ ℋ : Set (Set (ℝ × Bool)),
    IsCompactCountable ℋ ∧ IsKNetworkFamily ℋ := by
  classical
  refine ⟨range singleton, ?_, ?_⟩
  · intro K hk
    apply ((compact_finite hk).countable.image (fun x ↦ ({x} : Set (ℝ × Bool)))).mono
    rintro _ ⟨⟨x, rfl⟩, y, hy, hy'⟩
    obtain rfl : y = x := hy
    exact ⟨_, hy', rfl⟩
  intro K U hk _ h
  let F := (compact_finite hk).toFinset.image (fun x ↦ ({x} : Set (ℝ × Bool)))
  refine ⟨F, fun p hp ↦ ?_, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hp
    exact mem_range_self x
  · exact mem_iUnion₂.mpr ⟨{x}, Finset.mem_image.mpr ⟨x, by simpa using hx, rfl⟩, rfl⟩
  obtain ⟨p, hp, he⟩ := mem_iUnion₂.mp hx
  obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hp
  obtain rfl : x = y := he
  exact h (by simpa using hy)

/-- Without separation hypotheses closed images can lose compact-countability. -/
public theorem op4374 : ¬ LinZhangKSpaceCompactCountableKNetworkClosedImage := by
  have hf : Continuous f := continuous_def.mpr fun _ h r hr ↦ h hr r
  have hs : Surjective f := by
    rintro (_ | r)
    · exact ⟨(0, false), rfl⟩
    exact ⟨(r, true), rfl⟩
  intro he
  obtain ⟨ℋ, hc, hk⟩ := he _ _ f source_k hf closed_f hs network
  let s (r : ℝ) := ({some r} : Set (Option ℝ))
  have hi : Injective s := singleton_injective.comp (Option.some_injective ℝ)
  apply (not_countable_univ (α := ℝ))
  apply ((hc _ target_compact).preimage hi).mono
  intro r _
  have ho : IsOpen (s r) := by
    intro h
    have : none = some r := h
    contradiction
  obtain ⟨F, h, h₁, h₂⟩ := hk _ _ (isCompact_singleton (x := some r)) ho subset_rfl
  obtain ⟨p, hp, hm⟩ := mem_iUnion₂.mp (h₁ (mem_singleton _))
  have he' : s r = p := Subset.antisymm (singleton_subset_iff.mpr hm)
    (fun x hx ↦ h₂ (mem_iUnion₂.mpr ⟨_, hp, hx⟩))
  exact ⟨he'.symm ▸ h p hp, some r, rfl, trivial⟩

end

assert_standard_axioms op4374

end TopologyByExample.OpenProblems.Resolved.SierpinskiPairs
