/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Placement
import Mathlib.Tactic.Linarith

/-!
# Extracting ranks from a one-ray cover

The level identifies a vertex of the subdivided one-ray star. A vertex with
two distinct neighbours has positive level, so the radial estimate from a
marked cover applies there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace GraphApprox GraphApprox.Star
open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.OpenProblems.Solutions.IngramStar.WordThree

private theorem level_inj : Injective (level (0 : Fin 1)) := by
  apply LeftInverse.injective (g := ray (0 : Fin 1))
  rintro (_ | ⟨i, k⟩)
  · rfl
  · rw [Subsingleton.elim i 0]
    simp [level, ray]

private theorem level_adj {u v : Vertex 1} (h : Adj u v) :
    Neighbor (level 0 u) (level 0 v) := by
  have e (j : Fin 1) (k : ℕ) : level 0 (some (j, k)) = k + 1 :=
    ite_eq_left (Subsingleton.elim _ _)
  obtain _ | ⟨i, k⟩ := u <;> obtain _ | ⟨j, l⟩ := v <;>
    simp only [Neighbor, Adj, e, show level (0 : Fin 1) none = 0 from rfl] at h ⊢ <;> omega

variable {F : T → T}

/-- A marked cover with a single ray. -/
abbrev Cover (F : T → T) := CombinatorialCover 1 (adjacent (F := F)) label (1 / 3)

namespace Cover

variable (C : Cover F) {x y : T}

open Classical in
private def rank (x : T) : ℕ :=
  if h : Reach F x then level 0 (C.vertex ⟨x, h⟩) else 0

private theorem rank_eq (hx : Reach F x) : C.rank x = level (0 : Fin 1) (C.vertex ⟨x, hx⟩) :=
  dite_eq_left hx

private theorem vertex_eq (hx : Reach F x) (hy : Reach F y) (h : C.rank x = C.rank y) :
    C.vertex ⟨x, hx⟩ = C.vertex ⟨y, hy⟩ := by
  rw [C.rank_eq hx, C.rank_eq hy] at h
  exact level_inj h

private theorem step (hx : Reach F x) (he : Edge F x y) : Neighbor (C.rank x) (C.rank y) := by
  rw [C.rank_eq hx, C.rank_eq (hx.step he)]
  exact level_adj (C.adjacent _ _ (.inl he))

private theorem respect {d : Arm} (hx : Reach F x) (hy : Reach F y)
    (he : C.rank x = C.rank y) (ho : Outer (F x) d) : Outer (F y) d := by
  obtain ⟨t, ht, h⟩ := ho
  have hc := C.color_eq _ _ (C.vertex_eq hx hy he)
  change (mark (F x)).map Prod.fst = (mark (F y)).map Prod.fst at hc
  rw [h, mark_leg d ht, Option.map_some, eq_comm, Option.map_eq_some_iff] at hc
  obtain ⟨⟨b, s⟩, hm, hb⟩ := hc
  obtain ⟨hs, i, rfl, hi⟩ := mark_some hm
  rw [← show i = d from Fin.ext hb]
  exact ⟨_, hs, hi⟩

private theorem radial {a b c v : T} {d : Arm} {s t : ℝ} (ha : Reach F a) (hv : Reach F v)
    (he : Edge F a b) (he' : Edge F c b) (hne : C.rank a ≠ C.rank c)
    (heq : C.rank v = C.rank b) (hs : s ∈ Icc (0 : ℝ) 1) (ht : t ∈ Icc (0 : ℝ) 1)
    (hb : F b = leg d (1 + s)) (hv' : F v = leg d (1 + t)) : t - s < 1 / 3 := by
  by_cases hst : s < t
  · have hr := ha.step he
    have hc := hr.back he'
    have h₁ := C.step ha he
    have h₂ := C.step hc he'
    unfold Neighbor at h₁ h₂
    have hpos : 0 < C.rank b := by omega
    have hneq : C.vertex ⟨a, ha⟩ ≠ C.vertex ⟨c, hc⟩ := by
      intro h
      exact hne (by rw [C.rank_eq ha, C.rank_eq hc, h])
    have hn : C.vertex ⟨b, hr⟩ ≠ none := by
      intro h
      rw [C.rank_eq hr, h] at hpos
      exact lt_irrefl _ hpos
    refine CombinatorialCover.radial C ⟨a, ha⟩ ⟨b, hr⟩ ⟨c, hc⟩ ⟨v, hv⟩ (.inl he) (.inr he')
      ?_ ?_ ?_ ?_ hneq (C.vertex_eq hv hr heq) hn d.val _ _ hs.1 hst ht.2 ?_ ?_
    · exact fun h ↦ hneq (congrArg _ h)
    · intro h
      have hv₁ : C.rank v = C.rank a := congrArg (fun z : Node F ↦ C.rank z.val) h
      omega
    · intro h
      have hv₁ : F v = F b := congrArg (fun z : Node F ↦ F z.val) h
      rw [hb, hv'] at hv₁
      have h₃ := injOn_leg d (radius_mem ht) (radius_mem hs) hv₁
      linarith
    · intro h
      have hv₁ : C.rank v = C.rank c := congrArg (fun z : Node F ↦ C.rank z.val) h
      omega
    · change mark (F b) = _
      rw [hb, mark_leg d hs]
    · change mark (F v) = _
      rw [hv', mark_leg d ht]
  · linarith

private def ranks : Ranks F where
  r := C.rank
  step := C.step
  respect := C.respect
  radial := C.radial

end Cover

/-- Small coordinate variation on a one-ray cover gives all the rank conditions. -/
theorem ranks_of_small (hF : Special (F (origin 5))) {U : Vertex 1 → Set T} (hU : StarCover U)
    (hs : (placement hF).Small U (1 / 3)) : Nonempty (Ranks F) := by
  obtain ⟨C⟩ := (placement hF).combinatorial_cover hU (by norm_num) le_rfl hs
  exact ⟨Cover.ranks C⟩

end TopologyByExample.Hoehn
