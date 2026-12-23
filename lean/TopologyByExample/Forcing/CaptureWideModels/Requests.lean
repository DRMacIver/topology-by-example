/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBranch.Requests
public import TopologyByExample.Forcing.CaptureSchedule.Size
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Wide request domain and tree-destruction criterion

For the Q-set models without Souslin trees, the scheduled request
domain combines function-prediction pairs (`speeds`), graph-coding
indices (`aleph1In V`), and tree-projection slots (`slots (aleph1In V)`).
Under CH and `2^ℵ₁ = ℵ₂`, this domain still has size at most `ℵ₁` and
admits a cofinal calendar of length `ω₂`.

We also record the sound tree-destruction criterion matching the
dichotomy between forcing with a Souslin tree `S` directly (when every
`C_k` preserves it) and forcing with a positive condition in some `C_k`
that destroys it (adding either an uncountable antichain or a cofinal
branch, both of which persist upward whenever `ω₁` is preserved).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureBranch CaptureIteration CaptureIteration.Plan

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X S T A : ZFSet.{u}}

/-- The combined wide request domain for prediction, graph coding, and tree slots. -/
def requestsWide (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  requests V ∪ slots (aleph1In V)

/-- `requestsWide V` belongs to `V`. -/
theorem requestsWide_mem : requestsWide V ∈ V :=
  union_mem (union_mem speeds_mem aleph1In_mem) (slots_mem aleph1In_mem)

/-- The tree-slot domain `slots (aleph1In V)` has size at most `ℵ₁`. -/
theorem slots_aleph1_small : HasInjectionIn V (slots (aleph1In V)) (aleph1In V) := by
  have hω : HasInjectionIn V ZFSet.omega (aleph1In V) :=
    hasInjectionIn_of_subset omega_mem omega_subset_aleph1In
  have h1 : HasInjectionIn V (aleph1In V) (aleph1In V) :=
    hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h
  have hpair : HasInjectionIn V (ZFSet.prod (aleph1In V) (aleph1In V)) (aleph1In V) :=
    CapturePatterns.size_product 1 aleph1In_mem aleph1In_mem h1 h1
  have hsq : HasInjectionIn V square (aleph1In V) :=
    CapturePatterns.size_product 1 omega_mem omega_mem hω hω
  exact CapturePatterns.size_product 1 (prod_mem aleph1In_mem aleph1In_mem) square_mem hpair hsq

/-- `requestsWide V` has size at most `ℵ₁`. -/
theorem requestsWide_small : HasInjectionIn V (requestsWide V) (aleph1In V) :=
  hasInjectionIn_union_aleph1 (union_mem speeds_mem aleph1In_mem) (slots_mem aleph1In_mem)
    requests_small slots_aleph1_small

/-- `speeds` is included in `requestsWide V`. -/
theorem speeds_subset_wide : speeds ⊆ requestsWide V :=
  fun _ h ↦ ZFSet.mem_union.mpr (.inl (speeds_subset h))

/-- `aleph1In V` is included in `requestsWide V`. -/
theorem indices_subset_wide : aleph1In V ⊆ requestsWide V :=
  fun _ h ↦ ZFSet.mem_union.mpr (.inl (indices_subset h))

/-- `slots (aleph1In V)` is included in `requestsWide V`. -/
theorem slots_subset_wide : slots (aleph1In V) ⊆ requestsWide V :=
  fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

/-- A wide scheduling domain small enough for all its codes to be repeated cofinally. -/
structure WideRoom (C : Plan V true) (T : ZFSet.{u}) : Prop where
  /-- The domain belongs to `V`. -/
  mem : T ∈ V
  /-- The domain injects into `ℵ₁`. -/
  small : HasInjectionIn V T (aleph1In V)

/-- Under CH and `2^ℵ₁ = ℵ₂`, the wide request domain has size at most `ℵ₁`
and fits a cofinal schedule of length `ω₂`. -/
theorem wide_room (C : Plan V true) : WideRoom C (requestsWide V) :=
  ⟨requestsWide_mem, requestsWide_small⟩

/-- An uncountable antichain in an earlier model with the same `ω₁` destroys the
Souslin property in the larger model. -/
theorem not_souslin_of_antichain (hsub : V ⊆ W) (ho : aleph1In W = aleph1In V)
    (hS : IsBinarySouslinTreeIn W S) (hA : A ∈ V) (hAS : A ⊆ S)
    (hant : ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t))
    (hunc : ¬ IsCountableIn V A) : False := by
  have hcnt : IsCountableIn W A := hS.2.2.2.2.2 A (hsub hA) hAS hant
  obtain ⟨f, hf, hinj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hunc
  refine not_isCountableIn_aleph1In (M := W) ?_
  rw [ho]
  exact hasInjectionIn_trans (hsub aleph1In_mem) (hsub hA) omega_mem ⟨f, hsub hf, hinj⟩ hcnt

/-- A cofinal branch in an earlier model with the same `ω₁` destroys the
Souslin property in the larger model. -/
theorem not_souslin_of_branch {B : ZFSet.{u}} (hsub : V ⊆ W) (ho : aleph1In W = aleph1In V)
    (hSM : S ∈ W) (hS : IsBinarySouslinTreeIn W S) (hB : B ∈ V)
    (hfunc : ZFSet.IsFunc (aleph1In V) (zfNat.{u} 2) B)
    (hmem : ∀ α ∈ aleph1In V, restrict B α ∈ S) : False := by
  have hfunc' : ZFSet.IsFunc (aleph1In W) (zfNat.{u} 2) B := ho ▸ hfunc
  have hmem' : ∀ α ∈ aleph1In W, restrict B α ∈ S := by
    rw [ho]; exact hmem
  exact souslinTree_no_cofinal_branch hSM hS (hsub hB) hfunc' hmem'

/-- A tree-slot request `X` has been killed between `V` and `W` if either `V`
forced a generic branch through the decoded tree (`CaptureBranch.Used`) or some
intermediate model `U` between `V` and `W` with the same `ω₁` witnessed failure
of `Numbered` for the decoded projection table. -/
def TreeKilled (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (X : ZFSet.{u}) : Prop :=
  Used V W X ∨
    ∃ U : Set ZFSet.{u}, ∃ _ : TransitiveModel U,
      V ⊆ U ∧ U ⊆ W ∧ aleph1In W = aleph1In U ∧
      ∀ S L, IsBinarySouslinTreeIn W S →
        Numbered W S L (decode V (aleph1In W) X) →
        (∃ A ∈ U, A ⊆ S ∧ (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) ∧
          ¬ IsCountableIn U A) ∨
        (∃ B ∈ U, ZFSet.IsFunc (aleph1In U) (zfNat.{u} 2) B ∧
          ∀ α ∈ aleph1In U, restrict B α ∈ S)

/-- Wide tree-elimination theorem: if every tree-slot request `X ⊆ slots (aleph1In W)`
in `W` is killed in some earlier model `V ⊆ W` preserving `ω₁` (either directly via
a generic branch as in `CaptureBranch.no_tree`, or via an uncountable antichain /
cofinal branch added by a `C_k` forcing), then `W` has no binary Souslin trees. -/
theorem no_tree_wide (hit : ∀ X ∈ W, X ⊆ slots (aleph1In W) →
    ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V, V ⊆ W ∧ aleph1In W = aleph1In V ∧
      X ∈ V ∧ TreeKilled V W X) : ¬ ExistsBinarySouslinTreeIn W := by
  rintro ⟨S, hSM, hS⟩
  obtain ⟨L, hL⟩ := exists_level_labels hSM hS
  obtain ⟨π, H⟩ := hL.numbered
  let X := encode (aleph1In W) π
  obtain ⟨V, _, hVW, ho, hXV, hkill⟩ := hit X (encode_mem aleph1In_mem H.table) encode_sub
  have hΩ : aleph1In W ∈ V := ho.symm ▸ aleph1In_mem
  have hd : Numbered W S L (decode V (aleph1In W) X) := by
    rw [← decode_eq hΩ hXV hVW]
    exact H.decoded
  rcases hkill with hused | ⟨U, _, -, hUW, hoU, hwit⟩
  · have hh := hd.tall.descend hVW ho (decode_mem hΩ hXV)
    have he : effective V (aleph1In V) X = decode V (aleph1In W) X := by
      rw [← ho, effective, ite_eq_left hh]
    have hfail {Ω τ : ZFSet.{u}} (P : CaptureGuides.Levels V Ω τ) (h₁ : Ω = aleph1In W)
        (h₂ : τ = decode V (aleph1In W) X) (G) (hg : IsGeneric (CaptureBranch.order P) G)
        (hg' : genericSet (CaptureBranch.order P) G ∈ W) : False := by
      subst Ω τ
      exact hd.destroys hg hg'
    obtain ⟨G, hg, hg'⟩ := hused
    exact hfail _ ho.symm he _ hg hg'
  · rcases hwit S L hS hd with ⟨A, hAU, hAS, hant, hunc⟩ | ⟨B, hBU, hBf, hBm⟩
    · exact not_souslin_of_antichain hUW hoU hS hAU hAS hant hunc
    · exact not_souslin_of_branch hUW hoU hSM hS hBU hBf hBm

end TopologyByExample.Forcing.CaptureWideModels
