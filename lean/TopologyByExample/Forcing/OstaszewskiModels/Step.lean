/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiModels.Runs
public import TopologyByExample.Forcing.Poset.Meets
public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.SouslinFree.Preserve

/-!
# The successor step for tame iterands

If the iterand of a stage is tame, then the runs which catch a given function of the extension by
this stage include those which catch some function of the previous extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Runs

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- **The successor step.** -/
theorem kept_succ {Φ : ZFSet.{u}} (hΦ : Φ ∈ M.carrier) (hΦf : IsFins (aleph1In M.carrier) Φ)
    (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    (hT : Tame (M.extend _ hK).carrier (aleph1In M.carrier) Φ (B.rel hβ (B.res G β))) :
    Kept M.carrier (M.extend _ hK).carrier (M.extend _ hG).carrier (aleph1In M.carrier) Φ := by
  intro F hF hFf
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hW := aleph1In_mem (M := M.carrier)
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  obtain ⟨R, hRd⟩ : ∃ R, R = B.rel hβ (B.res G β) := ⟨_, rfl⟩
  have hR : R ∈ (M.extend _ hK).carrier :=
    hRd ▸ fsEvalRel_mem_ext hMK (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨hrefl, -, htr⟩ := (fsIter_isPreorder_iff M B.mem B.func hil (name_mem hβ)).mp hgood.1 _ hK
  change ∀ ζ ∈ aleph1In M.carrier, ZFSet.pair ζ ζ ∈ B.rel hβ (B.res G β) at hrefl
  change ∀ a b c, ZFSet.pair a b ∈ B.rel hβ (B.res G β) → ZFSet.pair b c ∈ B.rel hβ (B.res G β) →
    ZFSet.pair a c ∈ B.rel hβ (B.res G β) at htr
  have hleW {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ B.rel hβ (B.res G β)) :
      a ∈ aleph1In M.carrier := (mem_fsEvalRel.mp h).1
  obtain ⟨Y, hY, hYm, hYF⟩ := exists_succ_table hβ hgood hG hK (prod_mem hΦ hΦ) hF
  rw [← hRd] at hT hrefl htr hYm hleW
  -- two conditions of the generic filter have a common extension there
  have hdir {p q : ZFSet.{u}} (hp : p ∈ G) (hq : q ∈ G) (hpd : β ∈ dom p) (hqd : β ∈ dom q) :
      ∃ r ∈ G, β ∈ dom r ∧ ZFSet.pair (apply r β) (apply p β) ∈ R ∧
        ZFSet.pair (apply r β) (apply q β) ∈ R := by
    obtain ⟨u, hu, hup, huq⟩ := hG.directed hp hq
    obtain ⟨v, hv, hvd, hvu⟩ := exists_top hβ hG hu
    have hvK := restrict_mem_res hi hil hs hG hv
    exact ⟨v, hv, hvd, hRd ▸ rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu hup) hpd hvK,
      hRd ▸ rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu huq) hqd hvK⟩
  have hval {q y v : ZFSet.{u}} (hq : q ∈ G) (hqd : β ∈ dom q) (hy : y ∈ Φ) (hv : v ∈ Φ)
      (h : Tr Y (apply q β) y v) : ZFSet.pair y v ∈ F :=
    (hYF _ (ZFSet.pair_mem_prod.mpr ⟨hy, hv⟩)).mpr ⟨q, hq, hqd, h⟩
  -- a condition which forces the table to give a total function
  let Bad (ζ : ZFSet.{u}) : Prop := ∃ y ∈ Φ, ∀ θ ∈ aleph1In M.carrier, ZFSet.pair θ ζ ∈ R →
    ¬ ∃ v ∈ Φ, Tr Y θ y v
  have hBad : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ y ∈ ρ 1, ∀ θ ∈ ρ 2, ZFSet.pair θ (ρ 0) ∈ ρ 3 →
      ¬ ∃ v ∈ ρ 1, Tr (ρ 4) θ y v :=
    PureDelta0.bex 1 (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 5).imp
      (PureDelta0.bex 3 (delta0_tr 7 1 2 0)).not))
  let D := ZFSet.sep (fun ζ ↦ Bad ζ ∨ ∀ η ∈ aleph1In M.carrier, ZFSet.pair η ζ ∈ R → ¬ Bad η)
    (aleph1In M.carrier)
  have hD : D ∈ (M.extend _ hK).carrier := by
    have hraw := hBad.or (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp
      (hBad.reindex fun | 0 => 0 | n + 1 => n + 2).not))
    exact sep_mem_of_definable ((hraw.toDefinable1 (M := (M.extend _ hK).carrier)
      [Φ, aleph1In M.carrier, R, Y] (by simp [hMK hΦ, hMK hW, hR, hY])).of_iff
        fun _ _ ↦ Iff.rfl) (hMK hW)
  obtain ⟨q₀, hq₀, hq₀d, hq₀D⟩ := exists_top_mem hβ hG hK hD fun ζ hζ ↦ by
    rw [← hRd]
    by_cases h : ∃ η ∈ aleph1In M.carrier, ZFSet.pair η ζ ∈ R ∧ Bad η
    · obtain ⟨η, hη, hηζ, h⟩ := h
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, .inl h⟩, hη, hηζ⟩
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr fun η hη hηζ hb ↦ h ⟨η, hη, hηζ, hb⟩⟩, hζ, hrefl ζ hζ⟩
  obtain ⟨hζ₀, hq₀D⟩ := ZFSet.mem_sep.mp hq₀D
  have hnb : ∀ η ∈ aleph1In M.carrier, ZFSet.pair η (apply q₀ β) ∈ R → ¬ Bad η := by
    refine hq₀D.resolve_left ?_
    rintro ⟨y, hy, hno⟩
    obtain ⟨v, hv, -⟩ := hFf.2 y hy
    have hvΦ := (ZFSet.pair_mem_prod.mp (hFf.1 hv)).2
    obtain ⟨q, hq, hqd, hqY⟩ := (hYF _ (ZFSet.pair_mem_prod.mpr ⟨hy, hvΦ⟩)).mp hv
    obtain ⟨r, -, -, h₁, h₂⟩ := hdir hq hq₀ hqd hq₀d
    exact hno _ (hleW h₁) h₂ ⟨v, hvΦ, hYm _ _ _ h₁ hqY⟩
  obtain ⟨F', hF', hFf', hkeep⟩ := Tame.exists_keeper (hMK hW) (hMK hΦ) hΦf hR hY hT hrefl htr
    isOrdinal_aleph1In (fun _ _ _ _ h h' ↦ hYm _ _ _ h h') hζ₀ fun y hy ζ hζ hle ↦ by
      by_contra hno
      exact hnb ζ hζ hle ⟨y, hy, fun θ hθ hθζ h ↦ hno ⟨θ, hθ, hθζ, h⟩⟩
  refine ⟨F', hF', hFf', fun δ hδ t ht hr hc m hm ↦ ?_⟩
  let L (ζ : ZFSet.{u}) : Prop := ∃ n ∈ ZFSet.omega, m ∈ n ∧ ∃ y ∈ Φ, ∃ z ∈ Φ, Tr t n y z ∧
    ∃ v ∈ Φ, Tr Y ζ y v ∧ v ⊆ z
  let E := ZFSet.sep (fun ζ ↦ L ζ ∨ ¬ Meets (aleph1In M.carrier) R ζ (apply q₀ β))
    (aleph1In M.carrier)
  have hE : E ∈ (M.extend _ hK).carrier := by
    have hraw := (PureDelta0.bex.{u} 3 ((PureDelta0.mem 7 0).and (PureDelta0.bex 3
      (PureDelta0.bex 4 ((delta0_tr 7 2 1 0).and (PureDelta0.bex 5
        ((delta0_tr 9 4 2 0).and (PureDelta0.subset 0 1)))))))).or (pureDelta0_meets 1 7 0 8).not
    exact sep_mem_of_definable ((hraw.toDefinable1 (M := (M.extend _ hK).carrier)
      [aleph1In M.carrier, Φ, ZFSet.omega, t, Y, m, R, apply q₀ β] (by
        simp [hMK hΦ, hMK hW, hR, hY, hMK ht, trans omega_mem hm, hMK (trans hW hζ₀),
          omega_mem])).of_iff fun _ _ ↦ Iff.rfl) (hMK hW)
  obtain ⟨q, hq, hqd, hqE⟩ := exists_top_mem hβ hG hK hE fun ζ hζ ↦ by
    rw [← hRd]
    by_cases h : Meets (aleph1In M.carrier) R ζ (apply q₀ β)
    · obtain ⟨c, hcW, hcζ, hc₀⟩ := h
      obtain ⟨n, hn, hmn, y, hy, z, hz, hyz, ζ', hζ', hle, h⟩ :=
        hkeep δ hδ t hr hc c hcW hc₀ m hm
      exact ⟨ζ', ZFSet.mem_sep.mpr ⟨hζ', .inl ⟨n, hn, hmn, y, hy, z, hz, hyz, h⟩⟩, hζ',
        htr _ _ _ hle hcζ⟩
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr h⟩, hζ, hrefl ζ hζ⟩
  obtain ⟨-, h | h⟩ := ZFSet.mem_sep.mp hqE
  · obtain ⟨n, hn, hmn, y, hy, z, hz, hyz, v, hv, hvY, hvz⟩ := h
    exact ⟨n, hn, hmn, y, hy, z, hz, hyz, v, hv, hval hq hqd hy hv hvY, hvz⟩
  · obtain ⟨r, -, -, h₁, h₂⟩ := hdir hq hq₀ hqd hq₀d
    exact (h ⟨_, hleW h₁, h₁, h₂⟩).elim

end Book

end TopologyByExample.Forcing
