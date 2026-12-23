/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Stage
public import TopologyByExample.Forcing.QSetIteration.Apply
public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Order
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.CanjarQSet.Coding
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.FilledTowers.FreeBook
import TopologyByExample.Forcing.FilledTowers.NiceBook

/-!
# Tower forcings and ultrafilter posets

Let `A` be an increasing family of functions which is unbounded with labels. We combine tower
forcings with the posets given by ultrafilters which keep the family unbounded with labels. Over a
model of the continuum hypothesis these posets can be used at all stages which are not used by
tower forcings. Over a model of GCH the iteration can also use all nice relations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel CanjarIteration CanjarQSet

/-- The relation used at the stage `β` is a labelled stage, if the family is unbounded with
labels. -/
@[expose] def CanjarAt {M : CTM.{u}} (B : Book M) (d : EscapeData.{u}) (A : ZFSet.{u})
    {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) : Prop :=
  ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
    LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F →
      LabelledStage (M.extend _ hK).carrier (aleph1In M.carrier)
        (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)) A d.Z d.F
          (B.rel hβ K)

variable {D : Code.{u}} {M₀ M : CTM.{u}} {d : EscapeData.{u}} {A I : ZFSet.{u}}

/-- The labelled stages have a first-order property with a parameter in the model, and there are
relations with this property. -/
private theorem exists_canjar_property (hM : M₀.carrier ⊆ M.carrier) (hCH : CHIn M.carrier)
    (hd : d.In M.carrier) (hdZ : d.Z = powersetIn M₀.carrier ZFSet.omega)
    (hdF : d.F = b3FinSubsetsIn M₀.carrier ZFSet.omega) (hA : A ∈ M.carrier)
    (hinc : Increasing (aleph1In M.carrier) A)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ A)
    (hmono : ∀ ξ n k v, k ∈ ZFSet.omega → n ⊆ k → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair k v) ∈ A) :
    ∃ Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Ψ ∧ ∃ p ∈ M.carrier,
      (∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), CanjarAt B d A hα ↔
        ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hα)) K),
          Ψ (M.extend _ hK).carrier (FSBook.env (B.rel hα K) (aleph1In M.carrier) p)) ∧
      ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
        (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ R ∈ (M.extend _ hK).carrier,
          R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
          Ψ (M.extend _ hK).carrier (FSBook.env R (aleph1In M.carrier) p) := by
  have hW := aleph1In_mem (M := M.carrier)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hA' := prod_mem hW (prod_mem hω hω)
  obtain ⟨Φ, hΦ, hspec⟩ := exists_property.{u}
  have hiff {B : Book M} {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (R : ZFSet.{u}) :=
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    hspec (M.extend _ hK).carrier R (aleph1In M.carrier) _ A d.Z d.F (hMK hA') (hMK hA) (hMK hd.Z)
      (hMK hd.F)
  refine ⟨Φ, hΦ, params (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)) A d.Z
    d.F, pair_mem hω (pair_mem (singleton_mem (empty_mem _)) (pair_mem hA' (pair_mem hA
      (pair_mem hd.Z hd.F)))), fun B α hα ↦ forall₂_congr fun K hK ↦ (hiff hα hK _).symm,
        fun B α hα K hK ↦ ?_⟩
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK
  by_cases hu : LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F
  · obtain ⟨R, hR, hRs, h⟩ := exists_labelledStage (hM.trans hMK) (B.chIn_stage hCH hα hK)
      (hMK hA) (h1.symm ▸ hinc) hdown hmono (by rw [h1, ← hdZ, ← hdF]; exact hu)
    rw [h1] at hRs h
    rw [← hdZ, ← hdF] at h
    exact ⟨R, hR, hRs, (hiff hα hK R).mpr fun _ ↦ h⟩
  · exact ⟨∅, empty_mem _, ZFSet.empty_subset _, (hiff hα hK ∅).mpr fun h ↦ (hu h).elim⟩

/-- Over a model of CH there is an iteration which uses tower forcings at the stages in `D.T` and
labelled stages at all others, as long as the family is unbounded with labels. -/
theorem exists_canjar_book (hM : M₀.carrier ⊆ M.carrier) (hCH : CHIn M.carrier)
    (ok : D.Ok M.carrier)
    (hd : d.In M.carrier) (hdZ : d.Z = powersetIn M₀.carrier ZFSet.omega)
    (hdF : d.F = b3FinSubsetsIn M₀.carrier ZFSet.omega) (hA : A ∈ M.carrier)
    (hinc : Increasing (aleph1In M.carrier) A)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ A)
    (hmono : ∀ ξ n k v, k ∈ ZFSet.omega → n ⊆ k → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair k v) ∈ A) :
    ∃ B : Book M, IsTower D B ∧
      ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T → CanjarAt B d A hβ := by
  obtain ⟨Ψ, hΨ, p, hp, h, hex⟩ := exists_canjar_property hM hCH hd hdZ hdF hA hinc hdown hmono
  obtain ⟨B, ht, hB⟩ := exists_free_book ok hΨ hp (empty_mem M.carrier)
    (fun α F h ↦ (ZFSet.notMem_empty _ h).elim) (A := fun _ _ _ ↦ True) (by
      have h : Definable1 M.carrier fun α : ZFSet.{u} ↦ α ∈ aleph2In M.carrier := 
        ((PureDelta0.mem 0 1).toDefinable1 (M := M.carrier) [aleph2In M.carrier]
          (by simp [aleph2In_mem])).of_iff fun _ _ ↦ Iff.rfl
      have h' : Definable1 M.carrier fun F : ZFSet.{u} ↦ F ∈ fsNicePreorders M.carrier :=
        ((PureDelta0.mem 0 1).toDefinable1 (M := M.carrier) [fsNicePreorders M.carrier]
          (by simp [fsNicePreorders_mem])).of_iff fun _ _ ↦ Iff.rfl
      exact ((h.reindex fun _ ↦ 0).and (h'.reindex fun _ ↦ 2)).of_iff fun _ _ ↦
        ⟨fun h ↦ ⟨h.1, h.2, trivial⟩, fun h ↦ ⟨h.1, h.2.1⟩⟩) hex
  exact ⟨B, ht, fun β hβ hT ↦ (h B β hβ).mpr ((hB β hβ hT).resolve_left fun h ↦
    ZFSet.notMem_empty _ h.1).2⟩

/-- Over a model of GCH there is an iteration with tower forcings at the stages which are not
successors, and nice relations and labelled stages at the others. It returns to every name of a
nice relation, and labelled stages occur at arbitrarily late steps. -/
theorem exists_nice_canjar_book (hM : M₀.carrier ⊆ M.carrier) (hGCH : GCHIn M.carrier)
    (ok : D.Ok M.carrier) (hDT : D.T = limitStages M.carrier)
    (hd : d.In M.carrier) (hdW : d.W = aleph1In M.carrier)
    (hdZ : d.Z = powersetIn M₀.carrier ZFSet.omega)
    (hdF : d.F = b3FinSubsetsIn M₀.carrier ZFSet.omega) (hI : I ∈ M.carrier) (s : Prop)
    (hA : A ∈ M.carrier) (hinc : Increasing (aleph1In M.carrier) A)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ A)
    (hmono : ∀ ξ n k v, k ∈ ZFSet.omega → n ⊆ k → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair k v) ∈ A) :
    ∃ B : Book M, IsTower D B ∧
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T →
        (∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s (M.extend _ hK).carrier
            (B.rel hβ K)) ∨ CanjarAt B d A hβ) ∧
      B.Returns d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s ∧
      ∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ CanjarAt B d A hα := by
  obtain ⟨Ψ, hΨ, p, hp, h, hex⟩ := exists_canjar_property hM (gchIn_implies_chIn hGCH) hd hdZ hdF
    hA hinc hdown hmono
  obtain ⟨B, ht, hB, hR, hB'⟩ := exists_nice_or_book (d := d)
    (Fn := b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (I := I) hGCH s (by
      simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hd.W, hd.Z, hd.F, b3FinSubsetsIn_mem aleph1In_mem, hI, omega_mem, empty_mem _,
        prod_mem hd.W hI⟩) hdW ok hDT hΨ hp hex
  refine ⟨B, ht, fun β hβ hT ↦ (hB β hβ hT).imp_right (h B β hβ).mpr, hR, fun γ hγ ↦ ?_⟩
  obtain ⟨α, hα, hγα, h'⟩ := hB' γ hγ
  exact ⟨α, hα, hγα, (h B α hα).mpr h'⟩

end TopologyByExample.Forcing.MixedTower
