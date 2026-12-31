/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.FarRelationRows.Components
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Cofinal families in a P-ideal

In a P-ideal `I`, a cofinal family remains cofinal after requiring its members to
contain a given element of the ideal with finitely many points removed. Indeed a
countable union of noncofinal families cannot be cofinal. We use this both to
extend conditions by one point and to find a lower bound in a fusion.

A promise `z = (b,H)` asks to keep the family of members of `H` containing the
points added since `b` cofinal in `I` modulo finite. Keeping the original `b`
in the promise lets us order conditions by inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets

open TransitiveModel
open FarRelationRows (fst snd fst_pair snd_pair definable_fst definable_snd
  fst_mem snd_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X I a b c d e f g H z : ZFSet.{u}}

/-- Inclusion modulo a member of `T`, usually the finite subsets of the space. -/
def Almost (T a b : ZFSet.{u}) : Prop :=
  ∃ f ∈ T, ∀ x ∈ a, x ∉ f → x ∈ b

/-- A P-ideal of countable subsets of `X` in a transitive model. -/
structure IsPIdeal (V : Set ZFSet.{u}) [TransitiveModel V] (X I : ZFSet.{u}) : Prop where
  space : X ∈ V
  mem : I ∈ V
  sub : ∀ ⦃a⦄, a ∈ I → a ⊆ X
  countable : ∀ ⦃a⦄, a ∈ I → IsCountableIn V a
  empty : ∅ ∈ I
  adjoin : ∀ ⦃x a⦄, x ∈ X → a ∈ I → insert x a ∈ I
  add : ∀ ⦃a b⦄, a ∈ I → b ∈ I → a ∪ b ∈ I
  mono : ∀ ⦃a b⦄, a ∈ V → a ⊆ b → b ∈ I → a ∈ I
  upper : ∀ ⦃B⦄, B ∈ V → B ⊆ I → IsCountableIn V B →
    ∃ c ∈ I, ∀ b ∈ B, Almost (finSubsetsIn V X) b c

/-- Every set orthogonal to the ideal is countable. -/
def CountableOrthogonal (V : Set ZFSet.{u}) [TransitiveModel V] (X I : ZFSet.{u}) : Prop :=
  ∀ B ∈ V, B ⊆ X → (∀ a ∈ I, a ∩ B ∈ finSubsetsIn V X) → IsCountableIn V B

/-- The members of the promised family which contain `a ∖ b` and a further
set `c` are cofinal modulo finite. -/
def Keeps (I T z a c : ZFSet.{u}) : Prop :=
  ∀ d ∈ I, ∃ e ∈ snd z, Almost T d e ∧ (∀ x ∈ a, x ∉ fst z → x ∈ e) ∧ c ⊆ e

/-- A cofinal family of members of `I`, with respect to inclusion modulo `T`. -/
def Cofinal (I T H : ZFSet.{u}) : Prop := ∀ d ∈ I, ∃ e ∈ H, Almost T d e

local notation "𝒯" => finSubsetsIn V X

theorem Almost.trans (hX : X ∈ V) (h : Almost 𝒯 a b) (h' : Almost 𝒯 b c) :
    Almost 𝒯 a c := by
  obtain ⟨f, hf, h⟩ := h
  obtain ⟨g, hg, h'⟩ := h'
  exact ⟨_, union_mem_finSubsetsIn hX hf hg, fun x hx hn ↦
    h' x (h x hx fun h ↦ hn (ZFSet.mem_union.mpr (.inl h)))
      fun h ↦ hn (ZFSet.mem_union.mpr (.inr h))⟩

theorem Keeps.mono {T : ZFSet.{u}} (h : Keeps I T z a c)
    (ha : ∀ x ∈ b, x ∉ a → x ∈ c) (hc : d ⊆ c) : Keeps I T z b d := by
  intro u hu
  obtain ⟨e, he, hu', h₁, h₂⟩ := h u hu
  refine ⟨e, he, hu', fun x hx hn ↦ ?_, fun _ h ↦ h₂ (hc h)⟩
  by_cases hx' : x ∈ a
  exacts [h₁ x hx' hn, h₂ (ha x hx hx')]

namespace IsPIdeal

variable (S : IsPIdeal V X I)

include S

/-- Every promise still kept at `a` can accommodate a tail of any `c ∈ I`. -/
theorem tail (hz : z ∈ V) (ha : a ∈ V) (h : Keeps I 𝒯 z a ∅) (hc : c ∈ I) :
    ∃ f ∈ 𝒯, Keeps I 𝒯 z a (c \ f) := by
  have hv := trans S.mem hc
  have ht := finSubsetsIn_mem S.space
  have hc' := finSubsetsIn_mem hv
  have h₁ := fst_mem hz
  have h₂ := snd_mem hz
  let P (f d : ZFSet.{u}) := ¬ ∃ e ∈ snd z, Almost 𝒯 d e ∧
    (∀ x ∈ a, x ∉ fst z → x ∈ e) ∧ (∀ x ∈ c, x ∉ f → x ∈ e)
  have hP : Definable2 V P := by unfold P Almost; zfdef
  by_contra! hn
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable hc' S.mem hP fun f hf ↦ by
    have hf' : f ∈ 𝒯 := mem_finSubsetsIn_of_finite S.space (finite_of_mem_finSubsetsIn hv hf)
      fun _ hx ↦ S.sub hc (subset_of_mem_finSubsetsIn hv hf hx)
    by_contra! h'
    refine hn f hf' fun d hd ↦ ?_
    obtain ⟨e, he, hde, h₁, h₂⟩ := not_not.mp (h' d hd)
    exact ⟨e, he, hde, h₁, fun x hx ↦ h₂ x (ZFSet.mem_sdiff.mp hx).1 (ZFSet.mem_sdiff.mp hx).2⟩
  obtain ⟨d, hd, hD⟩ := S.upper (ran_mem hF) (ran_subset_of_isFunc hf)
    (isCountableIn_ran hc' (isCountableIn_finSubsetsIn hv (S.countable hc)) hF hf)
  obtain ⟨e, he, ⟨g, hg, hge⟩, ha', -⟩ := h _ (S.add hd hc)
  have hi : c \ e ⊆ g := fun x hx ↦ by
    obtain ⟨hx, hn⟩ := ZFSet.mem_sdiff.mp hx
    exact by_contra fun h ↦ hn (hge x (ZFSet.mem_union.mpr (.inr hx)) h)
  have hce := mem_finSubsetsIn_of_finite (F := c \ e) hv
    ((finite_of_mem_finSubsetsIn S.space hg).subset fun _ hx ↦ hi hx)
    fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1
  refine hs _ hce ⟨e, he, (hD _ (apply_mem_ran_of_isFunc hf hce)).trans S.space
    ⟨g, hg, fun x hx ↦ hge x (ZFSet.mem_union.mpr (.inl hx))⟩, ha', fun x hx hn ↦ ?_⟩
  exact by_contra fun h ↦ hn (ZFSet.mem_sdiff.mpr ⟨hx, h⟩)

end IsPIdeal

end TopologyByExample.Forcing.ThinSets
