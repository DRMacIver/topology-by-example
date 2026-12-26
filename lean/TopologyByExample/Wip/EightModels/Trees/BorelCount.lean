/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.Borel
import TopologyByExample.Forcing.Examples.OCADefs
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer028

/-!
# The number of Borel sets

Under the continuum hypothesis a set of reals has at most `ℵ₁` Borel subsets. They are obtained by
`ω₁` steps, in each of which the complements of countable unions of the earlier sets are added.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Forcing.EightModels

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Y : ZFSet.{u}}

/-- A set whose members are related to different members of a small set is small. -/
private theorem hasInjectionIn_related {D J μ : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hJ : J ∈ N) (hμ : μ ∈ N) (hR : Definable2 N R) (hD : D ∈ N)
    (hu : ∀ x ∈ J, ∀ d ∈ D, ∀ d' ∈ D, R d x → R d' x → d = d') (hJμ : HasInjectionIn N J μ)
    (hDR : ∀ d ∈ D, ∃ x ∈ J, R d x) : HasInjectionIn N D μ := by
  obtain ⟨s, hs, hsf, h⟩ := exists_selector_of_definable hD hJ hR hDR
  refine hasInjectionIn_trans hD hJ hμ ⟨s, hs, hsf, fun a ha b hb y hy h₁ h₂ ↦ ?_⟩ hJμ
  have hfn := isFunction_of_isFunc hsf
  refine hu y hy a ha b hb ?_ ?_
  · rw [← apply_eq_of_mem hfn h₁]
    exact h a ha
  · rw [← apply_eq_of_mem hfn h₂]
    exact h b hb

/-- The set `B` is the complement in `Y` of the union of the values of `f`. -/
private def Av (Y P f B : ZFSet.{u}) : Prop :=
  ∀ z ∈ Y, z ∈ B ↔ ∀ n ∈ ZFSet.omega.{u}, ∀ A ∈ P, ZFSet.pair n A ∈ f → z ∉ A

private def Step (N : Set ZFSet.{u}) (Y P Q α r y : ZFSet.{u}) : Prop :=
  (∀ k ∈ ZFSet.omega.{u}, ∀ B ∈ P, (∀ z ∈ Y, z ∈ B ↔ k ∈ z) → B ∈ y) ∧
    ∀ β ∈ α, ∀ S ∈ Q, ZFSet.pair β S ∈ r → S ⊆ y ∧
      ∀ f ∈ N, ZFSet.IsFunc ZFSet.omega S f → ∀ B ∈ P, Av Y P f B → B ∈ y

private theorem exists_step (hCH : CHIn N) (hY : Y ∈ N) {α r : ZFSet.{u}}
    (hα : α ∈ aleph1In N) (hr : r ∈ N) {Q : ZFSet.{u}} (hQ : ∀ S, S ∈ Q ↔
      S ∈ N ∧ S ⊆ powersetIn N Y ∧ HasInjectionIn N S (aleph1In N))
    (hrf : ZFSet.IsFunc α Q r) : ∃ y ∈ Q, Step N Y (powersetIn N Y) Q α r y := by
  have hω := omega_mem (M := N)
  have hP := powersetIn_mem hY
  have h1 := aleph1In_mem (M := N)
  have hαN := trans h1 hα
  have hranN := ran_mem hr
  have hran {S : ZFSet.{u}} (h : S ∈ ran r) : S ∈ Q :=
    let ⟨_, h⟩ := mem_ran.mp h
    (ZFSet.pair_mem_prod.mp (hrf.1 h)).2
  let T := ZFSet.sUnion (ran r)
  have hT : T ∈ N := sUnion_mem hranN
  have hTP : T ⊆ powersetIn N Y := fun A hA ↦
    let ⟨S, hS, h⟩ := ZFSet.mem_sUnion.mp hA
    ((hQ S).mp (hran hS)).2.1 h
  have hT1 : HasInjectionIn N T (aleph1In N) := hasInjectionIn_sUnion_of_aleph1 hranN
    (hasInjectionIn_trans hranN hαN h1 (hasInjectionIn_ran_of_func hαN hr hrf)
      (hasInjectionIn_of_subset hαN (isOrdinal_aleph1In.isTransitive _ hα)))
    fun S hS ↦ ((hQ S).mp (hran hS)).2.2
  have hωT := prod_mem hω hT
  have hω1 : HasInjectionIn N ZFSet.omega (aleph1In N) :=
    hasInjectionIn_of_subset hω (isOrdinal_aleph1In.isTransitive _ omega_mem_aleph1In)
  let F := ZFSet.sep (fun f ↦ ZFSet.IsFunc ZFSet.omega T f)
    (cntSubsetsIn N (ZFSet.prod ZFSet.omega T))
  have hF : F ∈ N := sep_mem_of_definable (by zfdef) (cntSubsetsIn_mem hωT)
  have hF1 : HasInjectionIn N F (aleph1In N) :=
    hasInjectionIn_trans hF (cntSubsetsIn_mem hωT) h1
      (hasInjectionIn_of_subset hF ZFSet.sep_subset)
      (oca_ch_cntSubsets_inj hCH hωT (hasInjectionIn_prod_of_bounds h1
        isCardinalIn_aleph1In (isOrdinal_aleph1In.isTransitive _ omega_mem_aleph1In) hω hT hω1 hT1))
  let E₁ := ZFSet.sep (fun B ↦ ∃ k ∈ ZFSet.omega.{u}, ∀ z ∈ Y, z ∈ B ↔ k ∈ z) (powersetIn N Y)
  let E₂ := ZFSet.sep (fun B ↦ ∃ f ∈ F, Av Y (powersetIn N Y) f B) (powersetIn N Y)
  have hE₁ : E₁ ∈ N := sep_mem_of_definable (by zfdef) hP
  have hE₂ : E₂ ∈ N := sep_mem_of_definable (by unfold Av; zfdef) hP
  have hsub {B : ZFSet.{u}} (hB : B ∈ powersetIn N Y) : B ⊆ Y := ((mem_powersetIn hY).mp hB).2
  have ext {B B' : ZFSet.{u}} (hB : B ∈ powersetIn N Y) (hB' : B' ∈ powersetIn N Y)
      (h : ∀ z ∈ Y, z ∈ B ↔ z ∈ B') : B = B' :=
    ZFSet.ext fun z ↦ ⟨fun hz ↦ (h z (hsub hB hz)).mp hz, fun hz ↦ (h z (hsub hB' hz)).mpr hz⟩
  have hE₁1 : HasInjectionIn N E₁ (aleph1In N) :=
    hasInjectionIn_related (R := fun B k ↦ ∀ z ∈ Y, z ∈ B ↔ k ∈ z) hω h1 (by zfdef) hE₁
      (fun k _ B hB B' hB' h h' ↦ ext (ZFSet.mem_sep.mp hB).1 (ZFSet.mem_sep.mp hB').1
        fun z hz ↦ (h z hz).trans (h' z hz).symm) hω1 fun B hB ↦ (ZFSet.mem_sep.mp hB).2
  have hE₂1 : HasInjectionIn N E₂ (aleph1In N) :=
    hasInjectionIn_related (R := fun B f ↦ Av Y (powersetIn N Y) f B) hF h1
      (by unfold Av; zfdef) hE₂
      (fun k _ B hB B' hB' h h' ↦ ext (ZFSet.mem_sep.mp hB).1 (ZFSet.mem_sep.mp hB').1
        fun z hz ↦ (h z hz).trans (h' z hz).symm) hF1 fun B hB ↦ (ZFSet.mem_sep.mp hB).2
  have hEN := union_mem hE₁ hE₂
  refine ⟨T ∪ (E₁ ∪ E₂), (hQ _).mpr ⟨union_mem hT hEN, fun B hB ↦ ?_,
    hasInjectionIn_union_aleph1 hT hEN hT1 (hasInjectionIn_union_aleph1 hE₁ hE₂ hE₁1 hE₂1)⟩,
    fun k hk B hB h ↦ ?_, fun β hβ S hS h ↦ ?_⟩
  · rcases ZFSet.mem_union.mp hB with h | h
    · exact hTP h
    · exact (ZFSet.mem_union.mp h).elim (ZFSet.sep_subset ·) (ZFSet.sep_subset ·)
  · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr
      (.inl (ZFSet.mem_sep.mpr ⟨hB, k, hk, h⟩))))
  · have hST : S ⊆ T := fun A hA ↦ ZFSet.mem_sUnion.mpr ⟨S, mem_ran.mpr ⟨β, h⟩, hA⟩
    refine ⟨fun A hA ↦ ZFSet.mem_union.mpr (.inl (hST hA)), fun f hf hff B hB hfB ↦ ?_⟩
    have hfT : ZFSet.IsFunc ZFSet.omega T f := ⟨fun z hz ↦ by
      obtain ⟨n, hn, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hST hA⟩, hff.2⟩
    have hfc : IsCountableIn N f := by
      refine hasInjectionIn_related (R := fun z n ↦ ∃ A ∈ T, z = ZFSet.pair n A) hω hω (by zfdef)
        hf (fun n _ z hz z' hz' ↦ ?_) (hasInjectionIn_of_subset hω fun _ h ↦ h) fun z hz ↦ ?_
      · rintro ⟨A, _, rfl⟩ ⟨B, _, rfl⟩
        rw [(isFunction_of_isFunc hff).2 _ _ _ hz hz']
      · obtain ⟨n, hn, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hfT.1 hz)
        exact ⟨n, hn, A, hA, rfl⟩
    exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
      ⟨hB, f, ZFSet.mem_sep.mpr ⟨(mem_cntSubsetsIn hωT).mpr ⟨hf, hfT.1, hfc⟩, hfT⟩, hfB⟩))))

/-- **Under the continuum hypothesis there are at most `ℵ₁` Borel sets.** -/
theorem hasInjectionIn_borelIn (hCH : CHIn N) (hY : Y ∈ N) :
    HasInjectionIn N (borelIn N Y) (aleph1In N) := by
  have hω := omega_mem (M := N)
  have hP := powersetIn_mem hY
  have hPP := powersetIn_mem hP
  have h1 := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  let Q := ZFSet.sep (fun S ↦ HasInjectionIn N S (aleph1In N)) (powersetIn N (powersetIn N Y))
  have hQN : Q ∈ N := sep_mem_of_definable (by unfold HasInjectionIn IsInjection; zfdef) hPP
  have hQ (S : ZFSet.{u}) : S ∈ Q ↔
      S ∈ N ∧ S ⊆ powersetIn N Y ∧ HasInjectionIn N S (aleph1In N) := by
    rw [ZFSet.mem_sep, mem_powersetIn hP, and_assoc]
  have h0 : ∅ ∈ Q := (hQ _).mpr ⟨empty_mem N, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    hasInjectionIn_of_subset (empty_mem N) fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨g, hg, hstep⟩ := exists_ord_seq_of_step h1 ho hQN h0
    (Step := Step N Y (powersetIn N Y) Q) (by unfold Step Av; zfdef)
    fun α hα r hr hrf _ ↦ exists_step hCH hY hα hr hQ hrf
  obtain ⟨hgN, hgf⟩ := (mem_funsIn h1 hQN).mp hg
  have hgp {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : ZFSet.pair α (apply g α) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hα)
  have hgQ {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : apply g α ∈ Q := apply_mem_codomain hgf hα
  let S := ZFSet.sUnion (ran g)
  have hS : S ∈ N := sUnion_mem (ran_mem hgN)
  have hmem {A : ZFSet.{u}} : A ∈ S ↔ ∃ α ∈ aleph1In N, A ∈ apply g α := by
    constructor
    · intro h
      obtain ⟨B, hB, hA⟩ := ZFSet.mem_sUnion.mp h
      obtain ⟨α, hα⟩ := mem_ran.mp hB
      have hα1 := (ZFSet.pair_mem_prod.mp (hgf.1 hα)).1
      exact ⟨α, hα1, (apply_eq_of_mem (isFunction_of_isFunc hgf) hα).symm ▸ hA⟩
    · exact fun ⟨α, hα, hA⟩ ↦ ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨α, hgp hα⟩, hA⟩
  have hnext {α β : ZFSet.{u}} (hα : α ∈ aleph1In N) (hβ : β ∈ α) := (hstep α hα).2 β hβ _
    (hgQ (ho.isTransitive _ hα hβ))
    (pair_mem_restrict.mpr ⟨hgp (ho.isTransitive _ hα hβ), hβ⟩)
  have hsucc {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : insert α α ∈ aleph1In N :=
    isLimitOrdinal_aleph1In.2.2 _ hα
  have hSP : S ⊆ powersetIn N Y := fun A hA ↦
    let ⟨_, hα, h⟩ := hmem.mp hA
    ((hQ _).mp (hgQ hα)).2.1 h
  have h0a : ∅ ∈ aleph1In N := ho.isTransitive _ omega_mem_aleph1In ZFSet.omega_zero
  -- complements of unions of sequences belong to the family
  have hav {f : ZFSet.{u}} (hf : f ∈ N) (hff : ZFSet.IsFunc ZFSet.omega S f) :
      ZFSet.sep (fun z ↦ ∀ n ∈ ZFSet.omega.{u}, ∀ A ∈ powersetIn N Y,
        ZFSet.pair n A ∈ f → z ∉ A) Y ∈ S := by
    have hfp {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair n (apply f n) ∈ f :=
      pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hn)
    obtain ⟨s, hs, hsf, hsm⟩ := exists_selector_of_definable hω h1
      (P := fun n α ↦ ∃ A ∈ S, ∃ B ∈ Q, ZFSet.pair n A ∈ f ∧ ZFSet.pair α B ∈ g ∧ A ∈ B)
      (by zfdef) fun n hn ↦ by
        obtain ⟨α, hα, h⟩ := hmem.mp (apply_mem_codomain hff hn)
        exact ⟨α, hα, _, apply_mem_codomain hff hn, _, hgQ hα, hfp hn, hgp hα, h⟩
    obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hs)
      (fun y hy ↦ by
        obtain ⟨_, hz⟩ := mem_ran.mp hy
        exact (ZFSet.pair_mem_prod.mp (hsf.1 hz)).2)
      (hasInjectionIn_ran_of_func hω hs hsf)
    have hfβ : ZFSet.IsFunc ZFSet.omega (apply g β) f := ⟨fun z hz ↦ by
      obtain ⟨n, hn, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      refine ZFSet.pair_mem_prod.mpr ⟨hn, ?_⟩
      obtain ⟨A', -, B, -, hA', hB, hAB⟩ := hsm n hn
      obtain rfl := (isFunction_of_isFunc hff).2 _ _ _ hz hA'
      rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hB] at hAB
      exact (hnext hβ (hb _ (mem_ran.mpr ⟨n, pair_apply_mem (isFunction_of_isFunc hsf)
        ((dom_eq_of_isFunc hsf).symm ▸ hn)⟩))).1 hAB, hff.2⟩
    have hBN : ZFSet.sep (fun z ↦ ∀ n ∈ ZFSet.omega.{u}, ∀ A ∈ powersetIn N Y,
        ZFSet.pair n A ∈ f → z ∉ A) Y ∈ N := sep_mem_of_definable (by zfdef) hY
    exact hmem.mpr ⟨_, hsucc hβ, (hnext (hsucc hβ) (ZFSet.mem_insert _ _)).2 f hf hfβ _
      ((mem_powersetIn hY).mpr ⟨hBN, ZFSet.sep_subset⟩) fun z hz ↦ by
        rw [ZFSet.mem_sep, and_iff_right hz]⟩
  have hcompl {A : ZFSet.{u}} (hA : A ∈ S) : ∃ B ∈ S, ∀ z ∈ Y, z ∈ B ↔ z ∉ A := by
    have hAN := trans hS hA
    refine ⟨_, hav (f := ZFSet.prod ZFSet.omega {A}) (prod_mem hω (singleton_mem hAN))
      ⟨fun z hz ↦ ?_, fun n hn ↦ ⟨A, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
        fun B hB ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hB).2⟩⟩, fun z hz ↦ ?_⟩
    · obtain ⟨n, hn, B, hB, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hB ▸ hA⟩
    · rw [ZFSet.mem_sep, and_iff_right hz]
      refine ⟨fun h ↦ h ∅ ZFSet.omega_zero A (hSP hA)
        (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.mem_singleton.mpr rfl⟩),
        fun h n _ B _ hB ↦ ?_⟩
      rwa [ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hB).2]
  have hsig : IsSigma N Y S := by
    refine ⟨fun k hk ↦ ?_, fun A hA ↦ hcompl hA, fun f hf hff ↦ ?_⟩
    · have hkN := trans hω hk
      have hB : ZFSet.sep (fun z ↦ k ∈ z) Y ∈ N := sep_mem_of_definable (by zfdef) hY
      have h (z : ZFSet.{u}) (hz : z ∈ Y) : z ∈ ZFSet.sep (fun z ↦ k ∈ z) Y ↔ k ∈ z := by
        rw [ZFSet.mem_sep, and_iff_right hz]
      exact ⟨_, hmem.mpr ⟨_, h0a, (hstep _ h0a).1 k hk _
        ((mem_powersetIn hY).mpr ⟨hB, ZFSet.sep_subset⟩) h⟩, h⟩
    · obtain ⟨B, hB, h⟩ := hcompl (hav hf hff)
      refine ⟨B, hB, fun z hz ↦ (h z hz).trans ?_⟩
      rw [ZFSet.mem_sep, and_iff_right hz]
      push Not
      refine exists_congr fun n ↦ and_congr_right fun _ ↦ ⟨fun ⟨A, _, h⟩ ↦
        ⟨A, (ZFSet.pair_mem_prod.mp (hff.1 h.1)).2, h⟩, fun ⟨A, hA, h⟩ ↦ ⟨A, hSP hA, h⟩⟩
  refine hasInjectionIn_trans (borelIn_mem hY) hS h1 (hasInjectionIn_of_subset (borelIn_mem hY)
    fun A hA ↦ (ZFSet.mem_sep.mp hA).2 S hS hSP hsig) ?_
  exact hasInjectionIn_sUnion_of_aleph1 (ran_mem hgN) (hasInjectionIn_ran_of_func h1 hgN hgf)
    fun T hT ↦ by
      obtain ⟨_, h⟩ := mem_ran.mp hT
      exact ((hQ T).mp (ZFSet.pair_mem_prod.mp (hgf.1 h)).2).2.2

end TopologyByExample.EightModels.Trees
