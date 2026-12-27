/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Total.Density
import TopologyByExample.Forcing.Boolean.Language
import TopologyByExample.Forcing.FormulaMeta.Forcing
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# A density bound from existence in every extension

Vinicius de Oliveira Rodrigues, *Teoria dos Conjuntos* (26 November 2026),
[Lemma 16.3.7, pp. 460–461](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=470).
The maximum principle chooses the entire dense enumeration at once. The result
applies to the original two-step order, and the injections live in the ground.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)
  {I A κ : ZFSet.{u}}

/-- A forced dense enumeration can be chosen as a single name. -/
theorem dense_enumeration_name (hi : I ∈ M.carrier)
    (he : ∀ G, ∀ hg : IsGeneric P G, ∃ f ∈ (M.extend P hg).carrier,
      ZFSet.IsFunc I (D.eval hg).P f ∧ (D.eval hg).IsDense (ran f)) :
    ∃ f ∈ M.carrier, IsName P.P f ∧ ∀ G, ∀ hg : IsGeneric P G,
      ZFSet.IsFunc I (D.eval hg).P (val G f) ∧ (D.eval hg).IsDense (ran (val G f)) := by
  let B : P.Name := ⟨D.qP, D.Q_P_mem, D.Q_P_name⟩
  let L : P.Name := ⟨D.qLe, D.Q_le_mem, D.Q_le_name⟩
  have choose := witness% P [a := P.checkName hi, b := B, l := L] in _V for f =>
    ZFSet.IsFunc a b f ∧ ∀ y ∈ b, ∃ x ∈ ran f, ZFSet.pair x y ∈ l
  have key {G} (hg : IsGeneric P G) (f : ZFSet.{u}) :
      (ZFSet.IsFunc ((P.checkName hi).eval hg) (B.eval hg) f ∧
        ∀ y ∈ B.eval hg, ∃ x ∈ ran f, ZFSet.pair x y ∈ L.eval hg) ↔
          ZFSet.IsFunc I (D.eval hg).P f ∧ (D.eval hg).IsDense (ran f) := by
    unfold ForcingPoset.IsDense ForcingPoset.Le
    rw [ForcingPoset.Name.eval_checkName, D.eval_P, D.eval_le]
    rfl
  obtain ⟨τ, hτ⟩ := choose fun G hg ↦ by
    obtain ⟨f, hf, hd⟩ := he G hg
    exact ⟨f, hf, (key hg f).mpr hd⟩
  exact ⟨τ.code, τ.mem, τ.isName, fun G hg ↦ (key hg _).mp (hτ G hg)⟩

/-- Two-step density from an existential assertion in every prefix extension.
No particular name for a function or for its range is required. -/
theorem twoStep_dense_bound (hi : I ∈ M.carrier)
    (he : ∀ G, ∀ hg : IsGeneric P G, ∃ f ∈ (M.extend P hg).carrier,
      ZFSet.IsFunc I (D.eval hg).P f ∧ (D.eval hg).IsDense (ran f))
    (ha : A ∈ M.carrier) (hs : A ⊆ P.P) (hd : P.IsDense A)
    (hk : κ ∈ M.carrier) (hb : HasInjectionIn M.carrier A κ) :
    ∃ E ∈ M.carrier, E ⊆ (twoStepPoset M P D).P ∧ (twoStepPoset M P D).IsDense E ∧
      HasInjectionIn M.carrier E (ZFSet.prod κ I) := by
  obtain ⟨f, hf, hn, hs'⟩ := D.dense_enumeration_name hi he
  exact D.twoStep_dense_bound_of_name hi hf hn hs' ha hs hd hk hb

/-- It suffices to bound the size of a dense subset inside each extension.
The index set is fixed in the ground and need not remain a cardinal. -/
theorem twoStep_dense_bound_of_size (hi : I ∈ M.carrier)
    (he : ∀ G, ∀ hg : IsGeneric P G, ∃ B ∈ (M.extend P hg).carrier,
      B ⊆ (D.eval hg).P ∧ (D.eval hg).IsDense B ∧ HasInjectionIn (M.extend P hg).carrier B I)
    (ha : A ∈ M.carrier) (hs : A ⊆ P.P) (hd : P.IsDense A)
    (hk : κ ∈ M.carrier) (hb : HasInjectionIn M.carrier A κ) :
    ∃ E ∈ M.carrier, E ⊆ (twoStepPoset M P D).P ∧ (twoStepPoset M P D).IsDense E ∧
      HasInjectionIn M.carrier E (ZFSet.prod κ I) := by
  refine D.twoStep_dense_bound hi ?_ ha hs hd hk hb
  intro G hg
  obtain ⟨B, hB, hsub, hden, hinj⟩ := he G hg
  obtain ⟨x, hx, _⟩ := hden _ (D.eval hg).one_mem_P
  obtain ⟨f, hf, hfun, hsur⟩ := hasSurjectionIn_of_hasInjectionIn hB
    (subset_genericExtension P hg.one_mem hi) hx hinj
  refine ⟨f, hf, ⟨fun z hz ↦ ?_, hfun.2⟩, fun p hp ↦ ?_⟩
  · obtain ⟨i, hi', y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hi', hsub hy⟩
  · obtain ⟨y, hy, hle⟩ := hden p hp
    obtain ⟨i, _, hiy⟩ := hsur y hy
    exact ⟨y, mem_ran.mpr ⟨i, hiy⟩, hle⟩

end TopologyByExample.Forcing.ForcedPosetData
