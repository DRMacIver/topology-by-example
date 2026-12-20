/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiftHull.Hull

/-!
# Maximal families of thin generators

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LiftHull

variable {A B : Gen}

/-- Lower levels meet only finitely many descendants of higher levels. -/
theorem thin_of_lt (h : B.level < A.level) : (B.carrier ∩ desc A.carrier).Finite :=
  (B.limit (Iio A.level) (Iio_mem_nhds h)).subset
    fun _ hx ↦ ⟨hx.1, not_lt.mpr (A.lt_height_of_mem_desc hx.2).le⟩

/-- All generators approaching from below can be used together. -/
theorem up_admissible : Admissible {A | A.down = false} where
  up _ h := h
  sub A ha B he _ := (congrArg (fun r ↦ (ofLex r).2) he).trans ha
  self A ha := by
    refine disjoint_left.mpr fun x hx h ↦ (A.lt_height_of_mem_desc h).not_ge ?_
    simpa [show A.down = false from ha] using A.side x hx
  thin A _ B hb hr := by
    have hle : B.level ≤ A.level := (Prod.Lex.le_iff.mp hr).elim le_of_lt fun h ↦ h.1.le
    apply (finite_empty (α := Point)).subset
    intro x hx
    have hs : height x ≤ B.level := by
      simpa [show B.down = false from hb] using B.side x hx.1
    exact ((A.lt_height_of_mem_desc hx.2).not_ge (hs.trans hle)).elim
  witness A h h' := (Bool.false_ne_true ((show A.down = false from h).symm.trans h')).elim

/-- An inclusion-maximal admissible family exists. -/
theorem exists_maximal : ∃ F : Family, Maximal Admissible F.member := by
  let S := {C | Admissible C}
  have chain : ∀ c ⊆ S, IsChain (· ⊆ ·) c → c.Nonempty → ∃ D ∈ S, ∀ C ∈ c, C ⊆ D := by
    intro c h hc hn
    obtain ⟨D, hd⟩ := hn
    refine ⟨⋃₀ c, ?_, fun _ ha ↦ subset_sUnion_of_mem ha⟩
    change Admissible _
    refine ⟨fun A ha ↦ ⟨D, hd, (h hd).up A ha⟩, ?_, ?_, ?_, ?_⟩
    · rintro A ⟨E, he, ha⟩ B hr hs
      exact ⟨E, he, (h he).sub A ha B hr hs⟩
    · rintro A ⟨E, he, ha⟩
      exact (h he).self A ha
    · rintro A ⟨E, he, ha⟩ B ⟨G, hg, hb⟩ hr
      exact (hc.total he hg).elim (fun s ↦ (h hg).thin A (s ha) B hb hr)
        (fun s ↦ (h he).thin A ha B (s hb) hr)
    · rintro A ⟨E, he, ha⟩ ht x hx
      obtain ⟨B, hb, hw⟩ := (h he).witness A ha ht x hx
      exact ⟨B, ⟨E, he, hb⟩, hw⟩
  obtain ⟨C, _, hm⟩ := zorn_subset_nonempty S chain _ up_admissible
  exact ⟨⟨C, hm.1⟩, hm⟩

/-- An infinite observed range can be adjoined if it is thin against existing
generators and admits the required lower witnesses. -/
theorem add_generator {C : Set Gen} (hc : Admissible C) (R : Gen)
    (hw : ∀ x ∈ R.carrier, ∃ B ∈ C, B.level < R.level ∧ x ∉ desc B.carrier ∧
      (R.carrier \ desc B.carrier).Finite)
    (h₁ : ∀ A ∈ C, A.rank ≤ R.rank → (A.carrier ∩ desc R.carrier).Finite)
    (h₂ : ∀ A ∈ C, R.rank ≤ A.rank → (R.carrier ∩ desc A.carrier).Finite)
    (hm : Maximal Admissible C) : R ∈ C := by
  let new := {A : Gen | A.rank = R.rank ∧ A.carrier ⊆ R.carrier}
  have hr : Disjoint R.carrier (desc R.carrier) := by
    refine disjoint_left.mpr fun x hx h ↦ ?_
    obtain ⟨B, _, _, hn, hf⟩ := hw x hx
    exact hn (desc_subset_of_finite_sdiff
      (hf.subset (sdiff_subset_sdiff subset_rfl (desc_subset_hull _))) h)
  have hnew : Admissible (C ∪ new) := by
    refine ⟨fun A ha ↦ Or.inl (hc.up A ha), ?_, ?_, ?_, ?_⟩
    · rintro A (ha | ha) B he hs
      · exact Or.inl (hc.sub A ha B he hs)
      · exact Or.inr ⟨he.trans ha.1, hs.trans ha.2⟩
    · rintro A (ha | ha)
      · exact hc.self A ha
      · exact hr.mono ha.2 (desc_mono ha.2)
    · rintro A (ha | ha) B (hb | hb) h
      · exact hc.thin A ha B hb h
      · exact (h₂ A ha (hb.1 ▸ h)).subset (inter_subset_inter hb.2 subset_rfl)
      · exact (h₁ B hb (ha.1 ▸ h)).subset (inter_subset_inter subset_rfl (desc_mono ha.2))
      · exact (finite_empty (α := Point)).subset fun _ hx ↦
          (disjoint_left.mp hr (hb.2 hx.1) (desc_mono ha.2 hx.2)).elim
    · rintro A (ha | ha) ht x hx
      · obtain ⟨B, hb, hw'⟩ := hc.witness A ha ht x hx
        exact ⟨B, Or.inl hb, hw'⟩
      obtain ⟨B, hb, hl, hn, hf⟩ := hw x (ha.2 hx)
      have he : A.level = R.level := congrArg (fun r ↦ (ofLex r).1) ha.1
      exact ⟨B, Or.inl hb, he.symm ▸ hl, hn, hf.subset (sdiff_subset_sdiff ha.2 subset_rfl)⟩
  exact hm.2 hnew subset_union_left (Or.inr ⟨rfl, subset_rfl⟩)

end TopologyByExample.LiftHull
