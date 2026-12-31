/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Trace
public import TopologyByExample.Theorems.Bisequential.Compact
public import TopologyByExample.Theorems.CompactFiniteDichotomy
import TopologyByExample.Theorems.PseudoradialDichotomy
import all TopologyByExample.Theorems.CoverGames

/-!
# Consequences of bisequential compact traces

Escape from compact sets is witnessed by an infinite compact-finite set.
Countable fan tightness and local finiteness of compact-finite sets give
a local compact bound on each countable subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Bisequential

universe u

open Set Filter Order
open SetTheory

open CoverGames Topology TopologicalSpace

variable {X : Type u} [TopologicalSpace X]

private theorem ultrafilter (f : Filter X) (hn : ∀ K : Set X, IsCompact K → K ∉ f) :
    ∃ q : Ultrafilter X, (q : Filter X) ≤ f ∧ (q : Filter X) ≤ cocompact X := by
  have hne : NeBot (f ⊓ cocompact X) := by
    refine ⟨fun he ↦ ?_⟩
    obtain ⟨K, hk, hK⟩ := (disjoint_cocompact_right f).mp (_root_.disjoint_iff.mpr he)
    exact hn K hK hk
  have hq : (Ultrafilter.of (f ⊓ cocompact X) : Filter X) ≤ f ⊓ cocompact X :=
    Ultrafilter.of_le _
  exact ⟨_, hq.trans inf_le_left, hq.trans inf_le_right⟩

/-- Every countable set with no compact bound contains an infinite
subset meeting each compact set in only finitely many points. -/
theorem escape (hp : PFAFor.{u}) (h : Wins .compact .fin .sequence X)
    (A : Set X) (ha : A.Countable) (hn : ¬∃ K : Set X, IsCompact K ∧ A ⊆ K) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ K : Set X, IsCompact K → (B ∩ K).Finite := by
  obtain ⟨q, hA, hq⟩ := ultrafilter (𝓟 A) fun K hk he ↦ hn ⟨K, hk, he⟩
  obtain ⟨S, hs, hsub, hm, hdis⟩ := trace hp h q hq A ha (hA (mem_principal_self A))
  choose a hmem using fun n ↦ Filter.nonempty_of_mem (hs n : S n ∈ (q : Filter X))
  let B := ⋃ n, ({a n} : Set X)
  refine ⟨B, iUnion_subset fun n ↦ singleton_subset_iff.mpr (hsub n (hmem n)), ?_,
    finite_inter hm hdis _ (fun n ↦ singleton_subset_iff.mpr (hmem n)) fun _ ↦ finite_singleton _⟩
  intro hf
  obtain ⟨n, hn⟩ := hdis B hf.isCompact
  exact disjoint_left.mp hn (hmem n) (mem_iUnion.mpr ⟨n, rfl⟩)

/-- Local finiteness excludes accumulation away from singleton closures. -/
theorem avoids {p : X} {D : Set X} (hl : compactFinite.LocalFiniteness X)
    (hd : D ∈ compactFinite X) (he : D ⊆ (saturation {p})ᶜ) :
    p ∉ closure D := by
  obtain ⟨U, ho, hu, hf⟩ := hl D hd p
  let F := ⋃ d ∈ D ∩ U, closure ({d} : Set X)
  have hF : IsClosed F := hf.isClosed_biUnion fun _ _ ↦ isClosed_closure
  have hp : p ∈ Fᶜ := by
    intro h
    obtain ⟨d, hD, hdp⟩ := mem_iUnion₂.mp (show p ∈ F from h)
    exact he hD.1 (mem_saturation_iff.mpr ⟨p, rfl, hdp⟩)
  intro hc
  obtain ⟨x, ⟨hx, hn⟩, hD⟩ := mem_closure_iff_nhds.mp hc _
    ((ho.inter hF.isOpen_compl).mem_nhds ⟨hu, hp⟩)
  exact hn (mem_iUnion₂.mpr ⟨x, ⟨hD, hx⟩, subset_closure rfl⟩)

/-- At each point there is a neighbourhood whose trace on a specified
countable subset is contained in a compact set. -/
theorem local_countable (hp : PFAFor.{u}) (h : Wins .compact .fin .sequence X)
    (hf : FanTightness .fin X) (h₁ : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (p : X) (A : Set X) (ha : A.Countable) :
    ∃ K : Set X, IsCompact K ∧ ∃ U ∈ 𝓝 p, A ∩ U ⊆ K := by
  by_contra hn
  have hn' (K : Set X) (hk : IsCompact K) : K ∉ 𝓝 p ⊓ 𝓟 A := by
    intro hm
    exact hn ⟨K, hk, _, mem_inf_principal.mp hm, fun _ hx ↦ hx.2 hx.1⟩
  obtain ⟨q, hq, hc⟩ := ultrafilter _ hn'
  have ht : (q : Filter X) ≤ 𝓝 p := hq.trans inf_le_left
  have hA : A ∈ (q : Filter X) := (hq.trans inf_le_right) (mem_principal_self A)
  have hB := inter_mem hA
    (hc (IsCompact.saturation (isCompact_singleton (x := p))).compl_mem_cocompact)
  obtain ⟨S, hs, hsub, hm, hdis⟩ := trace hp h q hc _ (ha.mono inter_subset_left) hB
  have hcl (n) : p ∈ closure (S n) := mem_closure_iff_nhds.mpr fun U hu ↦
    Filter.nonempty_of_mem (inter_mem (ht hu) (hs n) : U ∩ S n ∈ (q : Filter X))
  obtain ⟨T, ht', hf', hcl'⟩ := hf.out p S hcl
  have hl : compactFinite.LocalFiniteness X := by
    have := hf.countablyTight
    rcases h₁ with h₁ | h₁
    · exact compactFinite.of_compactlyCoherent
    · exact compactFinite.of_tight_pseudoradial
  exact avoids hl (finite_inter hm hdis T ht' hf')
    (iUnion_subset fun n ↦ (ht' n).trans ((hsub n).trans inter_subset_right)) hcl'

end TopologyByExample.Bisequential
