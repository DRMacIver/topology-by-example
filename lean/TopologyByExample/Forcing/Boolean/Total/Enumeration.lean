/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Total.Density
import TopologyByExample.Forcing.Iteration.Maximum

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
  let ν := envCons (check P.one I) (envCons D.qP (fun _ ↦ D.qLe))
  have hm (i) : ν i ∈ M.carrier := by
    rcases i with _ | _ | i
    exacts [check_mem P.one_mem hi, D.Q_P_mem, D.Q_le_mem]
  have hn (i) : IsName P.P (ν i) := by
    rcases i with _ | _ | i
    exacts [isName_check P.one_mem_P _, D.Q_P_name, D.Q_le_name]
  let R (ρ : ℕ → ZFSet.{u}) := ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 0) ∧
    ∀ y ∈ ρ 2, ∃ x ∈ ran (ρ 0), ZFSet.pair x y ∈ ρ 3
  have hr : PureDelta0 R :=
    (PureDelta0.isFunc 1 2 0).and
      (PureDelta0.ball 2 (PureDelta0.bex_ran 1 (PureDelta0.pair_mem 0 1 5)))
  have key {G} (hg : IsGeneric P G) (f : ZFSet.{u}) :
      R (envCons f (val G ∘ ν)) ↔ ZFSet.IsFunc I (D.eval hg).P f ∧
        (D.eval hg).IsDense (ran f) := by
    change (ZFSet.IsFunc (val G (check P.one I)) (val G D.qP) f ∧
      ∀ y ∈ val G D.qP, ∃ x ∈ ran f, ZFSet.pair x y ∈ val G D.qLe) ↔ _
    rw [val_check hg.one_mem, ← D.eval_P hg, ← D.eval_le hg]
    rfl
  obtain ⟨f, hf, hfn, hs⟩ :=
    (P.uniform_name_iff hr.toPureFormula hm hn P.one_mem_P).mp fun G hg _ ↦ by
      obtain ⟨f, hf, h⟩ := he G hg
      exact ⟨f, hf, (key hg f).mpr h⟩
  exact ⟨f, hf, hfn, fun G hg ↦ (key hg _).mp (hs G hg hg.one_mem)⟩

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
