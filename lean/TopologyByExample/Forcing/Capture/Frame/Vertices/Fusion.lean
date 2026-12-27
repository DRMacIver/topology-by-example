/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Front
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Model.DependentChoice

/-!
# Fusion in finite products

Requirements on tuples of perfect trees are imposed by refining old tuples and keeping
progressively more splitting levels. The resulting trees may be new. The requirements
are preserved by taking perfect subtrees, which lets them pass to the fusion limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J l n p q r : ZFSet.{u}} {k m : ℕ}

/-- The coordinatewise fusion comparison. -/
def Keep (V : Set ZFSet.{u}) [TransitiveModel V] (l n q p : ZFSet.{u}) : Prop :=
  ∀ i ∈ l, SacksLeAt V n (apply q i) (apply p i)

/-- A level-preserving refinement is a coordinatewise refinement. -/
theorem Keep.below (h : Keep V l n q p) : Below l q p := fun _ hi ↦ (h _ hi).subset

/-- Fusion comparisons at the same level compose. -/
theorem Keep.trans (h : Keep V l n r q) (h' : Keep V l n q p) : Keep V l n r p :=
  fun _ hi ↦ (h _ hi).trans (h' _ hi)

/-- Fusion comparisons at natural number levels are definable. -/
theorem definable_keep (hl : l ∈ V) :
    Definable3 V fun n p q ↦ n ∈ ZFSet.omega ∧ Keep V l n q p := by
  obtain ⟨E, he, -, -, h⟩ := exists_sacksLeSeq (M := V)
  have hd : Definable3 V fun n p q ↦ n ∈ ZFSet.omega ∧
      ∀ i ∈ l, ZFSet.pair (apply q i) (apply p i) ∈ apply E n := by
    zfdef
  refine hd.of_iff fun ρ _ ↦ and_congr_right fun hn ↦ forall_congr' fun i ↦ ?_
  rw [h _ hn, pair_mem_sacksLeAtSet]

/-- Gluing a family of narrowed leaves gives a simultaneous fusion refinement. -/
theorem Pieces.keep_tuple {f : Fin m → ZFSet.{u}} {A : Leaf m k → ZFSet.{u}}
    (h : Pieces V f A) :
    Keep V (zfNat m) (zfNat k) (zfFinSeq m (glue A)) (zfFinSeq m f) := by
  intro i hi
  obtain ⟨i, rfl⟩ := index_cases hi
  simpa only [tuple_apply] using h.keep i

/-- A sequence of requirements, each preserved by taking perfect subtrees and attainable
by a fusion step using only members of the old forest. -/
structure Demand (V : Set ZFSet.{u}) [TransitiveModel V] (J l : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  defn : Definable2 V R
  down : ∀ n ∈ ZFSet.omega.{u}, ∀ p q, ZFSet.IsFunc l (sacksP V) q → Below l q p → R n p → R n q
  dense : ∀ n ∈ ZFSet.omega.{u}, ∀ p, ZFSet.IsFunc l J p →
    ∃ q, ZFSet.IsFunc l J q ∧ Keep V l n q p ∧ R n q

variable {R S : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Two requirements at a level can be imposed in succession. -/
theorem Demand.and (h : Demand V J l R) (hJ : Forest V J) (h' : Demand V J l S) :
    Demand V J l (fun n p ↦ R n p ∧ S n p) := by
  refine ⟨h.defn.and h'.defn, fun n hn p q hq e a ↦
    ⟨h.down n hn p q hq e a.1, h'.down n hn p q hq e a.2⟩, fun n hn p hp ↦ ?_⟩
  obtain ⟨q, hq, hqp, hr⟩ := h.dense n hn p hp
  obtain ⟨r, hrf, hrq, hs⟩ := h'.dense n hn q hq
  exact ⟨r, hrf, hrq.trans hqp, h.down _ hn _ _ (isFunc_mono_right hrf hJ.sub) hrq.below hr, hs⟩

private theorem fusion_coord {f i : ZFSet.{u}} (hJ : Forest V J) (hl : l ∈ ZFSet.omega)
    (hf : f ∈ V) (hff : ZFSet.IsFunc ZFSet.omega (ZFSet.funs l J) f)
    (hk : ∀ n ∈ ZFSet.omega.{u}, Keep V l n (apply f (insert n n)) (apply f n))
    (hi : i ∈ l) : ∃ T ∈ sacksP V, ∀ n ∈ ZFSet.omega.{u}, T ⊆ apply (apply f n) i := by
  have hiV := trans (trans (omega_mem (M := V)) hl) hi
  have hd : Definable2 V fun n T ↦ T = apply (apply f n) i := by zfdef
  obtain ⟨g, hg, hgf, h⟩ := exists_selector_of_definable omega_mem sacksP_mem hd
    fun _ hn ↦ ⟨_, hJ.sub (apply_mem_codomain (ZFSet.mem_funs.mp (apply_mem_codomain hff hn))
      hi), rfl⟩
  have he : ∀ n ∈ ZFSet.omega.{u}, SacksLeAt V n (apply g (insert n n)) (apply g n) := by
    intro n hn
    rw [h _ (ZFSet.omega_succ hn), h _ hn]
    exact hk n hn i hi
  obtain ⟨T, hT, he⟩ := sacks_fusion hg hgf he
  exact ⟨T, hT, fun n hn ↦ h n hn ▸ (he n hn).subset⟩

/-- A single tuple of perfect trees meeting all the requirements. -/
theorem Demand.fusion (h : Demand V J l R) (hJ : Forest V J) (hl : l ∈ ZFSet.omega)
    (hp : ZFSet.IsFunc l J p) :
    ∃ q, ZFSet.IsFunc l (sacksP V) q ∧ Below l q p ∧ ∀ n ∈ ZFSet.omega.{u}, R n q := by
  have hlv := trans (omega_mem (M := V)) hl
  have hd : Definable3 V fun n p q ↦ (n ∈ ZFSet.omega ∧ Keep V l n q p) ∧ R n q := by
    zfdef [definable_keep hlv, h.defn]
  obtain ⟨f, hf, hff, hf0, hstep⟩ := exists_sequence_of_definable (funs_mem hl hJ.mem)
    (ZFSet.mem_funs.mpr hp) hd fun n hn p hp ↦ by
      obtain ⟨q, hq, hk, hr⟩ := h.dense n hn p (ZFSet.mem_funs.mp hp)
      exact ⟨_, ZFSet.mem_funs.mpr hq, ⟨hn, hk⟩, hr⟩
  have hc {i} (hi : i ∈ l) := fusion_coord hJ hl hf hff (fun _ hn ↦ (hstep _ hn).1.2) hi
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hl
  choose g hg hsub using fun i : Fin m ↦ hc (index_mem i)
  have hle (n) (hn : n ∈ ZFSet.omega.{u}) : Below (zfNat m) (zfFinSeq m g) (apply f n) := by
    intro i hi
    obtain ⟨i, rfl⟩ := index_cases hi
    simpa only [tuple_apply] using hsub i _ hn
  exact ⟨_, tuple_func hg, hf0 ▸ hle _ ZFSet.omega_zero, fun n hn ↦ h.down n hn _ _
    (tuple_func hg) (hle _ (ZFSet.omega_succ hn)) (hstep n hn).2⟩

end TopologyByExample.Forcing.CaptureVertices
