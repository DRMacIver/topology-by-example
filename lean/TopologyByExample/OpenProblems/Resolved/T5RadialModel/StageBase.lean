/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Slice

/-!
# A small table in the model immediately before the space step

The ideal stage has total masters. Every sequence used as input at
the successor is therefore already present at the reflection point.
Output sequences there persist into the successor.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open StageReflection

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {κ K X Y T U A B f w c m x y δ γ : ZFSet.{u}}

open ProperIteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {L : ZFSet.{u}}

/-- Decode a restricted table and get selection for all sequences in the successor model. -/
theorem stage_base (hG : FinalGeneric S G) (hc : CHIn M.carrier) (hp : AllPicOn S L)
    (hi : ∀ α (ha : α ∈ aleph2In M.carrier), IsLimitOrdinal α →
      RowHitting.TotallyProper (stage hG ha).carrier (step hG ha))
    (hx : X ∈ (M.extend _ hG).carrier) (hx₁ : aleph1In M.carrier ⊆ X)
    (hx₂ : X ⊆ aleph2In M.carrier) (ht : T ∈ (M.extend _ hG).carrier)
    (hb : Base (aleph1In M.carrier) X T)
    (hsel : Selection (M.extend _ hG).carrier (aleph1In M.carrier) X T) :
    ∃ γ, ∃ _ha : γ ∈ aleph2In M.carrier, IsLimitOrdinal γ ∧
      ∃ hs : insert γ γ ∈ aleph2In M.carrier,
        ∃ Y ∈ (stage hG hs).carrier, ∃ U ∈ (stage hG hs).carrier,
          Y ⊆ γ ∧ Slice (aleph1In M.carrier) X T Y U ∧
          Selection (stage hG hs).carrier (aleph1In M.carrier) Y U := by
  let W := (M.extend _ hG).carrier
  have hmw : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  obtain ⟨m, hm, hslots⟩ := hasInjectionIn_omega_prod_omega (M := M.carrier)
  have hd := def_test (hmw hm) (hmw h2) (hmw h1) hx ht
  obtain ⟨γ, hγ, hr, hu⟩ := reflect_table hG hc hp aleph1In_mem_aleph2In
    (supplies hG hc hp hd) (inter_mem ht (prod_mem hx (hmw h1)))
  have ha := hr.index
  have hl := hr.high.1
  have hs := isLimitOrdinal_aleph2In.2.2 γ ha
  let V := (stage hG hs).carrier
  let U := portion (aleph1In M.carrier) X T γ
  have hsv : (stage hG ha).carrier ⊆ V := stage_mono hG ha hs fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hmv := ground_subset hG hs
  have hu' : U ∈ V := hsv hu
  have hy : X ∩ γ ∈ V := (portion_dom hb) ▸ dom_mem hu'
  have hle := hl.1.isTransitive _ hγ
  have hsl : Slice (aleph1In M.carrier) X T (X ∩ γ) U := slice_portion hx₁ hle
  refine ⟨γ, ha, hl, hs, _, hy, _, hu', fun _ h ↦ (ZFSet.mem_inter.mp h).2, hsl, ?_⟩
  have hw : V ⊆ W := upTo_subset hG hs
  have h1v : aleph1In M.carrier = aleph1In V :=
    (iter_aleph1 hp.proper _ (generic_upTo hG hs)).symm
  have h1w : aleph1In M.carrier = aleph1In W := (iter_aleph1 hp.proper _ hG).symm
  have hγm := trans h2 ha
  have htest (x) (hxm : x ∈ V) (hxf : ZFSet.IsFunc ZFSet.omega γ x)
      (hy : ∃ y ∈ W, ZFSet.IsFunc ZFSet.omega (aleph2In M.carrier) y ∧
        Test W m (aleph2In M.carrier) (aleph1In M.carrier) X T x y) :
      ∃ y ∈ V, ZFSet.IsFunc ZFSet.omega γ y ∧
        Test W m (aleph2In M.carrier) (aleph1In M.carrier) X T x y := by
    obtain ⟨H, hH, he⟩ := successor hG ha hs
    have hx' := (ENS.masters (hi _ ha hl)).sequence_mem hH (ground_subset hG ha hγm)
      (show x ∈ ((stage hG ha).extend _ hH).carrier from he ▸ hxm) hxf
    obtain ⟨y, hym, hyf, ht'⟩ := hy
    obtain ⟨z, ⟨_, hzm, hzf⟩, hz⟩ := hr.witness hp.proper ⟨ha, hx', hxf⟩
      ⟨y, (mem_funsIn omega_mem (hmw h2)).mpr ⟨hym, hyf⟩, ht'⟩
    exact ⟨z, hsv hzm, hzf, hz⟩
  intro δ hδ hl' A hA hco f hf hfun he
  obtain ⟨B, hB, hco', hba, w, hw', c, hcm, hex⟩ := pull hw (hmv hm) hslots
    (hmw h2) h1v h1w hx₂ (hmv hγm) (isOrdinal_aleph2In.isTransitive _ ha)
    hle hsel htest hδ hl' hA hco hf hfun he
  exact ⟨_, hB, hco', hba, _, hw', _, hcm, hsl.expansion hw' hex⟩

end TopologyByExample.Forcing.IncidenceTable
