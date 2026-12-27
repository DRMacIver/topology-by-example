/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fin.Tuple.Basic
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Families
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Projection

/-!
# Splitting the input into two tuples

Both components of the split are Borel maps. Testing an existential
quantifier over the second tuple therefore reduces to projection of a
Borel predicate on a single power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S m n f p : ZFSet.{u}} {k l : ℕ}

/-- A Borel substitution between finite powers. -/
structure Substitution (V : Set ZFSet.{u}) [TransitiveModel V] (X m n f : ZFSet.{u}) : Prop where
  mem : f ∈ V
  func : ZFSet.IsFunc (tuples V X n) (tuples V X m) f
  read : Readable V X m n f

/-- Selecting any tuple of coordinates gives a substitution. -/
theorem select (hx : X ∈ V) (g : Fin k → Fin l) :
    ∃ f, Substitution V X (zfNat k) (zfNat l) f ∧
      ∀ t ∈ tuples V X (zfNat l), ∀ i : Fin k,
        apply (apply f t) (zfNat i.val) = apply t (zfNat (g i).val) := by
  have hm := zfNat_mem_omega.{u} l
  choose v hv using fun i ↦ Variable.projection hx hm ⟨_, index_mem (g i)⟩
  obtain ⟨f, hf, hff, hr, he⟩ := Variable.tuple hx (trans omega_mem hm) v
  exact ⟨_, ⟨hf, hff, hr⟩, fun _ ht i ↦ (he _ ht i).trans (hv i _ ht)⟩

/-- Borel substitutions for both blocks of a tuple, with their coordinate laws. -/
structure TupleSplit (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) (k l : ℕ) where
  /-- The projection to the first block. -/
  fst : ZFSet.{u}
  /-- The projection to the second block. -/
  snd : ZFSet.{u}
  left : Substitution V X (zfNat k) (zfNat (k + l)) fst
  right : Substitution V X (zfNat l) (zfNat (k + l)) snd
  initial : ∀ t ∈ tuples V X (zfNat (k + l)), Same (zfNat k) (apply fst t) t
  final : ∀ t ∈ tuples V X (zfNat (k + l)), ∀ i : Fin l,
    apply (apply snd t) (zfNat i.val) = apply t (zfNat (k + i.val))
  join : ∀ t ∈ tuples V X (zfNat k), ∀ u ∈ tuples V X (zfNat l),
    ∃ v ∈ tuples V X (zfNat (k + l)), apply fst v = t ∧ apply snd v = u

/-- Every pair of lengths admits a split, including empty blocks. -/
theorem exists_tupleSplit (hx : X ∈ V) (k l : ℕ) : Nonempty (TupleSplit V X k l) := by
  obtain ⟨f, hf, he⟩ := select hx (Fin.castAdd l : Fin k → _)
  obtain ⟨g, hg, he'⟩ := select hx (Fin.natAdd k : Fin l → _)
  refine ⟨⟨f, g, hf, hg, fun t ht i hi ↦ ?_, he', fun t ht u hu ↦ ?_⟩⟩
  · obtain ⟨i, rfl⟩ := index_cases hi
    exact he _ ht i
  have hk := zfNat_mem_omega.{u} k
  have hl := zfNat_mem_omega.{u} l
  have hm := zfNat_mem_omega.{u} (k + l)
  obtain ⟨a, ha, rfl⟩ := tuple_cases ((mem_tuples hx hk).mp ht)
  obtain ⟨b, hb, rfl⟩ := tuple_cases ((mem_tuples hx hl).mp hu)
  have hv : zfFinSeq (k + l) (Fin.append a b) ∈ tuples V X (zfNat (k + l)) := by
    refine (mem_tuples hx hm).mpr (tuple_func ?_)
    intro i
    cases i using Fin.addCases with
    | left i => rw [Fin.append_left]; exact ha i
    | right i => rw [Fin.append_right]; exact hb i
  refine ⟨_, hv, func_ext ((mem_tuples hx hk).mp (apply_mem_codomain hf.func hv))
    (tuple_func ha) ?_, func_ext ((mem_tuples hx hl).mp (apply_mem_codomain hg.func hv))
    (tuple_func hb) ?_⟩
  · intro i hi
    obtain ⟨i, rfl⟩ := index_cases hi
    rw [he _ hv, tuple_apply, tuple_apply, Fin.append_left]
  intro i hi
  obtain ⟨i, rfl⟩ := index_cases hi
  rw [he' _ hv, tuple_apply, tuple_apply, Fin.append_right]

/-- The two components of the split, and the existence of a common input. -/
theorem split_inputs (hx : X ∈ V) (k l : ℕ) :
    ∃ f g, Substitution V X (zfNat k) (zfNat (k + l)) f ∧
      Substitution V X (zfNat l) (zfNat (k + l)) g ∧
      (∀ t ∈ tuples V X (zfNat (k + l)), Same (zfNat k) (apply f t) t) ∧
      ∀ t ∈ tuples V X (zfNat k), ∀ u ∈ tuples V X (zfNat l),
        ∃ v ∈ tuples V X (zfNat (k + l)), apply f v = t ∧ apply g v = u := by
  obtain ⟨s⟩ := exists_tupleSplit hx k l
  exact ⟨_, _, s.left, s.right, s.initial, s.join⟩

/-- A relation on two finite powers is Borel under joint substitutions. -/
def BorelPair (V : Set ZFSet.{u}) [TransitiveModel V] (X m n : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ a ∈ ZFSet.omega.{u}, ∀ f g, Substitution V X m a f → Substitution V X n a g →
    Test V X a fun t ↦ R (apply f t) (apply g t)

/-- Interchanging the two blocks preserves joint Borelness. -/
theorem BorelPair.swap {R : ZFSet.{u} → ZFSet.{u} → Prop} (h : BorelPair V X m n R) :
    BorelPair V X n m fun y x ↦ R x y :=
  fun a ha f g hf hg ↦ h a ha g f hg hf

/-- Eliminate a tuple of witnesses from a Borel relation. -/
theorem project_product (hx : X ∈ V) (hsec : Sections V X)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : BorelPair V X m n R) :
    Test V X m fun t ↦ ∃ u ∈ tuples V X n, R t u := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨f, g, hf, hg, he, hj⟩ := split_inputs hx k l
  refine (project hx hsec (Nat.le_add_right k l)
    (h _ (zfNat_mem_omega (k + l)) f g hf hg)).of_iff fun t ht ↦ ?_
  constructor
  · rintro ⟨v, hv, hs, h⟩
    have eq := func_ext ((mem_tuples hx hm).mp ht)
      ((mem_tuples hx hm).mp (apply_mem_codomain hf.func hv))
      (fun _ hi ↦ (hs _ hi).trans (he _ hv _ hi).symm)
    exact ⟨_, apply_mem_codomain hg.func hv, eq.symm ▸ h⟩
  rintro ⟨u, hu, h⟩
  obtain ⟨v, hv, rfl, rfl⟩ := hj _ ht _ hu
  exact ⟨_, hv, he _ hv, h⟩

/-- Substituting Borel variables into a chart produces a family. -/
theorem Base.reindex (h : Base V X S) (hm : m ∈ ZFSet.omega) (hn : n ∈ V)
    (hp : p ∈ charts V X S m) (hf : Substitution V X m n f) :
    ∃ e : Family V X n, ∀ t ∈ tuples V X n, run e t = apply p (apply f t) := by
  obtain ⟨d, hd⟩ := h.expression hm hp
  have hv := trans (omega_mem (M := V)) hm
  have hfv := hf.mem
  obtain ⟨e, he⟩ := realize (V := V) (X := X) (m := n) d
    (g := fun t ↦ entry m (apply f t)) fun i ↦ by
      have hi := trans hv i.property
      exact Variable.of_def h.mem_X hn (by unfold entry; zfdef [def_app, app_mem])
        (fun _ ht ↦ h.entry_mem hm (apply_mem_codomain hf.func ht) i) (hf.read _ i.property)
  exact ⟨e, fun _ ht ↦ (he _ ht).trans (hd _ (apply_mem_codomain hf.func ht)).symm⟩

end TopologyByExample.Forcing.CaptureFrame
