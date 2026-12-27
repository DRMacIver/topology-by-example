/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Compatible
public import TopologyByExample.Forcing.QSetIteration.Bookkeeping
import TopologyByExample.Forcing.RandomTreeIteration.Book
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# An iteration of locally compatible posets that keeps a family unbounded with labels

The iteration uses posets with linked colourings, posets without new reals, and the posets of finite
sets with side conditions in ultrafilters which keep an increasing family of functions unbounded
with labels. The last ones are locally compatible.

* `Input`: the family and the labels.
* `CompatibleAt`: the condition on the stages of the last kind.
* `Input.exists_iteration`: the iteration.

This file was written by Claude and Codex (Anthropic's and OpenAI's AI models) working under the
direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel CanjarIteration

/-- The parameters of the iteration. The smaller model supplies the labels, and the larger one
supplies the increasing family. -/
structure Input (M₀ M : CTM.{u}) (d : EscapeData.{u}) (A : ZFSet.{u}) : Prop where
  /-- Inclusion of the starting model. -/
  sub : M₀.carrier ⊆ M.carrier
  /-- The parameters are available before the iteration. -/
  data : d.In M.carrier
  /-- The family is indexed by the current `ω₁`. -/
  index : d.W = aleph1In M.carrier
  /-- Labels come from the starting model. -/
  labels : d.Z = powersetIn M₀.carrier ZFSet.omega
  /-- Finite subsets of `ω` from the starting model. -/
  finite : d.F = b3FinSubsetsIn M₀.carrier ZFSet.omega
  /-- The increasing family belongs to the larger model. -/
  mem : A ∈ M.carrier
  /-- Increasing modulo finite sets. -/
  inc : Increasing (aleph1In M.carrier) A
  /-- Each section is downward closed in the value. -/
  down : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
    ZFSet.pair ξ (ZFSet.pair n w) ∈ A
  /-- Each section is monotone in the argument. -/
  mono : ∀ ξ n k v, k ∈ ZFSet.omega → n ⊆ k → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
    ZFSet.pair ξ (ZFSet.pair k v) ∈ A

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} {A I : ZFSet.{u}}

/-- The relation used at the stage `β` is locally compatible, and it is a labelled stage if the
family is unbounded with labels. -/
@[expose] def CompatibleAt (B : Book M) (d : EscapeData.{u}) (A : ZFSet.{u}) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) : Prop :=
  ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
    (LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F →
      LabelledStage (M.extend _ hK).carrier (aleph1In M.carrier)
        (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)) A d.Z d.F
          (B.rel hβ K)) ∧
    ∃ V ∈ (M.extend _ hK).carrier,
      LocallyCompatible (aleph1In M.carrier) (B.rel hβ K) (ZFSet.prod d.F d.F) V

/-- The condition on the stages is a first-order property of the relations with a parameter in the
model, and there are always relations with this property. -/
theorem Input.exists_formula (h : Input M₀ M d A) (hCH : CHIn M.carrier) :
    ∃ Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Ψ ∧ ∃ p ∈ M.carrier,
      (∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), CompatibleAt B d A hα ↔
        ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hα)) K),
          Ψ (M.extend _ hK).carrier (FSBook.env (B.rel hα K) (aleph1In M.carrier) p)) ∧
      ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
        (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ R ∈ (M.extend _ hK).carrier,
          R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
          Ψ (M.extend _ hK).carrier (FSBook.env R (aleph1In M.carrier) p) := by
  have hd := h.data
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hA' := prod_mem (aleph1In_mem (M := M.carrier)) (prod_mem hω hω)
  obtain ⟨Φ, hΦ, hspec⟩ := exists_compatibleProperty.{u}
  have hiff {B : Book M} {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (R : ZFSet.{u}) :=
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    hspec (M.extend _ hK).carrier R (aleph1In M.carrier) _ A d.Z d.F (hMK hA') (hMK h.mem)
      (hMK hd.Z) (hMK hd.F)
  refine ⟨Φ, hΦ, compatibleParams (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega
    ZFSet.omega)) A d.Z d.F, pair_mem (prod_mem hd.F hd.F) (pair_mem hω (pair_mem (singleton_mem
      (empty_mem _)) (pair_mem hA' (pair_mem h.mem (pair_mem hd.Z hd.F))))),
        fun B α hα ↦ forall₂_congr fun K hK ↦ (hiff hα hK _).symm, fun B α hα K hK ↦ ?_⟩
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK
  by_cases hu : LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F
  · obtain ⟨R, hR, hRs, hl⟩ := exists_compatibleStage (h.sub.trans hMK) (B.chIn_stage hCH hα hK)
      (hMK h.mem) (h1.symm ▸ h.inc) h.down h.mono (by rw [h1, ← h.labels, ← h.finite]; exact hu)
    rw [h1] at hRs hl
    rw [← h.labels, ← h.finite] at hl
    exact ⟨R, hR, hRs, (hiff hα hK R).mpr ⟨fun _ ↦ hl.1, hl.2⟩⟩
  · exact ⟨∅, empty_mem _, ZFSet.empty_subset _, (hiff hα hK ∅).mpr
      ⟨fun h ↦ (hu h).elim, ∅, empty_mem _, fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩

/-- The parameters of the nice relations belong to the model. -/
theorem Input.niceParams_mem (h : Input M₀ M d A) (hI : I ∈ M.carrier) :
    ∀ x ∈ niceParams d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I, x ∈ M.carrier := by
  have hd := h.data
  simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  exact ⟨hd.W, hd.Z, hd.F, b3FinSubsetsIn_mem aleph1In_mem, hI, omega_mem, empty_mem _,
    prod_mem hd.W hI⟩

/-- There is an iteration whose stages are nice, or are locally compatible and are labelled stages
if the family is unbounded with labels. The second case occurs at arbitrarily late stages. -/
theorem Input.exists_iteration (h : Input M₀ M d A) (hGCH : GCHIn M.carrier) (hI : I ∈ M.carrier)
    (s : Prop) :
    ∃ B : Book M, B.Returns d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s ∧
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier,
        (∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s (M.extend _ hK).carrier
            (B.rel hβ K)) ∨ CompatibleAt B d A hβ) ∧
      ∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier,
        γ ∈ α ∧ CompatibleAt B d A hα := by
  obtain ⟨Ψ, hΨ, p, hp, hiff, hex⟩ := h.exists_formula (gchIn_implies_chIn hGCH)
  obtain ⟨B, hB, hBr, hBl⟩ := Book.exists_nice_or M hGCH s (h.niceParams_mem hI) h.index hΨ hp hex
  refine ⟨B, hBr, fun β hβ ↦ (hB β hβ).imp_right (hiff B β hβ).mpr, fun γ hγ ↦ ?_⟩
  obtain ⟨α, hα, hγα, h⟩ := hBl γ hγ
  exact ⟨α, hα, hγα, (hiff B α hα).mpr h⟩

end TopologyByExample.Forcing.CanjarQSet
