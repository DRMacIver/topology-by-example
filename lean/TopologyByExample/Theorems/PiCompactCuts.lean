/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiCut
import all TopologyByExample.Theorems.TripleCuts

/-!
# A compact space cannot consist of cut points

Use only closed cut points in the family of closed sets ordered by reverse
inclusion. Every nonempty proper closed set contains such a point, since
otherwise it would be open as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter

namespace TopologyByExample.ForbiddenTriples

variable {X : Type*} [TopologicalSpace X] [CutPointSpace X]

private theorem closed_member {F : Set X} (hf : IsClosed F) (hne : F.Nonempty) (h : F ≠ univ) :
    ∃ x ∈ F, IsClosed ({x} : Set X) := by
  by_contra! hn
  have ho : IsOpen F := isOpen_iff_mem_nhds.mpr fun x hx ↦
    mem_of_superset (((isClosed_or_isOpen_of_cut (CutPointSpace.cut x)).resolve_left
      (hn x hx)).mem_nhds (mem_singleton _)) (singleton_subset_iff.mpr hx)
  exact h (IsClopen.eq_univ ⟨hf, ho⟩ hne)

private theorem Split.far_closed_member {r p : X} (a : Split r p) :
    ∃ x ∈ a.far, IsClosed ({x} : Set X) := by
  obtain ⟨q, hq⟩ := a.other
  rcases isClosed_or_isOpen_of_cut (CutPointSpace.cut q) with h | h
  · exact ⟨q, hq, h⟩
  have cut := CutPointSpace.cut q
  rw [isPreconnected_closed_iff] at cut
  push Not at cut
  obtain ⟨U, V, hu, hv, hcov, hnu, hnv, hd⟩ := cut
  have hs : a.farᶜ ⊆ ({q}ᶜ : Set X) := fun x hx he ↦ hx ((show x = q from he).symm ▸ hq)
  have aux (W : Set X) (hw : IsClosed W) (hn : ({q}ᶜ ∩ W).Nonempty)
      (he : ¬(a.farᶜ ∩ W).Nonempty) : ∃ x ∈ a.far, IsClosed ({x} : Set X) := by
    obtain ⟨x, hx, hc⟩ := closed_member (h.isClosed_compl.inter hw) hn
      (fun e ↦ (show q ∈ {q}ᶜ ∩ W by rw [e]; trivial).1 rfl)
    exact ⟨x, by_contra fun hx' ↦ he ⟨x, hx', hx.2⟩, hc⟩
  by_cases h₁ : (a.farᶜ ∩ U).Nonempty
  · by_cases h₂ : (a.farᶜ ∩ V).Nonempty
    · obtain ⟨x, hx, hx'⟩ := isPreconnected_closed_iff.mp a.near_connected U V hu hv
        (hs.trans hcov) h₁ h₂
      exact ((not_nonempty_iff_eq_empty.mpr hd) ⟨x, hs hx, hx'⟩).elim
    exact aux _ hv hnv h₂
  exact aux _ hu hnu h₁

private theorem closed_split {r p : X} (h : p ≠ r) (hp : IsClosed ({p} : Set X)) :
    Nonempty (Split r p) := by
  have cut := CutPointSpace.cut p
  unfold IsPreconnected at cut
  push Not at cut
  obtain ⟨U, V, hU, hV, hc, hu, hv, hd⟩ := cut
  let S := ({p}ᶜ : Set X)
  have hs : IsOpen S := hp.isOpen_compl
  have cov : S ⊆ (S ∩ U) ∪ (S ∩ V) := by
    intro x hx
    exact (hc hx).imp (fun h ↦ ⟨hx, h⟩) fun h ↦ ⟨hx, h⟩
  have dis : Disjoint (S ∩ U) (S ∩ V) :=
    disjoint_left.mpr fun {x} hx hy ↦
      (not_nonempty_iff_eq_empty.mpr hd) ⟨x, hx.1, hx.2, hy.2⟩
  have om : ∀ W : Set X, p ∉ S ∩ W := fun _ hp ↦ hp.1 rfl
  rcases cov h.symm with hru | hrv
  · exact ⟨⟨_, _, hs.inter hU, hs.inter hV, dis, cov, om _, om _, hru, hv⟩⟩
  · exact ⟨⟨_, _, hs.inter hV, hs.inter hU, dis.symm, union_comm _ _ ▸ cov,
      om _, om _, hrv, hu⟩⟩

/-- No cut-point space is compact, even without separation assumptions. -/
theorem not_compact_of_cutPointSpace : ¬CompactSpace X := by
  classical
  intro h
  obtain ⟨p₀, hp₀⟩ := (CutPointSpace.hasClosedPoint (X := X)).exists_isClosed
  have hne : ({p₀}ᶜ : Set X).Nonempty := by
    by_contra h
    apply CutPointSpace.cut p₀
    rw [not_nonempty_iff_eq_empty.mp h]
    exact isPreconnected_empty
  obtain ⟨r, hr⟩ := hne
  let I := {p : X // p ≠ r ∧ IsClosed ({p} : Set X)}
  let a (p : I) : Split r p.val := Classical.choice (closed_split p.property.1 p.property.2)
  let B (p : I) := (a p).nearᶜ
  have closed (p : I) : IsClosed (B p) := (a p).near_open.isClosed_compl
  have mem (p : I) : p.val ∈ B p := (a p).near_omit
  have nested (q p : I) (h : q.val ∈ B p) : B q ⊆ B p := by
    by_cases he : q.val ∈ (a p).far
    · exact ((a p).nested (a q) he).1
    · rw [show q = p from Subtype.ext ((a p).only h he)]
  have lb : ∀ c ⊆ range B, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ F ∈ range B, ∀ G ∈ c, F ⊆ G := by
    intro c hsub hch hn
    have hc : ∀ F ∈ c, IsClosed F := by
      intro F hF
      obtain ⟨p, rfl⟩ := hsub hF
      exact closed p
    have hdir : DirectedOn (· ⊇ ·) c := fun U hu V hv ↦ by
      rcases hch.total hu hv with h | h
      · exact ⟨U, hu, Subset.rfl, h⟩
      · exact ⟨V, hv, h, Subset.rfl⟩
    have hne' : ∀ F ∈ c, F.Nonempty := by
      intro F hF
      obtain ⟨p, rfl⟩ := hsub hF
      exact ⟨_, mem p⟩
    have : Nonempty c := hn.to_subtype
    have hinter := IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
      hdir hne' (fun F hF ↦ (hc F hF).isCompact) hc
    have hroot : r ∉ ⋂₀ c := by
      obtain ⟨F, hf⟩ := hn
      obtain ⟨p, rfl⟩ := hsub hf
      exact fun h ↦ mem_sInter.mp h _ hf (a p).root
    obtain ⟨z, hz, hzc⟩ := closed_member (isClosed_sInter hc) hinter
      (fun e ↦ hroot (by rw [e]; trivial))
    have hzr : z ≠ r := fun e ↦ hroot (e ▸ hz)
    refine ⟨_, mem_range_self (f := B) ⟨z, hzr, hzc⟩, ?_⟩
    intro F hF
    obtain ⟨p, rfl⟩ := hsub hF
    exact nested _ _ (mem_sInter.mp hz _ hF)
  obtain ⟨M, -, ⟨p, rfl⟩, hmin⟩ :=
    zorn_superset_nonempty (range B) lb _ (mem_range_self ⟨p₀, Ne.symm hr, hp₀⟩)
  obtain ⟨y, hy, hyc⟩ := (a p).far_closed_member
  have hyr : y ≠ r := fun he ↦ disjoint_left.mp (a p).disjoint (he.symm ▸ (a p).root) hy
  obtain ⟨hs, hout⟩ := (a p).nested (a ⟨y, hyr, hyc⟩) hy
  exact hout (hmin (mem_range_self ⟨y, hyr, hyc⟩) hs (mem p))

end TopologyByExample.ForbiddenTriples
