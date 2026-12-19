/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Names
public import TopologyByExample.Forcing.CohenSymmetry.Sequence

/-!
# Internal sequences of row supports

For a nice name for a subset of a product, restrict its graph to one
row. Definability of this operation and of its support gives a sequence
of countable sets in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A B F κ D i : ZFSet.{u}}

/-- Countable ground products are countable in the model. -/
theorem countable_prod (ha : A ∈ M) (hb : B ∈ M) (hca : IsCountableIn M A)
    (hcb : IsCountableIn M B) : IsCountableIn M (ZFSet.prod A B) :=
  isCountableIn_of_hasInjectionIn (prod_mem ha hb) (prod_mem omega_mem omega_mem)
    (hasInjectionIn_prod_map ha hb omega_mem omega_mem hca hcb) hasInjectionIn_omega_prod_omega

/-- A definable operation taking elements of the model to elements of the model. -/
structure Internal (M : Set ZFSet.{u}) (f : ZFSet.{u} → ZFSet.{u}) : Prop where
  /-- Closure. -/
  mem : ∀ x ∈ M, f x ∈ M
  /-- Definability of the graph. -/
  definable : Definable2 M (fun x y ↦ y = f x)

namespace Internal

variable {f g : ZFSet.{u} → ZFSet.{u}}

omit [TransitiveModel M] in
/-- Composition of definable operations. -/
theorem comp (hg : Internal M g) (hf : Internal M f) : Internal M (fun x ↦ g (f x)) := by
  refine ⟨fun x hx ↦ hg.mem _ (hf.mem x hx), ?_⟩
  have hd : DefinablePred M (fun ρ ↦ ∃ z ∈ M, z = f (ρ 0) ∧ ρ 1 = g z) :=
    DefinablePred.ex
      ((hf.definable.reindex (fun | 0 => 1 | _ => 0)).and
        (hg.definable.reindex (fun | 0 => 0 | _ => 2)))
  exact hd.of_iff fun ρ hρ ↦
    ⟨fun ⟨_, _, h, h'⟩ ↦ h'.trans (congrArg g h), fun h ↦ ⟨_, hf.mem _ (hρ 0), rfl, h⟩⟩

/-- The domain operation. -/
theorem domain : Internal M dom :=
  ⟨fun _ hx ↦ dom_mem hx, (Delta0Pred.isDom trans nonempty 0 1).toDefinable⟩

/-- The range operation. -/
theorem range : Internal M ran :=
  ⟨fun _ hx ↦ ran_mem hx, ((definable_range (M := M)).reindex
    (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ eq_comm⟩

/-- Union of a family. -/
theorem union : Internal M ZFSet.sUnion :=
  ⟨fun _ hx ↦ sUnion_mem hx, (PureDelta0.isSUnion 0 1).toDefinable2 [] (by simp)⟩

/-- Restriction of a fixed graph. -/
theorem restriction (hf : F ∈ M) : Internal M (restrict F) :=
  ⟨fun _ hx ↦ restrict_mem hf hx,
    ((Delta0Pred.isRestrict trans nonempty 0 1 2).spec hf).toDefinable⟩

/-- The row of the product with a fixed second factor. -/
theorem slice (hd : D ∈ M) : Internal M (fun i ↦ ZFSet.prod {i} D) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  refine ⟨fun _ hi ↦ prod_mem (singleton_mem hi) hd, ?_⟩
  have hdef : DefinablePred M (fun ρ ↦ ∀ z ∈ M,
      z ∈ ρ 1 ↔ ∃ d ∈ D, z = ZFSet.pair (ρ 0) d) :=
    DefinablePred.all ((DefinablePred.mem hn 0 2).iff
      (DefinablePred.bex_const ht hd (Delta0Pred.isPair ht hn 2 0 1).toDefinable))
  refine hdef.of_iff fun ρ hρ ↦ ?_
  have hz (z : ZFSet.{u}) : z ∈ ZFSet.prod {ρ 0} D ↔ ∃ d ∈ D, z = ZFSet.pair (ρ 0) d := by
    simp only [ZFSet.mem_prod, ZFSet.mem_singleton, exists_eq_left]
  constructor
  · intro h
    ext z
    exact ⟨fun h' ↦ (hz z).mpr ((h z (ht (hρ 1) h')).mp h'), fun h' ↦
      (h z (ht (prod_mem (singleton_mem (hρ 0)) hd) h')).mpr ((hz z).mp h')⟩
  exact fun h z _ ↦ by rw [h, hz]

/-- Realise the graph on a prescribed set of arguments. -/
theorem graph_on (hf : Internal M f) (ha : A ∈ M) (hb : B ∈ M)
    (h : ∀ x ∈ A, f x ∈ B) :
    ∃ g ∈ M, ZFSet.IsFunc A B g ∧ ∀ x ∈ A, apply g x = f x := by
  obtain ⟨g, hg, hgf, he⟩ := Singular.select_rel ha hb hf.definable
    (fun x hx ↦ ⟨_, h x hx, rfl⟩)
  exact ⟨g, hg, hgf, fun x hx ↦ he _ _ (graph hgf hx)⟩

end Internal

/-- A nice representation restricted to a single row. -/
def row (F D i : ZFSet.{u}) := restrict F (ZFSet.prod {i} D)

/-- The witness sets of rows depend definably on their indices. -/
theorem internal_witnesses (hf : F ∈ M) (hd : D ∈ M) :
    Internal M (fun i ↦ witnesses (row F D i)) :=
  Internal.union.comp (Internal.range.comp ((Internal.restriction hf).comp (Internal.slice hd)))

/-- The supports of rows depend definably on their indices. -/
theorem internal_support (hf : F ∈ M) (hd : D ∈ M) :
    Internal M (fun i ↦ support (row F D i)) :=
  Internal.domain.comp (Internal.domain.comp (Internal.union.comp (internal_witnesses hf hd)))

/-- Apply the nice-name bound to each row of a matrix with countable columns. -/
theorem row_countable (hk : κ ∈ M) (hd : D ∈ M) (hc : IsCountableIn M D)
    (hf : F ∈ funsIn M (ZFSet.prod κ D) (antichainsIn M (cohenPoset M κ hk))) (hi : i ∈ κ) :
    witnesses (row F D i) ∈ cntSubsetsIn M (cohenPoset M κ hk).P ∧
      support (row F D i) ∈ cntSubsetsIn M κ := by
  have him := trans hk hi
  have hs := prod_mem (singleton_mem him) hd
  have ha := antichainsIn_mem (cohenPoset M κ hk)
  obtain ⟨hfm, hff⟩ := (mem_funsIn (prod_mem hk hd) ha).mp hf
  refine nice_support hk hs (countable_prod (singleton_mem him) hd
    (isCountableIn_singleton him) hc) ((mem_funsIn hs ha).mpr
      ⟨restrict_mem hfm hs, restrict_func hff ?_⟩)
  intro z hz
  obtain ⟨i', hi', d, hd', rfl⟩ := ZFSet.mem_prod.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_singleton.mp hi').symm ▸ hi, hd'⟩

end TopologyByExample.Forcing.CohenSymmetry
