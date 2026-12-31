/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Exception.Basic

/-!
# Traces of clopen sets in an extension

The two tables can have different domains of paths. Agreement on the old
paths identifies the old base with the traces of the new one. Only finite
intersections are needed, so a basic set in the extension always gives a
basic set in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {H F a b x y s i A B C D : ZFSet.{u}}

/-- The new coordinates agree with the ground coordinates below stage `a`. -/
structure Agrees (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (H F a : ZFSet.{u}) : Prop where
  sub : V ⊆ W
  ord : aleph1In W = aleph1In V
  old : H ∈ V
  mem : F ∈ W
  stage : a ∈ V
  eq : ∀ b ∈ a, ∀ s ∈ nodes V b, ∀ x ∈ paths V, read F b s x = read H b s x

theorem paths_sub (h : V ⊆ W) (ho : aleph1In W = aleph1In V) : paths V ⊆ paths W := by
  intro x hx
  have hx' := mem_paths.mp hx
  exact mem_paths.mpr ⟨h hx'.mem, by rw [marks, ho]; exact hx'.sub, hx'.fn, hx'.pos, hx'.prior⟩

theorem nodes_eq (ho : aleph1In W = aleph1In V) (a : ZFSet.{u}) : nodes W a = nodes V a := by
  rw [nodes, nodes, branches_eq_of_aleph1_eq ho]

theorem Agrees.lower (h : Agrees V W H F a) (hb : b ∈ V) (hs : b ⊆ a) : Agrees V W H F b :=
  ⟨h.sub, h.ord, h.old, h.mem, hb, fun c hc ↦ h.eq c (hs hc)⟩

theorem Agrees.paths_sub (h : Agrees V W H F a) : paths V ⊆ paths W :=
  Tracked.paths_sub h.sub h.ord

/-- A conjunction of finitely many tests can be transferred one test at a time. -/
private theorem match_base {K : ZFSet.{u}} (hH : H ∈ V) (hF : F ∈ W)
    (ha : a ∈ V) (ha' : a ∈ W) (hk : K ⊆ paths V) (hk' : K ⊆ paths W)
    (he : ∀ b ∈ a, nodes V b = nodes W b)
    (hr : ∀ b ∈ a, ∀ s ∈ nodes V b, ∀ x ∈ K, read H b s x = read F b s x)
    (hA : A ∈ base V H a) : ∃ B ∈ base W F a, ∀ x ∈ K, x ∈ A ↔ x ∈ B := by
  have ht (U) (hu : U ∈ lits V H a) : ∃ B ∈ base W F a, ∀ x ∈ K, x ∈ U ↔ x ∈ B := by
    obtain ⟨b, hb, s, hs, i, hi, hl⟩ := (mem_lits hH ha).mp hu
    have hs' : s ∈ nodes W b := he b hb ▸ hs
    rcases hl with rfl | rfl
    · refine ⟨_, lit_basic hF ha' ((mem_lits hF ha').mpr
        ⟨b, hb, s, hs', i, hi, .inl rfl⟩), fun x hx ↦ ?_⟩
      simp only [mem_test, hk hx, hk' hx, hr b hb s hs x hx]
    · refine ⟨_, lit_basic hF ha' ((mem_lits hF ha').mpr
        ⟨b, hb, s, hs', i, hi, .inr rfl⟩), fun x hx ↦ ?_⟩
      simp only [ZFSet.mem_sdiff, mem_test, hk hx, hk' hx, hr b hb s hs x hx]
  have step (S : Set ZFSet.{u}) (hf : S.Finite) (hl : ∀ U ∈ S, U ∈ lits V H a) :
      ∃ B ∈ base W F a, ∀ x ∈ K, (∀ U ∈ S, x ∈ U) ↔ x ∈ B := by
    induction S, hf using Set.Finite.induction_on with
    | empty => exact ⟨_, base_top hF ha', fun _ hx ↦ iff_of_true
        (fun _ he ↦ he.elim) (hk' hx)⟩
    | @insert U S _ _ ih =>
      obtain ⟨B, hb, h⟩ := ih fun D hd ↦ hl D (.inr hd)
      obtain ⟨C, hc, g⟩ := ht U (hl U (.inl rfl))
      refine ⟨_, base_inter hF ha' hc hb, fun x hx ↦ ?_⟩
      rw [Set.forall_mem_insert, g x hx, h x hx, ZFSet.mem_inter]
  obtain ⟨d, hd, rfl⟩ := (mem_base hH ha).mp hA
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (lits_mem hH ha)).mp hd
  obtain ⟨B, hb, hg⟩ := step _ hf fun _ hu ↦ hs hu
  refine ⟨B, hb, fun x hx ↦ ?_⟩
  rw [mem_meet, and_iff_right (hk hx)]
  exact hg x hx

theorem Agrees.basic (h : Agrees V W H F a) (hB : B ∈ base W F a) :
    B ∩ paths V ∈ base V H a := by
  obtain ⟨A, hA, hg⟩ := match_base h.mem h.old (h.sub h.stage) h.stage h.paths_sub
    subset_rfl (fun b _ ↦ nodes_eq h.ord b)
    (fun b hb s hs ↦ h.eq b hb s (nodes_eq h.ord b ▸ hs)) hB
  have he : B ∩ paths V = A := ZFSet.ext fun x ↦ ZFSet.mem_inter.trans
    ⟨fun hv ↦ (hg x hv.2).mp hv.1, fun hx ↦ ⟨(hg x (base_sub hA hx)).mpr hx, base_sub hA hx⟩⟩
  exact he.symm ▸ hA

theorem Agrees.lift (h : Agrees V W H F a) (hA : A ∈ base V H a) :
    ∃ B ∈ base W F a, B ∩ paths V = A := by
  obtain ⟨B, hb, hg⟩ := match_base h.old h.mem h.stage (h.sub h.stage) subset_rfl h.paths_sub
    (fun b _ ↦ (nodes_eq h.ord b).symm) (fun b hb s hs x hx ↦ (h.eq b hb s hs x hx).symm) hA
  exact ⟨B, hb, ZFSet.ext fun x ↦ ZFSet.mem_inter.trans
    ⟨fun hv ↦ (hg x hv.2).mpr hv.1, fun hx ↦ ⟨(hg x (base_sub hA hx)).mp hx, base_sub hA hx⟩⟩⟩

end TopologyByExample.Forcing.Tracked
