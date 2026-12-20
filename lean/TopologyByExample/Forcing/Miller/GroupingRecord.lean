/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.GroupingBound

/-!
# Record values in finite sequences

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerGrouping

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]
    {t u i j v w k l n m a : ZFSet.{u}}

/-- The value at position i is greater than all previous values. -/
def Record (t i v : ZFSet.{u}) :=
  ZFSet.pair i v ∈ t ∧ ∀ j ∈ i, ∀ w ∈ ZFSet.omega, ZFSet.pair j w ∈ t → w ∈ v

/-- All record values above k belong to a. -/
def Good (a k t : ZFSet.{u}) :=
  ∀ i ∈ ZFSet.omega, ∀ v ∈ ZFSet.omega, k ∈ v → Record t i v → v ∈ a

theorem record_def (t i v : ℕ) : DefinablePred M (fun ρ ↦ Record (ρ t) (ρ i) (ρ v)) :=
  (PureDelta0.pair_mem i v t).toDefinablePred.and
    (DefinablePred.ball trans i (DefinablePred.ball_const trans omega_mem
      ((PureDelta0.pair_mem 1 0 (t + 2)).imp (PureDelta0.mem 0 (v + 2))).toDefinablePred))

theorem good_def (a k t : ℕ) : DefinablePred M (fun ρ ↦ Good (ρ a) (ρ k) (ρ t)) :=
  DefinablePred.ball_const trans omega_mem (DefinablePred.ball_const trans omega_mem
    ((PureDelta0.mem (k + 2) 0).toDefinablePred.imp
      ((record_def (t + 2) 1 0).imp (PureDelta0.mem 0 (a + 2)).toDefinablePred)))

private theorem Record.extend (hr : Record t i v) (ht : t ∈ finSeqs ZFSet.omega)
    (hu : u ∈ finSeqs ZFSet.omega) (hs : t ⊆ u) : Record u i v := by
  refine ⟨hs hr.1, fun j hj w hw he ↦ ?_⟩
  have hi : i ∈ dom t := mem_dom.mpr ⟨v, hr.1⟩
  have hj' := (isOrdinal_omega.mem (finSeqs_dom_mem_omega ht)).isTransitive _ hi hj
  obtain ⟨w', hw'⟩ := mem_dom.mp hj'
  have heq := (finSeqs_isFunction hu).2 _ _ _ he (hs hw')
  exact hr.2 j hj w hw (heq.symm ▸ hw')

theorem Good.prefix (hg : Good a k u) (ht : t ∈ finSeqs ZFSet.omega)
    (hu : u ∈ finSeqs ZFSet.omega) (hs : t ⊆ u) : Good a k t :=
  fun i hi v hv hk hr ↦ hg i hi v hv hk (hr.extend ht hu hs)

private theorem value_bound (hb : MillerBounded n t) (he : ZFSet.pair i v ∈ t) : v ∈ n := by
  obtain ⟨_, _, w, hw, hpair⟩ := hb _ he
  exact (ZFSet.pair_inj.mp hpair).2.symm ▸ hw

theorem good_of_bounded (hb : MillerBounded k t) : Good a k t :=
  fun _ _ _ _ hk hr ↦ (ZFSet.mem_asymm hk (value_bound hb hr.1)).elim


/-- After a large child, every new record in the bounded extension lies
in the corresponding interval. -/
theorem Good.extend (hg : Good a k t) (ht : t ∈ finSeqs ZFSet.omega)
    (hu : u ∈ finSeqs ZFSet.omega) (hl : l ∈ ZFSet.omega) (hn : n ∈ l)
    (hs : snoc t l ⊆ u) (hb : MillerBounded m u) (hm : m ∈ ZFSet.omega)
    (hint : ∀ i ∈ ZFSet.omega, n ⊆ i → i ⊆ m → i ∈ a) : Good a k u := by
  have htu : t ⊆ u := fun _ h ↦ hs (subset_snoc _ _ h)
  have hchild : ZFSet.pair (dom t) l ∈ u := hs (mem_snoc.mpr (.inl rfl))
  intro i hi v hv hkv hr
  have hvm := (isOrdinal_omega.mem hm).isTransitive _ (value_bound hb hr.1)
  rcases (isOrdinal_omega.mem hi).mem_trichotomous
      (isOrdinal_omega.mem (finSeqs_dom_mem_omega ht)) with h | rfl | h
  · obtain ⟨v', hv'⟩ := mem_dom.mp h
    have he := (finSeqs_isFunction hu).2 _ _ _ hr.1 (htu hv')
    exact hg i hi v hv hkv ⟨he.symm ▸ hv', fun j hj w hw he ↦ hr.2 j hj w hw (htu he)⟩
  · have he := (finSeqs_isFunction hu).2 _ _ _ hr.1 hchild
    exact hint v hv ((isOrdinal_omega.mem hv).isTransitive _ (he.symm ▸ hn)) hvm
  · have hnl := (isOrdinal_omega.mem hv).isTransitive _ (hr.2 _ h l hl hchild) hn
    exact hint v hv ((isOrdinal_omega.mem hv).isTransitive _ hnl) hvm

end TopologyByExample.Forcing.MillerGrouping
