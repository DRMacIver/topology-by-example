/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Separable
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closed sets and compactness of the path space

We will use compactness for families of closed sets directed by
reverse inclusion, possibly intersected with a fixed closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

namespace Space

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {D E x C F : ZFSet.{u}}

/-- Closure in the full compactification. -/
def closure (T : Space.{u}) (D : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (T.Adh D) T.K

theorem mem_closure : x ∈ T.closure D ↔ x ∈ T.K ∧ T.Adh D x := ZFSet.mem_sep

theorem closure_mem (h : T.Internal V) (hd : D ∈ V) : T.closure D ∈ V := by
  have := h.b_mem
  exact sep_mem_of_definable (by unfold Adh; zfdef) h.k_mem

theorem closed_closure (T : Space.{u}) (D : ZFSet.{u}) : T.Closed (T.closure D) :=
  ⟨ZFSet.sep_subset, fun _ hx hd ↦ mem_closure.mpr ⟨hx, hd.of_dense
    fun _ hy ↦ (mem_closure.mp hy).2⟩⟩

theorem subset_closure (hs : D ⊆ T.K) : D ⊆ T.closure D :=
  fun x hx ↦ mem_closure.mpr ⟨hs hx, fun _ _ hxb ↦ ⟨x, hx, hxb⟩⟩

theorem closed_K (T : Space.{u}) : T.Closed T.K := ⟨subset_rfl, fun _ hx _ ↦ hx⟩

theorem Closed.inter (h : T.Closed D) (h' : T.Closed E) : T.Closed (D ∩ E) :=
  ⟨fun _ hx ↦ h.1 (ZFSet.mem_inter.mp hx).1, fun x hx had ↦ ZFSet.mem_inter.mpr
    ⟨h.2 x hx (had.mono fun _ hy ↦ (ZFSet.mem_inter.mp hy).1),
      h'.2 x hx (had.mono fun _ hy ↦ (ZFSet.mem_inter.mp hy).2)⟩⟩

theorem Closed.avoid (hd : T.Closed D) (hx : x ∈ T.K) (hn : x ∉ D) :
    ∃ b ∈ T.B, x ∈ b ∧ ∀ y ∈ b, y ∉ D := by
  by_contra! h
  exact hn (hd.2 x hx fun b hb hxb ↦ by
    obtain ⟨y, hyb, hy⟩ := h b hb hxb
    exact ⟨y, hy, hyb⟩)

/-- Compactness for a nonempty, downward directed family of closed sets, each
of which meets a given closed set. -/
theorem directed_compact (h : T.Good V) (hC : C ∈ V) (hc : T.Closed C)
    (hF : F ∈ V) (hf : ∀ D ∈ F, T.Closed D) (hn : ∃ D, D ∈ F)
    (hd : ∀ D ∈ F, ∀ E ∈ F, ∃ J ∈ F, J ⊆ D ∧ J ⊆ E)
    (hi : ∀ D ∈ F, ∃ x ∈ C, x ∈ D) :
    ∃ x ∈ C, ∀ D ∈ F, x ∈ D := by
  have bound (H : Set ZFSet.{u}) (hH : H.Finite) :
      (∀ D ∈ H, D ∈ insert C F) → ∃ J ∈ F, ∀ D ∈ H, D = C ∨ J ⊆ D := by
    induction H, hH using Set.Finite.induction_on with
    | empty =>
      obtain ⟨J, hJ⟩ := hn
      exact fun _ ↦ ⟨J, hJ, fun _ hd ↦ hd.elim⟩
    | @insert E H _ _ ih =>
      intro hs
      obtain ⟨J, hJ, hj⟩ := ih fun _ h ↦ hs _ (.inr h)
      rcases ZFSet.mem_insert_iff.mp (hs E (.inl rfl)) with rfl | he
      · refine ⟨J, hJ, fun D hD ↦ ?_⟩
        rcases hD with hD | hD
        exacts [.inl hD, hj D hD]
      · obtain ⟨L, hL, hLJ, hLE⟩ := hd J hJ E he
        refine ⟨L, hL, fun D hD ↦ ?_⟩
        rcases hD with rfl | hD
        · exact .inr hLE
        · exact (hj D hD).imp_right fun hJD _ hx ↦ hJD (hLJ hx)
  obtain ⟨x, -, hx⟩ := h.compact (insert C F) (insert_mem hC hF) (fun D hD ↦ by
    rcases ZFSet.mem_insert_iff.mp hD with rfl | hd
    exacts [hc, hf D hd]) fun H _ hs hfin ↦ by
      obtain ⟨J, hJ, hj⟩ := bound _ hfin.finite fun _ he ↦ hs he
      obtain ⟨x, hx, hxJ⟩ := hi J hJ
      exact ⟨x, hc.1 hx, fun D hD ↦ (hj D hD).elim (fun e ↦ e.symm ▸ hx) (fun h ↦ h hxJ)⟩
  exact ⟨x, hx C (ZFSet.mem_insert _ _), fun D hD ↦ hx D (ZFSet.mem_insert_of_mem _ hD)⟩

end Space

end TopologyByExample.Forcing.Tracked
