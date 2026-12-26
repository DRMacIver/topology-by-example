/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.CommonUpper

/-!
# Preliminary bounds for a name

Index all ground countable sets by countable ordinals. At a node t,
use every accepted set that is contained in the height of t and has
index below that height. The construction is simultaneous over all t.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel CohenSymmetry StationaryIdeal

namespace IdealRead

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B L U X Y S J R T D f g t s r i j k b a p Ω δ α β γ : ZFSet.{u}}

open TreeTrace CoherentTree SouslinPair

namespace Data

variable (D : Data V)
  {M : CTM.{u}} (E : Data M.carrier) {G : Set ZFSet.{u}} (hg : IsGeneric E.treePoset G)

/-- The lower sets at one node. -/
def Early (f t A : ZFSet.{u}) := A ⊆ dom t ∧ D.Accept t A ∧
  ∃ i ∈ dom t, ZFSet.pair A i ∈ f

/-- The lower test is definable. -/
theorem early_def (hf : f ∈ V) : Definable2 V (D.Early f) := by
  unfold Early
  zfdef [D.accept_def]

/-- An accepted preliminary bound. -/
def Choice (f t B : ZFSet.{u}) :=
  B ⊆ dom t ∧ D.Accept t B ∧ ∀ A ∈ pool V, D.Early f t A → AlmostSub A B

/-- The upper test is definable. -/
theorem choice_def (hf : f ∈ V) : Definable2 V (D.Choice f) := by
  have hp : pool V ∈ V := pool_mem
  unfold Choice
  zfdef [D.accept_def, D.early_def hf, almost_def (V := V)]

/-- There are only countably many lower sets. -/
theorem early_count (hf : f ∈ V) (hi : IsInjection (pool V) (aleph1In V) f)
    (ht : t ∈ D.T) :
    ZFSet.sep (D.Early f t) (pool V) ∈ V ∧ IsCountableIn V (ZFSet.sep (D.Early f t) (pool V)) := by
  have htv := trans D.tree ht
  have he : Definable1 V (D.Early f t) := by zfdef [D.early_def hf]
  have hl := sep_mem_of_definable he pool_mem
  have hd := D.souslin.isOrdinal_dom ht
  have hm := trans aleph1In_mem hd
  obtain ⟨g, hg, hfun, hy⟩ := Singular.select_rel hl hm (R := fun A i ↦ ZFSet.pair A i ∈ f)
    (by zfdef) fun A h ↦ (ZFSet.mem_sep.mp h).2.2.2
  refine ⟨hl, isCountableIn_of_hasInjectionIn hl hm
    ⟨g, hg, hfun, ?_⟩ (isCountableIn_of_mem_aleph1In hd)⟩
  intro A ha B hb i hi' hA hB
  exact hi.2 _ (ZFSet.mem_sep.mp ha).1 _ (ZFSet.mem_sep.mp hb).1 _
    (isOrdinal_aleph1In.isTransitive.mem_trans hi' hd) (hy _ _ hA) (hy _ _ hB)

/-- The graph of all initial choices. -/
structure Choices (f g : ZFSet.{u}) : Prop where
  /-- The index map is internal. -/
  indices : f ∈ V
  /-- Every ground set has its own index. -/
  inj : IsInjection (pool V) (aleph1In V) f
  /-- The preliminary choices are internal. -/
  mem : g ∈ V
  /-- One countable set per node. -/
  func : ZFSet.IsFunc D.T (pool V) g
  /-- Each selected set has the required properties. -/
  good : ∀ t B, ZFSet.pair t B ∈ g → D.Choice f t B

/-- Under CH we can make all the choices in the ground model. -/
theorem choose_all (h : E.Valid) (hch : CHIn M.carrier) : ∃ f g, E.Choices f g := by
  have := M.model
  obtain ⟨f, hf, hi⟩ := index hch
  obtain ⟨g, hg, hfun, hy⟩ := Singular.select_rel E.tree pool_mem (E.choice_def hf) (by
    intro t ht
    obtain ⟨hl, hc⟩ := E.early_count hf hi ht
    obtain ⟨B, hb, hs, ha, hu⟩ := E.common_upper h ht hl hc ZFSet.sep_subset
      (fun _ h ↦ (ZFSet.mem_sep.mp h).2.2.1) (fun _ h ↦ (ZFSet.mem_sep.mp h).2.1)
    exact ⟨B, hb, hs, ha, fun A hA hx ↦ hu A (ZFSet.mem_sep.mpr ⟨hA, hx⟩)⟩)
  exact ⟨f, g, hf, hi, hg, hfun, hy⟩

end Data

end IdealRead

end TopologyByExample.Forcing.TreePromises
