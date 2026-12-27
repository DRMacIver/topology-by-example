/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerLifts
public import TopologyByExample.Spaces.GammaTowerSeparation

/-!
# Recovering marked γℕ-spaces from their increasing chains

The canonical initial Franklin–Rajagopalan space uses its actual compact
clopen initial segments. This identifies its complete normality test
with the one for the shifted complement chain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers

open Set Topology CompactTraces

variable {Y : Type} [TopologicalSpace Y] [T2Space Y] {P : Presentation OmegaOne Y}

/-- Reconstruct the marked extension, fixing the isolated integers and
the specified copy of the countable ordinals. -/
theorem Lifts.recover (L : Lifts P) :
    ∃ e : L.chain.Space ≃ₜ Y, (∀ x, e (L.chain.marked.old x) = P.old x) ∧
      ∀ n, e (L.chain.marked.added n) = P.added n := by
  let M : MooreTraces.Data usual.Space := L.chain.system.data
  let R := P.along (usual.homeo usual_ordinary).symm
  let K (i : usual.base) := L.piece (Chain.ends i)
  have he (i : usual.base) : R.old ⁻¹' K i = i.val := by
    ext y
    obtain ⟨x, rfl⟩ := usual.point.surjective y
    change P.old x ∈ L.piece (Chain.ends i) ↔ usual.point x ∈ i.val
    rw [L.piece_old, ← Chain.piece_test, Chain.piece_ends]
  have ha (i : usual.base) : R.added ⁻¹' K i = L.chain.trace i := L.piece_added _
  have hc (i : usual.base) : IsCompact (K i) := L.compact_piece _
  have ho (i : usual.base) : IsOpen (K i) := L.open_piece _
  let e := Equiv.ofBijective _ (R.bijective M)
  exact ⟨e.toHomeomorphOfContinuousOpen (R.continuous (M := M) hc he ha)
    (R.isOpenMap (M := M) ho he ha),
    fun _ ↦ rfl, fun _ ↦ rfl⟩

theorem reconstruction [LocallyCompactSpace Y] (P : Presentation OmegaOne Y) :
    ∃ (C : Chain) (e : C.Space ≃ₜ Y), (∀ x, e (C.marked.old x) = P.old x) ∧
      ∀ n, e (C.marked.added n) = P.added n := by
  choose U hc ho he using fun a ↦ P.lift (OmegaOne.isCompact_Iic a) (OmegaOne.isOpen_Iic a)
  let L : Lifts P := ⟨U, hc, ho, he⟩
  exact ⟨L.chain, L.recover⟩

open FranklinRajagopalanInitial

/-- The chosen lifts for the initial part of the fixed tower. -/
def canonicalLifts : Lifts initial where
  part := downSetOf
  compact := isCompact_downSetOf
  isOpen := isOpen_downSetOf
  ord _ := Set.ext fun _ ↦ indexPoint_mem_downSetOf

theorem canonical_eq : canonicalLifts.chain = canonical := by
  have he : canonicalLifts.chain.part = canonical.part :=
    funext fun _ ↦ Set.ext fun _ ↦ FranklinRajagopalan.nat_mem_downSet
  exact (show ∀ A B : Chain, A.part = B.part → A = B by
    rintro ⟨A, _, _, _⟩ ⟨B, _, _, _⟩ h
    obtain rfl : A = B := h
    rfl) _ _ he

theorem canonical_recovery :
    ∃ e : canonical.Space ≃ₜ FranklinRajagopalanInitial,
      (∀ x, e (canonical.marked.old x) = indexPoint x) ∧
        ∀ n, e (canonical.marked.added n) = natPoint n := by
  rw [← canonical_eq]
  exact canonicalLifts.recover

theorem canonical_test : CompletelyNormalSpace FranklinRajagopalanInitial ↔ canonical.Splits := by
  obtain ⟨e, -, -⟩ := canonical_recovery
  rw [← Chain.completelyNormal_iff]
  exact ⟨fun _ ↦ e.isInducing.completelyNormalSpace,
    fun _ ↦ e.symm.isInducing.completelyNormalSpace⟩

end TopologyByExample.GammaTowers
