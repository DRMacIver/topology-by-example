/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Pages

/-!
# A cluster point for a sequence of singleton fibres

Choose a branch whose distinct projected points miss both the previous splitting
projections and every higher active exclusion. Their unique lifts have a cluster
point. Activate the point test relative to that particular lift.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b H R Q P Z M N C s : ZFSet.{u}}

/-- The points in the countably indexed sequence on the first page. -/
def samples (H b P : ZFSet.{u}) :=
  ZFSet.sep (fun d ↦ ∃ n ∈ ZFSet.omega, d = row b P ∅ n) (apply H b)

/-- Request whole b-fibres near all later lifts of the selected point s of level a. -/
def sampleRequest (V : Set ZFSet.{u}) [TransitiveModel V] (H a b P s : ZFSet.{u}) :=
  pack b a {s} (constant V {samples H b P})

/-- The second kind of tree instruction. -/
def Traced (V : Set ZFSet.{u}) [TransitiveModel V] (H a b C N : ZFSet.{u}) : Prop :=
  ∃ Z ∈ V, IsCountableIn V Z ∧ ((∃ r ∈ paths V C, Avoids H b (output b C r) Z) →
    ∃ r ∈ paths V C, ∃ s ∈ apply H a, sampleRequest V H a b (output b C r) s ∈ N)

theorem samples_mem (hh : H ∈ V) (hb : b ∈ V) (hp : P ∈ V) : samples H b P ∈ V :=
  sep_mem_of_definable (by zfdef) (apply_mem hh hb)

theorem sample_mem (hh : H ∈ V) (ha : a ∈ V) (hb : b ∈ V) (hp : P ∈ V) (hs : s ∈ V) :
    sampleRequest V H a b P s ∈ V :=
  pack_mem hb ha (singleton_mem hs) (constant_mem (singleton_mem (samples_mem hh hb hp)))

theorem sample_block {n : ZFSet.{u}} (hf : Frame V a H) (hb : b ∈ insert a a)
    (hp : P ∈ V) (hn : n ∈ ZFSet.omega) :
    block (focus (sampleRequest V H a b P s) s) n = {samples H b P} := by
  rw [block, book_focus, sampleRequest, book_pack, constant_apply hn]
  exact singleton_power levels_mem
    (hf.bound hb (samples_mem hf.mem (hf.at_mem hb) hp) ZFSet.sep_subset)

private theorem late_not_sample (h : Avoids H b P Z) (x : ZFSet.{u}) :
    Late (fun n ↦ row b P ∅ n ≠ x) := by
  by_cases he : ∃ n ∈ ZFSet.omega, row b P ∅ n = x
  · obtain ⟨n, hn, rfl⟩ := he
    exact (late_ne n).mono fun _ hm hne eq ↦ hne (h.2 _ hm n hn eq)
  exact .of_all fun _ hn eq ↦ he ⟨_, hn, eq⟩

private theorem sample_cluster (h : Working V a H Q R) (hb : b ∈ insert a a)
    (hp : P ∈ V) (hs : Avoids H b P (forked H a b ∪ exclusion V b R)) :
    ∃ s ∈ apply H a, Fresh V a H R (sampleRequest V H a b P s) := by
  have hf := h.frame
  have hm := hf.at_mem hb
  have hl := hf.below hb
  obtain ⟨f, hfm, hfn, he⟩ := exists_selector_of_definable omega_mem hf.km
    (P := fun n y ↦ y ∩ b = row b P ∅ n) (by zfdef)
    (fun n hn ↦ hf.project hb (hs.1 _ hn).1)
  obtain ⟨s, hx, hcl⟩ := hf.top.cluster hf.am hf.km hfm hfn
  refine ⟨s, hx, ?_, fun z hz n hn F hF C hC ht ↦ ?_⟩
  · simp only [Form, sampleRequest, low_pack, high_pack, pin_pack, book_pack]
    refine ⟨trivial, series_subset V _, hb, last a, hl, fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hx,
      .inr fun x hx y hy ↦ ?_⟩
    exact (ZFSet.mem_singleton.mp hx).trans (ZFSet.mem_singleton.mp hy).symm
  rw [sampleRequest, pin_pack, ZFSet.mem_singleton] at hz
  subst z
  rw [sample_block hf hb hp hn]
  simp only [sampleRequest, low_focus, high_focus, pin_focus, centre_focus, low_pack, high_pack]
    at ht ⊢
  refine ⟨_, ZFSet.mem_singleton.mpr rfl, hf.visible hb ZFSet.sep_subset, fun U hu B hB ↦ ?_⟩
  obtain ⟨x, hxa, hxe, hh⟩ := ht U hu
  rw [cut_self (hf.top_sub hxa)] at hxe
  subst x
  have hU := subset_of_mem_finSubsetsIn (basic_mem hf.am) hC hu
  have ht' := late_fin (pool_finite hm hB) (p := fun d m ↦ row b P ∅ m ≠ d)
    fun d _ ↦ late_not_sample hs d
  obtain ⟨i, hi, hi'⟩ := ht'.and (late_not_sample hs (s ∩ b))
  obtain ⟨m, hmo, hlt, hhit⟩ := hcl U hU hh _ hi
  obtain ⟨h₁, h₂⟩ := hi' m hmo (omega_subset hmo hlt)
  obtain ⟨hd, hnot⟩ := hs.1 m hmo
  have he' := he m hmo
  refine ⟨_, ZFSet.mem_sep.mpr ⟨hd, m, hmo, rfl⟩, h₂, fun h ↦ h₁ _ h rfl, ?_, ?_⟩
  · apply free_of_not_mem (V := V)
    · rw [low_focus, low_pack]
      exact (hf.closed b hb).1 hd
    rw [low_focus, low_pack]
    exact fun h' ↦ hnot (ZFSet.mem_union.mpr (.inr
      (exclusion_mono (subset_of_mem_finSubsetsIn h.act.mem hF) h')))
  intro y hy hy'
  by_cases heq : apply f m = y
  · exact heq ▸ hhit
  exact (hnot (ZFSet.mem_union.mpr (.inl (mem_forked.mpr
    ⟨hd, _, apply_mem_codomain hfn hmo, y, hy, he', hy', heq⟩)))).elim

theorem log_trace (h : Working V a H Q R) (hb : b ∈ insert a a) (hc : C ∈ V) :
    ∃ N, Addition V a H R N ∧ Traced V H a b C N := by
  have hf := h.frame
  have hm := hf.at_mem hb
  let Z := forked H a b ∪ exclusion V b R
  have hz := union_mem (forked_mem hf.mem hf.am hm) (exclusion_mem hm h.act.mem)
  have hzc := isCountableIn_union (forked_mem hf.mem hf.am hm) (exclusion_mem hm h.act.mem)
    (hf.forks _ hb) (exclusion_count hm h.act.mem h.act.count h.act.sound)
  by_cases he : ∃ r ∈ paths V C, Avoids H b (output b C r) Z
  · obtain ⟨r, hr, hs⟩ := he
    have hp := output_mem hm hc (trans (paths_mem hc) hr)
    obtain ⟨s, hx, ht⟩ := sample_cluster h hb hp hs
    exact ⟨_, .one (sample_mem hf.mem hf.am hm hp (trans hf.km hx)) ht, Z, hz, hzc,
      fun _ ↦ ⟨r, hr, s, hx, ZFSet.mem_singleton.mpr rfl⟩⟩
  exact ⟨∅, .empty, Z, hz, hzc, fun h ↦ (he h).elim⟩

theorem Traced.mono (h : Traced V H a b C N) (hs : N ⊆ M) : Traced V H a b C M := by
  obtain ⟨Z, hz, hc, ht⟩ := h
  refine ⟨Z, hz, hc, fun h ↦ ?_⟩
  obtain ⟨r, hr, s, hx, hh⟩ := ht h
  exact ⟨r, hr, s, hx, hs hh⟩

end TopologyByExample.Forcing.SplittingLimit.Build
