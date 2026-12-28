/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentNormality.Internal
public import TopologyByExample.Forcing.TreeNormality.UnpredictableModel
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Reading the two sides of a colouring

For separation, a relation between two points at the levels chosen by a normalising
function determines the colour of one from that of the other. For prediction on a stationary
set, sufficiently late answers determine the colour.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel

/-- Related points at the chosen levels must lie on the same side of the test set. -/
theorem Normalises.same_side {X E A p a b i k : ZFSet.{u}}
    (h : Normalises X ZFSet.omega E A p)
    (ha : a ∈ X) (hb : b ∈ X) (hi : i ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega)
    (hai : ZFSet.pair a i ∈ p) (hbk : ZFSet.pair b k ∈ p) (he : Rel₄ E a i b k) :
    a ∈ A ↔ b ∈ A :=
  ⟨fun ha' ↦ by_contra fun h' ↦ (h a ha' b hb h' i hi k hk hai hbk).1 he,
   fun hb' ↦ by_contra fun h' ↦ (h b hb' a ha h' k hk i hi hbk hai).2 he⟩

/-- At a point of correct prediction, membership is equivalent to an eventually
positive answer. -/
theorem mem_iff_of_not_mispredicts {W Q A r e : ZFSet.{u}}
    (h : ¬ Mispredicts W ZFSet.omega Q A r e) :
    e ∈ A ↔ ∃ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, n ∈ m → Answers W Q r e m := by
  constructor
  · intro he
    have h₁ : ¬ ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ ¬ Answers W Q r e m :=
      fun hp ↦ h (.inl ⟨he, hp⟩)
    push Not at h₁
    exact h₁
  · rintro ⟨n, hn, hp⟩
    by_contra he
    refine h (.inr ⟨he, fun k hk ↦ ?_⟩)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨zfNat (i + j + 1), zfNat_mem_omega _, zfNat_mem_iff.mpr (by omega),
      hp _ (zfNat_mem_omega _) (zfNat_mem_iff.mpr (by omega))⟩

/-- If two normalisations agree below a cut and their test sets differ at `g`, the
larger of the two indices at `g` separates it from all points below the cut. -/
theorem Normalises.cut_of_opposite {W d g E F T U p q : ZFSet.{u}}
    (hn : Normalises W ZFSet.omega E T p) (hn' : Normalises W ZFSet.omega F U q)
    (hm : Monotone₄ W ZFSet.omega E) (hd : d ⊆ W) (hg : g ∈ W)
    (hp : ZFSet.IsFunc W ZFSet.omega p) (hq : ZFSet.IsFunc W ZFSet.omega q)
    (hs : ∀ b ∈ d, ∀ i ∈ ZFSet.omega, ZFSet.pair b i ∈ p → ZFSet.pair b i ∈ q)
    (he : ∀ b ∈ d, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, Rel₄ E b i g j → Rel₄ F b i g j)
    (ht : ∀ b ∈ d, b ∈ T ↔ b ∈ U) (hne : ¬ (g ∈ T ↔ g ∈ U)) :
    ∃ j ∈ ZFSet.omega, ∀ b ∈ d, ∀ i ∈ ZFSet.omega, ZFSet.pair b i ∈ p → ¬ Rel₄ E b i g j := by
  have h₁ := apply_mem_codomain hp hg
  have h₂ := apply_mem_codomain hq hg
  obtain ⟨j, hj, hpj, hqj⟩ : ∃ j ∈ ZFSet.omega, apply p g ⊆ j ∧ apply q g ⊆ j := by
    rcases (isOrdinal_omega.mem h₁).subset_total (isOrdinal_omega.mem h₂) with h | h
    exacts [⟨_, h₂, h, subset_rfl⟩, ⟨_, h₁, subset_rfl, h⟩]
  refine ⟨j, hj, fun b hb i hi hpi hrel ↦ hne ?_⟩
  have h (k) (hk : k ∈ ZFSet.omega) (hs : k ⊆ j) :=
    hm b (hd hb) i hi g hg j hj i hi k hk subset_rfl hs hrel
  have x := hn.same_side (hd hb) hg hi h₁ hpi (pair_apply_mem_of_isFunc hp hg) (h _ h₁ hpj)
  have y := hn'.same_side (hd hb) hg hi h₂ (hs b hb i hi hpi)
    (pair_apply_mem_of_isFunc hq hg) (he b hb i hi _ h₂ (h _ h₂ hqj))
  exact x.symm.trans ((ht b hb).trans y)

/-- Correct predictions agree if the predictors and the questions they answer agree below
the point of prediction. -/
theorem mem_iff_of_predictions {W e Q Q' A A' r r' : ZFSet.{u}}
    (h : ¬ Mispredicts W ZFSet.omega Q A r e) (h' : ¬ Mispredicts W ZFSet.omega Q' A' r' e)
    (hr : ∀ a ∈ e, ∀ i ∈ W, ZFSet.pair a i ∈ r ↔ ZFSet.pair a i ∈ r')
    (hQ : ∀ m ∈ ZFSet.omega, ∀ a ∈ e, ∀ i ∈ W, ZFSet.pair a i ∈ r →
      (Rel₄ Q e m a i ↔ Rel₄ Q' e m a i)) :
    e ∈ A ↔ e ∈ A' := by
  rw [mem_iff_of_not_mispredicts h, mem_iff_of_not_mispredicts h']
  refine exists_congr fun _ ↦ and_congr_right fun _ ↦ forall_congr' fun m ↦
    forall_congr' fun hm ↦ forall_congr' fun _ ↦ ?_
  refine exists_congr fun a ↦ and_congr_right fun ha ↦ exists_congr fun i ↦
    and_congr_right fun hi ↦ ?_
  rw [← hr a ha i hi]
  exact and_congr_right (hQ m hm a ha i hi)

end TopologyByExample.Forcing.CoherentNormality
