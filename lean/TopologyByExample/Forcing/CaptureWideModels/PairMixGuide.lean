/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStepFan
public import TopologyByExample.Forcing.CaptureWideModels.WideStepTree
public import TopologyByExample.Forcing.CaptureIteration.MixEntry

/-!
# Mixing entries along a guide for `PairIter`

Mirroring `CaptureIteration/MixGuide.lean` for pattern-guided extra-vertex
iterations `PairIter C B f i`:

1. `PairMixes`: a single coordinate row admits simultaneous mixing at any
   fixed guide index `n ∈ C.indices`.
2. `PairMixes.of_fan`: proved directly from `Table.mix` on `normPoset I.poset`
   for any `WideStepFan.pushFan` row.
3. `PairMixes.of_tree`: proved in 4 lines for any `WideStepTree.pushTree` row
   (choosing `ξ := ∅`, since `pairTreeTest` depends only on the guide index).
4. `PairMixes.of_borel_mix`: proved for any `PairPush.pushBorel` row whose
   names support mixing within each guide index.
5. `PairMixing.mix_guide`: given `PairMixes` at every coordinate `j ∈ i`,
   fulfils any definable family of compatible instructions along a prescribed
   pattern `s ∈ (C.sys.poset I.mem).P`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan
open CaptureVertices CaptureTheta CaptureBorelStep

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {i j f m U X μ : ZFSet.{u}}

/-- A family of instructions on `PairIter` at a fixed pattern `s`. Compatible
prefixes at any coordinate must select the same entry. -/
structure PairInstructions (I : PairIter C B f i) (s : ZFSet.{u})
    (A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- Definability of the instruction relation inside `M.carrier`. -/
  graph : Definable3 M.carrier A
  /-- Every selected entry carries the prescribed guide index. -/
  labels : ∀ j n, ZFSet.pair j n ∈ s → ∀ a ∈ B.P, ∀ u ∈ C.pool j,
    ∀ e ∈ entries M.carrier true, A j (ZFSet.pair a u) e →
      ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair n ξ
  /-- Compatible prefixes at the same coordinate select the same entry. -/
  unique : ∀ j, ∀ hj : j ∈ i, j ∈ dom s →
    ∀ a ∈ B.P, ∀ u ∈ C.pool j, ∀ b ∈ B.P, ∀ v ∈ C.pool j,
    (I.stage j hj).poset.Compat (ZFSet.pair a u) (ZFSet.pair b v) →
    ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
    A j (ZFSet.pair a u) e → A j (ZFSet.pair b v) e' → e = e'

/-- A condition `p ∈ C.pool i` fulfils all instructions on `dom s`. -/
def PairFulfils (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    (f s p : ZFSet.{u}) (A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ j ∈ dom s, ∀ a ∈ B.P, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier true,
    A j (ZFSet.pair a u) e →
      PairTest f j a u (apply p j) e ∧ PairTest f j a u e (apply p j)

/-- One coordinate row of `PairIter` admits simultaneous mixing at any fixed
guide index `n ∈ C.indices`. -/
def PairMixes (I : PairIter C B f j) : Prop :=
  ∀ n ∈ C.indices, ∀ A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
    Definable3 M.carrier A →
    (∀ a ∈ B.P, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier true, A a u e →
      ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair n ξ) →
    (∀ a ∈ B.P, ∀ u ∈ C.pool j, ∀ b ∈ B.P, ∀ v ∈ C.pool j,
      I.poset.Compat (ZFSet.pair a u) (ZFSet.pair b v) →
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
      A a u e → A b v e' → e = e') →
    ∃ ξ ∈ aleph1In M.carrier, ∀ a ∈ B.P, ∀ u ∈ C.pool j,
      ∀ e ∈ entries M.carrier true, A a u e →
      PairTest f j a u (ZFSet.pair n ξ) e ∧ PairTest f j a u e (ZFSet.pair n ξ)

/-- Any Laver-fan (`L`) row produced by `WideStepFan.pushFan` satisfies `PairMixes`. -/
theorem PairMixes.of_fan {I : PairIter C B f j}
    (L : Table (normPoset I.poset) m U X true)
    (heq : ∀ a ∈ B.P, ∀ u ∈ C.pool j,
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
      PairTest f j a u e e' ↔
        ZFSet.pair (normElem I.poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row M.carrier (normPoset I.poset).P (normPoset I.poset).le X true) :
    PairMixes I := by
  intro n hn A hA hnum huniq
  let R (x e : ZFSet.{u}) : Prop :=
    ∃ a ∈ B.P, ∃ u ∈ C.pool j, x = normElem I.poset.one (ZFSet.pair a u) ∧ A a u e
  have hR : Definable2 M.carrier R := by
    have _ := B.P_mem; have _ := C.pool_mem I.mem; have _ := I.poset.one_mem
    have hsing : Definable2 M.carrier fun x p ↦ ∀ z ∈ M.carrier, z ∈ x ↔ z = p := by zfdef
    have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
    have hne : Definable2 M.carrier fun x p ↦
        (p = I.poset.one ∧ x = ∅) ∨ (p ≠ I.poset.one ∧ ∀ z ∈ M.carrier, z ∈ x ↔ z = p) := by
      zfdef [hsing]
    have hne' : Definable2 M.carrier fun x p ↦ x = normElem I.poset.one p :=
      hne.of_iff fun ρ hρ ↦ by
        have hs_iff : (∀ z ∈ M.carrier, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
          constructor
          · intro h; refine ZFSet.ext fun z ↦ ?_
            by_cases hz : z ∈ M.carrier
            · rw [ZFSet.mem_singleton]; exact h z hz
            · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
                fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
          · intro he z _; rw [he, ZFSet.mem_singleton]
        change (_ ∨ _) ↔ ρ 0 = normElem I.poset.one (ρ 1)
        unfold normElem
        by_cases h1 : ρ 1 = I.poset.one
        · simp [h1]
        · simp [h1, hs_iff]
    unfold R; zfdef [hne', hA]
  have hnum' : ∀ x ∈ (normPoset I.poset).P, ∀ e ∈ entries M.carrier true, R x e →
      ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair n ξ := by
    rintro x _ e he ⟨a, ha, u, hu, _, h⟩; exact hnum a ha u hu e he h
  have huniq' : ∀ x ∈ (normPoset I.poset).P, ∀ y ∈ (normPoset I.poset).P,
      (normPoset I.poset).Compat x y →
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
      R x e → R y e' → e = e' := by
    rintro x _ y _ ⟨z, hz, hzx, hzy⟩ e he e' he'
      ⟨a, ha, u, hu, rfl, h1⟩ ⟨b, hb, v, hv, rfl, h2⟩
    obtain ⟨w, hw, rfl⟩ := mem_normDom.mp hz
    have hp₁ : ZFSet.pair a u ∈ I.poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
    have hp₂ : ZFSet.pair b v ∈ I.poset.P := ZFSet.pair_mem_prod.mpr ⟨hb, hv⟩
    have hcomp : I.poset.Compat (ZFSet.pair a u) (ZFSet.pair b v) :=
      ⟨w, hw, (normPoset_le hw hp₁).mp hzx, (normPoset_le hw hp₂).mp hzy⟩
    exact huniq a ha u hu b hb v hv hcomp e he e' he' h1 h2
  obtain ⟨ξ, hξ, hmix⟩ := L.mix hn hR hnum' huniq'
  have hξe : ZFSet.pair n ξ ∈ entries M.carrier true :=
    ZFSet.pair_mem_prod.mpr ⟨hn, hξ⟩
  refine ⟨ξ, hξ, fun a ha u hu e he hAU ↦ ?_⟩
  have hx : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
    mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
  have hRx : R (normElem I.poset.one (ZFSet.pair a u)) e := ⟨a, ha, u, hu, rfl, hAU⟩
  rw [heq a ha u hu (ZFSet.pair n ξ) hξe e he, heq a ha u hu e he (ZFSet.pair n ξ) hξe]
  exact ⟨(L.row_iff hx hξe he).mpr fun G hG hGmem ↦
      by rw [hmix _ hx e he hRx G hG hGmem],
    (L.row_iff hx he hξe).mpr fun G hG hGmem ↦
      by rw [hmix _ hx e he hRx G hG hGmem]⟩

/-- Any Case 1 Souslin-tree (`S`) row produced by `WideStepTree.pushTree`
satisfies `PairMixes` trivially (witnessed by `ξ := ∅`), since `pairTreeTest`
depends only on the guide index. -/
theorem PairMixes.of_tree {I : PairIter C B f j}
    (heq : ∀ a ∈ B.P, ∀ u ∈ C.pool j,
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
      PairTest f j a u e e' ↔ pairTreeTest I μ a u e e') :
    PairMixes I := by
  intro n hn A _ hnum _
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier :=
    omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨∅, h0, fun a ha u hu e he hAU ↦ ?_⟩
  obtain ⟨ξ, hξ, rfl⟩ := hnum a ha u hu e he hAU
  have h0e : ZFSet.pair n ∅ ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hn, h0⟩
  have hp : ZFSet.pair a u ∈ I.poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
  rw [heq a ha u hu (ZFSet.pair n ∅) h0e (ZFSet.pair n ξ) he,
      heq a ha u hu (ZFSet.pair n ξ) he (ZFSet.pair n ∅) h0e]
  exact ⟨⟨hp, n, ∅, rfl, n, ξ, rfl, fun _ _ _ _ hx ↦ hx⟩,
    ⟨hp, n, ξ, rfl, n, ∅, rfl, fun _ _ _ _ hx ↦ hx⟩⟩

/-- Any `PairPush.pushBorel` row whose table supports mixing at each guide
index satisfies `PairMixes`. -/
theorem PairMixes.of_borel_mix {I : PairIter C B f j}
    (heq : ∀ a ∈ B.P, ∀ u ∈ C.pool j,
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
      PairTest f j a u e e' ↔ pairBorelTest I μ a u e e')
    (hmix : ∀ n ∈ C.indices, ∀ A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      Definable3 M.carrier A →
      (∀ a ∈ B.P, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier true, A a u e →
        ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair n ξ) →
      (∀ a ∈ B.P, ∀ u ∈ C.pool j, ∀ b ∈ B.P, ∀ v ∈ C.pool j,
        I.poset.Compat (ZFSet.pair a u) (ZFSet.pair b v) →
        ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
        A a u e → A b v e' → e = e') →
      ∃ ξ ∈ aleph1In M.carrier, ∀ a ∈ B.P, ∀ u ∈ C.pool j,
        ∀ e ∈ entries M.carrier true, A a u e →
        pairBorelTest I μ a u (ZFSet.pair n ξ) e ∧
        pairBorelTest I μ a u e (ZFSet.pair n ξ)) :
    PairMixes I := by
  intro n hn A hA hnum huniq
  obtain ⟨ξ, hξ, h⟩ := hmix n hn A hA hnum huniq
  have hξe : ZFSet.pair n ξ ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hn, hξ⟩
  refine ⟨ξ, hξ, fun a ha u hu e he hAU ↦ ?_⟩
  rw [heq a ha u hu (ZFSet.pair n ξ) hξe e he, heq a ha u hu e he (ZFSet.pair n ξ) hξe]
  exact h a ha u hu e he hAU

/-- All coordinate rows of `I` admit simultaneous mixing. -/
def PairMixing (I : PairIter C B f i) : Prop :=
  ∀ j, ∀ hj : j ∈ i, PairMixes (I.stage j hj)

/-- Given `PairMixing I`, select a single condition `p ∈ C.pool i` with
`guide p C.indices = s` fulfilling all compatible instructions on `dom s`. -/
theorem PairMixing.mix_guide {I : PairIter C B f i} (mix : PairMixing I)
    {s : ZFSet.{u}} (hs : s ∈ (C.sys.poset I.mem).P)
    {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hA : PairInstructions I s A) :
    ∃ p, C.Valid i p ∧ guide p C.indices = s ∧ PairFulfils C B f s p A := by
  let GoodEntry (j b : ZFSet.{u}) : Prop :=
    ∀ a ∈ B.P, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier true, A j (ZFSet.pair a u) e →
      PairTest f j a u b e ∧ PairTest f j a u e b
  have _ := I.book
  have _ := B.P_mem
  have _ := entries_mem (V := M.carrier) true
  have hd : Definable2 M.carrier GoodEntry := by
    unfold GoodEntry PairTest
    zfdef [C.pool_def, C.pool_internal, hA.graph,
      apply_def (V := M.carrier), apply_internal (V := M.carrier)]
  have hsel : ∀ j n, ZFSet.pair j n ∈ s →
      ∃ ξ ∈ aleph1In M.carrier, GoodEntry j (ZFSet.pair n ξ) := by
    intro j n hn
    have hj : j ∈ dom s := mem_dom.mpr ⟨n, hn⟩
    have hji : j ∈ i := (System.mem_poset.mp hs).2 hj
    have hn' : n ∈ C.indices := C.sys.value (System.mem_poset.mp hs).1 hn
    have hr : Definable3 M.carrier fun a u e ↦ A j (ZFSet.pair a u) e := by
      have _ := TransitiveModel.trans I.mem hji
      zfdef [hA.graph]
    exact mix j hji n hn' (fun a u e ↦ A j (ZFSet.pair a u) e) hr
      (hA.labels j n hn) (hA.unique j hji hj)
  obtain ⟨p, hp, hgp, hful⟩ := C.select hs hd hsel
  exact ⟨p, hp, hgp, fun j hj ↦ hful j (by rw [← hp.dom_eq, hgp]; exact hj)⟩

end TopologyByExample.Forcing.CaptureWideModels
