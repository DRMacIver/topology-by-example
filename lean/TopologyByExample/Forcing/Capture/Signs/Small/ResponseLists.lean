/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Contours
public import TopologyByExample.Forcing.Capture.Signs.Small.Core
public import TopologyByExample.Forcing.Capture.Signs.Small.PointwiseLists
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Keeping track of the actual answers

In addition to a countable family of slaloms, retain in
the model a graph giving the answers to all the questions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {c : Construction V} {Y L A D T P K q p F e i j k t : ZFSet.{u}}

variable {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A graph representing all answers, with a pointwise list cover. -/
structure Responses (V : Set ZFSet.{u}) (S Y F K : ZFSet.{u})
    (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  mem : F ∈ V
  lists : K ∈ V
  count : IsCountableIn V K
  slim : ∀ ⦃L⦄, L ∈ K → Slim V Y Nat.succ L
  hits : ∀ ⦃t⦄, t ∈ S → ∃ L ∈ K, apply F t ⊆ L
  func : ∀ ⦃t⦄, t ∈ S → ZFSet.IsFunc ZFSet.omega Y (apply F t)
  reply : ∀ ⦃t⦄, t ∈ S → ∀ ⦃i⦄, i ∈ ZFSet.omega → G t i (apply (apply F t) i)

theorem responses (h : Base V c.X S) (hy : Y ∈ V) (hyc : IsCountableIn V Y)
    (hg : Request S (tests V c.X S) Y G) : ∃ F K, Responses V S Y F K G := by
  have ht : Capture.Trace.Table S (tests V c.X S) (ZFSet.prod ZFSet.omega Y) G :=
    ⟨hg.test, fun _ hz _ hi _ hy he ↦ ZFSet.pair_mem_prod.mpr
      ⟨hi, hg.target _ hz _ hi _ hy he⟩⟩
  obtain ⟨F, hf, he⟩ := h.streams hy (fun _ ha ↦ ha) ht hg.total
  obtain ⟨K, hk, hc, hs, hK⟩ := stream_lists (c := c) h hy hyc hf
  exact ⟨F, K, hf.mem, hk, hc, fun _ hl ↦ hs _ hl, fun _ ht ↦ hK _ ht,
    fun _ ht ↦ ((mem_funsIn omega_mem hy).mp (apply_mem_codomain hf.func ht)).2,
    fun _ ht _ hi ↦ ((he _ ht _ hi _).mpr rfl).2⟩

/-- At place `n` we include positions after up to `n+1` answers
starting from position `n`. -/
def span (D : ZFSet.{u}) (n : ℕ) := room D (n + (n + 1))

theorem span_test (f : Frame V S X B) (hs : Stored V S B) (h : Contours V L D) :
    ∃ H, Binary S B H ∧ ∀ n i, H (zfNat n) i ↔ i ∈ span D n := by
  have hp : Nat.Primrec (fun n ↦ n + (n + 1)) :=
    Primrec.nat_iff.mp (Primrec.nat_add.comp .id (Primrec.nat_iff.mpr .succ))
  obtain ⟨g, hg⟩ := CreatureQSet.exists_width_of_primrec (V := V) hp
  have hgv := hg.mem
  have hd := h.mem
  have hr : Definable2 V fun n i ↦ i ∈ apply D (apply g n) := by zfdef [def_app, app_mem]
  refine ⟨_, Core.binary f hs hr, fun n i ↦ ?_⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hg.func) (hg.val n)]
  exact ⟨fun h ↦ h.2.2, fun hi ↦ ⟨(Core.domain f).nat (zfNat_mem_omega _),
    (Core.domain f).nat (h.nat hi), hi⟩⟩

end Origin

end TopologyByExample.Forcing.CaptureSmall
