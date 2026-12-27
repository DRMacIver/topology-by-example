/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Bridge
import TopologyByExample.OpenProblems.Resolved.Separators
import Mathlib.Tactic

/-!
# Neighbourhoods in the space of bridges

A point of an end has small neighbourhoods which correspond to small open subsets of `S`. The
frontier of such a neighbourhood consists of a part of the end over the frontier of the open set
and of a zero-dimensional set. The other points have neighbourhoods with zero-dimensional
frontiers.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.Bridge

open ClosedUnions

variable {S ι : Type} [TopologicalSpace S] [TopologicalSpace ι] {C : ι → Set S}

omit [TopologicalSpace S] [TopologicalSpace ι] in
theorem nr_none (w : Pre C) : Nr none w := fun c hc ↦ (Option.some_ne_none c hc.symm).elim

omit [TopologicalSpace S] [TopologicalSpace ι] in
theorem nr_some {c : ι} {w : Pre C} : Nr (some c) w ↔ arm w = c :=
  ⟨fun h ↦ h c rfl, fun h _ hc ↦ h.trans (Option.some_injective _ hc)⟩

omit [TopologicalSpace S] [TopologicalSpace ι] in
/-- A point near an end is a point of this end, or it does not belong to an end. -/
theorem tau_of_ds {o : Option ι} {w : Pre C} (h1 : ds o w ≠ 1) (h0 : ds o w ≠ 0) :
    tau w ≠ 0 ∧ tau w ≠ 1 := by
  cases o with
  | none => exact ⟨h0, h1⟩
  | some c =>
    exact ⟨fun h ↦ h1 (by simp [ds, h]), fun h ↦ h0 (by simp [ds, h])⟩

omit [TopologicalSpace ι] in
theorem eq_of_mk_eq {x y : Pre C} (h : mk x = mk y) (h0 : tau x ≠ 0) (h1 : tau x ≠ 1) : x = y :=
  (mk_eq.1 h).resolve_right fun h2 ↦ h2.2.elim (fun h3 ↦ h0 h3.1) fun h3 ↦ h1 h3.2.1

/-- The points of time `0` or `1`. -/
def IsEnd (t : Br C) : Prop := tm t = 0 ∨ tm t = 1

omit [TopologicalSpace ι] in
theorem isEnd_iff {t : Br C} : IsEnd t ↔ ∃ o, t ∈ eo o := exists_eo.symm

variable [CompactSpace S] [T2Space S] [DiscreteTopology ι] [Finite ι]

/-- Neighbourhoods of a point of an end. -/
theorem exists_nhds_end (o : Option ι) (y : S) {O' : Set (Br C)} (hO' : IsOpen O')
    (h : ∀ t ∈ eo o, sg t = y → t ∈ O') : ∃ O₁ : Set S, IsOpen O₁ ∧ y ∈ O₁ ∧
      ∀ O : Set S, IsOpen O → closure O ⊆ O₁ → ∃ G L : Set (Br C), IsOpen G ∧ G ⊆ O' ∧
        (∀ t, IsEnd t → (t ∈ G ↔ t ∈ eo o ∧ sg t ∈ O)) ∧ IsClosed L ∧ Cut 1 L ∧
        (∀ t ∈ L, ¬IsEnd t) ∧ closure G ⊆ G ∪ (eo o ∩ sg ⁻¹' (closure O \ O) ∪ L) := by
  let A : Set (Pre C) := {w | Nr o w} ∩ (mk ⁻¹' O')ᶜ
  have hA : IsClosed A := (isClopen_nr o).1.inter (hO'.preimage continuous_mk).isClosed_compl
  let f : Pre C → I × S := fun w ↦ (ds o w, rho w)
  have hf : Continuous f := (continuous_ds o).prodMk continuous_rho
  have h1 : (0, y) ∉ f '' A := by
    rintro ⟨w, ⟨hw, hw'⟩, hwy⟩
    have h2 := Prod.ext_iff.1 hwy
    exact hw' (h _ (mk_mem_eo.2 ⟨hw, h2.1⟩) h2.2)
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1
    ((hA.isCompact.image hf).isClosed.isOpen_compl.mem_nhds h1)
  obtain ⟨ε, hε0, hε1, hεu⟩ : ∃ ε : I, 0 < ε ∧ ε < 1 ∧ Icc 0 ε ⊆ u := by
    obtain ⟨a, b, h2, h3, h4⟩ := exists_Icc_mem_subset_of_mem_nhds hu
    have h5 : (𝓝[>] (0 : I)).NeBot := nhdsGT_neBot_of_exists_gt ⟨1, zero_lt_one⟩
    obtain ⟨x, ⟨hx, hx1⟩, hx0⟩ := Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem
      (nhdsWithin_le_nhds (s := Ioi (0 : I)) h3) (nhdsWithin_le_nhds (Iio_mem_nhds zero_lt_one)))
        self_mem_nhdsWithin)
    exact ⟨x, hx0, hx1, fun z hz ↦ h4 ⟨h2.1.trans hz.1, hz.2.trans hx.2⟩⟩
  refine ⟨interior v, isOpen_interior, mem_interior_iff_mem_nhds.2 hv, fun O hO hOv ↦ ?_⟩
  have hsm {w : Pre C} (hw : Nr o w) (hw' : ds o w ≤ ε) (hwO : O ∈ w.val.2.2) : mk w ∈ O' := by
    by_contra h2
    exact huv (show (ds o w, rho w) ∈ u ×ˢ v from ⟨hεu ⟨bot_le, hw'⟩,
      interior_subset (hOv (rho_mem_closure hwO))⟩) ⟨w, ⟨hw, h2⟩, rfl⟩
  let B : Set (Pre C) := {w | Nr o w ∧ ds o w < ε ∧ O ∈ w.val.2.2 ∧ (ds o w = 0 → rho w ∈ O)}
  have hBo : IsOpen B := by
    have h2 : IsOpen ({w : Pre C | ds o w = 0} ∩ (rho ⁻¹' O)ᶜ)ᶜ :=
      ((isClosed_eq (continuous_ds o) continuous_const).inter
        (hO.preimage continuous_rho).isClosed_compl).isOpen_compl
    have h3 : B = {w | Nr o w} ∩ ({w | ds o w < ε} ∩ ({w | O ∈ w.val.2.2} ∩
        ({w | ds o w = 0} ∩ (rho ⁻¹' O)ᶜ)ᶜ)) := by
      ext w
      refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      exact ⟨fun h3 h4 ↦ h4.2 (h3 h4.1), fun h3 h4 ↦ not_not.1 fun h5 ↦ h3 ⟨h4, h5⟩⟩
    rw [h3]
    exact (isClopen_nr o).2.inter ((isOpen_lt (continuous_ds o) continuous_const).inter
      ((isClopen_mem O).2.inter h2))
  have hBs : ∀ x ∈ B, ∀ y, mk x = mk y → y ∈ B := by
    rintro x ⟨h2, h3, h4, h5⟩ z hz
    by_cases h0 : ds o x = 0
    · obtain ⟨h6, h7⟩ := ds_zero_saturated h2 h0 hz
      have h8 : rho z = rho x := congrArg sg hz.symm
      have h9 : rho z ∈ O := h8 ▸ h5 h0
      exact ⟨h6, h7 ▸ hε0, mem_of_rho hO h9, fun _ ↦ h9⟩
    · obtain ⟨h6, h7⟩ := tau_of_ds (h3.trans hε1).ne h0
      exact eq_of_mk_eq hz h6 h7 ▸ ⟨h2, h3, h4, h5⟩
  let N : ι → Set I := fun c ↦ {τ | (∀ c', o = some c' → c = c') ∧ o.elim τ (fun _ ↦ σ τ) = ε}
  have hds : Continuous fun τ : I ↦ o.elim τ (fun _ ↦ σ τ) := by
    cases o
    · exact continuous_id
    · exact continuous_symm
  have hinj : Function.Injective fun τ : I ↦ o.elim τ (fun _ ↦ σ τ) := by
    cases o
    · exact Function.injective_id
    · exact symm_bijective.injective
  have hN (c) : (N c).Subsingleton := fun x hx x' hx' ↦ hinj (hx.2.trans hx'.2.symm)
  have hN0 (c) : (0 : I) ∉ N c := by
    rintro ⟨-, h2⟩
    cases o with
    | none => exact hε0.ne h2
    | some c' => exact hε1.ne (h2.symm.trans symm_zero)
  have hN1 (c) : (1 : I) ∉ N c := by
    rintro ⟨-, h2⟩
    cases o with
    | none => exact hε1.ne h2.symm
    | some c' => exact hε0.ne (symm_one.symm.trans h2)
  obtain ⟨hL, hL1⟩ := cut_one_times (C := C) (fun c ↦ (hN c).isClosed)
    (fun c ↦ fun t ht _ ↦ (hN c).anti ht) hN0 hN1
  let B' : Set (Pre C) := {w | Nr o w ∧ ds o w ≤ ε ∧ O ∈ w.val.2.2}
  have hB' : IsClosed B' := (isClopen_nr o).1.inter
    ((isClosed_le (continuous_ds o) continuous_const).inter (isClopen_mem O).1)
  refine ⟨mk '' B, _, isOpen_image hBs hBo, ?_, fun t ht ↦ ?_, hL, hL1, ?_, ?_⟩
  · rintro _ ⟨w, hw, rfl⟩
    exact hsm hw.1 hw.2.1.le hw.2.2.1
  · obtain ⟨w, rfl⟩ := surjective_mk t
    rw [mk_mem_image hBs, mk_mem_eo, sg_mk]
    constructor
    · rintro ⟨h2, h3, h4, h5⟩
      have h0 : ds o w = 0 := by
        by_contra h0
        obtain ⟨h6, h7⟩ := tau_of_ds (h3.trans hε1).ne h0
        exact ht.elim h6 h7
      exact ⟨⟨h2, h0⟩, h5 h0⟩
    · rintro ⟨⟨h2, h0⟩, h3⟩
      exact ⟨h2, h0 ▸ hε0, mem_of_rho hO h3, fun _ ↦ h3⟩
  · rintro _ ⟨w, hw, rfl⟩ (h2 | h2)
    · exact hN0 (arm w) ((show tau w = 0 from h2) ▸ (show tau w ∈ N (arm w) from hw))
    · exact hN1 (arm w) ((show tau w = 1 from h2) ▸ (show tau w ∈ N (arm w) from hw))
  · refine (closure_minimal (image_mono (show B ⊆ B' from
      fun w hw ↦ ⟨hw.1, hw.2.1.le, hw.2.2.1⟩))
      (isClosed_image hB')).trans ?_
    rintro _ ⟨w, ⟨h2, h3, h4⟩, rfl⟩
    by_cases h0 : ds o w = 0
    · by_cases h5 : rho w ∈ O
      · exact .inl ⟨w, ⟨h2, h0 ▸ hε0, h4, fun _ ↦ h5⟩, rfl⟩
      · exact .inr (.inl ⟨mk_mem_eo.2 ⟨h2, h0⟩, rho_mem_closure h4, h5⟩)
    · rcases h3.lt_or_eq with h5 | h5
      · exact .inl ⟨w, ⟨h2, h5, h4, fun h6 ↦ (h0 h6).elim⟩, rfl⟩
      · exact .inr (.inr ⟨w, ⟨fun c' hc ↦ h2 c' hc, h5⟩, rfl⟩)

/-- Neighbourhoods of a point which does not belong to an end. -/
theorem exists_nhds_inner {t : Br C} (ht : ¬IsEnd t) {O' : Set (Br C)} (hO' : IsOpen O')
    (h : t ∈ O') : ∃ G : Set (Br C), IsOpen G ∧ t ∈ G ∧ G ⊆ O' ∧ (∀ x ∈ closure G, ¬IsEnd x) ∧
      Cut 1 (closure G \ G) := by
  obtain ⟨w, rfl⟩ := surjective_mk t
  have h0 : tau w ≠ 0 := fun h' ↦ ht (.inl h')
  have h1 : tau w ≠ 1 := fun h' ↦ ht (.inr h')
  obtain ⟨V, hV, hVO⟩ := isOpen_induced_iff.1 (hO'.preimage (continuous_mk (C := C)))
  have hwV : w.val ∈ V := hVO.ge h
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 (hV.mem_nhds hwV)
  obtain ⟨v₁, hv₁, v₂, hv₂, hvv⟩ := mem_nhds_prod_iff.1 hv
  obtain ⟨v₃, hv₃, hv₃o, hwv₃⟩ := mem_nhds_iff.1 hv₂
  obtain ⟨H, hH, hwH, hHv⟩ := exists_isClopen_mem_of_isOpen hv₃o hwv₃
  obtain ⟨a, b, hab, h2, h3⟩ := exists_Icc_mem_subset_of_mem_nhds (Filter.inter_mem hv₁
    (isOpen_compl_singleton.inter isOpen_compl_singleton |>.mem_nhds
      (show tau w ∈ ({0}ᶜ ∩ {1}ᶜ : Set I) from ⟨h0, h1⟩)))
  let B : Set (Pre C) := {w' | arm w' = arm w ∧ tau w' ∈ interior (Icc a b) ∧ w'.val.2.2 ∈ H}
  let B' : Set (Pre C) := {w' | arm w' = arm w ∧ tau w' ∈ Icc a b ∧ w'.val.2.2 ∈ H}
  have hHc : IsClopen {w' : Pre C | w'.val.2.2 ∈ H} := hH.preimage continuous_subtypeVal.snd.snd
  have harm : IsClopen {w' : Pre C | arm w' = arm w} :=
    (isClopen_discrete ({arm w} : Set ι)).preimage continuous_arm
  have hBo : IsOpen B := harm.2.inter ((isOpen_interior.preimage continuous_tau).inter hHc.2)
  have hB' : IsClosed B' := harm.1.inter ((isClosed_Icc.preimage continuous_tau).inter hHc.1)
  have hBB : B ⊆ B' := fun x hx ↦ ⟨hx.1, interior_subset hx.2.1, hx.2.2⟩
  have hne {x : Pre C} (hx : x ∈ B') : tau x ≠ 0 ∧ tau x ≠ 1 := (h3 hx.2.1).2
  have hs : ∀ x ∈ B, ∀ y, mk x = mk y → y ∈ B := fun x hx y hy ↦
    eq_of_mk_eq hy (hne (hBB hx)).1 (hne (hBB hx)).2 ▸ hx
  have hcl : closure (mk '' B) ⊆ mk '' B' := closure_minimal (image_mono hBB) (isClosed_image hB')
  refine ⟨mk '' B, isOpen_image hs hBo, ⟨w, ⟨rfl, mem_interior_iff_mem_nhds.2 h2, hwH⟩, rfl⟩, ?_,
    fun x hx ↦ ?_, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    refine hVO.le (huv (show x.val ∈ u ×ˢ v from ⟨?_, hvv ⟨(h3 (hBB hx).2.1).1, hv₃ (hHv hx.2.2)⟩⟩))
    rw [show x.val.1 = w.val.1 from hx.1]
    exact mem_of_mem_nhds hu
  · obtain ⟨x, hxB, rfl⟩ := hcl hx
    exact fun h' ↦ h'.elim (hne hxB).1 (hne hxB).2
  · let N : ι → Set I := fun _ ↦ Icc a b \ interior (Icc a b)
    have hNc : IsClosed (Icc a b \ interior (Icc a b)) := isClosed_Icc.sdiff isOpen_interior
    have hNt : IsTotallyDisconnected (Icc a b \ interior (Icc a b)) := by
      refine Set.Countable.isTotallyDisconnected (Finite.countable
        ((toFinite ({a, b} : Set I)).subset ?_))
      rintro x ⟨hx, hx'⟩
      by_contra h5
      have h6 : x ≠ a ∧ x ≠ b := by simpa using h5
      exact hx' (mem_interior.2 ⟨Ioo a b, Ioo_subset_Icc_self, isOpen_Ioo,
        lt_of_le_of_ne hx.1 h6.1.symm, lt_of_le_of_ne hx.2 h6.2⟩)
    refine (cut_one_times (C := C) (N := N) (fun _ ↦ hNc) (fun _ ↦ hNt)
      (fun _ h5 ↦ (h3 h5.1).2.1 rfl) (fun _ h5 ↦ (h3 h5.1).2.2 rfl)).2.mono ?_
    rintro x ⟨hx, hx'⟩
    obtain ⟨x, hxB, rfl⟩ := hcl hx
    exact ⟨x, ⟨hxB.2.1, fun h5 ↦ hx' ⟨x, ⟨hxB.1, h5, hxB.2.2⟩, rfl⟩⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.Bridge
