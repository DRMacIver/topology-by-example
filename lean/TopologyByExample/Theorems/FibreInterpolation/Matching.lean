/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Chains

/-!
# Homeomorphisms matching two systems of ambient links

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace
open PolishSpaces PseudoArcChains OpenProblems.Solutions.PseudoArcExtension

variable {X : Type*} [MetricSpace X] {n : ℕ} {F : Set X} {L D : Fin n → Set X}

/-- The properties of a nondegenerate subcontinuum used for matching. -/
structure Fibre (F : Set X) : Prop where
  /-- A fibre is compact. -/
  compact : IsCompact F
  /-- A fibre is connected. -/
  connected : IsConnected F
  /-- Degenerate fibres are excluded. -/
  plural : Nontrivial F
  /-- Intersecting subcontinua are comparable. -/
  nested : HasNestedSubcontinua F
  /-- There are arbitrarily fine taut chains. -/
  fine : FineChains F

theorem indecomposable_of_nested [ConnectedSpace X]
    (h : HasNestedSubcontinua X) : IndecomposableSpace X := by
  intro A B ha hpa hb hpb he
  by_cases hA : A = ∅
  · right
    simpa [hA] using he
  by_cases hB : B = ∅
  · left
    simpa [hB] using he
  obtain ⟨x, -, hx⟩ := isPreconnected_closed_iff.mp isPreconnected_univ A B ha.isClosed hb.isClosed
    he.ge (by simpa using ne_empty_iff_nonempty.mp hA)
    (by simpa using ne_empty_iff_nonempty.mp hB)
  rcases h A B ha hpa hb hpb ⟨x, hx⟩ with h | h
  · exact Or.inr ((union_eq_self_of_subset_left h).symm.trans he)
  · exact Or.inl ((union_eq_self_of_subset_right h).symm.trans he)

theorem taut_chains (h : FineChains X) : ∀ ε > 0, ∃ C : TautCoverChain X, C.HasMesh ε := by
  intro ε hε
  obtain ⟨C, hc, ht, hm⟩ := h ε hε
  exact ⟨⟨C, hc, ht⟩, hm⟩

theorem Links.marks (h : Links F L) (hf : Fibre F) :
    ∃ a b : F, b ∉ composant a ∧ a.val ∈ tip L 0 ∧ b.val ∈ tip L (n - 1) := by
  let := isCompact_iff_compactSpace.mp hf.compact
  let := isConnected_iff_connectedSpace.mp hf.connected
  have hi := indecomposable_of_nested hf.nested
  obtain ⟨a, ha, ha'⟩ := h.ends 0 (.inl rfl)
  obtain ⟨b, hb, hb'⟩ := h.ends (n - 1) (.inr rfl)
  obtain ⟨z, hz, hz'⟩ := hi.exists_new_composant (countable_singleton (⟨a, ha⟩ : F))
    ((isOpen_tip L (n - 1)).preimage continuous_subtypeVal) ⟨⟨b, hb⟩, hb'⟩
  exact ⟨⟨a, ha⟩, z, hz' _ rfl, ha', hz⟩

variable {G : Set X}

theorem Fibre.match_point (hf : Fibre F) (hg : Fibre G) (x : F) (y : G) :
    ∃ u : F ≃ₜ G, u x = y := by
  let := isCompact_iff_compactSpace.mp hf.compact
  let := isConnected_iff_connectedSpace.mp hf.connected
  let := hf.plural
  let := isCompact_iff_compactSpace.mp hg.compact
  let := isConnected_iff_connectedSpace.mp hg.connected
  let := hg.plural
  obtain ⟨x', hx⟩ := (ne_univ_iff_exists_notMem _).mp
    ((indecomposable_of_nested hf.nested).composant_ne_univ x)
  obtain ⟨y', hy⟩ := (ne_univ_iff_exists_notMem _).mp
    ((indecomposable_of_nested hg.nested).composant_ne_univ y)
  obtain ⟨u, hu, -⟩ := homeomorph_of_nested hf.nested (taut_chains hf.fine)
    hg.nested (taut_chains hg.fine) hx hy
  exact ⟨u, hu⟩

/-- A homeomorphism between two fibres can be carried by corresponding open links. -/
theorem Fibre.matching (hf : Fibre F) (hg : Fibre G) (hn : 2 ≤ n)
    (hL : Links F L) (hD : Links G D) :
    ∃ u : F ≃ₜ G, ∀ x : F, ∃ i, x.val ∈ L i ∧ (u x).val ∈ D i := by
  let := isCompact_iff_compactSpace.mp hf.compact
  let := isConnected_iff_connectedSpace.mp hf.connected
  let := hf.plural
  let := isCompact_iff_compactSpace.mp hg.compact
  let := isConnected_iff_connectedSpace.mp hg.connected
  let := hg.plural
  obtain ⟨C, ec, hc⟩ := hL.induced hn hf.connected.2
  obtain ⟨E, ee, he⟩ := hD.induced hn hg.connected.2
  obtain ⟨a, b, hab, ha, hb⟩ := hL.marks hf
  obtain ⟨c, d, hcd, hc', hd⟩ := hD.marks hg
  obtain ⟨u, -, -, hu⟩ := matching_chains_between hf.nested (taut_chains hf.fine)
    hg.nested (taut_chains hg.fine) hab hcd
    C E (by omega) (ec.trans ee.symm)
    (fun i hi ↦ ha (finCongr ec i) (subset_closure (by rw [hc] at hi; exact hi)))
    (fun i hi ↦ (hb (finCongr ec i)
      (subset_closure (by rw [hc] at hi; exact hi))).trans (by rw [ec]))
    (fun i hi ↦ hc' (finCongr ee i) (subset_closure (by rw [he] at hi; exact hi)))
    (fun i hi ↦ (hd (finCongr ee i)
      (subset_closure (by rw [he] at hi; exact hi))).trans (by rw [ee]))
  refine ⟨u, fun x ↦ ?_⟩
  obtain ⟨i, hi, hi'⟩ := hu x
  rw [hc] at hi
  rw [he] at hi'
  exact ⟨finCongr ec i, hi, hi'⟩

end TopologyByExample.FibreInterpolation
