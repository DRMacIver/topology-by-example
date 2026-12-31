/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Late
public import TopologyByExample.Forcing.Tracked.Space
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A preservation criterion for closure at the remainder

A named subset of the terminal space is represented by its table of positive
decisions. If it reaches all levels at a path in the remainder, it suffices to
find a condition and a countable set of candidates such that decisions from
this set are dense at each neighbourhood of the path.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel SubOstaszewski

namespace Space

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {Q : ForcingPoset V}
  {p q r D : ZFSet.{u}}

/-- The table offers values in every fibre, densely below `q`. -/
def Reaches (T : Space.{u}) (Q : ForcingPoset V) (p D q : ZFSet.{u}) : Prop :=
  ∀ r ∈ Q.P, Q.Le r q → ∀ a ∈ aleph1In V,
    ∃ s ∈ Q.P, Q.Le s r ∧ ∃ x ∈ T.X, T.At p a x ∧ ZFSet.pair s x ∈ D

theorem Reaches.mono (h : T.Reaches Q p D q) (hr : Q.Le r q) : T.Reaches Q p D r :=
  fun s hs hsr ↦ h s hs (hsr.trans hr)

/-- Dense decisions inside one countable ground set witness closure at `p`. -/
def Settles (T : Space.{u}) (Q : ForcingPoset V) (p D q : ZFSet.{u}) : Prop :=
  ∃ C ∈ V, C ⊆ T.X ∧ IsCountableIn V C ∧ ∀ b ∈ T.B, p ∈ b →
    ∀ r ∈ Q.P, Q.Le r q → ∃ s ∈ Q.P, Q.Le s r ∧ ∃ x ∈ C, x ∈ b ∧ ZFSet.pair s x ∈ D

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

private theorem exists_reaches (hT : T.Internal M.carrier) (hp : p ∈ T.R)
    (hD : IsFamily P T.X D) (hG : IsGeneric P G)
    (h : ∀ a ∈ aleph1In M.carrier, ∃ q ∈ G, ∃ x ∈ T.X, T.At p a x ∧ ZFSet.pair q x ∈ D) :
    ∃ q ∈ G, T.Reaches P p D q := by
  have hX := hT.x_mem
  have hτ := hT.tails_mem
  have hpM := trans hT.r_mem hp
  have hW := aleph1In_mem (M := M.carrier)
  have hDm := hD.mem
  have hP := P.P_mem
  have hle := definable_le P
  obtain ⟨q, hq, h' | h', -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ (∃ a ∈ aleph1In M.carrier, ∀ s ∈ P.P, P.Le s q → ∀ x ∈ T.X, T.At p a x →
      ZFSet.pair s x ∉ D) ∨ T.Reaches P p D q) (by unfold Reaches At; zfdef [hle]) fun q hq _ ↦ by
        by_cases hl : T.Reaches P p D q
        · exact ⟨q, hq, .refl hq, .inr hl⟩
        · unfold Reaches at hl
          push Not at hl
          obtain ⟨r, hr, hrq, a, ha, h⟩ := hl
          exact ⟨r, hr, hrq, .inl ⟨a, ha, h⟩⟩
  · obtain ⟨a, ha, h'⟩ := h'
    obtain ⟨r, hr, x, hx, hax, hrx⟩ := h a ha
    obtain ⟨s, hs, hsq, hsr⟩ := hG.directed hq hr
    exact (h' s (hG.subset hs) hsq x hx hax (hD.down hrx hsr)).elim
  · exact ⟨q, hq, h'⟩

/-- The table criterion for preservation. -/
theorem close_extend (hT : T.Internal M.carrier) (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (h : ∀ p ∈ T.R, ∀ D, IsFamily P T.X D → ∀ q ∈ P.P, T.Reaches P p D q →
      ∃ r, P.Le r q ∧ T.Settles P p D r) :
    T.Close (M.extend P hG).carrier := by
  intro Y hY hYX p hp hu
  rw [h1] at hu
  obtain ⟨D, hD, hDY⟩ := exists_isFamily hT.x_mem hG hY hYX
  obtain ⟨q, hq, hl⟩ := exists_reaches hT hp hD hG fun a ha ↦ by
    obtain ⟨x, hx, hax⟩ := hu a ha
    obtain ⟨r, hr, h⟩ := (hDY x).mp hx
    exact ⟨r, hr, x, hYX hx, hax, h⟩
  have hX := hT.x_mem
  have hB := hT.b_mem
  have hpM := trans hT.r_mem hp
  have hDm := hD.mem
  have hP := P.P_mem
  have hle := definable_le P
  obtain ⟨r, hr, ⟨C, hC, -, hCc, hs⟩, -⟩ := hG.meets_definable_denseBelow hq
    (Q := fun r ↦ T.Settles P p D r)
    (by unfold Settles; zfdef [hle, definable1_isCountableIn]) fun r hr hrq ↦ by
      obtain ⟨s, hsr, h⟩ := h p hp D hD r hr (hl.mono hrq)
      exact ⟨s, hsr.mem_left, hsr, h⟩
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hW := inter_mem hY (hsub hC)
  refine ⟨Y ∩ C, hW, fun _ hx ↦ (ZFSet.mem_inter.mp hx).1,
    isCountableIn_of_subset hW (hsub hC) (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2)
      (HasInjectionIn.mono hCc hsub), fun b hb hpb ↦ ?_⟩
  have hbM := trans hB hb
  obtain ⟨s, hs, ⟨x, hx, hxb, hsx⟩, -⟩ := hG.meets_definable_denseBelow hr
    (Q := fun s ↦ ∃ x ∈ C, x ∈ b ∧ ZFSet.pair s x ∈ D)
    (by zfdef) (hs b hb hpb)
  exact ⟨x, ZFSet.mem_inter.mpr ⟨(hDY x).mpr ⟨s, hs, hsx⟩, hx⟩, hxb⟩

end Space

end TopologyByExample.Forcing.Tracked
