/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Cuts
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Matches

/-!
# Covering a deciding support by proper cuts

Even at a limit of uncountable cofinality, only countably many coordinates
need to be covered. The cuts can therefore always be indexed by the naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c x : ZFSet.{u}}

open CaptureEvents CapturePatterns

/-- Cover a countable subset of a limit ordinal by a nondecreasing sequence of smaller
ordinals starting at a prescribed cut. -/
theorem exists_cuts (hδ : δ ∈ V) (ho : δ.IsOrdinal)
    (hl : ∀ j ∈ δ, insert j j ∈ δ) (hi : i ∈ δ)
    (hx : X ∈ V) (hsub : X ⊆ δ) (hcnt : IsCountableIn V X) :
    ∃ x, Cuts V i δ x ∧ ∀ k ∈ X, ∃ n ∈ ZFSet.omega, k ∈ apply x n := by
  have hm := trans hδ hi
  have hs := singleton_mem hm
  have hs' : X ∪ {i} ⊆ δ := fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hsub h)
    (fun h ↦ ZFSet.mem_singleton.mp h ▸ hi)
  have hi' : i ∈ X ∪ {i} := ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨e, he, hr⟩ := exists_funsIn_ran_eq_of_isCountableIn (union_mem hx hs) hδ hs'
    (isCountableIn_union hx hs hcnt (isCountableIn_singleton hm)) hi'
  obtain ⟨he, hef⟩ := (mem_funsIn omega_mem hδ).mp he
  let Step (n p q : ZFSet.{u}) := p ⊆ q ∧ apply e n ∈ q
  have hd : Definable3 V Step := by
    unfold Step
    zfdef [apply_def (V := V), apply_internal (V := V)]
  have hstep : ∀ n ∈ ZFSet.omega, ∀ p ∈ δ, ∃ y ∈ δ, Step n p y := by
    intro n hn p hp
    have hv := apply_mem_codomain hef hn
    rcases (ho.mem hv).mem_or_subset (ho.mem hp) with h | h
    · exact ⟨p, hp, fun _ h ↦ h, h⟩
    exact ⟨_, hl _ hv, fun _ h' ↦ ZFSet.mem_insert_of_mem _ (h h'), ZFSet.mem_insert _ _⟩
  obtain ⟨x, hx, h₀, hstep⟩ := exists_omega_chain_of_step hδ hi hd hstep
  obtain ⟨hx, hxf⟩ := (mem_funsIn omega_mem hδ).mp hx
  refine ⟨x, ⟨hx, h₀, fun _ hn ↦ apply_mem_codomain hxf hn, ?_⟩, ?_⟩
  · intro n hn
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    exact (hstep m).1
  intro k hk
  have hkr : k ∈ ran e := hr.symm ▸ ZFSet.mem_union.mpr (.inl hk)
  obtain ⟨n, hn⟩ := mem_ran.mp hkr
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hef.1 hn)).1
  rw [← apply_eq_of_mem (isFunction_of_isFunc hef) hn]
  exact ⟨_, zfNat_mem_omega (m + 1), (hstep m).2⟩

omit [TransitiveModel V] in
/-- Every finite part of the covered support is contained in one cut. -/
theorem Cuts.finite (H : Cuts V i δ x) {F : Set ZFSet.{u}} (hF : F.Finite)
    (hf : ∀ k ∈ F, ∃ n ∈ ZFSet.omega, k ∈ apply x n) :
    ∃ n ∈ ZFSet.omega, ∀ k ∈ F, k ∈ apply x n := by
  induction F, hF using Set.Finite.induction_on with
  | empty => exact ⟨_, zfNat_mem_omega 0, fun _ h ↦ h.elim⟩
  | @insert k F _ _ ih =>
    obtain ⟨n, hn, hk⟩ := hf k (Set.mem_insert _ _)
    obtain ⟨m, hm, hg⟩ := ih fun _ h ↦ hf _ (Set.mem_insert_of_mem _ h)
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hm
    refine ⟨_, zfNat_mem_omega (max a b), ?_⟩
    rintro z (rfl | hz)
    · exact H.mono (le_max_left a b) hk
    exact H.mono (le_max_right a b) (hg z hz)

/-- Any condition on the covered support eventually matches the chosen pattern if
the guide of one matching condition covers that support. -/
theorem Cuts.eventually_matches (H : Cuts V i δ x)
    (hp : C.Valid δ p) (hq : C.Valid δ q) (hm : Matches i δ s p C.indices)
    (hd : ∀ k ∈ dom q, k ∉ i → k ∈ dom p)
    (hc : ∀ k ∈ dom q, ∃ n ∈ ZFSet.omega, k ∈ apply x n) :
    ∃ n ∈ ZFSet.omega, Matches (apply x n) δ s q C.indices := by
  obtain ⟨n, hn, he⟩ := H.finite (C.sys.coherent hq.pattern hp.pattern) (by
    rintro k ⟨m, -, hq', -⟩
    exact hc _ (hq.dom_eq ▸ mem_dom.mpr ⟨m, hq'⟩))
  refine ⟨n, hn, ?_⟩
  intro z hz
  obtain ⟨h, k, hk, a, rfl⟩ := mem_restrict.mp hz
  obtain ⟨hk, hk'⟩ := ZFSet.mem_sdiff.mp hk
  have hi : k ∉ i := fun hi ↦ hk' (H.lower hn hi)
  have hkq : k ∈ dom q := hq.dom_eq ▸ mem_dom.mpr ⟨_, h⟩
  obtain ⟨b, -, -, -, hb, -⟩ := hp.parts (hd k hkq hi)
  have hab : a = b := by
    by_contra hne
    exact hk' (he k ⟨a, b, h, hb, hne⟩)
  rw [hab]
  exact hm.entry hk hi hb

end Plan

end TopologyByExample.Forcing.CaptureIteration
