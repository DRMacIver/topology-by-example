/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Guesses
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A diamond list of frozen sets

An entry at a countable ordinal only decodes points which have reached their
terminal state by that ordinal. To follow a branch we take a correct guess
closed under bounds for both the codes and the heights of witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c d g x D : ZFSet.{u}}

/-- All paths are countable, since they are bounded in height. -/
theorem Path.countable (hx : Path V x) : IsCountableIn V x := by
  obtain ⟨a, ha, hd⟩ := hx.bounded
  have hm := trans aleph1In_mem ha
  refine isCountableIn_of_subset hx.mem (prod_mem hm labels_mem) ?_
    (isCountableIn_prod hm labels_mem (isCountableIn_of_mem_aleph1In ha) countable_labels)
  intro z hz
  obtain ⟨b, i, rfl⟩ := hx.fn.1 z hz
  exact ZFSet.pair_mem_prod.mpr
    ⟨hd (mem_dom.mpr ⟨_, hz⟩), (ZFSet.pair_mem_prod.mp (hx.sub hz)).2⟩

/-- Under CH the paths can be numbered by countable ordinals. -/
theorem paths_injection (hCH : CHIn V) : HasInjectionIn V (paths V) (aleph1In V) := by
  have hL : labels ⊆ aleph1In V := by
    intro i hi
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    exacts [omega_mem_aleph1In, omega_subset_aleph1In hi]
  have hM : HasInjectionIn V (marks V) (aleph1In V) :=
    hasInjectionIn_prod_of_bounds aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
      aleph1In_mem labels_mem (hasInjectionIn_refl aleph1In_mem)
      (hasInjectionIn_of_subset labels_mem hL)
  refine hasInjectionIn_trans paths_mem (cntSubsetsIn_mem marks_mem) aleph1In_mem
    (hasInjectionIn_of_subset paths_mem ?_) (oca_ch_cntSubsets_inj hCH marks_mem hM)
  intro x hx
  have h := mem_paths.mp hx
  exact (mem_cntSubsetsIn marks_mem).mpr ⟨h.mem, h.sub, h.countable⟩

private theorem decode (hc : c ∈ V) (hi : IsInjection (ends V) (aleph1In V) c)
    (hd : d ∈ V) (hs : ∀ a ∈ aleph1In V, apply d a ⊆ a) :
    ∃ g ∈ V, ZFSet.IsFunc (aleph1In V) (cntSubsetsIn V (ends V)) g ∧
      ∀ a ∈ aleph1In V, ∀ x, x ∈ apply g a ↔
        x ∈ ends V ∧ dom x ⊆ a ∧ apply c x ∈ apply d a := by
  have hX := ends_mem (V := V)
  have hp : Definable2 V fun a L ↦
      ∀ x ∈ ends V, x ∈ L ↔ dom x ⊆ a ∧ apply c x ∈ apply d a := by zfdef
  obtain ⟨g, hg, hf, he⟩ := exists_selector_of_definable aleph1In_mem
      (cntSubsetsIn_mem hX) hp fun a ha ↦ by
    have hm := trans aleph1In_mem ha
    let L := ZFSet.sep (fun x ↦ dom x ⊆ a ∧ apply c x ∈ apply d a) (ends V)
    have hL : L ∈ V := sep_mem_of_definable (by zfdef) hX
    refine ⟨L, (mem_cntSubsetsIn hX).mpr ⟨hL, fun _ h ↦ (ZFSet.mem_sep.mp h).1, ?_⟩,
      fun x hx ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hx, h⟩⟩⟩
    refine isCountableIn_of_hasInjectionIn hL hm ?_ (isCountableIn_of_mem_aleph1In ha)
    refine hasInjectionIn_of_selector (P := fun x i ↦ i = apply c x) hL hm (by zfdef)
      (fun x hx ↦ ⟨_, hs a ha (ZFSet.mem_sep.mp hx).2.2, rfl⟩) ?_
    exact fun x hx y hy i _ ex ey ↦ hi.apply_inj (ZFSet.mem_sep.mp hx).1
      (ZFSet.mem_sep.mp hy).1 (ex.symm.trans ey)
  refine ⟨g, hg, hf, fun a ha x ↦ ?_⟩
  have hsub := ((mem_cntSubsetsIn hX).mp (apply_mem_codomain hf ha)).2.1
  exact ⟨fun hx ↦ ⟨hsub hx, (he a ha x (hsub hx)).mp hx⟩,
    fun h ↦ (he a ha x h.1).mpr h.2⟩

/-- What a correct guess says about membership in the decoded set. -/
private def Traces (V : Set ZFSet.{u}) [TransitiveModel V] (c g : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, D ⊆ ends V → ∃ S, IsStationaryIn V S ∧ ∀ a ∈ S, ∀ x,
    x ∈ apply g a ↔ x ∈ D ∧ dom x ⊆ a ∧ apply c x ∈ a

private theorem traces_of_decode (hc : c ∈ V) (hi : IsInjection (ends V) (aleph1In V) c)
    (hd : ∀ A ∈ powersetIn V (aleph1In V),
      IsStationaryIn V (ZFSet.sep (fun a ↦ apply d a = A ∩ a) (aleph1In V)))
    (he : ∀ a ∈ aleph1In V, ∀ x, x ∈ apply g a ↔
      x ∈ ends V ∧ dom x ⊆ a ∧ apply c x ∈ apply d a) : Traces V c g := by
  intro D hD hsub
  let A := ZFSet.sep (fun i ↦ ∃ x ∈ D, apply c x = i) (aleph1In V)
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) aleph1In_mem
  refine ⟨_, hd A ((mem_powersetIn aleph1In_mem).mpr
    ⟨hA, fun _ h ↦ (ZFSet.mem_sep.mp h).1⟩), fun a ha x ↦ ?_⟩
  obtain ⟨ha', e⟩ := ZFSet.mem_sep.mp ha
  rw [he a ha', e, ZFSet.mem_inter]
  constructor
  · rintro ⟨hx, hx', hA', hi'⟩
    obtain ⟨y, hy, ey⟩ := (ZFSet.mem_sep.mp hA').2
    exact ⟨hi.apply_inj (hsub hy) hx ey ▸ hy, hx', hi'⟩
  · rintro ⟨hx, hx', hi'⟩
    exact ⟨hsub hx, hx', ZFSet.mem_sep.mpr
      ⟨apply_mem_codomain hi.1 (hsub hx), x, hx, rfl⟩, hi'⟩

private theorem bound_code (hi : IsInjection (ends V) (aleph1In V) c) (hx : x ∈ ends V) :
    ∃ b ∈ aleph1In V, dom x ⊆ b ∧ apply c x ∈ b := by
  obtain ⟨a, ha, hxa⟩ := (mem_ends.mp hx).1.bounded
  obtain ⟨b, hb, hab, hxb⟩ := exists_mem_aleph1In_above ha (apply_mem_codomain hi.1 hx)
  exact ⟨b, hb, fun _ h ↦ (isOrdinal_aleph1In.mem hb).mem_trans (hxa h) hab, hxb⟩

private theorem Traces.lists (ht : Traces V c g) (hc : c ∈ V)
    (hi : IsInjection (ends V) (aleph1In V) c) (hD : D ∈ V) (hs : D ⊆ ends V)
    (hDc : IsCountableIn V D) : ∃ a ∈ aleph1In V, apply g a = D := by
  obtain ⟨S, hS, hguess⟩ := ht D hD hs
  obtain ⟨b, hb, hbd⟩ := exists_countable_bound hD hDc
    (R := fun x a ↦ dom x ⊆ a ∧ apply c x ∈ a) (by zfdef) fun _ hx ↦ bound_code hi (hs hx)
  obtain ⟨hm, hC⟩ := isClubIn_above hb
  obtain ⟨a, ha, ha'⟩ := hS.2 _ hm hC
  refine ⟨a, hS.1 ha, ZFSet.ext fun x ↦ ⟨fun hx ↦ ((hguess a ha x).mp hx).1, fun hx ↦ ?_⟩⟩
  obtain ⟨t, ht, hxt, hi'⟩ := hbd x hx
  have ho := isOrdinal_aleph1In.mem (hS.1 ha)
  have hta := ho.mem_trans ht (ZFSet.mem_sep.mp ha').2
  exact (hguess a ha x).mpr
    ⟨hx, fun _ h ↦ ho.mem_trans (hxt h) hta, ho.mem_trans hi' hta⟩

private theorem Traces.follows (ht : Traces V c g) (hc : c ∈ V)
    (hi : IsInjection (ends V) (aleph1In V) c) (hD : D ∈ V) (hs : D ⊆ ends V)
    {p : ZFSet.{u}} (hp : p ∈ branches V)
    (h : ∀ b ∈ aleph1In V, ∃ x ∈ D, restrict x b = restrict p b) :
    ∃ a ∈ aleph1In V, IsLimitOrdinal a ∧ apply g a ⊆ D ∧
      ∀ b ∈ a, ∃ x ∈ apply g a, restrict x b = restrict p b := by
  obtain ⟨S, hS, hguess⟩ := ht D hD hs
  have hm := trans branches_mem hp
  have hr : Definable2 V fun b t ↦
      ∃ x ∈ D, restrict x b = restrict p b ∧ dom x ⊆ t ∧ apply c x ∈ t := by zfdef
  obtain ⟨C, hC, hcl, hbd⟩ := exists_club_closed hr fun b hb ↦ by
    obtain ⟨x, hx, e⟩ := h b hb
    obtain ⟨t, ht, he⟩ := bound_code hi (hs hx)
    exact ⟨t, ht, x, hx, e, he⟩
  obtain ⟨a, ha, ha'⟩ := hS.2 C hC hcl
  obtain ⟨h0, hlim⟩ := hbd a ha'
  have ho := isOrdinal_aleph1In.mem (hS.1 ha)
  refine ⟨a, hS.1 ha, isLimitOrdinal_of_unbounded ho
    (fun e ↦ ZFSet.notMem_empty _ (e ▸ h0)) ?_, fun x hx ↦ ((hguess a ha x).mp hx).1, ?_⟩
  · intro b hb
    obtain ⟨u, hu, hbu, -⟩ := hlim b hb
    exact ⟨u, hu, hbu⟩
  intro b hb
  obtain ⟨u, hu, -, t, ht, x, hx, e, hd, hi'⟩ := hlim b hb
  have hta := ho.mem_trans ht hu
  exact ⟨x, (hguess a ha x).mpr
    ⟨hx, fun _ h ↦ ho.mem_trans (hd h) hta, ho.mem_trans hi' hta⟩, e⟩

/-- Diamond supplies all countable sets of ends and also initial parts of
arbitrary sets of ends following a particular branch. -/
theorem exists_guesses (h : DiamondIn V) (hCH : CHIn V) : ∃ g, Guesses V g := by
  obtain ⟨c, hc, hi⟩ := hasInjectionIn_trans ends_mem paths_mem aleph1In_mem
    (hasInjectionIn_of_subset ends_mem fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1) (paths_injection hCH)
  obtain ⟨d, hd, -, hs, hguess⟩ := h
  obtain ⟨g, hg, hf, he⟩ := decode hc hi hd hs
  have ht := traces_of_decode hc hi hguess he
  exact ⟨g, hg, hf, fun a ha x hx ↦ ((he a ha x).mp hx).2.1,
    fun _ ↦ ht.lists hc hi, fun _ hD hsub _ ↦ ht.follows hc hi hD hsub⟩

end TopologyByExample.Forcing.Tracked
