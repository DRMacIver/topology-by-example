/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.JointFar.Poset
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# Meeting dense sets

Let `p` be a condition, `D` a dense set, `R` a relation in the family and `γ` a countable ordinal.
Then there is a countable ordinal `β` such that, whenever an ultrafilter with number below `ω₁` that
contains the set with number `β` of the sequence is inside `W`, some member of `D` below `p` has
`W` and the set with number `γ` in all its new ultrafilters. Otherwise the counterexamples `W` form
a promise which no member of `D` below `p` can keep.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E Z k B : ZFSet.{u}}
variable {D R W p q β γ : ZFSet.{u}}

/-- The set `D` has a member below `p` all of whose new ultrafilters contain `W` and the set with
number `γ` of the sequence. -/
def Hits (k B p D γ W : ZFSet.{u}) : Prop :=
  ∃ q ∈ D, JLe k B q p ∧ ∀ η ∈ sup q, η ∉ sup p → In k η W ∧ In k η (apply B γ)

/-- **Dense sets.** The members of a dense set below a condition can add ultrafilters containing any
given set around some late ultrafilter. -/
theorem JointSetting.exists_catch (S : JointSetting V E Z k B) (hR : R ∈ E)
    (hp : p ∈ jconds V E Z k B) (hDV : D ∈ V) (hDs : D ⊆ jconds V E Z k B)
    (hd : ∀ q ∈ jconds V E Z k B, ∃ r ∈ D, JLe k B r q) (hγ : γ ∈ aleph1In V) :
    ∃ β ∈ aleph1In V, ∀ ξ ∈ aleph1In V, In k ξ (apply B β) → ∀ W ∈ realsIn V, Inside V R k ξ W →
      Hits k B p D γ W := by
  by_contra! hno
  have h1 := aleph1In_mem (M := V)
  have hP := realsIn_mem (V := V)
  have hk := S.list_mem
  have hB := S.seq_mem
  have hRV := trans S.rels_mem hR
  have hpV := trans S.jconds_mem hp
  have hle := S.definable_jle
  have hHits : Definable1 V fun W ↦ Hits k B p D γ W := by
    unfold Hits In
    refine .bex' (.const hDV) (.and (hle.app (.var 0) (.const hpV)) (.ball' (defTerm_sup (.var 0))
      (.imp (.not (.mem' (.var 0) (.const (sup_mem hpV)))) (.and
        (.mem' (.pair (.var 0) (.var 2)) (.const hk))
        (.mem' (.pair (.var 0) (.const (trans hP (S.seq_reals hγ)))) (.const hk))))))
  obtain ⟨G, hG, hGf, hGs⟩ := exists_selector_of_definable h1 hP
    (P := fun α W ↦ (∃ ξ ∈ aleph1In V, In k ξ (apply B α) ∧ Inside V R k ξ W) ∧
      ¬ Hits k B p D γ W)
    (.and (.bex' (.const h1) (.and
      (.mem' (.pair (.var 0) (.apply (.const hB) (.var 1))) (.const hk))
      (definable_inside hk (.const hRV) (.var 0) (.var 2)))) (.not (hHits.app (.var 1))))
    fun α hα ↦ by
      obtain ⟨ξ, hξ, hξB, W, hW, hi, h⟩ := hno α hα
      exact ⟨W, hW, ⟨ξ, hξ, hξB, hi⟩, h⟩
  have hGF := isFunction_of_isFunc hGf
  have hGp : ZFSet.pair R G ∈ jproms V E k B := by
    refine mem_jproms.mpr ⟨hR, hG, hGf.1, fun α hα W _ h ↦ ?_, fun γ hγ ↦ ?_⟩
    · obtain ⟨ξ, hξ, h1, h2⟩ := (hGs α hα).1
      exact ⟨ξ, hξ, h1, apply_eq_of_mem hGF h ▸ h2⟩
    · have hα := isLimitOrdinal_aleph1In.2.2 γ hγ
      exact ⟨_, hα, _, apply_mem_codomain hGf hα,
        pair_apply_mem hGF ((dom_eq_of_isFunc hGf).symm ▸ hα), trivial, ZFSet.mem_insert _ _⟩
  -- a condition with this promise
  obtain ⟨β, hβ, hpβ, hγβ⟩ := exists_aleph1In_upper (mem_jconds hp).2.1 hγ
  have hs : ({ZFSet.pair R G} : ZFSet.{u}) ∈ ctbl V (jproms V E k B) := by
    have h := trans S.jproms_mem hGp
    exact (mem_ctbl S.jproms_mem).mpr ⟨singleton_mem h, fun x hx ↦
      ZFSet.mem_singleton.mp hx ▸ hGp, isCountableIn_singleton h⟩
  obtain ⟨hp', hle'⟩ := S.extend hp hβ hpβ (M := ∅) ((mem_ctbl S.marks_mem).mpr
    ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩) hs
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  obtain ⟨q, hq, hqp⟩ := hd _ hp'
  have hqp' := S.jle_trans hp hp' hqp hle'
  have hkeep := hqp.2.2.2.2 (ZFSet.pair R G) (by
    rw [prm_jcond]
    exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl)))
  rw [sup_jcond, fst_pair, snd_pair] at hkeep
  obtain ⟨-, -, -, -, hoft⟩ := mem_jproms.mp ((S.mem_prm (hDs hq)).2.1 hkeep)
  obtain ⟨α, hα, W, hW, h, -, -⟩ := hoft ∅ (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨hαW, h⟩ := pair_mem_restr.mp h
  refine (hGs α hα).2 (apply_eq_of_mem hGF hαW ▸ ⟨q, hq, hqp', fun η hη hηp ↦
    ⟨h η hη hηp, ?_⟩⟩)
  have := hqp.2.2.1 η hη (by rwa [sup_jcond])
  rw [ht_jcond] at this
  exact S.up this (S.seq_reals hγ) (S.seq_le hβ hγβ hγ)

end TopologyByExample.Forcing.FarRelationRows.Joint
