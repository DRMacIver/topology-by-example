/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Maximum
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Sets
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Uniform
public import TopologyByExample.OpenProblems.Resolved.TightModel.Candidate

/-!
# Deciding ordinal labels for names

A name for an injection into a ground set gives a dense set
of decisions for every possible element below a condition.
The labels can vary with the earlier generic.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}


/-- A single name numbering the elements of the named set by ground indices. -/
structure Numbering (P : ForcingPoset M.carrier) (A κ : ZFSet.{u}) where
  /-- The name for the injection. -/
  f : ZFSet.{u}
  /-- The domain name is internal. -/
  domain : A ∈ M.carrier
  /-- Its validity. -/
  named : IsName P.P A
  /-- The set of labels is internal. -/
  labels : κ ∈ M.carrier
  /-- The injection name is internal. -/
  graph : f ∈ M.carrier
  /-- Its validity. -/
  name : IsName P.P f
  /-- The same name works everywhere. -/
  inj : ∀ G, IsGeneric P G → IsInjection (val G A) κ (val G f)

open StageChoice TreePoset

/-- Use the maximum principle to choose a numbering. -/
theorem numbering (ha : A ∈ M.carrier) (hn : IsName P.P A) (hk : κ ∈ M.carrier)
    (h : ∀ G, ∀ hg : IsGeneric P G, HasInjectionIn (M.extend _ hg).carrier (val G A) κ) :
    Nonempty (Numbering P A κ) := by
  have hu : Uniform.{u} fun _ _ ρ ↦ IsInjection (ρ 1) (ρ 2) (ρ 0) := by
    unfold IsInjection
    udef
  obtain ⟨φ, hf⟩ := hu
  let ν := envCons A fun _ ↦ check P.one κ
  have hm (i : ℕ) : ν i ∈ M.carrier := by
    cases i
    exacts [ha, check_mem P.one_mem hk]
  have hi (i : ℕ) : IsName P.P (ν i) := by
    cases i
    exacts [hn, isName_check P.one_mem_P κ]
  have hv {G : Set ZFSet.{u}} (hg : IsGeneric P G) {x} (hx : x ∈ (M.extend _ hg).carrier) :
      Realize (M.extend _ hg).carrier φ (envCons x (val G ∘ ν)) ↔
        IsInjection (val G A) κ x := by
    rw [hf _ _ (by
      rintro (_ | i)
      · exact hx
      exact ⟨ν i, hm i, hi i, rfl⟩)]
    change IsInjection (val G A) (val G (check P.one κ)) x ↔ _
    rw [val_check hg.one_mem]
  have he : Forces P (.ex φ) P.one ν := by
    refine (forces_iff_forall_generic M P _ P.one_mem_P hm hi).mpr fun G hg _ ↦ ?_
    obtain ⟨x, hx, hx'⟩ := h G hg
    exact ⟨x, hx, (hv hg hx).mpr hx'⟩
  obtain ⟨f, hfm, hfn, hp⟩ := maximum hm hi he
  refine ⟨⟨f, ha, hn, hk, hfm, hfn, fun G hg ↦ ?_⟩⟩
  have hs := (forces_iff_forall_generic M P φ P.one_mem_P
    (ρ := envCons f ν) (by rintro (_ | i); exacts [hfm, hm i])
    (by rintro (_ | i); exacts [hfn, hi i])).mp hp G hg hg.one_mem
  have eq : val G ∘ envCons f ν = envCons (val G f) (val G ∘ ν) := by
    funext i
    cases i <;> rfl
  rw [eq] at hs
  exact (hv hg ⟨f, hfm, hfn, rfl⟩).mp hs

namespace Numbering

variable (D : Numbering P A κ)

/-- A condition fixing the value of the injection on a name. -/
def Gives (σ p i : ZFSet.{u}) :=
  ForcesMem P p (opairName P.one σ (check P.one i)) D.f

/-- Definable decision test. -/
theorem gives_def : Definable3 M.carrier D.Gives := by
  have hf := D.graph
  have hd : Definable3 M.carrier fun σ p i ↦ ∃ c ∈ M.carrier, ∃ b ∈ M.carrier,
      c = check P.one i ∧ b = opairName P.one σ c ∧ ForcesMem P p b D.f := by
    zfdef [definable3_forcesMem P, definable3_opairName P.one_mem, definable2_check P.one_mem]
  refine hd.of_iff fun _ h ↦ ⟨?_, fun h' ↦ ?_⟩
  · rintro ⟨_, _, _, _, rfl, rfl, h'⟩
    exact h'
  have hc := check_mem P.one_mem (h 2)
  exact ⟨_, hc, _, opairName_mem P.one_mem (h 0) hc, rfl, rfl, h'⟩

/-- Reading a decision in a filter. -/
theorem gives_iff (hg : IsGeneric P G) (hs : σ ∈ M.carrier) (hn : IsName P.P σ)
    (hi : i ∈ κ) :
    ZFSet.pair (val G σ) i ∈ val G D.f ↔ ∃ p ∈ G, D.Gives σ p i := by
  have hh := truth_mem hg (opairName_mem P.one_mem hs (check_mem P.one_mem (trans D.labels hi)))
    D.graph (isName_opairName P.one_mem_P hn (isName_check P.one_mem_P i)) D.name
  rw [val_opairName hg.one_mem, val_check hg.one_mem] at hh
  exact hh

/-- A decision is possible below every strengthening. -/
theorem dense (hs : σ ∈ M.carrier) (hn : IsName P.P σ)
    (hf : ForcesMem P r σ A) {q} (hq : P.Le q r) :
    ∃ p ∈ P.P, P.Le p q ∧ ∃ i ∈ κ, D.Gives σ p i := by
  obtain ⟨G, hg, hqg⟩ := exists_generic M P hq.mem_left
  have hm := (truth_mem hg hs D.domain hn D.named).mpr ⟨q, hqg, hf.mono hq⟩
  have hi := (D.inj G hg).1
  have hx := pair_apply_mem (isFunction_of_isFunc hi) ((dom_eq_of_isFunc hi).symm ▸ hm)
  have hv := apply_mem_codomain hi hm
  obtain ⟨w, hw, hh⟩ := (D.gives_iff hg hs hn hv).mp hx
  obtain ⟨p, hp, hpq, hpw⟩ := hg.toIsFilter.directed hqg hw
  exact ⟨p, hg.subset hp, hpq, _, hv, ForcesMem.mono hh hpw⟩

end Numbering

end TopologyByExample.Forcing.TightIteration
