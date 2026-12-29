/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Families
public import TopologyByExample.Forcing.SplittingLimit.Build.PointStock
public import TopologyByExample.Forcing.SplittingLimit.Definable

/-!
# Requests attached to a page of a table

One page supplies all derived-point tests on its set of points and all adherence
tests on its family of registered sets. The requests have a canonical code depending
only on the corresponding level and on the earlier register entries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

/-- A countable addition to the request list at the current stage. -/
structure Addition (V : Set ZFSet.{u}) [TransitiveModel V] (a H R N : ZFSet.{u}) : Prop where
  mem : N ∈ V
  count : IsCountableIn V N
  fresh : ∀ q ∈ N, Fresh V a H R q

/-- Request hits from the given set at all its derived points in the level. -/
def pointRequest (V : Set ZFSet.{u}) [TransitiveModel V] (H b D : ZFSet.{u}) :=
  fixed V b (ZFSet.sep (Derived V b D) (apply H b)) D

/-- Request hits from the family at all points adhering to its union. -/
def lowerRequest (V : Set ZFSet.{u}) [TransitiveModel V] (H b A : ZFSet.{u}) :=
  familyRequest V H b (ZFSet.sep (Adh V b (combined H b A)) (apply H b)) (fun _ ↦ A)

/-- The records for every page of the table have been requested. -/
def Logged (V : Set ZFSet.{u}) [TransitiveModel V] (H J b Z N : ZFSet.{u}) : Prop :=
  ∀ i ∈ b, pointRequest V H b (points H b Z i) ∈ N ∧
    lowerRequest V H b (plates J b Z i) ∈ N

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b H R Q J D A Z N M q : ZFSet.{u}}

theorem Addition.empty : Addition V a H R ∅ :=
  ⟨empty_mem V, isCountableIn_empty, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

theorem Addition.one (hm : q ∈ V) (hf : Fresh V a H R q) : Addition V a H R {q} :=
  ⟨singleton_mem hm, isCountableIn_singleton hm, fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hf⟩

theorem Addition.union (h : Addition V a H R N) (h' : Addition V a H R M) :
    Addition V a H R (N ∪ M) :=
  ⟨union_mem h.mem h'.mem, isCountableIn_union h.mem h'.mem h.count h'.count,
    fun _ hq ↦ (ZFSet.mem_union.mp hq).elim (h.fresh _) (h'.fresh _)⟩

theorem Addition.of_family {G : ZFSet.{u} → ZFSet.{u}} (hb : b ∈ V) (hc : IsCountableIn V b)
    (hd : Definable2 V fun x y ↦ y = G x) (hm : ∀ x ∈ b, G x ∈ V)
    (hf : ∀ x ∈ b, Fresh V a H R (G x)) :
    ∃ N, Addition V a H R N ∧ ∀ x ∈ b, G x ∈ N := by
  obtain ⟨N, hn, hnc, hs⟩ := countable_image hb hc hd hm
  refine ⟨N, ⟨hn, hnc, ?_⟩, fun x hx ↦ (hs _).mpr ⟨x, hx, rfl⟩⟩
  intro q hq
  obtain ⟨x, hx, rfl⟩ := (hs q).mp hq
  exact hf x hx

theorem point_request_mem (hh : H ∈ V) (hb : b ∈ V) (hd : D ∈ V) :
    pointRequest V H b D ∈ V :=
  fixed_mem hb (sep_mem_of_definable (by zfdef [definable_derived hb]) (apply_mem hh hb)) hd

theorem lower_request_mem (hh : H ∈ V) (hb : b ∈ V) (ha : A ∈ V) :
    lowerRequest V H b A ∈ V :=
  have hc := combined_mem hh hb ha
  pack_mem hb hb (sep_mem_of_definable (by zfdef [definable_adh hb]) (apply_mem hh hb))
    (constant_mem (sources_mem hh hb ha))

theorem Logged.mono (h : Logged V H J b Z N) (hs : N ⊆ M) : Logged V H J b Z M :=
  fun i hi ↦ ⟨hs (h i hi).1, hs (h i hi).2⟩

theorem point_request_fresh {W : ZFSet.{u}} (h : Working V a H Q R) (hb : b ∈ insert a a)
    (hd : D ∈ V) (hs : D ⊆ apply H b) (hw : ∀ F ∈ finSubsetsIn V R, exclusion V b F ∈ W)
    (hp : PreSpread V H b a D (forked H a b) W) :
    Fresh V a H R (pointRequest V H b D) := by
  refine ⟨fixed_form hb ZFSet.sep_subset D, fun z hz ↦ ?_⟩
  rw [pointRequest, fixed, pin_pack] at hz
  obtain ⟨hz, hh⟩ := ZFSet.mem_sep.mp hz
  unfold pointRequest
  refine point_stock h hb hd hs hz hh fun hf U hu ht F hF ↦ ?_
  obtain ⟨d, hm, hne, hn, hc⟩ := hp z (mem_forked.mpr ⟨hz, hf⟩) hh U hu ht _
    (ZFSet.mem_insert_of_mem ∅ (hw F hF))
  refine ⟨d, hm, hne, ?_, hc⟩
  apply free_of_not_mem (V := V)
  · rw [low_focus, fixed, low_pack]
    exact (h.frame.closed b hb).1 (hs hm)
  rwa [low_focus, fixed, low_pack]

theorem lower_request_fresh (h : Working V a H Q R) (hr : Register V a H Q J)
    (hb : b ∈ insert a a) (ha : A ∈ V) (hs : Family J b A)
    (hp : PreLower V H b a A (forked H a b)) : Fresh V a H R (lowerRequest V H b A) :=
  family_fresh h hr hb ZFSet.sep_subset (fun _ _ ↦ ha) (fun _ _ ↦ hs)
    (fun _ _ _ hz ↦ (ZFSet.mem_sep.mp hz).2) (fun _ _ ↦ hp)

section Terms

variable {b D H A : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem defTerm_constant (hd : DefTerm V D) : DefTerm V fun ρ ↦ constant V (D ρ) := by
  unfold constant series chart
  exact .sep (.prod (.const omega_mem) (.const (powersetIn_mem levels_mem)))
    (.eq' (defTerm_snd (.var 0)) hd.shift)

theorem defTerm_sources (hh : DefTerm V H) (hb : DefTerm V b) (ha : DefTerm V A) :
    DefTerm V fun ρ ↦ sources V (H ρ) (b ρ) (A ρ) :=
  .sep (.const levels_mem) (.bex' ha.shift
    (.eq' (.var 1) (defTerm_lift (hh.lift 2) (hb.lift 2) (.var 0))))

theorem defTerm_pointRequest (hh : DefTerm V H) (hb : DefTerm V b) (hd : DefTerm V D) :
    DefTerm V fun ρ ↦ pointRequest V (H ρ) (b ρ) (D ρ) :=
  defTerm_pack hb hb
    (.sep (.apply hh hb) (definable3_derived.app hb.shift hd.shift (.var 0)))
    (defTerm_constant (.singleton hd))

theorem defTerm_lowerRequest (hh : DefTerm V H) (hb : DefTerm V b) (ha : DefTerm V A) :
    DefTerm V fun ρ ↦ lowerRequest V (H ρ) (b ρ) (A ρ) :=
  defTerm_pack hb hb (.sep (.apply hh hb) (definable3_adh.app hb.shift
    (defTerm_combined hh.shift hb.shift ha.shift) (.var 0)))
    (defTerm_constant (defTerm_sources hh hb ha))

scoped macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible first
  | refine defTerm_constant ?_
  | refine defTerm_sources ?_ ?_ ?_
  | refine defTerm_pointRequest ?_ ?_ ?_
  | refine defTerm_lowerRequest ?_ ?_ ?_)

end Terms

end TopologyByExample.Forcing.SplittingLimit.Build
