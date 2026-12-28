/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Expressions

/-!
# Choosing and mixing names

The maximum principle converts an existential assertion into a name
without first choosing a generic. In particular a failed inclusion has
one counterexample name on the entire region of failure. A binary
mixture takes different values on complementary regions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset.Name

open TransitiveModel

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {p : ZFSet.{u}} (a : P.completion) (σ τ : P.Name)

/-- A single counterexample witnesses failure of inclusion wherever it fails. -/
theorem subset_counterexample :
    ∃ x : P.Name, (σ.subset τ)ᶜ = x.belongs σ ⊓ (x.belongs τ)ᶜ := by
  obtain ⟨x, hx⟩ := maximum% P [s := σ, t := τ] in _V for x => x ∈ s ∧ x ∉ t
  refine ⟨x, ?_⟩
  forcing_ext G hg
  simp only [forcing_simps] at hx
  rw [hx G hg]
  exact ⟨fun hn ↦ by
    by_contra! h
    exact hn fun _ hy ↦ h _ (trans (σ.mem_extend hg) hy) hy,
    fun ⟨_, _, hy, hn⟩ hs ↦ hn (hs hy)⟩

/-- A nonempty name on a specified region has a member there. -/
theorem exists_member (h : ∀ G (hg : IsGeneric P G), hg.point a → ∃ x, x ∈ σ.eval hg) :
    ∃ τ : P.Name, a ≤ τ.belongs σ := by
  have choose := witness% P [s := σ] in _V for x if a => x ∈ s
  obtain ⟨τ, hτ⟩ := choose fun G hg ha ↦ by
    obtain ⟨x, hx⟩ := h G hg ha
    exact ⟨_, trans (σ.mem_extend hg) hx, hx⟩
  exact ⟨_, ForcingPoset.le_iff_point.mpr fun _ hg ha ↦
    (point_belongs _ _ hg).mpr (hτ _ hg ha)⟩

/-- Choose a preimage of a specified element under a named relation
on the cone of a condition. -/
theorem exists_preimage (hp : p ∈ P.P)
    (h : ∀ G (hg : IsGeneric P G), p ∈ G → ∃ x ∈ (M.extend _ hg).carrier,
      ZFSet.pair x (τ.eval hg) ∈ σ.eval hg) :
    ∃ μ : P.Name, P.atCondition hp ≤ (μ.pair τ).belongs σ := by
  obtain ⟨μ, hμ⟩ :=
    (witness% P [f := σ, y := τ] in _V for x at hp => ZFSet.pair x y ∈ f) h
  refine ⟨μ, ?_⟩
  forcing_ext G hg
  exact hμ G hg

open Classical in
theorem exists_mix :
    ∃ μ : P.Name, ∀ G (hg : IsGeneric P G),
      μ.eval hg = if hg.point a then σ.eval hg else τ.eval hg := by
  have h := ForcingPoset.mem_completion.mp a.property
  have choose := witness% P [g := P.genericName, d := P.checkName h, x := σ, y := τ]
    in _V for w => ((∃ p ∈ g, p ∈ d) → w = x) ∧ (¬(∃ p ∈ g, p ∈ d) → w = y)
  simp only [forcing_simps] at choose
  have he {G} (hg : IsGeneric P G) :
      (∃ p ∈ genericSet P G, p ∈ P.openCode a.val) ↔ hg.point a := by
    simp only [mem_genericSet hg.subset]
    rfl
  obtain ⟨μ, hμ⟩ := choose fun _ hg ↦ by
    rw [he hg]
    by_cases ha : hg.point a
    · exact ⟨_, σ.mem_extend hg, fun _ ↦ rfl, fun hn ↦ (hn ha).elim⟩
    exact ⟨_, τ.mem_extend hg, fun h ↦ (ha h).elim, fun _ ↦ rfl⟩
  refine ⟨μ, fun G hg ↦ ?_⟩
  have h := hμ G hg
  rw [he hg] at h
  split
  · exact h.1 ‹_›
  exact h.2 ‹_›

/-- Mix two names along a Boolean value, using the first where it is true. -/
def mix : P.Name := (exists_mix a σ τ).choose

open Classical in
@[forcing_simps]
theorem eval_mix (hg : IsGeneric P G) :
    (mix a σ τ).eval hg = if hg.point a then σ.eval hg else τ.eval hg :=
  (exists_mix a σ τ).choose_spec G hg

theorem mix_left : a ≤ (mix a σ τ).equal σ := by
  forcing_ext G hg
  exact fun h ↦ ite_eq_left h

theorem mix_right : aᶜ ≤ (mix a σ τ).equal τ := by
  forcing_ext G hg
  exact fun h ↦ ite_eq_right h

/-- Transport commutes with mixing up to forced equality. -/
theorem map_mix (i : CompleteEmbedding P Q) :
    ((mix a σ τ).map i).equal (mix (i.internalHom a) (σ.map i) (τ.map i)) = ⊤ := by
  forcing_ext G hg
  classical
  exact if_congr (i.point_internalHom hg a).symm rfl rfl

end TopologyByExample.Forcing.ForcingPoset.Name
