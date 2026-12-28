/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Indexed
public import TopologyByExample.Forcing.Boolean.Reading.PowerCatalog
public import TopologyByExample.Forcing.TreePoset.Poset

/-!
# Transport of name catalogs along injections

Suppose the extension admits an injection from a nonempty set into
a set with a catalog. Take one name for the injection. Choose a preimage
of each entry in the catalog, with an arbitrary default off the range.
For any name for a member, applying the injection produces a name with
a fixed index, so the same index recovers the member in all extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset.Name

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {σ τ : P.Name} {I T : ZFSet.{u}}

/-- Function application computed in the extension. -/
def app (f x : P.Name) : P.Name :=
  name% P [g := f, a := x] in _V => apply g a

@[simp, forcing_simps]
theorem eval_app (f x : P.Name) {G} (hg : IsGeneric P G) :
    (f.app x).eval hg = apply (f.eval hg) (x.eval hg) := by
  simp only [app, forcing_simps]

/-- Transport a catalog to a nonempty set by a forced injection. -/
theorem Catalog.of_injection (c : σ.Catalog I T)
    (hne : ∀ G, ∀ hg : IsGeneric P G, ∃ x, x ∈ τ.eval hg)
    (hinj : ∀ G, ∀ hg : IsGeneric P G, HasInjectionIn (M.extend P hg).carrier
      (τ.eval hg) (σ.eval hg)) :
    ∃ U, τ.Catalog I U := by
  obtain ⟨f, hf⟩ := (witness% P [s := τ, b := σ] in _V for g => IsInjection s b g) hinj
  let l : P.IndexedName c.indices :=
    .table c.indices c.mem fun i h ↦ (c.covers.1 i h).1
  have pick := witnesses% P c.indices [s := .const τ, g := .const f, t := l] in _V for y =>
    y ∈ s ∧ ∀ x ∈ s, apply g x = t → y = x
  obtain ⟨U, hu, hn, hh⟩ := pick fun i hi G hg ↦ by
    by_cases h : ∃ x ∈ τ.eval hg, apply (f.eval hg) x = (c.entry hi).eval hg
    · obtain ⟨y, hy, he⟩ := h
      exact ⟨y, trans (τ.mem_extend hg) hy, hy,
        fun _ hx h' ↦ (hf G hg).apply_inj hy hx (he.trans h'.symm)⟩
    obtain ⟨y, hy⟩ := hne G hg
    exact ⟨y, trans (τ.mem_extend hg) hy, hy, fun x hx e ↦ (h ⟨x, hx, e⟩).elim⟩
  let b (i) (h : i ∈ I) : P.Name := ⟨apply U i, apply_mem hu (trans c.indices h), hn i h⟩
  refine ⟨U, c.indices, hu, fun i h ↦
    ⟨hn i h, ((b i h).uniformMem_iff τ).mpr fun G hg ↦ (hh i h G hg).1⟩, ?_⟩
  intro a ha hname he
  let x : P.Name := ⟨a, ha, hname⟩
  have hx := (x.uniformMem_iff τ).mp he
  obtain ⟨i, hi, h⟩ := c.complete (f.app x) fun G hg ↦ by
    rw [eval_app]
    exact apply_mem_codomain (hf G hg).1 (hx G hg)
  refine ⟨i, hi, ((b i hi).uniformEq_iff x).mpr fun G hg ↦ ?_⟩
  exact (hh i hi G hg).2 _ (hx G hg) ((f.eval_app x hg).symm.trans (h G hg).symm)

/-- Enumerate names for members of a forced nonempty set of size at most
the continuum. Countable relations on the forcing and ω suffice. -/
theorem exists_catalog (τ : P.Name) (hc : HasCCC M.carrier P)
    (hi : I ∈ M.carrier) (h : HasInjectionIn M.carrier
      (TreePoset.ctbl M.carrier (ZFSet.prod P.P ZFSet.omega)) I)
    (hne : ∀ G, ∀ hg : IsGeneric P G, ∃ x, x ∈ τ.eval hg)
    (hinj : ∀ G, ∀ hg : IsGeneric P G, HasInjectionIn (M.extend P hg).carrier
      (τ.eval hg) (powersetIn (M.extend P hg).carrier ZFSet.omega)) :
    ∃ T, τ.Catalog I T := by
  obtain ⟨_, c⟩ := exists_countable_power_catalog hc omega_mem isCountableIn_omega hi h
  exact c.of_injection hne fun G hg ↦ by
    rw [eval_powerset, eval_checkName]
    exact hinj G hg

end TopologyByExample.Forcing.ForcingPoset.Name
