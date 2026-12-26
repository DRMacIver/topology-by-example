/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.GroundPoint
public import TopologyByExample.Forcing.Boolean.Reading.Transport

/-!
# Preserving a catalog on lifting the forcing order

Suppose the larger ground has no new countable subsets of the product
of the condition set with the natural numbers, and the lifted forcing
is ccc. Every new name for a real is then equivalent to an old one.
Using an old name for an injection into the reals gives the same
conclusion for a member of any old named set of size at most the
continuum. Its original catalog therefore remains complete, including
for names in the larger ground.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset.Name

open TransitiveModel

variable {M N : CTM.{u}} {P : ForcingPoset M.carrier} {X I T : ZFSet.{u}}
  {σ : P.Name} {h : M.carrier ⊆ N.carrier}
  (hc : HasCCC N.carrier (P.lift h))
  (hold : ∀ R ∈ N.carrier, R ⊆ ZFSet.prod P.P X → IsCountableIn N.carrier R → R ∈ M.carrier)
  (hx : X ∈ M.carrier) (hs : IsCountableIn M.carrier X)

include hc hold hx hs

/-- Descend a name for a subset of a countable ground set. -/
theorem descend_subset (τ : (P.lift h).Name)
    (ht : ∀ G, ∀ hg : IsGeneric (P.lift h) G, τ.eval hg ⊆ X) :
    ∃ μ : P.Name, ∀ G, ∀ hg : IsGeneric (P.lift h) G, μ.eval hg.of_lift = τ.eval hg := by
  have hs' : IsCountableIn N.carrier X :=
    let ⟨f, hf, hi⟩ := hs
    ⟨f, h hf, hi⟩
  obtain ⟨a, ha⟩ := τ.exists_nice (h hx)
  have hr := hold _ a.relation_mem a.relation_subset (a.countable_relation hc hs')
  let μ : P.Name := ⟨_, P.relationName_mem hx hr, P.isName_relationName X a.relation⟩
  refine ⟨μ, fun G hg ↦ ?_⟩
  change a.asName.eval hg = _
  rw [ha]
  exact ZFSet.ext fun _ ↦ ZFSet.mem_inter.trans (and_iff_right_of_imp fun e ↦ ht G hg e)

/-- Names for elements coded by subsets of a countable set also descend. -/
theorem descend_member
    (hi : ∀ G, ∀ hg : IsGeneric P G, HasInjectionIn (M.extend P hg).carrier
      (σ.eval hg) (powersetIn (M.extend P hg).carrier X))
    (τ : (P.lift h).Name)
    (ht : ∀ G, ∀ hg : IsGeneric (P.lift h) G, τ.eval hg ∈ (σ.lift h).eval hg) :
    ∃ μ : P.Name, (∀ G, ∀ hg : IsGeneric P G, μ.eval hg ∈ σ.eval hg) ∧
      ∀ G, ∀ hg : IsGeneric (P.lift h) G, μ.eval hg.of_lift = τ.eval hg := by
  let b := (P.checkName hx).powerset
  have hb (G) (hg : IsGeneric P G) :
      HasInjectionIn (M.extend P hg).carrier (σ.eval hg) (b.eval hg) := by
    simpa only [b, eval_powerset, eval_checkName] using hi G hg
  obtain ⟨f, hf⟩ := (witness% P [s := σ, B := b] in _V for g => IsInjection s B g) hb
  change ∀ G, ∀ hg : IsGeneric P G, IsInjection (σ.eval hg) (b.eval hg) (f.eval hg) at hf
  let y := (f.lift h).app τ
  have hy (G) (hg : IsGeneric (P.lift h) G) : y.eval hg ⊆ X := by
    have hm := apply_mem_codomain (hf G hg.of_lift).1 (ht G hg)
    unfold b at hm
    rw [eval_powerset, eval_checkName] at hm
    unfold y
    rw [eval_app, eval_lift]
    exact ((mem_powersetIn (M := (M.extend _ hg.of_lift).carrier)
      (subset_genericExtension P hg.of_lift.one_mem hx)).mp hm).2
  obtain ⟨z, hz⟩ := descend_subset hc hold hx hs y hy
  have pick := witness% P [s := σ, g := f, a := z] in _V for t =>
    ∀ x ∈ s, apply g x = a → t = x
  obtain ⟨μ, hμ⟩ := pick fun G hg ↦ by
    by_cases e : ∃ x ∈ σ.eval hg, apply (f.eval hg) x = z.eval hg
    · obtain ⟨x, hx, he⟩ := e
      exact ⟨x, trans (σ.mem_extend hg) hx, fun _ hu h' ↦
        (hf G hg).apply_inj hx hu (he.trans h'.symm)⟩
    exact ⟨_, empty_mem _, fun x hx he ↦ (e ⟨x, hx, he⟩).elim⟩
  have he (G) (hg : IsGeneric (P.lift h) G) : μ.eval hg.of_lift = τ.eval hg :=
    hμ G hg.of_lift _ (ht G hg) ((eval_app _ _ hg).symm.trans (hz G hg).symm)
  refine ⟨μ, (μ.mem_lift_iff σ h).mp ?_, he⟩
  intro G hg
  rw [eval_lift μ, he]
  exact ht G hg

/-- Lifting the original table preserves its completeness for all names. -/
theorem Catalog.lift (c : σ.Catalog I T)
    (hi : ∀ G, ∀ hg : IsGeneric P G, HasInjectionIn (M.extend P hg).carrier
      (σ.eval hg) (powersetIn (M.extend P hg).carrier X)) : (σ.lift h).Catalog I T := by
  refine ⟨h c.indices, h c.mem, fun i hi' ↦
    ⟨(c.entry hi').isName, (((c.entry hi').lift h).uniformMem_iff _).mpr
      (fun _ hg ↦ c.sound hi' hg.of_lift)⟩, ?_⟩
  intro a ha hn hm
  let τ : (P.lift h).Name := ⟨a, ha, hn⟩
  obtain ⟨μ, hμ, he⟩ := descend_member hc hold hx hs hi τ ((τ.uniformMem_iff _).mp hm)
  obtain ⟨i, hi', hiμ⟩ := c.complete μ hμ
  exact ⟨i, hi', (((c.entry hi').lift h).uniformEq_iff τ).mpr
    (fun G hg ↦ (hiμ G hg.of_lift).trans (he G hg))⟩

end TopologyByExample.Forcing.ForcingPoset.Name
