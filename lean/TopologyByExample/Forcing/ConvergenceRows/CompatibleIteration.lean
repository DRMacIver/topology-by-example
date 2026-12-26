/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Model
public import TopologyByExample.Forcing.ConvergenceRows.CompatibleStage
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.RandomTreeIteration.Book
import TopologyByExample.Forcing.CanjarIteration.Book
import TopologyByExample.Forcing.RandomTreeIteration.Labels
import TopologyByExample.Forcing.RandomTreeIteration.Model
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# An iteration of locally compatible posets that keeps a family unbounded with labels

The iteration uses posets with linked colourings, posets without new reals, and the posets of finite
sets with side conditions in ultrafilters. The last ones are locally compatible.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel CanjarIteration

variable {M : CTM.{u}} {A : ZFSet.{u}}

/-- There is an iteration whose stages are nice, or are locally compatible and are labelled stages
if the family is unbounded with labels. The second case occurs at arbitrarily late stages. -/
theorem exists_compatible_iteration {M₀ : CTM.{u}} (hM : M₀.carrier ⊆ M.carrier)
    (hGCH : GCHIn M.carrier)
    {d : EscapeData.{u}} (hd : d.In M.carrier) (hdW : d.W = aleph1In M.carrier)
    (hdZ : d.Z = powersetIn M₀.carrier ZFSet.omega)
    (hdF : d.F = b3FinSubsetsIn M₀.carrier ZFSet.omega)
    {I : ZFSet.{u}} (hI : I ∈ M.carrier) (s : Prop) (hA : A ∈ M.carrier)
    (hinc : Increasing (aleph1In M.carrier) A)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ A)
    (hmono : ∀ ξ n k v, k ∈ ZFSet.omega → n ⊆ k → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair k v) ∈ A) :
    ∃ B : Book M, B.Returns d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s ∧
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier,
        (∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s (M.extend _ hK).carrier
            (B.rel hβ K)) ∨
        ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          (LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F →
            LabelledStage (M.extend _ hK).carrier (aleph1In M.carrier)
              (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)) A d.Z d.F
                (B.rel hβ K)) ∧
          ∃ V ∈ (M.extend _ hK).carrier,
            LocallyCompatible (aleph1In M.carrier) (B.rel hβ K) (ZFSet.prod d.F d.F) V) ∧
      ∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
        ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
          LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F →
            LabelledStage (M.extend _ hK).carrier (aleph1In M.carrier)
              (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)) A d.Z d.F
                (B.rel hα K) := by
  have hCH := gchIn_implies_chIn hGCH
  have hW := aleph1In_mem (M := M.carrier)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hA' := prod_mem hW (prod_mem hω hω)
  obtain ⟨Φ, hΦ, hspec⟩ := exists_compatibleProperty.{u}
  have hiff {B : Book M} {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (R : ZFSet.{u}) :=
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    hspec (M.extend _ hK).carrier R (aleph1In M.carrier) _ A d.Z d.F (hMK hA') (hMK hA) (hMK hd.Z)
      (hMK hd.F)
  obtain ⟨B, hB, hBr, hBl⟩ := Book.exists_nice_or (d := d)
    (Fn := b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (I := I) M hGCH s (by
      simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hd.W, hd.Z, hd.F, b3FinSubsetsIn_mem hW, hI, omega_mem, empty_mem _,
        prod_mem hd.W hI⟩) hdW hΦ
    (p := compatibleParams (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)) A
      d.Z d.F)
    (pair_mem (prod_mem hd.F hd.F) (pair_mem hω (pair_mem (singleton_mem (empty_mem _))
      (pair_mem hA' (pair_mem hA (pair_mem hd.Z hd.F)))))) fun B α hα K hK ↦ by
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
        ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK
      by_cases hu : LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F
      · obtain ⟨R, hR, hRs, h⟩ := exists_compatibleStage (hM.trans hMK) (B.chIn_stage hCH hα hK)
          (hMK hA) (h1.symm ▸ hinc) hdown hmono (by rw [h1, ← hdZ, ← hdF]; exact hu)
        rw [h1] at hRs h
        rw [← hdZ, ← hdF] at h
        exact ⟨R, hR, hRs, (hiff hα hK R).mpr ⟨fun _ ↦ h.1, h.2⟩⟩
      · exact ⟨∅, empty_mem _, ZFSet.empty_subset _, (hiff hα hK ∅).mpr
          ⟨fun h ↦ (hu h).elim, ∅, empty_mem _, fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩
  refine ⟨B, hBr, fun β hβ ↦ (hB β hβ).imp_right fun h K hK ↦ (hiff hβ hK _).mp (h K hK),
    fun γ hγ ↦ ?_⟩
  obtain ⟨α, hα, hγα, h⟩ := hBl γ hγ
  exact ⟨α, hα, hγα, fun K hK ↦ ((hiff hα hK _).mp (h K hK)).1⟩

end TopologyByExample.Forcing.CanjarQSet
