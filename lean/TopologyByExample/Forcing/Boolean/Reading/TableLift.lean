/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.CatalogLift
public import TopologyByExample.Forcing.Boolean.Reading.Table

/-!
# Reusing tables of name catalogs over a larger ground

The index sets and all names can be kept fixed. In the smaller
extensions each set of possible values must inject into the reals.
In each pair of extensions by the same filter, the two tests must
select exactly the same values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset.NameTable

open TransitiveModel

variable {M N : CTM.{u}} {P : ForcingPoset M.carrier} {I D T : ZFSet.{u}}
  {h : M.carrier ⊆ N.carrier}
  {R : ∀ G, IsGeneric P G → ZFSet.{u} → ZFSet.{u} → Prop}
  {S : ∀ G, IsGeneric (P.lift h) G → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The old table remains complete, including for new names, when the
predicates select the same sets and those sets inject into the reals. -/
theorem lift (c : P.NameTable D I T R) (hc : HasCCC N.carrier (P.lift h))
    (hold : ∀ A ∈ N.carrier, A ⊆ ZFSet.prod P.P ZFSet.omega →
      IsCountableIn N.carrier A → A ∈ M.carrier)
    (hi : ∀ d ∈ D, ∀ G, ∀ hg : IsGeneric P G, ∀ A ∈ (M.extend _ hg).carrier,
      (∀ x ∈ (M.extend _ hg).carrier, x ∈ A ↔ R G hg d x) →
      HasInjectionIn (M.extend _ hg).carrier A (powersetIn (M.extend _ hg).carrier ZFSet.omega))
    (he : ∀ d ∈ D, ∀ G, ∀ hg : IsGeneric (P.lift h) G, ∀ x ∈ (N.extend _ hg).carrier,
      S G hg d x ↔ x ∈ (M.extend _ hg.of_lift).carrier ∧ R G hg.of_lift d x) :
    (P.lift h).NameTable D I T S := by
  refine ⟨h c.domain, h c.indices, h c.mem, fun d hd ↦ ?_⟩
  obtain ⟨σ, A, ca, e, eq⟩ := c.rows d hd
  refine ⟨σ.lift h, A, ca.lift hc hold omega_mem isCountableIn_omega
    (fun G hg ↦ hi d hd G hg _ (σ.mem_extend hg) (eq G hg)), e, ?_⟩
  intro G hg x hx
  rw [Name.eval_lift, he d hd G hg x hx]
  exact ⟨fun ht ↦
    let hm := trans (σ.mem_extend hg.of_lift) ht
    ⟨hm, (eq _ hg.of_lift _ hm).mp ht⟩, fun ht ↦ (eq _ hg.of_lift _ ht.1).mpr ht.2⟩

end TopologyByExample.Forcing.ForcingPoset.NameTable
