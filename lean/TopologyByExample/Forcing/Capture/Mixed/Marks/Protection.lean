/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Avoid
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Model

/-!
# Meeting a product dense set while protecting finitely many paths

Elementarity places the finite avoidance bound below the height of
the submodel. At that bound cut the prescribed paths and apply
fullness of the pattern trace to choose a witness inside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- An avoidance bound can be found in the submodel. -/
theorem Sufficient.reflect (hk : Model V θ K) (h : Parameters P A K)
    (hd : D ∈ K) (hp : p ∈ K) (hα : α ∈ K) (hs : s ∈ K)
    (hex : ∃ β ∈ aleph1In V, Sufficient P D p α s β) :
    ∃ β ∈ Model.height V K, Sufficient P D p α s β := by
  have hr : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 3 ⊆ ρ 0 ∧
      ∀ t ∈ ρ 5, Level t (ρ 0) → Above t (ρ 4) →
        ∀ q ∈ ρ 6, ∃ u ∈ ρ 6, ZFSet.pair u q ∈ ρ 7 ∧ Admits (ρ 7) (ρ 1) (ρ 2) u (ρ 0) t) :=
    (PureDelta0.subset 3 0).and (.ball 5 ((pure_level 0 1).imp
      ((pureDelta0_above 0 5).imp (.ball 7 (.bex 8 ((PureDelta0.pair_mem 0 1 10).and
        (pure_admits 10 4 5 0 3 2)))))))
  obtain ⟨β, hβK, hβ, hβ'⟩ := hk.witness (hk.aleph1 hp) hr [D, p, α, s, fins V, P.P, P.le]
    (by simp [hd, hp, hα, hs, h.finite, h.order, h.relation]) (fun _ _ ↦ Iff.rfl) hex
  exact ⟨_, mem_height hβK hβ, hβ'⟩

/-- Use a full trace on the pattern order to find the promised
dense-set witness inside the submodel. -/
theorem Sufficient.meet (he : Sufficient P D p α s β) (hk : Model V θ K)
    (h : Parameters P A K) (hd : D ∈ K) (hp : p ∈ K) (hβ : β ∈ K)
    (ht : t ∈ fins V) (htk : t ∈ K) (hl : Level t β) (ha : Above t s)
    (hg : Full P K G) :
    ∃ u ∈ K, u ∈ G ∧ ∃ e ∈ D, e ∈ K ∧ Works P.le p u β t e := by
  let B := ZFSet.sep (fun q ↦ Admits P.le D p q β t) P.P
  have hb : B ∈ K := hk.sep h.order (pure_admits 1 2 3 0 4 5) [P.le, D, p, β, t]
    (by simp [hd, hp, hβ, htk, h.relation]) (fun _ _ ↦ Iff.rfl)
  have hd' : P.IsDense B := by
    intro q hq
    obtain ⟨u, hu, huq, hh⟩ := he.2 _ ht hl ha _ hq
    exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, hh⟩, huq⟩
  obtain ⟨u, hu, huk, hug⟩ := hg _ hb ZFSet.sep_subset hd'
  obtain ⟨e, hek, hed, he⟩ := hk.witness hd (P := Works P.le p u β t)
    (pure_works 1 2 3 4 5 0) [P.le, p, u, β, t]
    (by simp [hp, huk, hβ, htk, h.relation]) (fun _ _ ↦ Iff.rfl) (ZFSet.mem_sep.mp hu).2
  exact ⟨_, huk, hug, _, hed, hek, he⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- A dense set in the product can be met below a model condition,
following a full trace and keeping all the prescribed paths free. -/
theorem free_extension (h : Sound P A) (hk : Model M.carrier θ K)
    (hd : D ∈ K) (hs : D ⊆ (prodPoset (poset P h.mem) P).P)
    (hd' : (prodPoset (poset P h.mem) P).IsDense D)
    (hp : Condition P A a F) (hpk : pack P A a F ∈ K) (hg : Full P K G)
    (hB : Paths M.carrier A K (Model.height M.carrier K) B) (hf : Free B a) :
    ∃ b H, pack P A b H ∈ K ∧ (poset P h.mem).Le (pack P A b H) (pack P A a F) ∧
      Free B b ∧ ∃ v ∈ K, ZFSet.pair (pack P A b H) v ∈ D ∧ ∃ u ∈ K, u ∈ G ∧ P.Le u v := by
  have hpar := parameters hk ((pack_mem h.mem).mpr hp) hpk
  obtain ⟨α, hα, hb⟩ := hp.model_bound hk hpk
  obtain ⟨hαk, hα'⟩ := ZFSet.mem_inter.mp hα
  have h₁ := sufficient h (hk.trans hd) hd' hp hα' hb (hB.fins (α := α))
    hB.within level_cut (free_cut hf)
  obtain ⟨β, hβ, hβ'⟩ := Sufficient.reflect hk hpar hd hpk hαk (hB.cut_mem hk hαk) h₁
  have hβk := (ZFSet.mem_inter.mp hβ).1
  obtain ⟨u, huk, hug, e, hed, hek, r, v, rfl, hr, huv, hh⟩ :=
    hβ'.meet hk hpar hd hpk hβk hB.fins (hB.cut_mem hk hβk) level_cut
      (above_cut hB.branch hα hβ'.1) hg
  obtain ⟨hrk, hvk⟩ := hk.unpair hek
  have hrc := (ZFSet.pair_mem_prod.mp (hs hed)).1
  obtain ⟨b, H, rfl⟩ := unpack hrc
  obtain ⟨_, _, he, _, _, he', hbound, hfree⟩ := hh
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact ⟨b, H, hrk, poset_le.mpr ⟨hrc, (pack_mem h.mem).mpr hp, hr⟩,
    hB.free_of_cut hβ hbound hfree, v, hvk, hed, u, huk, hug, huv⟩

end TopologyByExample.Forcing.CaptureMarks
