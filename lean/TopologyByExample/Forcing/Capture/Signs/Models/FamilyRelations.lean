/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.FamilyEvents
public import TopologyByExample.Forcing.Capture.Signs.Models.CollectArrays

/-!
# Reading relations over a family of forcing orders

Keep the last parameter of a test free. At every index the answers
form a relation on the common domain. Their open codes also form an
array in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingFamily

open TransitiveModel ForcingPoset CaptureEvents CaptureIteration CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {D S A B x y i p : ZFSet.{u}} {α : Requirement.{u}}

/-- A varying last parameter in the assertion at an index. -/
theorem says_family_def (Q : ForcingFamily V D) (α : Requirement.{u})
    (hs : S ∈ V) (ha : A ∈ V) (hb : B ∈ V) (hx : x ∈ V) :
    Definable3 V (Q.Says α S A B x) := by
  unfold Says
  zfdef [Q.graph, relationGraph_def Q.one_mem hs, apply_def (V := V),
    apply_internal (V := V)]
  exact α.forced_term (.var 3) (.var 2) (.var 6) (.var 1) (.var 0)
    (.const (check_mem Q.one_mem hx))
    (.app1 ((definable2_check (M := V) Q.one_mem).reindex
      (fun | 0 => 1 | _ => 0) |>.of_iff fun _ _ ↦ Iff.rfl)
      (fun _ h ↦ check_mem Q.one_mem h) (.var 4))

/-- Internal open codes uniformly over bounded parameter sets. -/
theorem relation_table (Q : ForcingFamily M.carrier D) (α : Requirement.{u}) (hd : D ∈ M.carrier)
    (hs : S ∈ M.carrier) {W H : ZFSet.{u}} (hw : W ∈ M.carrier) (hh : H ∈ M.carrier) :
    ∃ T ∈ M.carrier, ∀ A ∈ W, ∀ B ∈ W, ∀ x ∈ H,
      let E := apply T (ZFSet.pair (ZFSet.pair A B) x)
      E ∈ arraySpace M.carrier D (ZFSet.prod Q.bound S) ∧
      ∀ i, ∀ hi : i ∈ D, Code (Q.poset i hi) S (apply E i) ∧
      ∀ G, ∀ hg : IsGeneric (Q.poset i hi) G, ∀ u,
        u ∈ eval S (apply E i) G ↔ u ∈ S ∧ α.test (M.extend _ hg).carrier
          (eval S (apply A i) G) (eval S (apply B i) G) x u := by
  have hq := Q.bound_mem
  have hdef : Definable3 M.carrier fun d i z ↦ ∃ A ∈ W, ∃ B ∈ W, ∃ x ∈ H,
      d = ZFSet.pair (ZFSet.pair A B) x ∧ ∃ p ∈ Q.bound, ∃ u ∈ S,
        z = ZFSet.pair p u ∧ Q.Says α S A B x u i p := by
    unfold Says
    zfdef [Q.graph, relationGraph_def Q.one_mem hs, apply_def (V := M.carrier),
      apply_internal (V := M.carrier)]
    exact α.forced_term (.var 3) (.var 2) (.var 5) (.var 1) (.var 0)
      (.app1 ((definable2_check Q.one_mem).reindex
        (fun | 0 => 1 | _ => 0) |>.of_iff fun _ _ ↦ Iff.rfl)
        (fun _ h ↦ check_mem Q.one_mem h) (.var 6))
      (.app1 ((definable2_check Q.one_mem).reindex
        (fun | 0 => 1 | _ => 0) |>.of_iff fun _ _ ↦ Iff.rfl)
        (fun _ h ↦ check_mem Q.one_mem h) (.var 4))
  obtain ⟨T, ht, hT⟩ := collect_arrays (prod_mem (prod_mem hw hw) hh) hd (prod_mem hq hs) hdef
  refine ⟨T, ht, fun A hA B hB x hX ↦ ?_⟩
  let E := apply T (ZFSet.pair (ZFSet.pair A B) x)
  obtain ⟨he', hE⟩ := hT _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hA, hB⟩, hX⟩)
  have he : E ∈ M.carrier := trans (arraySpace_mem hd (prod_mem hq hs)) he'
  have ha := trans hw hA
  have hb := trans hw hB
  have hx := trans hh hX
  refine ⟨he', fun i hi ↦ ?_⟩
  have hi' := trans hd hi
  have h (u) (hu : u ∈ S) : Parameters M.carrier S A B x u :=
    ⟨hs, ha, hb, hx, trans hs hu⟩
  have eq : apply E i =
      ZFSet.pairSep (fun p u ↦ Q.Says α S A B x u i p) Q.bound S :=
    ZFSet.ext fun z ↦ (hE i hi z).trans (by
      rw [ZFSet.mem_pairSep]
      constructor
      · rintro ⟨-, _, _, _, _, _, _, e, h⟩
        obtain ⟨e', rfl⟩ := ZFSet.pair_inj.mp e
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
        exact h
      intro h
      exact ⟨ZFSet.mem_prod.mpr (by obtain ⟨_, h, _, e, hz, _⟩ := h; exact ⟨_, h, _, e, hz⟩),
        A, hA, B, hB, x, hX, rfl, h⟩)
  constructor
  · refine ⟨apply_mem he hi', ?_, ?_⟩
    · intro z hz
      rw [eq] at hz
      obtain ⟨p, -, u, hu, rfl, hs⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨((Q.says_iff (h u hu) hi hi').mp hs).1, hu⟩
    intro p q u hqp hs
    rw [eq] at hs ⊢
    obtain ⟨-, hu, hh⟩ := Filling.pair_mem_pairSep.mp hs
    refine Filling.pair_mem_pairSep.mpr ⟨Q.sub _ hi hqp.mem_left, hu,
      (Q.says_semantics (h u hu) hi hi').mpr ⟨hqp.mem_left, fun G hg hq ↦ ?_⟩⟩
    exact ((Q.says_semantics (h u hu) hi hi').mp hh).2 G hg (hg.upward hq hqp.mem_right hqp)
  intro G hg u
  rw [eval, ZFSet.mem_sep]
  refine and_congr_right fun hu ↦ ?_
  rw [← Q.event_iff (h u hu) hi hi' hg, eq]
  exact exists_congr fun p ↦ and_congr_right fun _ ↦ by
    simp only [event, At, Filling.pair_mem_pairSep, ZFSet.mem_singleton, hu, true_and]

/-- Internal open codes for all the output relations. -/
theorem relations (Q : ForcingFamily M.carrier D) (α : Requirement.{u}) (hd : D ∈ M.carrier)
    (hs : S ∈ M.carrier) (ha : A ∈ M.carrier) (hb : B ∈ M.carrier) (hx : x ∈ M.carrier) :
    ∃ E ∈ M.carrier, ∀ i, ∀ hi : i ∈ D, Code (Q.poset i hi) S (apply E i) ∧
      ∀ G, ∀ hg : IsGeneric (Q.poset i hi) G, ∀ u,
        u ∈ eval S (apply E i) G ↔ u ∈ S ∧ α.test (M.extend _ hg).carrier
          (eval S (apply A i) G) (eval S (apply B i) G) x u := by
  obtain ⟨T, ht, hT⟩ := Q.relation_table α hd hs (insert_mem ha (singleton_mem hb))
    (singleton_mem hx)
  exact ⟨_, apply_mem ht (pair_mem (pair_mem ha hb) hx),
    (hT A (ZFSet.mem_insert _ _) B (ZFSet.mem_pair.mpr (.inr rfl)) x
      (ZFSet.mem_singleton.mpr rfl)).2⟩

end TopologyByExample.Forcing.ForcingFamily
