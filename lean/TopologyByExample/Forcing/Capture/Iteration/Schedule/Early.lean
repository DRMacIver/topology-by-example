/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Bound
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Name
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Stage

/-!
# Small families of subsets appear at an early stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V}
variable {i j k f p q r A B T E X Y F Z d e w y z t a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

/-- Code a family by the relation recording its members as sections. -/
theorem sections (hT : T ∈ V) (hw : w ∈ V) (hA : A ∈ V) (hs : ∀ x ∈ A, x ⊆ T)
    (hc : HasInjectionIn V A w) :
    ∃ E ∈ V, E ⊆ ZFSet.prod w T ∧ ∀ x ∈ A, ∃ i ∈ w,
      x = ZFSet.sep (fun t ↦ ZFSet.pair i t ∈ E) T := by
  obtain ⟨d, hd, hf⟩ := hc
  let P (i t : ZFSet.{u}) := ∃ x ∈ A, i = apply d x ∧ t ∈ x
  have hp : Definable2 V P := by unfold P; zfdef [apply_def (V := V), apply_internal (V := V)]
  refine ⟨_, pairSep_mem hp hw hT, ?_, fun x hx ↦ ?_⟩
  · intro z hz
    obtain ⟨i, hi, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩
  have hi := apply_mem_codomain hf.1 hx
  refine ⟨_, hi, ZFSet.ext fun t ↦ ?_⟩
  rw [ZFSet.mem_sep, pair_mem_pairSep]
  refine ⟨fun ht ↦ ⟨hs _ hx ht, hi, hs _ hx ht, x, hx, rfl, ht⟩, ?_⟩
  rintro ⟨-, -, -, y, hy, he, ht⟩
  rw [hf.apply_inj hx hy he]
  exact ht

section CTM

variable {M : CTM.{u}} {C : Plan M.carrier} {G : Set ZFSet.{u}}

/-- Every subset of a small ground set appears before some coordinate. -/
theorem Iter.appears (I : C.Iter f C.κ) (hκ : C.κ = aleph2In M.carrier)
    (hc : HasCCC M.carrier I.poset) (hG : IsGeneric I.poset G)
    (hT : T ∈ M.carrier) (ht : HasInjectionIn M.carrier T (aleph1In M.carrier))
    (hA : A ∈ (M.extend _ hG).carrier) (hs : A ⊆ T) :
    ∃ i, ∃ hi : i ∈ C.κ, A ∈ (I.before hG hi).carrier := by
  obtain ⟨a, ha, rfl⟩ := I.catalog_read hc hG hT hA hs
  obtain ⟨i, hi, hb⟩ := C.catalog_bound hκ hT ht ha
  have he := C.decoded_project (G := G) (hb i hi fun _ h ↦ h)
  have hn : Name (I.stage i hi).poset (C.slotName T i a) :=
    ⟨C.slotName_mem hT (trans C.sys.coords hi) (trans (C.catalog_mem hT) ha),
      C.slotName_isName _ _ _⟩
  refine ⟨i, hi, ?_⟩
  rw [← he, ← C.slotName_val T i a (show ∅ ∈ G from hG.one_mem)]
  exact hn.value (I.project_generic (I.stage i hi) (I.ord.isTransitive _ hi) hG)

/-- All members of a family of at most the first uncountable size lie in
one common prefix extension. -/
theorem Iter.appears_family (I : C.Iter f C.κ) (hκ : C.κ = aleph2In M.carrier)
    (hc : HasCCC M.carrier I.poset) (hG : IsGeneric I.poset G)
    (hT : T ∈ M.carrier) (ht : HasInjectionIn M.carrier T (aleph1In M.carrier))
    (hA : A ∈ (M.extend _ hG).carrier) (hs : ∀ x ∈ A, x ⊆ T)
    (ha : HasInjectionIn (M.extend _ hG).carrier A (aleph1In (M.extend _ hG).carrier)) :
    ∃ i, ∃ hi : i ∈ C.κ, ∀ x ∈ A, x ∈ (I.before hG hi).carrier := by
  rw [ccc_aleph1In_eq _ _ hc hG] at ha
  have hg : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨E, he, hE, hh⟩ := sections (hg hT) (hg aleph1In_mem) hA hs ha
  have hp := size_product 1 aleph1In_mem hT
    (hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h) ht
  obtain ⟨i, hi, he⟩ := I.appears hκ hc hG (prod_mem aleph1In_mem hT) hp he hE
  refine ⟨i, hi, fun x hx ↦ ?_⟩
  obtain ⟨j, hj, h⟩ := hh x hx
  have hj' := I.ground_before hG hi (trans aleph1In_mem hj)
  rw [h]
  exact sep_mem_of_definable (by zfdef) (I.ground_before hG hi hT)

end CTM

end Plan

end TopologyByExample.Forcing.CaptureIteration
