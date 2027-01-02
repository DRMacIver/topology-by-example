/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties

/-!
# The order restriction on the powers with an α-property

Inserting a fixed value in unused positions embeds each smaller power
of a nonempty factor into every larger one. For mixed products, group
the coordinates by factor and apply the same argument to each group.
The restrictions hold for every α-property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Cardinal

namespace TopologyByExample.Alpha.Arity

variable {X : Type*} [TopologicalSpace X] {k : Kind}

variable {I J V : Type}

/-- The number of copies of each factor in a product indexed by `f`. -/
def multiplicity (f : I → V) (v : V) : Cardinal := #{i // f i = v}

private theorem embed_power (Y : Type*) [TopologicalSpace Y] [Nonempty Y] (h : #I ≤ #J) :
    ∃ e : (I → Y) → (J → Y), IsEmbedding e := by
  obtain ⟨i⟩ := h
  let u (_ : J) := Classical.arbitrary Y
  let e (f : I → Y) := extend i f u
  let r (g : J → Y) := g ∘ i
  have he : Continuous e := by
    refine continuous_pi fun j ↦ ?_
    by_cases h : ∃ a, i a = j
    · obtain ⟨a, rfl⟩ := h
      simpa only [e, i.injective.extend_apply] using continuous_apply (A := fun _ : I ↦ Y) a
    simp only [e, extend_apply' _ _ _ h]
    exact continuous_const
  have hr : Continuous r := continuous_pi fun j ↦ continuous_apply (i j)
  have hl : LeftInverse r e := fun f ↦ extend_comp i.injective f u
  exact ⟨e, .of_comp he hr (by rw [hl.id]; exact IsInducing.id), hl.injective⟩

/-- Every α-property passes from a power to each smaller power. -/
theorem of_larger_power (h : #I ≤ #J) (ht : Space k (J → X)) : Space k (I → X) := by
  rcases isEmpty_or_nonempty X with hx | hx
  · constructor
    intro x s hs
    exact ((hs 0).2.1 (Set.toFinite _)).elim
  obtain ⟨e, he⟩ := embed_power X h
  exact of_embedding he

/-- Regroup the coordinates into powers indexed by the fibers. -/
def regroup (X : V → Type*) [∀ v, TopologicalSpace (X v)] (f : I → V) :
    (∀ i, X (f i)) ≃ₜ ∀ v, {i // f i = v} → X v :=
  (Homeomorph.piCongrLeft (Y := fun z : Σ v, {i // f i = v} ↦ X z.1)
    (Equiv.sigmaFiberEquiv f).symm).trans
    { toEquiv := Equiv.piCurry fun v (_ : {i // f i = v}) ↦ X v
      continuous_toFun := continuous_pi fun v ↦ continuous_pi fun i ↦
        continuous_apply (A := fun z : Σ v, {i // f i = v} ↦ X z.1) ⟨v, i⟩
      continuous_invFun := continuous_pi fun z ↦
        (continuous_apply z.2).comp (continuous_apply z.1) }

/-- A product with fewer copies of each nonempty factor inherits every
α-property of the larger product, irrespective of their order. -/
theorem of_larger_multiplicity {X : V → Type*} [∀ v, TopologicalSpace (X v)]
    [∀ v, Nonempty (X v)] {k : Kind} {f : I → V} {g : J → V}
    (h : multiplicity f ≤ multiplicity g) (hx : Space k (∀ j, X (g j))) :
    Space k (∀ i, X (f i)) := by
  choose e he using fun v ↦ embed_power (X v) (h v)
  have := (space_iff (regroup X g)).mp hx
  exact (space_iff (regroup X f)).mpr (of_embedding (IsEmbedding.piMap he))

/-- An initial segment of the countable cardinals containing one. -/
def Initial (p : Cardinal.{0} → Prop) : Prop :=
  p 1 ∧ ∀ μ ν, μ ≤ ν → ν ≤ ℵ₀ → p ν → p μ

/-- If the space has the property, the powers with it realize an initial segment. -/
theorem initial_of_powers {p : Cardinal.{0} → Prop} (hx : Space k X)
    (hp : ∀ (J : Type) [Countable J], Space k (J → X) ↔ p (#J)) : Initial p := by
  constructor
  · have h := (hp (Fin 1)).mp ((space_iff (Homeomorph.piUnique fun _ : Fin 1 ↦ X)).mpr hx)
    simpa only [mk_fin, Nat.cast_one] using h
  intro μ ν hle hn hν
  have : Countable μ.out := mk_le_aleph0_iff.mp ((mk_out μ).le.trans (hle.trans hn))
  have : Countable ν.out := mk_le_aleph0_iff.mp ((mk_out ν).le.trans hn)
  have ht : Space k (ν.out → X) := (hp _).mpr (by rwa [mk_out])
  have h := (hp μ.out).mp (of_larger_power (by rwa [mk_out, mk_out]) ht)
  rwa [mk_out] at h

/-- Either every countable cardinal is in the segment or there is a first
omitted cardinal, necessarily at least two. -/
theorem Initial.cases {p : Cardinal.{0} → Prop} (h : Initial p) :
    (∀ μ ≤ ℵ₀, p μ) ∨ ∃ κ, 1 < κ ∧ κ ≤ ℵ₀ ∧ ∀ μ ≤ ℵ₀, (p μ ↔ μ < κ) := by
  let B := {μ : Cardinal.{0} | μ ≤ ℵ₀ ∧ ¬p μ}
  by_cases hb : B.Nonempty
  · have hk : sInf B ∈ B := csInf_mem hb
    refine .inr ⟨sInf B, lt_of_not_ge fun he ↦
      hk.2 (h.2 _ _ he one_le_aleph0 h.1), hk.1, fun μ hμ ↦ ?_⟩
    exact ⟨fun hp ↦ lt_of_not_ge fun he ↦ hk.2 (h.2 _ _ he hμ hp),
      fun he ↦ by_contra fun hn ↦ he.not_ge (csInf_le (OrderBot.bddBelow B) ⟨hμ, hn⟩)⟩
  exact .inl fun μ hμ ↦ by_contra fun hn ↦ hb ⟨μ, hμ, hn⟩

end TopologyByExample.Alpha.Arity
