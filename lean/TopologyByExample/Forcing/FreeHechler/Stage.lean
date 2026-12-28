/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Reading
public import TopologyByExample.Forcing.FreeHechler.Local
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.Boolean.Maximum

/-!
# Local compatibility at an iteration stage

The common information seen by a countable model is preserved when passing to a
successor. To carry a specific condition on both sides, it suffices to decide its stem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel Elementary Hechler

variable {M : CTM.{u}} {B : Book M} {A θ K β i : ZFSet.{u}} {G H : Set ZFSet.{u}}

/-- Some condition of a given generic filter decides the stem at a given index. -/
theorem HasPresentations.decide (h : B.HasPresentations A) (hβ : β ∈ aleph2In M.carrier)
    (hg : IsGeneric (B.poset (B.index_lt hβ)) G) (hi : i ∈ aleph1In M.carrier) :
    ∃ p ∈ G, ∃ s, ∀ H, ∀ hh : IsGeneric (B.poset (B.index_lt hβ)) H, p ∈ H →
      HasStem (M.extend _ hh).carrier (val H (B.reading A β)) i s := by
  let P := B.poset (B.index_lt hβ)
  obtain ⟨ht, hn, hp⟩ := h.entry β hβ
  have ho := B.aleph1_stage _ hg
  obtain ⟨s, hs, hc⟩ := (hp G hg).exists_stem ho (by rwa [ho])
  let ρ : ℕ → P.Name
    | 0 => ⟨_, ht, hn⟩
    | 1 => P.checkName (trans aleph1In_mem hi)
    | _ + 2 => P.checkName hs
  obtain ⟨p, hpg, hforce⟩ := P.on_cone ρ _ uniform_hasStem hg (by
    simp only [ρ, ForcingPoset.Name.eval_checkName]
    exact hc)
  refine ⟨p, hpg, s, fun H hh hph ↦ ?_⟩
  have he := hforce H hh hph
  simp only [ρ, ForcingPoset.Name.eval_checkName] at he
  exact he

/-- Extend paired filters on a stage in the model. The condition `i` is prescribed on
the left, and on both sides if `both` holds. -/
theorem HasPresentations.step (h : B.HasPresentations A)
    (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hk : ForcingModel (B.poset (B.index_lt hβ)) θ K) (hkc : IsCountableIn M.carrier K)
    (hfs : FS.{u} ∈ K) (htk : B.reading A β ∈ K)
    (hg : IsGeneric (B.poset (B.index_lt hβ)) G) (hh : IsGeneric (B.poset (B.index_lt hβ)) H)
    (hm : ∀ p ∈ K, p ∈ G → p ∈ H) (hi : i ∈ aleph1In M.carrier) (both : Prop)
    (hs : both → ∃ s, HasStem (M.extend _ hg).carrier (val G (B.reading A β)) i s ∧
      HasStem (M.extend _ hh).carrier (val H (B.reading A β)) i s) :
    ∃ g g', IsGenericSet (B.ext β G) (aleph1In M.carrier) (B.rel hβ G) g ∧
      IsGenericSet (B.ext β H) (aleph1In M.carrier) (B.rel hβ H) g' ∧
      i ∈ g ∧ (both → i ∈ g') ∧ ∀ j ∈ K ∩ aleph1In M.carrier, j ∈ g ↔ j ∈ g' := by
  let P := B.poset (B.index_lt hβ)
  have hc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)
  obtain ⟨b, hval, hfix⟩ := hk.exists_bridge hc hg hh hm
  have he := hk.lift_countable hc hg hkc
  have ht := hk.height_eq hc hg
  have hl := B.aleph1_stage _ hg
  have hr := B.aleph1_stage _ hh
  have hpre := B.rel_isPre hβ hgood hg
  have hpre' := B.rel_isPre hβ hgood hh
  obtain ⟨-, hn, hp⟩ := h.entry β hβ
  have hz := (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, htk, hn, rfl⟩
  have hp' := hp H hh
  rw [← hval _ htk hn] at hp'
  have hO := hk.countable_sub hfs isCountableIn_finSeqs_omega
  obtain ⟨C, l, r, single, double⟩ := Presentation.exists_projects b he (hl.trans hr.symm)
    (by rw [hl, hr]; exact hfix _ hk.first)
    (by rw [ht]; exact fun _ hx ↦ hfix _ (ZFSet.mem_inter.mp hx).1)
    (fun _ hx ↦ hfix _ (hO hx)) (B.rel_mem_ext hβ hg) (B.rel_mem_ext hβ hh)
    (by rwa [hl]) (by rwa [hl]) hz (hp G hg) hp'
  rw [ht, hl] at l r
  rw [hl] at single
  rw [hval _ htk hn] at double
  obtain ⟨j, hj, hC, heq⟩ : ∃ j ∈ aleph1In M.carrier, C i j ∧ (both → j = i) := by
    by_cases hb : both
    · obtain ⟨s, hs, hs'⟩ := hs hb
      exact ⟨i, hi, double i s hs hs', fun _ ↦ rfl⟩
    obtain ⟨j, hj, h⟩ := single i hi
    exact ⟨j, hj, h, fun h ↦ (hb h).elim⟩
  obtain ⟨g, g', hg', hh', hi', hj', ha⟩ := Pairing.exists_generics
    (M.extend _ hg).countable (M.extend _ hh).countable
    (B.subset_ext _ hg aleph1In_mem) (B.subset_ext _ hh aleph1In_mem)
    (B.rel_mem_ext hβ hg) (B.rel_mem_ext hβ hh) hpre hpre'
    (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2) l r hi hj hC
  exact ⟨g, g', hg', hh', hi', fun hb ↦ heq hb ▸ hj', ha⟩

end TopologyByExample.Forcing.Book
