/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Guard
public import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.CreatureQSet.Thin
import Mathlib.Order.Filter.Finite

/-!
# A countable sequence of prescriptions

At cutoff `n` impose the first `n` prescriptions in an enumeration of the
closed ordinal. Any finite set of further requirements reduces eventually to
a fixed finite set of columns avoiding the selected exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter CreatureQSet

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {L x Y e H N a ξ δ f n : ZFSet.{u}} {K : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Input of the selection at the three given natural numbers. -/
def key (z : ZFSet.{u}) (n q d : ℕ) : ZFSet.{u} :=
  args z (zfNat n) (zfNat q) (zfNat d)

/-- A list of finite prescriptions and a uniform exceptional bound for extending them. -/
structure Schedule (V : Set ZFSet.{u}) [TransitiveModel V] (S B N L x Y e H : ZFSet.{u})
    (K : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The constraints are measurable. -/
  test : Binary S B K
  /-- Each cutoff asks for only finitely many signs. -/
  finite : ∀ n ∈ ZFSet.omega, ∃ a, Small (aleph1In V) a ∧ ∀ l, K n l ↔ fixed L x Y a n l
  /-- The remaining columns are eventually free for any fixed additional request. -/
  extend : ∀ b, Small (aleph1In V) b → ∃ c, Small (aleph1In V) c ∧ ∀ᶠ n in atTop,
    (∀ l, K (zfNat n) l → Mask L x Y c l → Mask L x Y b l) ∧
    ∀ r ∈ S, ∀ s ∈ S, ∀ q d, ∀ᶠ j in atTop, ∀ u : Ticket q j,
      chosen S N L e H K (key (ZFSet.pair r s) n q d) (zfNat j) u.encode →
        ∀ α ∈ c, column x α j ∉ u.exc

/-- The part of a countable ordinal enumerated before the cutoff. -/
def segment (δ f n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun α ↦ ∃ i ∈ n, ZFSet.pair i α ∈ f) δ

theorem segment_small (hf : ZFSet.IsFunc ZFSet.omega δ f) (hn : n ∈ ZFSet.omega) :
    Small δ (segment δ f n) := by
  refine ⟨((finite_of_mem_omega hn).image (apply f)).subset ?_, ZFSet.sep_subset⟩
  intro α hα
  obtain ⟨_, i, hi, he⟩ := ZFSet.mem_sep.mp hα
  exact ⟨i, hi, apply_eq_of_mem (isFunction_of_isFunc hf) he⟩

/-- The mask determined by the cutoff. -/
def scheduled (L x Y δ f n l : ZFSet.{u}) : Prop :=
  n ∈ ZFSet.omega ∧ fixed L x Y (segment δ f n) n l

namespace Data

variable (h : Data V L x Y)

include h in
theorem schedule_test (F : Frame V S X B) (hs : Stored V S B) (hδ : δ ∈ V) (hf : f ∈ V) :
    Binary S B (scheduled L x Y δ f) := by
  have hω := omega_mem (M := V)
  let R (n l : ZFSet.{u}) := ∀ α ∈ δ, (∃ i ∈ n, ZFSet.pair i α ∈ f) → Right L x Y α l
  have he (n l) : R n l ↔ Mask L x Y (segment δ f n) l := by
    constructor
    · intro hr α hα
      obtain ⟨hα, he⟩ := ZFSet.mem_sep.mp hα
      exact hr α hα he
    exact fun hr α hα he ↦ hr α (ZFSet.mem_sep.mpr ⟨hα, he⟩)
  have hd : Definable2 V R := by
    have hL := h.letters.mem
    have hx := h.family.mem
    have hY := h.target
    have hp := pool_mem hω
    unfold R Right
    zfdef
  have hg := hs.pairs F.alg (pairSep_mem hd hω hω) Filling.pairSep_subset
  refine Read.of_iff F.alg.toDomain (binary_row F.alg hg) fun ρ _ ↦ ?_
  rw [row, pair_mem_pairSep, scheduled, fixed, he]

include h in
/-- Select the extra prescriptions required for all finite patterns. -/
theorem schedule (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) (hn : N ∈ V) (hi : IsInjection (core F) ZFSet.omega N)
    (he : e ∈ B) (hh : H ∈ B) :
    ∃ K, Schedule V S B N L x Y e H K := by
  obtain ⟨δ, hδ, h₀, hd⟩ := h.guards_closed hmv F hs hl hn hi he hh
  obtain ⟨f, hf, hff, hfi, _, honto⟩ := exists_enumeration hδ h₀
  have htest := h.schedule_test F hs (trans aleph1In_mem hδ) hf
  have hfix (n) (hn : n ∈ ZFSet.omega) (l) :
      scheduled L x Y δ f n l ↔ fixed L x Y (segment δ f n) n l := and_iff_right hn
  refine ⟨_, htest, fun n hm ↦ ?_, fun b hb ↦ ?_⟩
  · have hsub := segment_small hff hm
    exact ⟨_, ⟨hsub.1, fun _ hx ↦ isOrdinal_aleph1In.isTransitive _ hδ (hsub.2 hx)⟩,
      hfix n hm⟩
  let c := ZFSet.sep (fun α ↦ α ∉ δ) b
  have hc : Small (aleph1In V) c := hb.sep _
  have hcover : ∀ᶠ n in atTop, ∀ α ∈ b, α ∈ δ → α ∈ segment δ f (zfNat n) := by
    refine hb.1.eventually_all.mpr fun α _ ↦ ?_
    by_cases hα : α ∈ δ
    · obtain ⟨i, rfl⟩ := honto α hα
      exact (eventually_gt_atTop i).mono fun n hn _ ↦
        ZFSet.mem_sep.mpr ⟨hα, _, zfNat_mem_iff.mpr hn, hfi i⟩
    exact .of_forall fun _ hm ↦ (hα hm).elim
  refine ⟨c, hc, hcover.mono fun n hm ↦ ?_⟩
  have hω := zfNat_mem_omega.{u} n
  obtain ⟨ξ, hξ, hg⟩ := hd _ (segment_small hff hω)
  constructor
  · intro l hl ht α hα
    by_cases ha : α ∈ δ
    · exact hl.2.2 α (hm α hα ha)
    exact ht α (ZFSet.mem_sep.mpr ⟨hα, ha⟩)
  intro r hr s hs' q d
  have hy := args_mem F.alg.toDomain (F.alg.pair hr hs') hω
    (zfNat_mem_omega q) (zfNat_mem_omega d)
  have hc' : ∀ᶠ j in atTop, ∀ α ∈ c, ∀ u : Ticket q j,
      chosen S N L e H (fixed L x Y (segment δ f (zfNat n)))
        (key (ZFSet.pair r s) n q d) (zfNat j) u.encode → column x α j ∉ u.exc := by
    refine hc.1.eventually_all.mpr fun α hα ↦ ?_
    have ha := hc.2 hα
    have hξα := late_index hδ hξ ha (ZFSet.mem_sep.mp hα).2
    exact (hg.avoid F.alg.toDomain h ha hξα hy).mono fun _ h ↦ h q
  exact hc'.mono fun _ hh u hu α hα ↦ hh α hα u
    ((chosen_congr hr hs' hω (zfNat_mem_omega _) (zfNat_mem_omega _) (hfix _ hω)).mp hu)

end Data

end TopologyByExample.Forcing.CaptureSmall
