/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import Mathlib.Topology.Algebra.Semigroup

/-!
# TBE-OP-3307: transitive distal groups of homeomorphisms are left bounded

We prove `proved : SpmAndArxivSurveys.BanakhProtasovTransitiveDistalSubgroupLeftBounded`, a
positive answer to Protasov's Problem 5 in *Some open problems in topological algebra* by Banakh,
Choban, Guran and Protasov (2012): if `X` is compact Hausdorff and `H` is a group of
homeomorphisms of `X` that is distal (for distinct `x₁, x₂` and any `x` there is a neighbourhood
`U` of `x` with `{h x₁, h x₂} ⊄ U` for every `h ∈ H`, uniformly in `h`, as defined in the source),
then `H` is left bounded in the topology of pointwise convergence. Transitivity is not used.

The argument is the classical enveloping-semigroup method of Ellis. Let `E` be the closure of `H`
in `X^X`. It is closed under composition; distality makes every element of `E` injective; and
the Ellis–Numakura lemma, applied to the compact semigroup `E ∘ p`, gives an idempotent that
must be the identity, so every `p ∈ E` has a left inverse in `E`. Approximating that inverse by
elements of `H` covers `E` by open sets indexed by `H`; a finite subcover gives the finite set of
left translates. The deduction was written for this problem; it is a short consequence of Ellis's
theory and is not claimed as new.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3307

open Set Filter Topology TopologicalSpace Function

noncomputable section

open SpmAndArxivSurveys

variable {X : Type} [TopologicalSpace X]

private def maps (H : Set (X ≃ₜ X)) : Set (X → X) := (fun h : X ≃ₜ X ↦ (h : X → X)) '' H

private theorem right_cont (p : X → X) : Continuous (fun q : X → X ↦ q ∘ p) :=
  continuous_pi fun x ↦ continuous_apply (p x)

private theorem compose_closed {H : Set (X ≃ₜ X)}
    (hm : ∀ f ∈ H, ∀ g ∈ H, f.trans g ∈ H) {a b : X → X}
    (ha : a ∈ closure (maps H)) (hb : b ∈ closure (maps H)) : a ∘ b ∈ closure (maps H) := by
  apply Set.MapsTo.closure_left (f := fun a : X → X ↦ a ∘ b) _ (right_cont b) isClosed_closure ha
  rintro _ ⟨h, hh, rfl⟩
  apply map_mem_closure (t := maps H) (f := fun p : X → X ↦ h ∘ p)
    (continuous_pi fun x ↦ h.continuous.comp (continuous_apply x)) hb
  rintro _ ⟨g, hg, rfl⟩
  exact ⟨g.trans h, hm g hg h hh, rfl⟩

private theorem injective_limits {H : Set (X ≃ₜ X)}
    (hd : ∀ x y z : X, x ≠ y → ∃ U : Set X, IsOpen U ∧ z ∈ U ∧
      ∀ h ∈ H, ¬ (h x ∈ U ∧ h y ∈ U)) {p : X → X} (hp : p ∈ closure (maps H)) :
    Injective p := by
  intro x y he
  by_contra hn
  obtain ⟨U, ho, hx, hh⟩ := hd x y (p x) hn
  let W := {f : X → X | f x ∈ U} ∩ {f | f y ∈ U}
  have hw : IsOpen W := (ho.preimage (continuous_apply x)).inter (ho.preimage (continuous_apply y))
  obtain ⟨_, hw', h, hH, rfl⟩ := mem_closure_iff.mp hp W hw ⟨hx, show p y ∈ U from he ▸ hx⟩
  exact hh h hH hw'

variable [CompactSpace X] [T2Space X]

private theorem left_inverse {H : Set (X ≃ₜ X)} (hi : Homeomorph.refl X ∈ H)
    (hm : ∀ f ∈ H, ∀ g ∈ H, f.trans g ∈ H)
    (hinj : ∀ p ∈ closure (maps H), Injective p) {p : X → X} (hp : p ∈ closure (maps H)) :
    ∃ q ∈ closure (maps H), q ∘ p = id := by
  classical
  let E := closure (maps H)
  have hid : id ∈ E := subset_closure ⟨Homeomorph.refl X, hi, rfl⟩
  let S := (fun q : X → X ↦ q ∘ p) '' E
  have hc : IsCompact S := isClosed_closure.isCompact.image (right_cont p)
  have sub : S ⊆ E := by
    rintro _ ⟨q, hq, rfl⟩
    exact compose_closed hm hq hp
  let : Semigroup (X → X) := { mul := (· ∘ ·), mul_assoc := fun _ _ _ ↦ rfl }
  have hs (a : X → X) (ha : a ∈ S) (b : X → X) (hb : b ∈ S) : a * b ∈ S := by
    obtain ⟨q, hq, rfl⟩ := hb
    exact ⟨a ∘ q, compose_closed hm (sub ha) hq, rfl⟩
  obtain ⟨u, hu, he⟩ := exists_idempotent_in_compact_subsemigroup (fun q ↦ right_cont q)
    S ⟨_, id, hid, rfl⟩ hc hs
  have eqid : u = id := funext fun x ↦ hinj u (sub hu) (congrFun he x)
  exact eqid ▸ hu

/-- Pointwise identity neighborhoods of a distal action have finitely many left translates
covering the acting group. -/
theorem proved : BanakhProtasovTransitiveDistalSubgroupLeftBounded := by
  classical
  intro X t hc ht H hi hm hs _ hd F U hU
  let E := closure (maps H)
  let V (a : ↥H) := ⋂ x ∈ F, {p : X → X | a.val.symm (p x) ∈ U x}
  have vo (a : ↥H) : IsOpen (V a) := F.finite_toSet.isOpen_biInter fun x hx ↦
    (hU x hx).1.preimage (a.val.symm.continuous.comp (continuous_apply x))
  have cov : E ⊆ ⋃ a, V a := by
    intro p hp
    obtain ⟨q, hq, he⟩ := left_inverse hi hm (fun _ h ↦ injective_limits hd h) hp
    let W := ⋂ x ∈ F, {r : X → X | r (p x) ∈ U x}
    have wo : IsOpen W := F.finite_toSet.isOpen_biInter fun x hx ↦
      (hU x hx).1.preimage (continuous_apply (p x))
    have hqw : q ∈ W := by
      refine mem_iInter₂.mpr fun x hx ↦ ?_
      change q (p x) ∈ U x
      rw [show q (p x) = x from congrFun he x]
      exact (hU x hx).2
    obtain ⟨_, hw, g, hg, rfl⟩ := mem_closure_iff.mp hq W wo hqw
    refine mem_iUnion.mpr ⟨⟨g.symm, hs g hg⟩, mem_iInter₂.mpr fun x hx ↦ ?_⟩
    exact mem_iInter₂.mp hw x hx
  obtain ⟨K, hK⟩ := isClosed_closure.isCompact.elim_finite_subcover V vo cov
  refine ⟨K, fun h ↦ ?_⟩
  have hh : (h.val : X → X) ∈ E := subset_closure ⟨h.val, h.property, rfl⟩
  obtain ⟨a, ha, hv⟩ := mem_iUnion₂.mp (hK hh)
  refine ⟨a, ha, ⟨h.val.trans a.val.symm, hm _ h.property _ (hs _ a.property)⟩,
    fun x hx ↦ mem_iInter₂.mp hv x hx, fun x ↦ ?_⟩
  exact (a.val.apply_symm_apply (h.val x)).symm

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3307

