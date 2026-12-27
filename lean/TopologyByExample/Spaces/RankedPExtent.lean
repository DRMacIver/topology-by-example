/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPPairs
public import TopologyByExample.Spaces.RankedPPatterns

/-!
# The extent of all three spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

open OpenProblems

variable {I : Type} {F : Set (Set I)} {D : Set (Row F)}

theorem discrete_le (hs : ∀ x : Row F, #x.val ≤ 𝔠)
    (ht : ∀ S ∈ F, ∀ M, S ∩ M ∈ F)
    (hc : IsClosed D) (hd : IsDiscrete D) : #D ≤ 𝔠 := by
  obtain ⟨M, hm, hsub⟩ := discrete_capture hs ht hc hd
  choose V ho hx hi using isolation hc hd
  choose K hk hp using fun x ↦ isOpen_iff.mp (ho x) x (hx x)
  let f (x : D) : parts M × parts M :=
    (⟨K x.val ∩ M, (hk _).mono inter_subset_left, inter_subset_right⟩,
      ⟨K x.val ∩ x.val.val, (hk _).mono inter_subset_left,
        inter_subset_right.trans (hsub _ x.property)⟩)
  have hf : Function.Injective f := by
    intro x y h
    have h1 : K x.val ∩ M = K y.val ∩ M :=
      congrArg (fun t ↦ t.1.val) h
    have h2 : K x.val ∩ x.val.val = K y.val ∩ y.val.val :=
      congrArg (fun t ↦ t.2.val) h
    apply Subtype.ext
    apply hi y.val x.val x.property
    apply hp
    intro d hd
    refine ⟨fun hdx ↦ ?_, fun hdy ↦ ?_⟩
    · have hx : d ∈ K x.val ∩ M := h1.symm ▸ ⟨hd, hsub _ x.property hdx⟩
      exact (show d ∈ K y.val ∩ y.val.val from h2 ▸ ⟨hx.1, hdx⟩).2
    exact (show d ∈ K x.val ∩ x.val.val from h2.symm ▸ ⟨hd, hdy⟩).2
  apply (mk_le_of_injective hf).trans
  simp only [mk_prod, lift_id]
  exact (mul_le_mul' (parts_le hm) (parts_le hm)).trans_eq (mul_eq_self aleph0_le_continuum)

variable {A : Type}

theorem truncate_mem (q : Mode) (S : Set (Label A)) (hs : S ∈ family A q) (M : Set (Label A)) :
    S ∩ M ∈ family A q := by
  cases q with
  | countable => exact ⟨hs.1.mono inter_subset_left, inter_subset_left.trans hs.2⟩
  | sparse =>
    obtain ⟨a, ha, rfl⟩ := hs
    obtain ⟨b, _, hb, hv⟩ := truncate ha M
    exact ⟨b, hv, hb⟩
  | full => exact ⟨(mk_le_mk_of_subset inter_subset_left).trans hs.1,
      inter_subset_left.trans hs.2⟩

theorem space_discrete_le {q : Mode} {D : Set (Space A q)} (hc : IsClosed D)
    (hd : IsDiscrete D) : #D ≤ 𝔠 :=
  discrete_le (fun x ↦ (subset_full q x.mem).1) (truncate_mem q) hc hd

theorem extent (A : Type) [Nonempty A] (q : Mode) : topExtent (Space A q) = 𝔠 := by
  let B := {κ : Cardinal | ∃ D : Set (Space A q), IsClosed D ∧ IsDiscrete D ∧ #D = κ}
  have hu : 𝔠 ∈ upperBounds B := by
    rintro _ ⟨D, hc, hd, rfl⟩
    exact space_discrete_le hc hd
  obtain ⟨D, hc, hd, h⟩ := closed_discrete_continuum A q
  have hm : #D ∈ B := ⟨D, hc, hd, rfl⟩
  exact le_antisymm (csSup_le ⟨_, hm⟩ hu) (h.trans (le_csSup ⟨_, hu⟩ hm))

end TopologyByExample.RankedP
