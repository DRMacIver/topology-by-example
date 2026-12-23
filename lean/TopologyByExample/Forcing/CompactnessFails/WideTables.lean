/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.WideCond
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer026
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Names at successor stages of iterations of large posets

At a successor stage of a finite support iteration, the last coordinates of the conditions in the
generic filter form a filter `H` of the iterand which meets the dense sets of the previous
extension. Each subset of a set of the first model in the new extension is given by a table in the
previous extension: a relation between the conditions of the iterand and the members of the set.

* `Frame.exists_tables`: the filter and the tables.

The proof is adapted from `TopologyByExample.Forcing.SouslinFree.Preserve` and
`TopologyByExample.Forcing.CompactnessFails.WideCond`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

private theorem table_mem {N : Set ZFSet.{u}} [TransitiveModel N] {β W X P E g : ZFSet.{u}}
    (hβ : β ∈ N) (hW : W ∈ N) (hX : X ∈ N) (hP : P ∈ N) (hE : E ∈ N) (hg : g ∈ N) :
    ZFSet.sep (fun z ↦ ∃ ζ ∈ W, ∃ i ∈ X, z = ZFSet.pair ζ i ∧ ∃ p ∈ P, ZFSet.pair p i ∈ E ∧
      ZFSet.pair β ζ ∈ p ∧ restrict p β ∈ g) (ZFSet.prod W X) ∈ N :=
  sep_mem_of_definable (by zfdef) (prod_mem hW hX)

namespace Frame

variable {M : CTM.{u}} (I : Frame M.carrier) {book β : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc I.L I.names book} {hβ : β ∈ I.L} {hα : insert β β ∈ insert I.L I.L}

/-- **The generic filter and the names of a successor stage.** There is a filter `H` of the iterand
which meets the dense sets of the previous extension, and each subset of `X` in the new extension
is given by a table in the previous extension. -/
theorem exists_tables (hgood : I.Good β (I.le book β) (apply book β)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β)) {R : ZFSet.{u}}
    (hR : R = I.eval (apply book β) (genericSet (I.before hb hbf hβ) (I.res G β)))
    (hrefl : ∀ ξ ∈ I.W, ZFSet.pair ξ ξ ∈ R) {X : ZFSet.{u}} (hX : X ∈ M.carrier) :
    ∃ H : ZFSet.{u}, H ⊆ I.W ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R) ∧
      (∀ D ∈ (M.extend _ hK).carrier, (∀ ξ ∈ I.W, ∃ η ∈ D, η ∈ I.W ∧ ZFSet.pair η ξ ∈ R) →
        ∃ ξ ∈ H, ξ ∈ D) ∧
      ∀ C ∈ (M.extend _ hG).carrier, ∃ T ∈ (M.extend _ hK).carrier,
        (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T) ∧
        ∀ i ∈ X, i ∈ C ↔ ∃ ζ ∈ H, ZFSet.pair ζ i ∈ T := by
  subst hR
  have hβM : β ∈ M.carrier := I.stage_mem (ZFSet.mem_insert_of_mem _ hβ)
  have hαM := I.stage_mem hα
  have hW := I.W_mem
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hβ' := ZFSet.mem_insert_of_mem I.L hβ
  let P := I.before hb hbf hβ
  let Q := I.poset book hb hbf (insert β β) hα
  have hres {p : ZFSet.{u}} (hp : p ∈ G) : restrict p β ∈ I.res G β :=
    I.restrict_mem_res hb hbf hG hs hβ' hp
  have hfn {p : ZFSet.{u}} (hp : p ∈ Q.P) := ((I.mem_conds hαM).mp hp).2.2.1
  let H := ZFSet.sep (fun ξ ↦ ∃ p ∈ genericSet Q G, ZFSet.pair β ξ ∈ p) I.W
  have hmem {ξ : ZFSet.{u}} : ξ ∈ H ↔ ξ ∈ I.W ∧ ∃ p ∈ G, ZFSet.pair β ξ ∈ p :=
    ZFSet.mem_sep.trans (and_congr_right fun _ ↦ exists_congr fun p ↦
      and_congr_left fun _ ↦ mem_genericSet hG.subset)
  have hgen : ∀ D ∈ (M.extend _ hK).carrier, (∀ ξ ∈ I.W, ∃ η ∈ D, η ∈ I.W ∧ ZFSet.pair η ξ ∈
      I.eval (apply book β) (genericSet (I.before hb hbf hβ) (I.res G β))) →
        ∃ ξ ∈ H, ξ ∈ D := fun D hD hd ↦ by
    obtain ⟨τ, hτ, hn, rfl⟩ := hD
    obtain ⟨g, hg, -, hgτ⟩ := ccc_nice_antichain_map M P hW hτ hn
    have hAM := antichainsIn_mem (M := M.carrier) P
    obtain ⟨hgM, hgf⟩ := (mem_funsIn hW hAM).mp hg
    have hgn := isFunction_of_isFunc hgf
    have hga {ξ : ZFSet.{u}} (hξ : ξ ∈ I.W) : ZFSet.pair ξ (apply g ξ) ∈ g :=
      pair_apply_mem hgn (dom_eq_of_isFunc hgf ▸ hξ)
    have hPM := P.P_mem
    have hPle := P.le_mem
    have hQM := Q.P_mem
    have hQle := Q.le_mem
    let U := ZFSet.sep (fun q ↦ ∃ η ∈ I.W, ZFSet.pair β η ∈ q ∧ ∃ A ∈ antichainsIn M.carrier P,
      ZFSet.pair η A ∈ g ∧ ∃ t ∈ A, ZFSet.pair (restrict q β) t ∈ P.le) Q.P
    have hU : U ∈ M.carrier := sep_mem_of_definable (by zfdef) hQM
    have hhit {q : ZFSet.{u}} (hq : q ∈ G) (hqU : q ∈ U) : ∃ ξ ∈ H, ξ ∈ val (I.res G β) τ := by
      obtain ⟨-, η, hη, hqη, A, hA, hηA, t, ht, hle⟩ := ZFSet.mem_sep.mp hqU
      refine ⟨η, hmem.mpr ⟨hη, q, hq, hqη⟩, (hgτ η hη _ hK).mpr ⟨t, ?_, ?_⟩⟩
      · rwa [apply_eq_of_mem hgn hηA]
      · exact hK.upward (hres hq) (((mem_antichainsIn P).mp hA).2.1 ht) hle
    let V := ZFSet.sep (fun q ↦ q ∈ U ∨ ∀ r ∈ U, ZFSet.pair r q ∉ Q.le) Q.P
    have hV : V ∈ M.carrier := sep_mem_of_definable (by zfdef) hQM
    obtain ⟨q, hqG, hqV⟩ := hG.meets_dense V hV fun p hp ↦ by
      by_cases h : ∃ r ∈ U, ZFSet.pair r p ∈ Q.le
      · obtain ⟨r, hr, hrp⟩ := h
        exact ⟨r, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hr).1, .inl hr⟩, hrp⟩
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun r hr hrp ↦ h ⟨r, hr, hrp⟩⟩, Q.le_refl p hp⟩
    rcases (ZFSet.mem_sep.mp hqV).2 with hqU | hno
    · exact hhit hqG hqU
    · exfalso
      have hq := hG.subset hqG
      obtain ⟨ξ, hξ, hξq⟩ : ∃ ξ ∈ I.W, β ∈ dom q → apply q β = ξ := by
        by_cases h : β ∈ dom q
        · exact ⟨_, I.apply_mem_aleph1 hα hq h, fun _ ↦ rfl⟩
        · exact ⟨∅, I.zero, fun h' ↦ (h h').elim⟩
      obtain ⟨η, hηD, hη, hηξ⟩ := hd ξ hξ
      obtain ⟨t, ht, htK⟩ := (hgτ η hη _ hK).mp hηD
      have htβ := hK.subset htK
      have htr := I.restrict_eq_self hβM htβ
      have htd : β ∉ dom t := fun h ↦ by
        obtain ⟨ζ, h⟩ := mem_dom.mp h
        exact ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (((I.mem_conds hβM).mp htβ).2.1 h)).1
      obtain ⟨w, hw, hwK, hwη, hwq, hwt⟩ := I.exists_ext (hβ := hβ) (hα := hα) hK hq
        (I.conds_mono hβM hαM hs htβ) (hres hqG) (htr.symm ▸ htK) hη
        (fun h ↦ (hξq h).symm ▸ hηξ) fun h ↦ (htd h).elim
      refine hno w (ZFSet.mem_sep.mpr ⟨hw, η, hη, hwη, _, apply_mem_codomain hgf hη, hga hη, t, ht,
        ?_⟩) hwq
      have := I.iter_le_restrict hα hβ' hs hwt
      rwa [htr] at this
  refine ⟨H, ZFSet.sep_subset, fun ξ hξ η hη ↦ ?_, hgen, fun C hC ↦ ?_⟩
  · obtain ⟨-, p, hp, hpξ⟩ := hmem.mp hξ
    obtain ⟨-, q, hq, hqη⟩ := hmem.mp hη
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    obtain ⟨ζ, hζ, h1⟩ := I.last_rel (hβ := hβ) (hα := hα) hK hgood hrp (hres hr) hpξ
    obtain ⟨ζ', hζ', h2⟩ := I.last_rel (hβ := hβ) (hα := hα) hK hgood hrq (hres hr) hqη
    obtain rfl := (hfn (hG.subset hr)).2 _ _ _ hζ hζ'
    exact ⟨ζ, hmem.mpr ⟨(I.mem_eval.mp h1).1, r, hr, hζ⟩, h1, h2⟩
  · have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    obtain ⟨E, hE, hmono, hCE⟩ := exists_decisions M Q hG hC hX
    let g := genericSet P (I.res G β)
    have hg : g ∈ (M.extend _ hK).carrier := genericSet_mem_genericExtension _ hK.toIsFilter
    have hgm {p : ZFSet.{u}} : p ∈ g ↔ p ∈ I.res G β := mem_genericSet hK.subset
    let T := ZFSet.sep (fun z ↦ ∃ ζ ∈ I.W, ∃ i ∈ X, z = ZFSet.pair ζ i ∧ ∃ p ∈ Q.P,
      ZFSet.pair p i ∈ E ∧ ZFSet.pair β ζ ∈ p ∧ restrict p β ∈ g) (ZFSet.prod I.W X)
    have hT : T ∈ (M.extend _ hK).carrier :=
      table_mem (hsub hβM) (hsub hW) (hsub hX) (hsub Q.P_mem) (hsub hE) hg
    have hTm {ζ i : ZFSet.{u}} : ZFSet.pair ζ i ∈ T ↔ ζ ∈ I.W ∧ i ∈ X ∧ ∃ p ∈ Q.P,
        ZFSet.pair p i ∈ E ∧ ZFSet.pair β ζ ∈ p ∧ restrict p β ∈ I.res G β := by
      refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, p, h3, h4, h5, h6⟩ ↦
        ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, ζ, h1, i, h2, rfl, p, h3, h4, h5, hgm.mpr h6⟩⟩
      rintro ⟨-, ζ', h1, i', h2, he, p, h3, h4, h5, h6⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h1, h2, p, h3, h4, h5, hgm.mp h6⟩
    refine ⟨T, hT, fun ζ ζ' i hle h ↦ ?_, fun i hi ↦ ⟨fun hiC ↦ ?_, fun ⟨ζ, hζ, h⟩ ↦ ?_⟩⟩
    · obtain ⟨-, hi, p, hp, hpE, hpζ, hpK⟩ := hTm.mp h
      have hζ' := (I.mem_eval.mp hle).1
      have hpa := apply_eq_of_mem (hfn hp) hpζ
      obtain ⟨w, hw, hwK, hwζ, hwp, -⟩ := I.exists_ext (hβ := hβ) (hα := hα) hK hp hp hpK hpK hζ'
        (fun _ ↦ hpa.symm ▸ hle) fun _ ↦ hpa.symm ▸ hle
      exact hTm.mpr ⟨hζ', hi, w, hw, hmono _ _ _ hwp hpE, hwζ, hwK⟩
    · obtain ⟨p, hp, hpE⟩ := (hCE i hi).mp hiC
      obtain ⟨ξ, hξ, -⟩ := hgen I.W (hsub hW) fun ξ hξ ↦ ⟨ξ, hξ, hξ, hrefl ξ hξ⟩
      obtain ⟨-, p', hp', hpξ⟩ := hmem.mp hξ
      obtain ⟨r, hr, hrp, hrp'⟩ := hG.directed hp hp'
      obtain ⟨ζ, hζ, h1⟩ := I.last_rel (hβ := hβ) (hα := hα) hK hgood hrp' (hres hr) hpξ
      have hζW := (I.mem_eval.mp h1).1
      exact ⟨ζ, hmem.mpr ⟨hζW, r, hr, hζ⟩, hTm.mpr ⟨hζW, hi, r, hG.subset hr,
        hmono _ _ _ hrp hpE, hζ, hres hr⟩⟩
    · obtain ⟨-, q, hq, hqζ⟩ := hmem.mp hζ
      obtain ⟨-, -, p, hp, hpE, hpζ, hpK⟩ := hTm.mp h
      obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hpK.1 hq
      refine (hCE i hi).mpr ⟨p, hG.upward hr hp ?_, hpE⟩
      have hq' := hG.subset hq
      have h1 := (I.mem_le_iff (I.stage_subset hα) hαM).mp hrp
      have h2 := (I.mem_le_iff (I.stage_subset hα) hαM).mp hrq
      have hpr {γ x : ZFSet.{u}} (h : ZFSet.pair γ x ∈ p) (hγ : γ ∈ β) :
          ZFSet.pair γ x ∈ restrict p β := mem_restrict.mpr ⟨h, γ, hγ, x, rfl⟩
      have hγβ {γ : ZFSet.{u}} (hγ : γ ∈ dom p) : γ = β ∨ γ ∈ β :=
        ZFSet.mem_insert_iff.mp (I.mem_dom_or_lt hα hp hγ)
      refine (I.mem_le_iff (I.stage_subset hα) hαM).mpr ⟨h1.1, hp, fun γ hγ ↦ ?_, fun γ hγ hs' ↦ ?_⟩
      · rcases hγβ hγ with rfl | hlt
        · exact h2.2.2.1 (mem_dom.mpr ⟨_, hqζ⟩)
        · obtain ⟨x, hx⟩ := mem_dom.mp hγ
          exact h1.2.2.1 (mem_dom.mpr ⟨x, hpr hx hlt⟩)
      · rcases hγβ hγ with rfl | hlt
        · rw [apply_eq_of_mem (hfn hp) hpζ, ← apply_eq_of_mem (hfn hq') hqζ]
          exact h2.2.2.2 _ (mem_dom.mpr ⟨_, hqζ⟩) hs'
        · obtain ⟨x, hx⟩ := mem_dom.mp hγ
          have hx' := hpr hx hlt
          rw [apply_eq_of_mem (hfn hp) hx, ← apply_eq_of_mem (hfn (hG.subset hpK.1)) hx']
          exact h1.2.2.2 _ (mem_dom.mpr ⟨_, hx'⟩) hs'

end Frame

end TopologyByExample.Forcing
