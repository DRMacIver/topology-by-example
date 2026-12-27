/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Fusion
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Narrow
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.PartitionForcing.Width
public import TopologyByExample.Forcing.Sequence.Subtrees
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Set.Finite.Range

/-!
# Narrowing a predense family at one fusion level

A cover here means more than predensity in the old order. In every tuple of arbitrary
perfect subtrees one can restrict to cylinders refining a member of the cover. Thus
predensity below the resulting tuple persists in every extension of the forest.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J l p q r A D : ZFSet.{u}} {k m : ℕ}

/-- A perfect subtree has a cone contained in the prescribed tree. -/
def Cuts (T S : ZFSet.{u}) : Prop := ∃ t ∈ T, subtreeAt T t ⊆ S

/-- Cylinder refinements are definable. -/
theorem definable_cuts : Definable2 V Cuts := by
  unfold Cuts
  have hm : ∀ T ∈ V, ∀ s ∈ V, subtreeAt T s ∈ V := fun _ hT _ hs ↦ subtreeAt_mem hT hs
  zfdef [def_cone, hm]

/-- A cone witnessing inclusion gives compatibility in any forest containing the trees. -/
theorem Cuts.common {T S : ZFSet.{u}} (h : Cuts T S) (hJ : Forest V J) (ht : T ∈ J) :
    Common J T S := by
  obtain ⟨t, ht', h⟩ := h
  exact ⟨_, hJ.cone _ ht _ ht', subtreeAt_subset, h⟩

/-- Every tuple of perfect subtrees can be restricted to a rectangle in the cover. -/
def Covers (V : Set ZFSet.{u}) [TransitiveModel V] (l p A : ZFSet.{u}) : Prop :=
  ∀ r, ZFSet.IsFunc l (sacksP V) r → Below l r p →
    ∃ d ∈ A, ∀ i ∈ l, Cuts (apply r i) (apply d i)

/-- Coverage at a fixed arity is definable. -/
theorem definable_covers (hl : l ∈ ZFSet.omega) : Definable2 V (Covers V l) := by
  have hv := trans (omega_mem (M := V)) hl
  have hs := sacksP_mem (M := V)
  have hd : Definable2 V fun p A ↦ ∀ r ∈ V, ZFSet.IsFunc l (sacksP V) r → Below l r p →
      ∃ d ∈ A, ∀ i ∈ l, Cuts (apply r i) (apply d i) := by
    zfdef [definable_below, definable_cuts]
  exact hd.of_iff fun _ _ ↦ ⟨fun h _ hr ↦ h _ (func_mem hl hs hr) hr, fun h _ _ hr ↦ h _ hr⟩

/-- A cover remains a cover below every refinement. -/
theorem Covers.below (h : Covers V l p A) (hle : Below l q p) : Covers V l q A :=
  fun r hr hrq ↦ h r hr (hrq.trans hle)

/-- A cover is predense below the given tuple in every forest containing it. -/
theorem Covers.predense (h : Covers V l p A) (hJ : Forest V J)
    (hr : ZFSet.IsFunc l J r) (hle : Below l r p) : ∃ d ∈ A, Compatible J l r d := by
  obtain ⟨d, hd, h'⟩ := h r (isFunc_mono_right hr hJ.sub) hle
  exact ⟨d, hd, fun i hi ↦ (h' _ hi).common hJ (apply_mem_codomain hr hi)⟩

private theorem covers_glue {f : Fin m → ZFSet.{u}} {B : Leaf m k → ZFSet.{u}}
    (h : Pieces V f B)
    (hd : ∀ w : Fin m → Fin k → Bool, ∃ d ∈ A, ∀ i, B (i, w i) ⊆ apply d (zfNat i.val)) :
    Covers V (zfNat m) (zfFinSeq m (glue B)) A := by
  intro r hr hle
  obtain ⟨g, hg, rfl⟩ := tuple_cases hr
  have hsub := tuple_below.mp hle
  choose w hw hcut using fun i ↦ h.cone (mem_sacksP.mp (hg i)) (hsub i)
  obtain ⟨d, hd, h⟩ := hd w
  refine ⟨d, hd, fun i hi ↦ ?_⟩
  obtain ⟨i, rfl⟩ := index_cases hi
  rw [tuple_apply]
  exact ⟨_, hw i, fun _ hx ↦ h i (hcut i hx)⟩

/-- At level `k`, at most `(2^k)^m` members are needed for a cover below a suitable refinement
of an `m`-tuple. The refinement still consists of old conditions. -/
theorem Predense.cover (hd : Predense J (zfNat m) D) (hJ : Forest V J)
    (hdv : D ∈ V) (hp : ZFSet.IsFunc (zfNat m) J p) (k : ℕ) :
    ∃ q, ZFSet.IsFunc (zfNat m) J q ∧ Keep V (zfNat m) (zfNat k) q p ∧
      ∃ A ∈ V, A ⊆ D ∧ size A ≤ ((2 ^ k) ^ m : ℕ) ∧ Covers V (zfNat m) q A := by
  obtain ⟨f, hf, rfl⟩ := tuple_cases hp
  let b (w : Fin m → Fin k → Bool) (i : Fin m) : Option (Leaf m k) := some (i, w i)
  have hsep (w) : Separate (b w) := by
    intro i j e hi hj
    exact congrArg Prod.fst (Option.some.inj (hi.trans hj.symm))
  obtain ⟨B, hb, hsub, h⟩ := hd.narrow hf b (fun e ↦ hJ.leaf hf e)
  choose d hd hle using fun w ↦ h w (hsep w)
  have hp : Pieces V f B := ⟨fun _ ↦ hJ.tree (hf _), fun _ ↦ hJ.tree (hb _), hsub⟩
  obtain ⟨A, ha, he⟩ := finite_mem (V := V) (Set.finite_range d)
    (by rintro _ ⟨w, rfl⟩; exact trans hdv (hd w))
  refine ⟨_, tuple_func (hJ.glue hb), hp.keep_tuple, A, ha, ?_, ?_, ?_⟩
  · intro a h
    obtain ⟨w, rfl⟩ := (he a).mp h
    exact hd w
  · have he' : {x | x ∈ A} = d '' Set.univ := Set.ext fun x ↦ by
      rw [Set.image_univ]
      exact he x
    rw [size, he']
    refine (Set.encard_image_le _ _).trans ?_
    simp only [Set.encard_univ, ENat.card_eq_coe_fintype_card, Fintype.card_fun,
      Fintype.card_bool, Fintype.card_fin]
    exact le_rfl
  exact covers_glue hp fun w ↦ ⟨_, (he _).mpr ⟨w, rfl⟩, fun i ↦ (hle w i).2 _ rfl⟩

end TopologyByExample.Forcing.CaptureVertices
