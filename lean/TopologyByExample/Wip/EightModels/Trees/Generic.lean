/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Localization
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Localization in extensions by trees guided by an ultrafilter

Let `U` be an ultrafilter in a countable transitive model such that slaloms of width `w` cover
almost all rows of each array below `H`. We show that every function below `H` in an extension by
the poset of trees guided by `U` is contained in a slalom of the model of width `(c + 1) * w`, for
each function `c` in the model which tends to infinity.

The argument follows notes in this repository written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Hechler Avoid Tower IndependentSplitting PartitionForcing

variable {G : Set ZFSet.{u}} {H U f p : ZFSet.{u}}

/-- Every function below `H` in a generic extension has a name in the sense of `IsWordName`, which
describes the function below a condition of the generic filter. -/
theorem exists_wordName (M : CTM.{u}) (P : ForcingPoset M.carrier) (hG : IsGeneric P G)
    (hH : H ∈ M.carrier) (hHf : ZFSet.IsFunc ZFSet.omega ZFSet.omega H)
    (hf : f ∈ (M.extend P hG).carrier) (hff : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
    (hb : ∀ j v, ZFSet.pair j v ∈ f → Below H j v) :
    ∃ F, IsWordName P H F ∧ ∀ j v, ZFSet.pair j v ∈ f → ∃ p ∈ G,
      ZFSet.pair (ZFSet.pair j v) p ∈ F := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hPM := P.P_mem
  have hle := definable_le P
  obtain ⟨E, hE, hmono, hdec⟩ := exists_decisions M P hG hf (prod_mem hw hw)
  have hfm {j v : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) (hv : v ∈ ZFSet.omega.{u}) :
      ZFSet.pair j v ∈ f ↔ ∃ p ∈ G, ZFSet.pair p (ZFSet.pair j v) ∈ E :=
    hdec _ (ZFSet.pair_mem_prod.mpr ⟨hj, hv⟩)
  have hfw {j v : ZFSet.{u}} (h : ZFSet.pair j v ∈ f) := ZFSet.pair_mem_prod.mp (hff.1 h)
  -- conditions at which something goes wrong
  let Gap (p : ZFSet.{u}) : Prop := ∃ j ∈ ZFSet.omega.{u}, ∀ q ∈ P.P, P.Le q p →
    ∀ m ∈ ZFSet.omega.{u}, ZFSet.pair j m ∈ H → ∀ v ∈ m, ZFSet.pair q (ZFSet.pair j v) ∉ E
  let Two (p : ZFSet.{u}) : Prop := ∃ j ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
    ∃ v' ∈ ZFSet.omega.{u}, v ≠ v' ∧ ZFSet.pair p (ZFSet.pair j v) ∈ E ∧
      ZFSet.pair p (ZFSet.pair j v') ∈ E
  let Good (p : ZFSet.{u}) : Prop := ∀ q ∈ P.P, P.Le q p → ¬ Gap q ∧ ¬ Two q
  have hGap : Definable1 M.carrier Gap := by zfdef [hle]
  have hTwo : Definable1 M.carrier Two := by zfdef
  have hGood : Definable1 M.carrier Good := by zfdef [hle, hGap, hTwo]
  obtain ⟨p₀, hp₀, hp₀'⟩ : ∃ p₀ ∈ G, Good p₀ := by
    obtain ⟨p, hp, h⟩ := hG.meets_dense (ZFSet.sep (fun p ↦ Good p ∨ Gap p ∨ Two p) P.P)
      (sep_mem_of_definable (by zfdef [hGap, hTwo, hGood]) hPM)
      (fun p hp ↦ by
        by_cases h : Good p
        · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inl h⟩, .refl hp⟩
        · simp only [Good, not_forall, not_and_or, not_not] at h
          obtain ⟨q, hq, hqp, h⟩ := h
          exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr h⟩, hqp⟩)
    obtain ⟨-, h | ⟨j, hj, h⟩ | ⟨j, hj, v, hv, v', hv', hne, h1, h2⟩⟩ := ZFSet.mem_sep.mp h
    · exact ⟨p, hp, h⟩
    · obtain ⟨v, hv, -⟩ := hff.2 j hj
      obtain ⟨m, hm, hjm, hvm⟩ := hb j v hv
      obtain ⟨q, hq, hqE⟩ := (hfm hj (hfw hv).2).mp hv
      obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
      exact (h r (hG.subset hr) hrp m hm hjm v hvm (hmono _ _ _ hrq hqE)).elim
    · exact (hne ((isFunction_of_isFunc hff).2 _ _ _ ((hfm hj hv).mpr ⟨p, hp, h1⟩)
        ((hfm hj hv').mpr ⟨p, hp, h2⟩))).elim
  -- below `p₀` use the decisions about `f`, and at the other conditions use the value of `f`
  have hfin : ∀ j ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair j m ∈ H ∧ ∅ ∈ m := by
    intro j hj
    obtain ⟨v, hv, -⟩ := hff.2 j hj
    obtain ⟨m, hm, hjm, hvm⟩ := hb j v hv
    refine ⟨m, hm, hjm, ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    cases m with
    | zero => exact (ZFSet.notMem_empty v hvm).elim
    | succ m => exact (zfNat_mem_iff (m := 0)).mpr m.succ_pos
  have hp₀M := trans hPM (hG.subset hp₀)
  let Q (z p : ZFSet.{u}) : Prop := ∃ j ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
    z = ZFSet.pair j v ∧ Below H j v ∧ ((P.Le p p₀ ∧ ZFSet.pair p (ZFSet.pair j v) ∈ E) ∨
      ((∀ q ∈ P.P, P.Le q p → ¬ P.Le q p₀) ∧ v = ∅))
  have hQ : Definable2 M.carrier Q := by
    unfold Q Below
    zfdef [hle]
  let F := ZFSet.pairSep Q (ZFSet.prod ZFSet.omega ZFSet.omega) P.P
  have hF {j v p : ZFSet.{u}} : ZFSet.pair (ZFSet.pair j v) p ∈ F ↔ (j ∈ ZFSet.omega ∧
      v ∈ ZFSet.omega) ∧ p ∈ P.P ∧ Below H j v ∧ ((P.Le p p₀ ∧
        ZFSet.pair p (ZFSet.pair j v) ∈ E) ∨ ((∀ q ∈ P.P, P.Le q p → ¬ P.Le q p₀) ∧ v = ∅)) := by
    refine pair_mem_pairSep.trans ⟨fun ⟨h1, h2, j', hj, v', hv, he, h⟩ ↦ ?_, fun ⟨h1, h2, h⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr h1, h2, j, h1.1, v, h1.2, rfl, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨⟨hj, hv⟩, h2, h⟩
  refine ⟨F, ⟨pairSep_mem hQ (prod_mem hw hw) hPM, fun j v p q h hqp ↦ ?_, fun j v v' p h h' ↦ ?_,
    fun j hj ↦ ?_⟩, fun j v h ↦ ?_⟩
  · obtain ⟨h1, -, h2, h⟩ := hF.mp h
    refine hF.mpr ⟨h1, hqp.mem_left, h2, h.imp (fun h ↦ ⟨hqp.trans h.1, hmono _ _ _ hqp h.2⟩)
      fun h ↦ ⟨fun r hr hrq ↦ h.1 r hr (hrq.trans hqp), h.2⟩⟩
  · obtain ⟨⟨hj, hv⟩, hp, -, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩ := hF.mp h <;>
      obtain ⟨⟨-, hv'⟩, -, -, ⟨h1', h2'⟩ | ⟨h1', h2'⟩⟩ := hF.mp h'
    · by_contra hne
      exact (hp₀' p hp h1).2 ⟨j, hj, v, hv, v', hv', hne, h2, h2'⟩
    · exact (h1' p hp (.refl hp) h1).elim
    · exact (h1 p hp (.refl hp) h1').elim
    · exact h2.trans h2'.symm
  · obtain ⟨m, hm, hjm, h0⟩ := hfin j hj
    refine ⟨m, hm, hjm, fun p hp ↦ ?_⟩
    by_cases h : ∃ q ∈ P.P, P.Le q p ∧ P.Le q p₀
    · obtain ⟨q, hq, hqp, hq0⟩ := h
      have h' := (hp₀' q hq hq0).1
      simp only [Gap, not_exists, not_and, not_forall, not_not] at h'
      obtain ⟨r, hr, hrq, m', hm', hjm', v, hv, hrE⟩ := h' j hj
      obtain rfl := (isFunction_of_isFunc hHf).2 _ _ _ hjm hjm'
      exact ⟨r, hrq.trans hqp, v, hv, hF.mpr ⟨⟨hj, isOrdinal_omega.isTransitive _ hm hv⟩, hr,
        ⟨m, hm, hjm, hv⟩, .inl ⟨hrq.trans hq0, hrE⟩⟩⟩
    · exact ⟨p, .refl hp, ∅, h0, hF.mpr ⟨⟨hj, ZFSet.omega_zero⟩, hp, ⟨m, hm, hjm, h0⟩,
        .inr ⟨fun q hq hqp hq0 ↦ h ⟨q, hq, hqp, hq0⟩, rfl⟩⟩⟩
  · obtain ⟨hj, hv⟩ := hfw h
    obtain ⟨q, hq, hqE⟩ := (hfm hj hv).mp h
    obtain ⟨r, hr, hr0, hrq⟩ := hG.directed hp₀ hq
    exact ⟨r, hr, hF.mpr ⟨⟨hj, hv⟩, hG.subset hr, hb j v h, .inl ⟨hr0, hmono _ _ _ hrq hqE⟩⟩⟩

/-- **Localization.** Suppose that slaloms of width `w` cover almost all rows of each array below
`H`. Then every function below `H` in the extension is contained in a slalom of the model of width
`(c + 1) * w`. -/
theorem exists_slalom_extension (M : CTM.{u}) {hU : IsUltrafilterIn M.carrier U}
    (hG : IsGeneric (treePoset M.carrier hU) G) {w c : ℕ → ℕ} {ω' γ : ZFSet.{u}}
    (hω' : Width M.carrier w ω') (hc : Width M.carrier c γ) (hcg : Grows c) (hH : H ∈ M.carrier)
    (hHf : ZFSet.IsFunc ZFSet.omega ZFSet.omega H) (hw : CoversRows M.carrier U H w)
    (hf : f ∈ (M.extend _ hG).carrier) (hff : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
    (hb : ∀ j v, ZFSet.pair j v ∈ f → Below H j v) :
    ∃ S, Slim M.carrier ZFSet.omega (fun j ↦ (c j + 1) * w j) S ∧ f ⊆ S := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨F, hF, hFf⟩ := exists_wordName M _ hG hH hHf hf hff hb
  have hFM := hF.mem
  set P := treePoset M.carrier hU
  have hPM := P.P_mem
  have hle := definable_le P
  obtain ⟨α, hα⟩ := exists_width (V := M.carrier) (c := fun j ↦ c j + 1)
    (R := fun n m ↦ ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair n k ∈ γ ∧ m = insert k k)
    (by have := hc.mem; zfdef) fun n m ↦ by
      constructor
      · rintro ⟨k, -, hk, h⟩
        obtain rfl := hc.eq hk
        exact PartitionForcing.zfNat_injective h
      · rintro rfl
        exact ⟨_, zfNat_mem_omega _, hc.val n, rfl⟩
  obtain ⟨δ, hδ⟩ := hα.mul hω'
  have hsl := definable_slim hδ hω
  have hR := powersetIn_mem (prod_mem hω hω)
  obtain ⟨p, hp, h⟩ := hG.meets_dense (ZFSet.sep (fun p ↦
      ∃ S ∈ powersetIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega),
        Slim M.carrier ZFSet.omega (fun j ↦ (c j + 1) * w j) S ∧ ∀ q ∈ P.P, P.Le q p →
          ∀ j ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair j v) q ∈ F →
            ZFSet.pair j v ∈ S) P.P)
    (sep_mem_of_definable (by zfdef [hle, hsl]) hPM) fun p hp ↦ by
      obtain ⟨s, hs, ψ, hψ, rfl⟩ := exists_of_mem_treePoset hp
      obtain ⟨S, hS, φ, hφ, h⟩ := hF.exists_pure_slalom hω' hc hcg hw hs
      have h1 := union_le_left (hU := hU) hs hψ hφ
      exact ⟨_, ZFSet.mem_sep.mpr ⟨h1.mem_left, S, (mem_powersetIn (prod_mem hω hω)).mpr
        ⟨hS.mem, hS.sub⟩, hS, fun q _ hq ↦ h q (hq.trans (union_le_right hs hψ hφ))⟩, h1⟩
  obtain ⟨-, S, -, hS, h⟩ := ZFSet.mem_sep.mp h
  refine ⟨S, hS, fun z hz ↦ ?_⟩
  obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
  obtain ⟨q, hq, hqF⟩ := hFf j v hz
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
  exact h r (hG.subset hr) hrp j hj v hv (hF.mono _ _ _ _ hqF hrq)

end TopologyByExample.EightModels.Trees
