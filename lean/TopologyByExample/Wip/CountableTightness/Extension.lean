/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.JointProfiles.TowerSteps
import TopologyByExample.Forcing.FarRelationRows.Setting
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.Proper.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
public import TopologyByExample.Forcing.CountableTightness.Tame

/-!
# Countable sets in extensions, and left-separated sequences

Totally proper posets add no countable sets of countable ordinals. We also give a criterion for the
existence of a left-separated sequence of length `ω₁` in a space with a decreasing sequence of
closed sets: a set `E` contains points of all closed sets, and each countable subset of `E` is
separated from all points of one of the closed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset ProperIteration RowHitting

/-- Totally proper posets add no sets of natural numbers. -/
theorem mem_of_subset_omega {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : TotallyProper N.carrier Q) {H : Set ZFSet.{u}} (hH : IsGeneric Q H) {a : ZFSet.{u}}
    (hA : a ∈ (N.extend Q hH).carrier) (hi : a ⊆ ZFSet.omega) : a ∈ N.carrier := by
  obtain ⟨E, hE, hmono, hAE⟩ := exists_decisions N Q hH hA omega_mem
  have hQ := Q.P_mem
  have hle := Q.le_mem
  obtain ⟨S, hSH, hS, -⟩ := hH.meets_definable_denseBelow hH.one_mem (Q := RowHitting.Settles Q E)
    (by unfold RowHitting.Settles; unfold ForcingPoset.Le; zfdef) fun q hq _ ↦ by
      obtain ⟨S, hS, hs⟩ := h.exists_settles hE hq
      exact ⟨S, hS.mem_left, hS, hs⟩
  have hSN : S ∈ N.carrier := trans hQ (hH.subset hSH)
  have he : a = ZFSet.sep (fun j ↦ ∃ a ∈ Q.P, ZFSet.pair S a ∈ Q.le ∧ ZFSet.pair a j ∈ E)
      ZFSet.omega := by
    ext j
    refine ⟨fun hj ↦ ?_, fun hj ↦ ?_⟩
    · have hjω := hi hj
      obtain ⟨p, hp, hpj⟩ := (hAE j hjω).mp hj
      refine ZFSet.mem_sep.mpr ⟨hjω, (hS j hjω).resolve_right fun hno ↦ ?_⟩
      obtain ⟨r, hr, hrS, hrp⟩ := hH.directed hSH hp
      exact hno r hrS.mem_left hrS (hmono p r j hrp hpj)
    · obtain ⟨hjω, a, ha, hSa, haj⟩ := ZFSet.mem_sep.mp hj
      exact (hAE j hjω).mpr ⟨a, hH.upward hSH ha hSa, haj⟩
  exact he ▸ sep_mem_of_definable (by zfdef) omega_mem

/-- Totally proper posets add no countable sets of countable ordinals. -/
theorem mem_of_countable {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : TotallyProper N.carrier Q) {H : Set ZFSet.{u}} (hH : IsGeneric Q H) {c : ZFSet.{u}}
    (hc : c ∈ (N.extend Q hH).carrier) (hcs : c ⊆ aleph1In N.carrier)
    (hcc : IsCountableIn (N.extend Q hH).carrier c) : c ∈ N.carrier := by
  have hsub : N.carrier ⊆ (N.extend Q hH).carrier := subset_genericExtension Q hH.one_mem
  have hω := proper_preserves_aleph1 _ _ h.isProperIn hH
  have h1 := aleph1In_mem (M := N.carrier)
  have h0 := omega_mem (M := N.carrier)
  obtain ⟨α, hα, hαc⟩ := exists_countable_bound hc hcc (R := fun x γ ↦ x = γ) (by zfdef)
    fun x hx ↦ ⟨x, hω.symm ▸ hcs hx, rfl⟩
  rw [hω] at hα
  have hcα : c ⊆ α := fun x hx ↦ by
    obtain ⟨_, h, rfl⟩ := hαc x hx
    exact h
  obtain ⟨g, hg, hgf, hgi⟩ := isCountableIn_of_mem_aleph1In hα
  have hαN := trans h1 hα
  have hg' := hsub hg
  have ha : ZFSet.sep (fun n ↦ ∃ x ∈ c, ZFSet.pair x n ∈ g) ZFSet.omega ∈ N.carrier :=
    mem_of_subset_omega h hH (sep_mem_of_definable (by zfdef) (hsub h0)) ZFSet.sep_subset
  have he : c = ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.sep (fun n ↦ ∃ x ∈ c, ZFSet.pair x n ∈ g)
      ZFSet.omega, ZFSet.pair x n ∈ g) α := by
    ext x
    refine ⟨fun hx ↦ ZFSet.mem_sep.mpr ⟨hcα hx, apply g x, ZFSet.mem_sep.mpr
      ⟨apply_mem_codomain hgf (hcα hx), x, hx, mem_of_func hgf (hcα hx)⟩,
        mem_of_func hgf (hcα hx)⟩, fun hx ↦ ?_⟩
    obtain ⟨hxα, n, hn, hxn⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨hn', y, hy, hyn⟩ := ZFSet.mem_sep.mp hn
    exact hgi x hxα y (hcα hy) n hn' hxn hyn ▸ hy
  rw [he]
  exact sep_mem_of_definable (by zfdef) hαN

variable {W : Set ZFSet.{u}} [TransitiveModel W] {E U A i : ZFSet.{u}}

/-- In the space with index `i` there is a sequence of points of length `ω₁` such that each point
has a neighbourhood which contains no earlier point. -/
@[expose] def SeparatedAt (W : Set ZFSet.{u}) [TransitiveModel W] (U i : ZFSet.{u}) : Prop :=
  ∃ x ∈ W, ZFSet.IsFunc (aleph1In W) (aleph1In W) x ∧ ∃ g ∈ W,
    ZFSet.IsFunc (aleph1In W) (aleph1In W) g ∧ ∀ a ∈ aleph1In W,
      At U i (apply g a) (apply x a) ∧ ∀ b ∈ a, ¬ At U i (apply g a) (apply x b)

/-- **A criterion for left-separated sequences.** The members of `E` are sets of pairs, and `x` is a
point given by `t` if `(i, x)` is in `t`. -/
theorem separatedAt_of_labels (hU : U ∈ W) (hi : i ∈ W) (hE : E ∈ W)
    (h1 : ∀ a ∈ aleph1In W, ∃ t ∈ E, ∃ x ∈ aleph1In W, ZFSet.pair i x ∈ t ∧ At A i a x)
    (h2 : ∀ c ∈ W, c ⊆ E → IsCountableIn W c → ∃ z ∈ aleph1In W, ∀ x ∈ aleph1In W, At A i z x →
      ∃ γ ∈ aleph1In W, At U i γ x ∧ ∀ t ∈ c, ∀ y ∈ aleph1In W, ZFSet.pair i y ∈ t →
        ¬ At U i γ y) : SeparatedAt W U i := by
  have hO := aleph1In_mem (M := W)
  have hOo := isOrdinal_aleph1In (M := W)
  have hP := prod_mem hO hO
  have hZ := prod_mem hE hP
  let St (α r y : ZFSet.{u}) : Prop := ∃ t ∈ E, ∃ x ∈ aleph1In W, ∃ γ ∈ aleph1In W,
    y = ZFSet.pair t (ZFSet.pair x γ) ∧ ZFSet.pair i x ∈ t ∧ At U i γ x ∧
      ∀ b ∈ α, ∀ t' ∈ E, ∀ x' ∈ aleph1In W, ∀ γ' ∈ aleph1In W,
        ZFSet.pair b (ZFSet.pair t' (ZFSet.pair x' γ')) ∈ r → ¬ At U i γ x'
  have hSt : Definable3 W St := by unfold St At; zfdef
  have h0 : ∅ ∈ aleph1In W := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨t₀, ht₀, -⟩ := h1 ∅ h0
  obtain ⟨F, hF, hFs⟩ := exists_ord_seq_of_step hO hOo hZ
    (ZFSet.pair_mem_prod.mpr ⟨ht₀, ZFSet.pair_mem_prod.mpr ⟨h0, h0⟩⟩) hSt fun α hα r hr hrf hp ↦ by
      let R (b t : ZFSet.{u}) : Prop := ∃ x' ∈ aleph1In W, ∃ γ' ∈ aleph1In W,
        ZFSet.pair b (ZFSet.pair t (ZFSet.pair x' γ')) ∈ r
      have hR : Definable2 W R := by unfold R; zfdef
      have hαW := trans hO hα
      have hc : IsCountableIn W (ZFSet.sep (fun t ↦ ∃ b ∈ α, R b t) E) :=
        CccPrecaliber.isCountableIn_biUnion hαW hE (isCountableIn_of_mem_aleph1In hα) hR
          fun b hb ↦ by
            have hbW := trans hαW hb
            refine CccPrecaliber.isCountableIn_of_finite
              (sep_mem_of_definable (by zfdef [hR]) hE) (Set.Subsingleton.finite ?_)
            intro t ht t' ht'
            obtain ⟨-, x, -, γ, -, h⟩ := ZFSet.mem_sep.mp ht
            obtain ⟨-, x', -, γ', -, h'⟩ := ZFSet.mem_sep.mp ht'
            exact (ZFSet.pair_inj.mp (((pair_mem_func hrf).mp h).2.trans
              ((pair_mem_func hrf).mp h').2.symm)).1
      obtain ⟨z, hz, h⟩ := h2 _ (sep_mem_of_definable (by zfdef [hR]) hE) ZFSet.sep_subset hc
      obtain ⟨t, ht, x, hx, htx, hxz⟩ := h1 z hz
      obtain ⟨γ, hγ, hγx, h⟩ := h x hx hxz
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hx, hγ⟩⟩, t, ht, x, hx, γ,
        hγ, rfl, htx, hγx, fun b hb t' ht' x' hx' γ' hγ' hbr ↦ ?_⟩
      obtain ⟨t₁, -, x₁, -, γ₁, -, he, h3, -⟩ := hp b hb
      rw [← ((pair_mem_func hrf).mp hbr).2] at he
      obtain ⟨ht₁, he⟩ := ZFSet.pair_inj.mp he
      rw [← ht₁, ← (ZFSet.pair_inj.mp he).1] at h3
      exact h t' (ZFSet.mem_sep.mpr ⟨ht', b, hb, x', hx', γ', hγ', hbr⟩) x' hx' h3
  obtain ⟨hFW, hFf⟩ := (mem_funsIn hO hZ).mp hF
  obtain ⟨x, hx, hxf, hxs⟩ := exists_selector_of_definable hO hO (P := fun a x ↦
    ∃ t ∈ E, ∃ γ ∈ aleph1In W, ZFSet.pair a (ZFSet.pair t (ZFSet.pair x γ)) ∈ F) (by zfdef)
      fun a ha ↦ by
        obtain ⟨t, ht, x, hx, γ, hγ, he, -⟩ := hFs a ha
        exact ⟨x, hx, t, ht, γ, hγ, he ▸ mem_of_func hFf ha⟩
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hO hO (P := fun a γ ↦
    ∃ t ∈ E, ∃ x ∈ aleph1In W, ZFSet.pair a (ZFSet.pair t (ZFSet.pair x γ)) ∈ F) (by zfdef)
      fun a ha ↦ by
        obtain ⟨t, ht, x, hx, γ, hγ, he, -⟩ := hFs a ha
        exact ⟨γ, hγ, t, ht, x, hx, he ▸ mem_of_func hFf ha⟩
  refine ⟨x, hx, hxf, g, hg, hgf, fun a ha ↦ ?_⟩
  obtain ⟨t, ht, x₁, hx₁, γ, hγ, he, -, h3, h4⟩ := hFs a ha
  obtain ⟨t₂, -, γ₂, -, h5⟩ := hxs a ha
  obtain ⟨t₃, -, x₃, -, h6⟩ := hgs a ha
  replace h5 := ((pair_mem_func hFf).mp h5).2.trans he
  replace h6 := ((pair_mem_func hFf).mp h6).2.trans he
  rw [(ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h5).2).1,
    (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h6).2).2]
  refine ⟨h3, fun b hb ↦ ?_⟩
  have hb' := hOo.isTransitive.mem_trans hb ha
  obtain ⟨t', ht', γ', hγ', h7⟩ := hxs b hb'
  exact h4 b hb t' ht' _ (apply_mem_codomain hxf hb') γ' hγ' (pair_mem_restrict.mpr ⟨h7, hb⟩)

end TopologyByExample.Forcing.SpacePromise
