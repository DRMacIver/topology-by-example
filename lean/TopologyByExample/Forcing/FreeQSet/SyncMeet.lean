/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.SyncFill
public import TopologyByExample.Forcing.HechlerSplitting.Transfer

/-!
# Meeting a dense set while retaining synchronization

Prepare the requested side over the joint domain of the old conditions. After
a further extension into the dense set the other sides can be left unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.FreeQSet.Sync

open TransitiveModel

variable {M : CTM.{u}} {R e δ ξ m : ZFSet.{u}} {ι : Type v} {c : ι → Bool}
  {p q : ι → ZFSet.{u}}

private theorem replace_side (ha : Sync M e δ ξ m c p) (i : ι)
    (hF : IsFunction (apply e (q i)))
    (hf : ∀ x l, ZFSet.pair x l ∈ apply e (q i) → Fits e δ ξ m c p i x l)
    (he : ∀ j, j ≠ i → q j = p j) : Sync M e δ ξ m c q := by
  constructor
  · intro k t b η n l r hη hl hr
    by_cases ht : t = i
    · subst t
      by_cases hk : k = i
      · subst k
        exact hF.2 _ _ _ hl hr
      rw [he k hk] at hl
      exact ((hf _ _ hr b η n rfl k _ hl).1 hη).symm
    rw [he t ht] at hr
    by_cases hk : k = i
    · subst k
      exact (hf _ _ hl b η n rfl t _ hr).1 hη
    rw [he k hk] at hl
    exact ha.low k t hη hl hr
  intro k t n l r hn hl hr
  by_cases ht : t = i
  · subst t
    by_cases hk : k = i
    · subst k
      exact iff_of_true (hF.2 _ _ _ hl hr) rfl
    rw [he k hk] at hl
    rw [eq_comm, show c k = c i ↔ c i = c k from eq_comm]
    exact (hf _ _ hr _ _ n rfl k _ hl).2 rfl rfl hn
  rw [he t ht] at hr
  by_cases hk : k = i
  · subst k
    exact (hf _ _ hl _ _ n rfl t _ hr).2 rfl rfl hn
  rw [he k hk] at hl
  exact ha.colour k t hn hl hr

/-- Meet a dense subset on any prescribed side. -/
theorem meet [Finite ι] (ha : Sync M e δ ξ m c p) (h : CohenCopy M R e)
    (hpre : Hechler.IsPre (aleph1In M.carrier) R) (hp : ∀ i, p i ∈ aleph1In M.carrier)
    (hξ : ξ ∉ δ) (i : ι) {D : ZFSet.{u}}
    (hd : ∀ a ∈ aleph1In M.carrier, ∃ b ∈ D, ZFSet.pair b a ∈ R) :
    ∃ q, (∀ j, ZFSet.pair (q j) (p j) ∈ R) ∧ Sync M e δ ξ m c q ∧ q i ∈ D := by
  classical
  obtain ⟨Q, hQ, hsub, hfit⟩ := ha.prepare h hp hξ i
  obtain ⟨a, ha', rfl⟩ := h.onto Q hQ
  obtain ⟨b, hb, hba⟩ := hd a ha'
  have hb' := hpre.left hba
  have hP := apply_mem_codomain h.func hb'
  let q (j) := if j = i then b else p j
  have hqi : q i = b := ite_eq_left rfl
  have he (j) (hj : j ≠ i) : q j = p j := ite_eq_right hj
  refine ⟨q, fun j ↦ ?_, ha.replace_side i ?_ ?_ he, hqi.symm ▸ hb⟩
  · by_cases hj : j = i
    · subst j
      rw [hqi]
      exact hpre.trans _ _ _ hba ((h.le _ ha' _ (hp i)).mpr hsub)
    rw [he _ hj]
    exact hpre.refl _ (hp j)
  · rw [hqi]
    exact ((mem_cohenPoset_P _).mp hP).2.2.1
  rw [hqi]
  exact hfit _ hP ((h.le _ hb' _ ha').mp hba)

end TopologyByExample.Forcing.FreeQSet.Sync
