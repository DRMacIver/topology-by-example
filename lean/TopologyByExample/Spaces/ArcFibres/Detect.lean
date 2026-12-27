/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArcFibres.Height

/-!
# Detecting separations on a single finite stage

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval

theorem eventually_distinct {D : Set (Space × Space)} (hd : IsClosed D)
    (hne : ∀ x, (x, x) ∉ D) :
    ∀ᶠ n in atTop, ∀ p ∈ D, coord n p.1 ≠ coord n p.2 := by
  let A := fun n ↦ D ∩ {p | coord n p.1 = coord n p.2}
  have hc (n) : IsClosed (A n) := hd.inter (isClosed_eq
    ((coord n).continuous.comp continuous_fst) ((coord n).continuous.comp continuous_snd))
  have hm : Antitone A := by
    intro n m h p hp
    refine ⟨hp.1, ?_⟩
    change coord n p.1 = coord n p.2
    rw [← prev_coord h, ← prev_coord h, show coord m p.1 = coord m p.2 from hp.2]
  obtain ⟨k, hk⟩ : ∃ k, ¬ (A k).Nonempty := by
    by_contra! h
    obtain ⟨⟨x, y⟩, hp⟩ :=
      IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed A hm.directed_ge h
        (fun n ↦ (hc n).isCompact) hc
    have he : x = y := ext_tail (Eventually.of_forall fun n ↦ (mem_iInter.mp hp n).2)
    subst y
    exact hne x (mem_iInter.mp hp 0).1
  filter_upwards [eventually_ge_atTop k] with n hn p hp he
  exact hk ⟨p, hm hn ⟨hp, he⟩⟩

theorem preconnected_of_images {K : Set Space} (hk : IsCompact K)
    (hi : ∀ n, IsPreconnected (coord n '' K)) : IsPreconnected K := by
  rw [isPreconnected_closed_iff]
  intro A B ha hb hkab hka hkb
  by_contra h
  have hd := (hk.isClosed.inter ha).prod (hk.isClosed.inter hb)
  obtain ⟨n, hn⟩ := (eventually_distinct hd (fun x hx ↦ h ⟨x, hx.1.1, hx.1.2, hx.2.2⟩)).exists
  let F := fun S ↦ coord n '' (K ∩ S)
  have hsub : coord n '' K ⊆ F A ∪ F B := by
    rintro _ ⟨x, hx, rfl⟩
    rcases hkab hx with hx' | hx'
    · exact Or.inl ⟨x, ⟨hx, hx'⟩, rfl⟩
    · exact Or.inr ⟨x, ⟨hx, hx'⟩, rfl⟩
  have aux (S : Set Space) (hs : (K ∩ S).Nonempty) : (coord n '' K ∩ F S).Nonempty :=
    ⟨_, mem_image_of_mem _ hs.choose_spec.1, mem_image_of_mem _ hs.choose_spec⟩
  obtain ⟨_, -, ⟨x, hx, rfl⟩, y, hy, he⟩ := isPreconnected_closed_iff.mp (hi n) _ _
    ((hk.inter_right ha).image (coord n).continuous).isClosed
    ((hk.inter_right hb).image (coord n).continuous).isClosed hsub (aux A hka) (aux B hkb)
  exact hn (x, y) ⟨hx, hy⟩ he.symm

end TopologyByExample.ArcFibres
