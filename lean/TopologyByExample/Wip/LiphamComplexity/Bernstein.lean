/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Codes
public import TopologyByExample.Theorems.PolishBiconnectedSeparators

/-!
# Extending a partial colouring to split the uncountable separators

In a Polish biconnected space, a partial colouring on fewer than continuum many
coordinates extends to one with a countable monochromatic closed separator.
The extension splits all uncountable closed sets simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.LiphamComplexity

namespace Bernstein

variable {X : Type} [TopologicalSpace X]

private theorem nontrivial_transversal [T2Space X] [Nontrivial X] {A : Set X}
    (h : ∀ S : Set X, ClosedSeparator S → (A ∩ S).Nonempty) : ¬ A.Subsingleton := by
  intro ha
  obtain ⟨x, hx⟩ : ∃ x, ∀ y ∈ A, y = x := by
    rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact ⟨Classical.arbitrary X, fun _ h ↦ h.elim⟩
    · exact ⟨x, fun _ hy ↦ ha hy hx⟩
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨U, V, hU, hV, hu, hv, hd⟩ := t2_separation hy.symm
  obtain ⟨z, hz, hz'⟩ := h (U ∪ V)ᶜ ⟨(hU.union hV).isClosed_compl,
    U, V, hU, hV, hd, ⟨x, hu⟩, ⟨y, hv⟩, (compl_compl _).symm⟩
  exact hz' (.inl ((hx z hz).symm ▸ hu))

/-- A partition into two colours necessarily leaves some closed separator monochromatic. -/
theorem monochrome [T2Space X] [CompletelyNormalSpace X] [Nontrivial X]
    [BiconnectedSpace X] (c : X → Bool) :
    ∃ S : Set X, ClosedSeparator S ∧ ∃ b, ∀ x ∈ S, c x = b := by
  by_contra! hn
  let A (b : Bool) := {x | c x = b}
  have hh (b : Bool) (S : Set X) (hs : ClosedSeparator S) : (A b ∩ S).Nonempty := by
    obtain ⟨x, hx, he⟩ := hn S hs (!b)
    refine ⟨x, ?_, hx⟩
    change c x = b
    cases b <;> cases e : c x <;> first | rfl | simp [e] at he
  have hc (b) := isPreconnected_of_forall_closedSeparator_inter_nonempty (hh b)
  have hd : Disjoint (A false) (A true) := disjoint_left.mpr fun x h k ↦
    Bool.false_ne_true ((show c x = false from h).symm.trans k)
  have he : A false ∪ A true = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    cases h : c x
    · exact .inl h
    · exact .inr h
  exact (BiconnectedSpace.partition_subsingleton _ _ (hc false) (hc true) hd he).elim
    (nontrivial_transversal (hh false)) (nontrivial_transversal (hh true))

private theorem large_after [PolishSpace X] {S A : Set X} (hs : IsClosed S)
    (hn : ¬S.Countable) (ha : #A < 𝔠) : 𝔠 ≤ #(S \ A : Set X) := by
  have hS : 𝔠 ≤ #S := by
    obtain ⟨f, hf, -, hi⟩ := hs.exists_nat_bool_injection_of_not_countable hn
    let g : (ℕ → Bool) → S := fun t ↦ ⟨f t, hf (mem_range_self _)⟩
    have hg : Function.Injective g := fun _ _ h ↦ hi (congrArg Subtype.val h)
    have h := Cardinal.mk_le_of_injective hg
    rwa [← power_def, mk_bool, mk_nat, two_power_aleph0] at h
  by_contra! h
  exact (Cardinal.add_lt_of_lt aleph0_lt_continuum.le h ha).not_ge
    (hS.trans (le_mk_sdiff_add_mk S A))

/-- Fewer than continuum many colour assignments can be protected. -/
theorem extend [PolishSpace X] [Nontrivial X] (c : X → Bool) {A : Set X} (ha : #A < 𝔠) :
    ∃ u : X → Bool, EqOn u c A ∧
      ∀ S : Set X, IsClosed S → ¬S.Countable → ∀ b, ∃ x ∈ S, u x = b := by
  classical
  obtain ⟨E, -, he⟩ := Anchors.opens_code (Classical.arbitrary X)
  let K (t : Colouring) := {x : X | (t, x) ∈ E}ᶜ
  let G := {S : Set X | IsClosed S ∧ ¬S.Countable}
  have hG : #G ≤ 𝔠 := by
    have hs : G ⊆ range K := by
      intro S hS
      obtain ⟨t, ht⟩ := he _ hS.1.isOpen_compl
      exact ⟨t, show {x : X | (t, x) ∈ E}ᶜ = S by rw [ht, compl_compl]⟩
    refine ((mk_le_mk_of_subset hs).trans mk_range_le).trans_eq ?_
    rw [show Colouring = (ℕ → Bool) from rfl, ← power_def, mk_bool, mk_nat, two_power_aleph0]
  let H := (fun S ↦ S \ A) '' G
  have hH : #H ≤ 𝔠 := mk_image_le.trans hG
  have hsize : ∀ S ∈ H, 𝔠 ≤ #S := by
    rintro _ ⟨S, hS, rfl⟩
    exact large_after hS.1 hS.2 ha
  obtain ⟨P, Q, -, -, hd, hh⟩ := exists_disjoint_transversals_of_continuum_family
    (disjoint_empty ∅) countable_empty countable_empty hH hsize
  let u (x : X) := if x ∈ A then c x else decide (x ∈ P)
  refine ⟨u, fun _ hx ↦ ite_eq_left hx, fun S hs hn b ↦ ?_⟩
  obtain ⟨⟨x, hx, hxS, hxA⟩, ⟨y, hy, hyS, hyA⟩⟩ :=
    hh (S \ A) (mem_image_of_mem _ (show S ∈ G from ⟨hs, hn⟩))
  cases b
  · exact ⟨y, hyS, by simp [u, hyA, disjoint_left.mp hd.symm hy]⟩
  · exact ⟨x, hxS, by simp [u, hxA, hx]⟩

/-- A partial colouring on fewer than continuum many sites has a completion whose
monochromatic closed separators are all countable, and there is at least one. -/
theorem countable_cut [PolishSpace X] [Nontrivial X] [BiconnectedSpace X]
    (c : X → Bool) {A : Set X} (ha : #A < 𝔠) :
    ∃ u : X → Bool, EqOn u c A ∧ ∃ S : Set X,
      ClosedSeparator S ∧ S.Countable ∧ ∃ b, ∀ x ∈ S, u x = b := by
  obtain ⟨u, hu, h⟩ := extend c ha
  obtain ⟨S, hs, b, hb⟩ := monochrome u
  refine ⟨u, hu, S, hs, ?_, b, hb⟩
  by_contra hn
  obtain ⟨x, hx, he⟩ := h S hs.1 hn (!b)
  exact (Bool.not_eq_self _).mp (he.symm.trans (hb x hx))

end Bernstein
end TopologyByExample.LiphamComplexity
