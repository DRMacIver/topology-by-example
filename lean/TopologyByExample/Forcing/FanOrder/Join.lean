/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.FanOrder.Basic

/-!
# Joining pure decisions

If a colour can be forced with the stem at a large set of immediate successors, it can be
forced at the parent. Take the union of all the witnessing trees. A stronger condition can
pass beyond the parent to a node of one witnessing tree. Cutting both trees at this node
gives conditions with equal stem, hence a common extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel
open CreatureQSet (lab lab_mem snoc_mem_model)

namespace System

variable {V : Set ZFSet.{u}} [TransitiveModel V] {s t S T A x : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop} (F : System V)

/-- Conditions satisfying `R` with colour `x` are dense below `S`. -/
def Often (R : ZFSet.{u} → ZFSet.{u} → Prop) (S x : ZFSet.{u}) : Prop :=
  ∀ P ∈ F.poset.P, F.poset.Le P S → ∃ Q ∈ F.poset.P, F.poset.Le Q P ∧ R Q x

/-- Some extension of `T` with stem `t` makes colour `x` dense. -/
def Pure (R : ZFSet.{u} → ZFSet.{u} → Prop) (T t x : ZFSet.{u}) : Prop :=
  ∃ S ∈ F.poset.P, F.poset.Le S T ∧ F.Stem S t ∧ F.Often R S x

/-- Density of a given colour is definable. -/
theorem definable_often (hd : Definable2 V R) : Definable2 V (F.Often R) := by
  have hp := F.poset.P_mem
  unfold Often
  zfdef [hd, definable_le F.poset]

/-- Pure decisions of a definable relation are definable. -/
theorem definable_pure (hd : Definable2 V R) : Definable3 V (F.Pure R) := by
  have hp := F.poset.P_mem
  unfold Pure
  zfdef [F.definable_often hd, F.definable_stem, definable_le F.poset]

variable {F}

/-- Equal stems give compatible conditions. -/
theorem Stem.compat (hs : F.Stem S s) (hS : S ∈ F.poset.P) (ht : F.Stem T s)
    (hT : T ∈ F.poset.P) : F.poset.Compat S T := by
  have h := (hs.inter hS ht hT).1
  exact ⟨_, h, F.le_iff.mpr ⟨h, hS, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩,
    F.le_iff.mpr ⟨h, hT, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩⟩

private theorem child_le {v k : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega)
    (hk : k ∈ ZFSet.omega) (hv : v ∈ finSeqs ZFSet.omega)
    (hc : v ⊆ snoc t k ∨ snoc t k ⊆ v) : v ⊆ t ∨ snoc t k ⊆ v := by
  rcases hc with h | h
  · rcases (subset_snoc_iff hv ht hk).mp h with rfl | h
    · exact .inr fun _ h ↦ h
    exact .inl h
  exact .inr h

private theorem pure_of_cover (hS : S ∈ F.poset.P) (hs : F.Stem S t)
    (hst : F.poset.Le S T)
    (h : ∀ v ∈ S, ¬ v ⊆ t → ∃ U ∈ F.poset.P, F.Often R U x ∧
      ∃ u, F.Stem U u ∧ v ∈ U ∧ u ⊆ v) : F.Pure R T t x := by
  refine ⟨S, hS, hst, hs, fun P hP hPS ↦ ?_⟩
  obtain ⟨hp, p, hsp⟩ := F.mem_poset.mp hP
  have htp := hsp.mono hPS hs
  obtain ⟨l, -, -, hv⟩ := (hsp.laver hp.2.1).2.2 p hsp.1 (fun _ h ↦ h) _ ZFSet.omega_zero
  have hne : ¬ snoc p l ⊆ t := fun h ↦ ZFSet.mem_irrefl (dom p)
    (mem_dom.mpr ⟨l, htp (h (mem_snoc.mpr (.inl rfl)))⟩)
  obtain ⟨U, hU, hu, u, hsu, hvu, huv⟩ := h _ ((F.le_iff.mp hPS).2.2 hv) hne
  obtain ⟨hp', hsp'⟩ := hsp.cone hP hv (subset_snoc _ _)
  obtain ⟨hu', hsu'⟩ := hsu.cone hU hvu huv
  obtain ⟨B, hB, hbp, hbu⟩ := hsp'.compat hp'.mem_left hsu' hu'.mem_left
  obtain ⟨Q, hQ, hqb, hq⟩ := hu B hB (hbu.trans hu')
  exact ⟨Q, hQ, hqb.trans (hbp.trans hp'), hq⟩

/-- Pure decisions of the same colour on a large set of successors combine into a pure
decision with the parent as stem. -/
theorem join (hT : T ∈ F.poset.P) (ht : t ∈ T) (hd : Definable2 V R) (hx : x ∈ V)
    (hA : A ∈ F.fan t) (ha : ∀ k ∈ A, F.Pure R T (snoc t k) x) :
    F.Pure R T t x := by
  have H := (F.mem_poset.mp hT).1
  have ht' := H.2.1 ht
  have hu := F.ultra _ ht'
  obtain ⟨hAv, hAo⟩ := (mem_powersetIn omega_mem).mp (hu.sub hA)
  have hTv := H.1
  have htv := trans hTv ht
  have hp := F.poset.P_mem
  let S := ZFSet.sep (fun v ↦ ∃ k ∈ A, ∃ U ∈ F.poset.P, F.poset.Le U T ∧
    F.Stem U (snoc t k) ∧ F.Often R U x ∧ v ∈ U) T
  have hv : S ∈ V := sep_mem_of_definable (by
    zfdef [F.definable_often hd, F.definable_stem, definable_le F.poset,
      definable_snoc, snoc_mem_model]) hTv
  have sub : S ⊆ T := ZFSet.sep_subset
  have seq : S ⊆ finSeqs ZFSet.omega := fun _ h ↦ H.2.1 (sub h)
  have incl (k) (hk : k ∈ A) (U) (hle : F.poset.Le U T) (hsu : F.Stem U (snoc t k))
      (ho : F.Often R U x) : U ⊆ S := fun _ h ↦ ZFSet.mem_sep.mpr
    ⟨(F.le_iff.mp hle).2.2 h, k, hk, U, hle.mem_left, hle, hsu, ho, h⟩
  have cover (v) (hv : v ∈ S) (hne : ¬ v ⊆ t) :
      ∃ U ∈ F.poset.P, F.Often R U x ∧ ∃ u, F.Stem U u ∧ v ∈ U ∧ u ⊆ v := by
    obtain ⟨k, hk, U, hU, -, hsu, ho, hvu⟩ := (ZFSet.mem_sep.mp hv).2
    exact ⟨_, hU, ho, _, hsu, hvu,
      (child_le ht' (hAo hk) (seq hv) (hsu.2.1 _ hvu)).resolve_left hne⟩
  have large : A ⊆ lab S t := by
    intro k hk
    obtain ⟨U, -, hle, hsu, ho⟩ := ha k hk
    exact ZFSet.mem_sep.mpr ⟨hAo hk, incl _ hk _ hle hsu ho hsu.1⟩
  have closed (v) (hv : v ∈ S) (m) (hm : m ∈ dom v) : restrict v m ∈ S := by
    obtain ⟨k, hk, U, hU, hle, hsu, ho, hvu⟩ := (ZFSet.mem_sep.mp hv).2
    exact incl _ hk _ hle hsu ho ((F.mem_poset.mp hU).1.2.2.1 _ hvu m hm)
  have hstem : F.Stem S t := by
    refine ⟨?_, ?_, ?_⟩
    · obtain ⟨k, -, -, hk⟩ := hu.unbounded _ hA _ ZFSet.omega_zero
      obtain ⟨U, hU, hle, hsu, ho⟩ := ha _ hk
      exact incl _ hk _ hle hsu ho ((F.mem_poset.mp hU).1.prefix_mem hsu.1 ht'
        (subset_snoc t k))
    · intro v hv
      obtain ⟨k, hk, U, -, -, hsu, -, hvu⟩ := (ZFSet.mem_sep.mp hv).2
      exact (child_le ht' (hAo hk) (seq hv) (hsu.2.1 _ hvu)).imp_right
        fun h _ h' ↦ h (subset_snoc t k h')
    · intro v hvs htv
      have hl := lab_mem hv (trans hv hvs)
      by_cases he : v = t
      · subst v
        exact upward hu hA hl ZFSet.sep_subset large
      obtain ⟨k, hk, U, -, hle, hsu, ho, hvu⟩ := (ZFSet.mem_sep.mp hvs).2
      have huv := (child_le ht' (hAo hk) (seq hvs) (hsu.2.1 _ hvu)).resolve_left fun hvt ↦
        he (ZFSet.ext fun _ ↦ ⟨fun h ↦ hvt h, fun h ↦ htv h⟩)
      refine upward (F.ultra _ (seq hvs)) (hsu.2.2 _ hvu huv) hl ZFSet.sep_subset ?_
      intro l hl
      obtain ⟨hlo, hvl⟩ := ZFSet.mem_sep.mp hl
      exact ZFSet.mem_sep.mpr ⟨hlo, incl _ hk _ hle hsu ho hvl⟩
  have hS := F.mem_poset.mpr ⟨⟨hv, seq, closed, _, hstem.laver seq⟩, _, hstem⟩
  exact pure_of_cover hS hstem (F.le_iff.mpr ⟨hS, hT, sub⟩) cover

end System

end TopologyByExample.Forcing.CaptureFan
