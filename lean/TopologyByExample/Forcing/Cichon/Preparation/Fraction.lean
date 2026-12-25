/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Uniform
public import TopologyByExample.Forcing.Cichon.Preparation.Merge

/-!
# A common fraction survives projection

At each shared coordinate keep a subfamily of at least the prescribed size
which has a common extension there. The old Boolean value can be refined to
decide the new label. The loss in size is bounded by the product of the
finitely many local factors, and the remaining supports are disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation.Engine

variable {I L ι : Type u} [Zero L] {d : Layout I} {E : Engine d L}
variable {v t : Window d} {r : Set I} {κ : Cardinal.{u}} {strict : Bool}
variable {h : Band v t r} {F : ∀ i, (E.atStep i).Profile κ strict}
variable {p : ι → Assignment I L} {w : ι → E.Val v} {n : I → ℕ}

namespace Uniform

private theorem one (u : Uniform h F p w n) (i : I) (hi : i ∈ r)
    (J : Finset ι) (x : E.Val v) (hx : x ≠ ⊥) (hw : ∀ j ∈ J, x ≤ w j) :
    ∃ K ⊆ J, J.card ≤ Step.factor strict (n i) * K.card ∧
      ∃ a, x ⊓ E.emb (h.before i hi) (⨅ j ∈ K, (E.atStep i).rel a (p j i)) ≠ ⊥ := by
  have h₀ : x ≤ E.emb (h.before i hi) (⨅ j ∈ J, (F i).weight (p j i) (n i)) := by
    rw [map_iInf]
    refine le_iInf fun j => ?_
    rw [map_iInf]
    exact le_iInf fun hj => (hw j hj).trans (u.rate i hi j)
  have h₁ := (F i).gather J (fun j => p j i) (n i)
    (fun j _ k _ => u.key i hi j k)
  have h₂ := h₀.trans (OrderHomClass.mono (E.emb (h.before i hi)) h₁)
  by_contra! hn
  apply hx
  rw [← inf_eq_left.mpr h₂]
  simp only [map_iSup, inf_iSup_eq]
  exact bot_unique (iSup_le fun K => iSup₂_le fun hK hc => iSup_le fun a => (hn K hK hc a).le)

private theorem many (u : Uniform h F p w n) (s : Set I) (hs : s.Finite)
    (hr : s ⊆ r) :
    ∃ k : ℕ, (strict = true → k = 1) ∧
      ∀ (J : Finset ι) (x : E.Val v), x ≠ ⊥ → (∀ j ∈ J, x ≤ w j) →
      ∃ K ⊆ J, J.card ≤ k * K.card ∧ ∃ y : E.Val v, y ≠ ⊥ ∧ y ≤ x ∧
        ∀ i, ∀ hi : i ∈ s, ∃ a, y ≤ E.emb (h.before i (hr hi))
          (⨅ j ∈ K, (E.atStep i).rel a (p j i)) := by
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    exact ⟨1, fun _ => rfl, fun J x hx _ =>
      ⟨J, Finset.Subset.refl _, by simp, x, hx, le_rfl, by simp⟩⟩
  | @insert i s _ _ ih =>
    have hi := hr (Set.mem_insert i s)
    obtain ⟨k, hk, hg⟩ := ih (fun _ hj => hr (Set.mem_insert_of_mem _ hj))
    refine ⟨k * Step.factor strict (n i), ?_, ?_⟩
    · intro he
      rw [hk he, he]
      simp only [Step.factor, ↓reduceIte, mul_one]
    intro J x hx hJ
    obtain ⟨M, hM, hcard, y, hy, hyx, ha⟩ := hg J x hx hJ
    obtain ⟨K, hK, hcard', a, hpos⟩ := u.one i hi M y hy (fun j hj => hyx.trans (hJ j (hM hj)))
    refine ⟨K, hK.trans hM, ?_, _, hpos, inf_le_of_left_le hyx, ?_⟩
    · rw [mul_assoc]
      exact hcard.trans (Nat.mul_le_mul_left k hcard')
    · intro l hl
      rcases hl with rfl | hl'
      · exact ⟨a, inf_le_right⟩
      obtain ⟨b, hb⟩ := ha l hl'
      refine ⟨b, inf_le_of_left_le (hb.trans (OrderHomClass.mono _ ?_))⟩
      exact le_iInf₂ fun j hj => iInf₂_le j (hK hj)

theorem fraction (u : Uniform h F p w n) (hsep : Separated v t r p Set.univ) :
    ∃ k : ℕ, (strict = true → k = 1) ∧ Fraction (E.emb h.le) w (fun j => E.basic t (p j)) k := by
  obtain ⟨k, hk, hg⟩ := u.many r h.finite Set.Subset.rfl
  refine ⟨k, hk, fun J x hx hJ => ?_⟩
  obtain ⟨K, hK, hcard, y, hy, hyx, ha⟩ := hg J x hx hJ
  have hm := band_merge h p K (hsep.mono (Set.subset_univ _)) y hy
    (fun j hj => (hyx.trans (hJ j (hK hj))).trans (u.below j)) ha
  exact ⟨K, hK, hcard, fun he => hm (bot_unique
    ((inf_le_inf_right _ (OrderHomClass.mono _ hyx)).trans he.le))⟩

end Uniform

namespace Matrix

variable {A R : Type u} [LinearOrder A] [WellFoundedLT A] [LinearOrder R]
variable {D : Schedule I A R} (E : Engine D.layout L) {s t : Window D.layout}

/-- On a sufficiently large subfamily one can project to a strictly earlier
window, or to the starting window, with a fixed bound on the loss. -/
theorem peel_fraction (hκ : κ.IsRegular) (hu : ℵ₀ < κ)
    (hc : ∀ i, (E.atStep i).Preserves κ strict)
    (hle : s ≤ t) (p : ι → Assignment I L) (hsize : κ ≤ #ι) :
    ∃ v, s ≤ v ∧ (v = s ∨ Schedule.Earlier s v t) ∧
      ∃ (hvt : v ≤ t) (K : Set ι), κ ≤ #K ∧ ∃ w : K → E.Val v, (∀ j, w j ≠ ⊥) ∧
      ∃ k : ℕ, (strict = true → k = 1) ∧
        Fraction (E.emb hvt) w (fun j : K => E.basic t (p j)) k := by
  obtain ⟨v, r, J, hsv, he, hband, hJ, hdis⟩ := Schedule.peel hle hκ hu hsize p
  let G (i : I) := Classical.choice ((hc i).profile hu)
  obtain ⟨K, hK, hs, w, n, hw⟩ := select_uniform hband G p hκ hu hJ
  refine ⟨v, hsv, he, hband.le, K, hs, w, hw.positive, hw.fraction ?_⟩
  intro j _ k _ hjk
  exact hdis (hK j.property) (hK k.property) (fun he => hjk (Subtype.ext he))

end Matrix

end TopologyByExample.Forcing.Preparation.Engine
