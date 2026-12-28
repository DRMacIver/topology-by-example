/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Fraction
public import TopologyByExample.Forcing.Cichon.Preparation.Pattern

/-!
# Preservation by projection

Thin conditions witnessing a putative failure to a common tail threshold.
Project the witnesses to a window before their last shared round, retaining
a large family of successes. Induction now applies even if the original
bound had support unbounded in the rounds of the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation.Engine

variable {I L ι : Type u} [Zero L]

theorem map_emb_emb {d : Layout I} (E : Engine d L) {s v t : Window d}
    (h : s ≤ v) (k : v ≤ t) (x : RealName (E.Val s)) :
    mapReal (E.emb k) (mapReal (E.emb h) x) = mapReal (E.emb (h.trans k)) x := by
  funext n
  apply NatName.ext
  funext j
  exact E.emb_emb h k ((x n).val j)

theorem map_emb_refl {d : Layout I} (E : Engine d L) {s : Window d}
    (x : RealName (E.Val s)) : mapReal (E.emb le_rfl) x = x := by
  funext n
  apply NatName.ext
  funext j
  exact E.emb_refl ((x n).val j)

variable {A R : Type u} [LinearOrder A] [WellFoundedLT A] [LinearOrder R]
variable {D : Schedule I A R} {E : Engine D.layout L} {s t : Window D.layout}
variable {κ : Cardinal.{u}} {P : Pattern.{u}}

theorem preserve (hκ : κ.IsRegular) (hu : ℵ₀ < κ)
    (hc : ∀ i, (E.atStep i).Preserves κ P.strict)
    (x : ι → RealName (E.Val s)) (hx : P.Strong κ x) (h : s ≤ t) :
    P.Strong κ (fun i => mapReal (E.emb h) (x i)) := by
  refine Schedule.window_induction s
    (fun v => ∀ hv : s ≤ v, P.Strong κ (fun i => mapReal (E.emb hv) (x i)))
    ?_ t h h
  intro t ht ih _ y
  by_contra hn
  obtain ⟨N, J, hsize, htail⟩ := uniform_tail hκ hu
    (fun i => P.test (mapReal (E.emb ht) (x i)) y) (le_of_not_gt hn)
  choose p hp using fun i : J => exists_basic (htail i i.property)
  obtain ⟨v, hv, he, hvt, K, hK, w, hw, k, hk, hfrac⟩ :=
    Matrix.peel_fraction E hκ hu hc ht p hsize
  let f (i : ι) := mapReal (E.emb hv) (x i)
  have hold : P.Strong κ f := by
    rcases he with rfl | he
    · simpa only [f, map_emb_refl] using hx
    · exact ih _ hv he hv
  let g : K → ι := fun i => i.val.val
  obtain ⟨z, hz⟩ := P.project (E.emb hvt) w _ k hk hfrac
    (fun i : K => f (g i)) y N (fun i n hn => by
      dsimp only [f]
      rw [E.map_emb_emb]
      exact (hp i).trans (iInf₂_le n hn))
  let bad := {j | tailValue (P.test (f j) z) ≠ ⊥}
  have hbad (i : K) : g i ∈ bad := by
    have hle : w i ≤ tailValue (P.test (f (g i)) z) :=
      le_iSup_of_le N (le_iInf₂ fun n hn => hz i n hn)
    exact fun he => hw i (bot_unique (hle.trans he.le))
  have hle : #K ≤ #bad := mk_le_of_injective (f := fun i : K => (⟨g i, hbad i⟩ : bad))
    (fun _ _ he => Subtype.ext (Subtype.ext (congrArg (fun j : bad => j.val) he)))
  exact (hold z).not_ge (hK.trans hle)

end TopologyByExample.Forcing.Preparation.Engine
