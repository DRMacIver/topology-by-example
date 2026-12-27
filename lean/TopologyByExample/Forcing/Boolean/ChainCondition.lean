/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Dense
public import TopologyByExample.Forcing.Definability.Choice

/-!
# The internal chain condition under change of presentation

A definable relation can send each condition to a choice of conditions
in a second poset. If compatibility of any two choices implies compatibility
of the original conditions, an internal selector injects each antichain
into an antichain. Apply this to complete embeddings and dense embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ForcingPoset M}

/-- Transfer the countable chain condition along an internal choice of
incompatibility-preserving images. -/
theorem HasCCC.of_relation (h : HasCCC M Q) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable2 M R) (ht : ∀ p ∈ P.P, ∃ q ∈ Q.P, R p q)
    (hc : ∀ a ∈ P.P, ∀ b ∈ P.P, ∀ x ∈ Q.P, ∀ y ∈ Q.P, R a x → R b y →
      Q.Compat x y → P.Compat a b) : HasCCC M P := by
  intro A hA ha
  obtain ⟨f, hf, hfn, hv⟩ :=
    exists_selector_of_definable hA Q.P_mem hr fun p hp => ht p (ha.1 hp)
  have hl : ∀ {a x}, pair a x ∈ f → a ∈ A ∧ x ∈ Q.P := fun e => pair_mem_prod.mp (hfn.1 e)
  have hs : ran f ⊆ Q.P := by
    intro x hx
    obtain ⟨a, e⟩ := mem_ran.mp hx
    exact (hl e).2
  have hfx {a x} (e : pair a x ∈ f) : R a x := by
    rw [← apply_eq_of_mem (isFunction_of_isFunc hfn) e]
    exact hv a (hl e).1
  have heq {a b x y} (e : pair a x ∈ f) (e' : pair b y ∈ f)
      (hxy : Q.Compat x y) : a = b := by
    by_contra hne
    exact ha.2 _ (hl e).1 _ (hl e').1 hne (hc a (ha.1 (hl e).1) b (ha.1 (hl e').1)
      x (hl e).2 y (hl e').2 (hfx e) (hfx e') hxy)
  have hanti : Q.IsAntichain (ran f) := by
    refine ⟨hs, ?_⟩
    intro x hx y hy hne hxy
    obtain ⟨a, e⟩ := mem_ran.mp hx
    obtain ⟨b, e'⟩ := mem_ran.mp hy
    obtain rfl := heq e e' hxy
    exact hne ((hfn.2 a (hl e).1).unique e e')
  refine isCountableIn_of_hasInjectionIn hA (ran_mem hf) ⟨f, hf, ⟨?_, hfn.2⟩, ?_⟩
    (h _ (ran_mem hf) hanti)
  · intro z hz
    obtain ⟨a, ha, x, _, rfl⟩ := mem_prod.mp (hfn.1 hz)
    exact pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩
  · intro a _ b _ x hx e e'
    exact heq e e' (.refl (hs hx))

namespace CompleteEmbedding

/-- A complete subforcing of a ccc forcing is ccc. -/
theorem hasCCC (i : CompleteEmbedding P Q) (h : HasCCC M Q) : HasCCC M P := by
  refine h.of_relation (R := fun p q => pair p q ∈ i.fn)
    (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty
      i.fn_mem 0 1).toDefinable
    (fun _ hp => ⟨_, i.apply_mem_P hp, i.graph_pair hp⟩) ?_
  intro a ha b hb x _ y _ hx hy
  rw [← apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hx,
    ← apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hy]
  exact i.compat_of_apply ha hb

/-- Equivalent presentations have the same internal chain condition. -/
theorem Dense.hasCCC_iff {i : CompleteEmbedding P Q} (hd : i.Dense) :
    HasCCC M Q ↔ HasCCC M P := by
  refine ⟨i.hasCCC, fun h => ?_⟩
  have ht := TransitiveModel.trans (M := M)
  have hr : Definable2 M (fun x p => ∃ a ∈ Q.P, pair p a ∈ i.fn ∧ Q.Le a x) :=
    (Delta0Pred.bex_const ht Q.P_mem
      ((Delta0Pred.pair_mem_const ht TransitiveModel.nonempty i.fn_mem 2 0).and
        (Q.delta0_le 0 1))).toDefinable
  refine h.of_relation hr ?_ ?_
  · intro x hx
    obtain ⟨p, hp, hle⟩ := hd x hx
    exact ⟨p, hp, _, i.apply_mem_P hp, i.graph_pair hp, hle⟩
  rintro x _ y _ a ha b hb ⟨u, _, hu, hux⟩ ⟨v, _, hv, hvy⟩ ⟨c, hc, hca, hcb⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hu] at hux
  rw [← apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hv] at hvy
  exact ⟨_, i.apply_mem_P hc, (i.mono _ hc _ ha hca).trans hux,
    (i.mono _ hc _ hb hcb).trans hvy⟩

end CompleteEmbedding

/-- Passing to the positive cone of the internal Boolean completion preserves ccc. -/
theorem ForcingPoset.boolean_hasCCC_iff (P : ForcingPoset M) :
    HasCCC M P.booleanPoset ↔ HasCCC M P :=
  P.booleanEmbedding_dense.hasCCC_iff

end TopologyByExample.Forcing
