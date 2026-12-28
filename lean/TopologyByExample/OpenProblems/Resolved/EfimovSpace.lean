/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.EfimovBranch
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Topology.Compactness.Compact
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# The space of branches of the Dow–Shelah tree

The branches `t : Ω → Bool` of the tree of coherent sequences, where the value `true` is only
allowed at stages at which a convergent sequence is split, form a compact Hausdorff space
`Branches h`. A subbase of clopen sets consists of the sets `near t γ` and their complements: a
branch `r` lies in `near t γ` if `r` first differs from `t` at a member of the basic compact set of
stage `γ` in the coherent sequence of `t`. The main point is that at a branch `t` the complements of
finite unions of sets `near t γ` form a neighbourhood base; this uses that the basic compact sets
are clopen.

This is the space of Theorem 3.2 of Dow and Shelah (*An Efimov space from Martin's Axiom*),
without its isolated points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CoherentEfimov

variable {Ω : Type*} [LinearOrder Ω]

/-- The branches `r` and `t` differ at `ε` and agree before. -/
@[expose] def First (r t : Ω → Bool) (ε : Ω) : Prop := r ε ≠ t ε ∧ ∀ β < ε, r β = t β

section First

variable {r s t : Ω → Bool} {ε δ α : Ω}

theorem First.symm (h : First r t ε) : First t r ε := ⟨h.1.symm, fun β hβ ↦ (h.2 β hβ).symm⟩

theorem First.unique (h : First r t ε) (h' : First r t δ) : ε = δ := by
  rcases lt_trichotomy ε δ with h1 | h1 | h1
  · exact absurd (h'.2 ε h1) h.1
  · exact h1
  · exact absurd (h.2 δ h1) h'.1

theorem First.ne (h : First r t ε) : r ≠ t := fun h' ↦ h.1 (congrFun h' ε)

/-- The first difference only depends on the branch up to there. -/
theorem First.congr (h : First r s ε) (hst : ∀ β ≤ ε, s β = t β) : First r t ε :=
  ⟨hst ε le_rfl ▸ h.1, fun β hβ ↦ (h.2 β hβ).trans (hst β hβ.le)⟩

theorem exists_first [WellFoundedLT Ω] (h : r ≠ t) : ∃ ε, First r t ε := by
  have h1 : {ε | r ε ≠ t ε}.Nonempty := Function.ne_iff.mp h
  exact ⟨wellFounded_lt.min _ h1, wellFounded_lt.min_mem _ h1, fun β hβ ↦ by
    by_contra h2
    exact wellFounded_lt.not_lt_min {ε | r ε ≠ t ε} h2 hβ⟩

end First

variable [WellFoundedLT Ω] {h : Ω → Set Ω}

/-- A stage at which a convergent sequence is split. -/
@[expose] def Active (h : Ω → Set Ω) (t : Ω → Bool) (α : Ω) : Prop :=
  (Iio α).Infinite ∧ Live h t α

theorem Active.congr {s t : Ω → Bool} {α : Ω} (hst : ∀ β < α, s β = t β) (hα : Active h s α) :
    Active h t α := ⟨hα.1, hα.2.congr hst⟩

/-- The branches which only have the value `true` at active stages. -/
@[expose] def Branches (h : Ω → Set Ω) : Type _ :=
  {t : Ω → Bool // ∀ α, t α = true → Active h t α}

/-- The branches that first differ from `t` at a member of the basic compact set of stage `γ`. -/
@[expose] def near (t : Branches h) (γ : Ω) : Set (Branches h) :=
  {r | ∃ ε ∈ e (play h t.val) γ, First r.val t.val ε}

/-- The topology with the sets `near t γ`, for live stages `γ`, as clopen sets. -/
instance : TopologicalSpace (Branches h) :=
  TopologicalSpace.generateFrom
    {N | ∃ (t : Branches h) (γ : Ω), Live h t.val γ ∧ (N = near t γ ∨ N = (near t γ)ᶜ)}

variable {r s t : Branches h} {α β γ δ ε : Ω}

theorem isClopen_near (hγ : Live h t.val γ) : IsClopen (near t γ) :=
  ⟨⟨TopologicalSpace.isOpen_generateFrom_of_mem ⟨t, γ, hγ, Or.inr rfl⟩⟩,
    TopologicalSpace.isOpen_generateFrom_of_mem ⟨t, γ, hγ, Or.inl rfl⟩⟩

/-- Branches differ for the first time at active stages. -/
theorem active_of_first (h1 : First r.val t.val ε) : Active h t.val ε := by
  by_cases ht : t.val ε = true
  · exact t.property ε ht
  · refine (r.property ε ?_).congr h1.2
    by_contra hr
    exact h1.1 (by simp_all)

theorem mem_near_self (h1 : First r.val t.val ε) : r ∈ near t ε := ⟨ε, self_mem_e _ ε, h1⟩

theorem not_mem_near_self (t : Branches h) (γ : Ω) : t ∉ near t γ := by
  rintro ⟨ε, -, h1⟩
  exact h1.1 rfl

/-- Complements of finite unions of sets `near t γ` decide the membership in a given `near s δ`. -/
theorem exists_finset_near (hb : Bounding Ω) (s t : Branches h) (hδ : Live h s.val δ) :
    ∃ F : Finset Ω, (∀ γ ∈ F, Live h t.val γ) ∧
      ∀ r, (∀ γ ∈ F, r ∉ near t γ) → (r ∈ near s δ ↔ t ∈ near s δ) := by
  classical
  by_cases hst : s = t
  · subst hst
    exact ⟨{δ}, by simpa using hδ, fun r hr ↦
      iff_of_false (hr δ (Finset.mem_singleton_self δ)) (not_mem_near_self s δ)⟩
  obtain ⟨β, hβ⟩ := exists_first (r := t.val) (t := s.val) fun h' ↦ hst (Subtype.ext h'.symm)
  have hgood : ∀ γ ≤ δ, Good (play h s.val) γ := fun γ hγ ↦ ((hδ.mono hγ).good_and_splits hb).1
  have hplay : ∀ γ < β, play h t.val γ = play h s.val γ := play_congr hβ.2
  rcases lt_or_ge δ β with h1 | h1
  · refine ⟨{δ}, by simpa using hδ.congr fun γ hγ ↦ (hβ.2 γ (hγ.trans h1)).symm, fun r hr ↦
      iff_of_false ?_ ?_⟩
    · rintro ⟨ε, hε, h2⟩
      refine hr δ (Finset.mem_singleton_self δ) ⟨ε, by rwa [e_congr (hplay δ h1)], h2.congr ?_⟩
      intro γ hγ
      exact (hβ.2 γ ((hγ.trans ((hgood δ le_rfl).le_of_mem hε)).trans_lt h1)).symm
    · rintro ⟨ε, hε, h2⟩
      rw [h2.unique hβ] at hε
      exact ((hgood δ le_rfl).le_of_mem hε).not_gt h1
  · obtain ⟨F, hF, hFe⟩ := Good.respects_e hgood β
    have ht : t ∈ near s δ ↔ β ∈ e (play h s.val) δ :=
      ⟨fun ⟨ε, hε, h2⟩ ↦ h2.unique hβ ▸ hε, fun h2 ↦ ⟨β, h2, hβ⟩⟩
    have hlive : Live h t.val β := (hδ.mono h1).congr fun γ hγ ↦ (hβ.2 γ hγ).symm
    refine ⟨insert β F, fun γ hγ ↦ ?_, fun r hr ↦ ?_⟩
    · rcases Finset.mem_insert.mp hγ with rfl | hγ
      · exact hlive
      · exact hlive.mono (hF γ hγ).le
    rw [ht]
    have hr0 := hr β (Finset.mem_insert_self _ _)
    by_cases hrt : r = t
    · rw [hrt, ht]
    obtain ⟨ε, hε⟩ := exists_first (r := r.val) (t := t.val) fun h' ↦ hrt (Subtype.ext h')
    have hεβ : ε ≠ β := by
      rintro rfl
      exact hr0 (mem_near_self hε)
    rcases lt_or_gt_of_ne hεβ with h2 | h2
    · have hrs : First r.val s.val ε := hε.congr fun γ hγ ↦ hβ.2 γ (hγ.trans_lt h2)
      have h3 : r ∈ near s δ ↔ ε ∈ e (play h s.val) δ :=
        ⟨fun ⟨ε', hε', h4⟩ ↦ h4.unique hrs ▸ hε', fun h4 ↦ ⟨ε, h4, hrs⟩⟩
      rw [h3]
      refine hFe ε ?_ fun γ hγ h4 ↦ ?_
      · have h5 : ε ∉ e (play h t.val) β := fun h5 ↦ hr0 ⟨ε, h5, hε⟩
        have h6 : (play h t.val β).cut = (play h s.val β).cut := play_cut_congr hβ.2
        have h7 := hβ.1
        by_cases h8 : s.val β = true
        · have h9 : t.val β = false := by simp_all
          rw [mem_e_of_side (by rw [play_side, h8]) h2, ← h6]
          rwa [mem_e_of_not_side (by rw [play_side, h9]) h2] at h5
        · have h9 : t.val β = true := by simp_all
          rw [mem_e_of_not_side (by rw [play_side]; simpa using h8) h2, ← h6]
          rwa [mem_e_of_side (by rw [play_side, h9]) h2, not_not] at h5
      · exact hr γ (Finset.mem_insert_of_mem hγ)
          ⟨ε, by rwa [e_congr (hplay γ (hF γ hγ))], hε⟩
    · have hrs : First r.val s.val β :=
        ⟨by rw [hε.2 β h2]; exact hβ.1, fun γ hγ ↦ (hε.2 γ (hγ.trans h2)).trans (hβ.2 γ hγ)⟩
      exact ⟨fun ⟨ε', hε', h4⟩ ↦ h4.unique hrs ▸ hε', fun h4 ↦ ⟨β, h4, hrs⟩⟩

/-- A filter converges to `t` if it contains the complements of the sets `near t γ`. -/
theorem le_nhds_of_near (hb : Bounding Ω) {l : Filter (Branches h)} (t : Branches h)
    (ht : ∀ γ, Live h t.val γ → (near t γ)ᶜ ∈ l) : l ≤ 𝓝 t := by
  rw [TopologicalSpace.nhds_generateFrom]
  refine le_iInf₂ fun N hN ↦ le_principal_iff.mpr ?_
  obtain ⟨htN, s, δ, hδ, hNs⟩ := hN
  obtain ⟨F, hF, hFs⟩ := exists_finset_near hb s t hδ
  have h1 : ⋂ γ ∈ F, (near t γ)ᶜ ∈ l :=
    (biInter_finset_mem F).mpr fun γ hγ ↦ ht γ (hF γ hγ)
  refine mem_of_superset h1 fun r hr ↦ ?_
  have h2 := hFs r fun γ hγ ↦ mem_iInter₂.mp hr γ hγ
  rcases hNs with rfl | rfl
  · exact h2.mpr htN
  · exact fun h3 ↦ htN (h2.mp h3)

/-- Every neighbourhood of `t` contains the complement of a finite union of sets `near t γ`. -/
theorem exists_finset_subset (hb : Bounding Ω) (t : Branches h) {O : Set (Branches h)}
    (hO : O ∈ 𝓝 t) : ∃ F : Finset Ω, (∀ γ ∈ F, Live h t.val γ) ∧
      ∀ r, (∀ γ ∈ F, r ∉ near t γ) → r ∈ O := by
  classical
  let l : Filter (Branches h) := ⨅ F : {F : Finset Ω // ∀ γ ∈ F, Live h t.val γ},
    𝓟 {r | ∀ γ ∈ F.val, r ∉ near t γ}
  have hl : l ≤ 𝓝 t := le_nhds_of_near hb t fun γ hγ ↦ by
    refine mem_iInf_of_mem ⟨{γ}, by simpa using hγ⟩ ?_
    exact mem_principal.mpr fun r hr ↦ hr γ (Finset.mem_singleton_self γ)
  have hdir : Directed (· ≥ ·) fun F : {F : Finset Ω // ∀ γ ∈ F, Live h t.val γ} ↦
      𝓟 {r : Branches h | ∀ γ ∈ F.val, r ∉ near t γ} := by
    intro F G
    refine ⟨⟨F.val ∪ G.val, fun γ hγ ↦
      (Finset.mem_union.mp hγ).elim (F.property γ) (G.property γ)⟩, ?_, ?_⟩
    · exact principal_mono.mpr fun r hr γ hγ ↦ hr γ (Finset.mem_union_left _ hγ)
    · exact principal_mono.mpr fun r hr γ hγ ↦ hr γ (Finset.mem_union_right _ hγ)
  have : Nonempty {F : Finset Ω // ∀ γ ∈ F, Live h t.val γ} := ⟨⟨∅, by simp⟩⟩
  obtain ⟨F, hF⟩ := (mem_iInf_of_directed hdir O).mp (hl hO)
  exact ⟨F.val, F.property, fun r hr ↦ mem_principal.mp hF hr⟩

/-- The space of branches is a Hausdorff space. -/
theorem t2Space_branches (h : Ω → Set Ω) : T2Space (Branches h) := by
  refine ⟨fun r t hrt ↦ ?_⟩
  obtain ⟨ε, hε⟩ := exists_first (r := r.val) (t := t.val) fun h' ↦ hrt (Subtype.ext h')
  have hc := isClopen_near (active_of_first hε).2
  exact ⟨near t ε, (near t ε)ᶜ, hc.isOpen, hc.compl.isOpen, mem_near_self hε,
    not_mem_near_self t ε, disjoint_compl_right⟩

/-- Every ultrafilter on the space of branches converges. -/
theorem compactSpace_branches (hb : Bounding Ω) (h : Ω → Set Ω) : CompactSpace (Branches h) := by
  classical
  refine ⟨isCompact_iff_ultrafilter_le_nhds.mpr fun 𝒰 _ ↦ ?_⟩
  -- the branch which turns away from the ultrafilter at no stage
  let ext : (α : Ω) → (∀ β, β < α → Bool) → Ω → Bool :=
    fun α ih β ↦ if hβ : β < α then ih β hβ else false
  let A : (Ω → Bool) → Ω → Set (Branches h) :=
    fun u α ↦ {r | ∃ ε, (ε = α ∨ ε ∈ (play h u α).cut) ∧ First r.val u ε}
  let t : Ω → Bool := wellFounded_lt.fix fun α ih ↦
    decide (Active h (ext α ih) α ∧ A (ext α ih) α ∈ 𝒰)
  let u : Ω → Ω → Bool := fun α β ↦ if β < α then t β else false
  have ht : ∀ α, t α = decide (Active h (u α) α ∧ A (u α) α ∈ 𝒰) := fun α ↦ by
    have h1 : ext α (fun β _ ↦ t β) = u α := by
      ext1 β
      by_cases hβ : β < α <;> simp [ext, u, hβ]
    rw [← h1]
    exact wellFounded_lt.fix_eq _ α
  have hut : ∀ α, ∀ β < α, u α β = t β := fun α β hβ ↦ by simp [u, hβ]
  have huα : ∀ α, u α α = false := fun α ↦ by simp [u]
  have htK : ∀ α, t α = true → Active h t α := fun α hα ↦ by
    rw [ht α, decide_eq_true_eq] at hα
    exact hα.1.congr (hut α)
  refine ⟨⟨t, htK⟩, mem_univ _, le_nhds_of_near hb _ fun γ hγ ↦ ?_⟩
  rw [Ultrafilter.mem_coe, Ultrafilter.compl_mem_iff_notMem]
  have hgood := (hγ.good_and_splits hb).1
  have hcut : (play h (u γ) γ).cut = (play h t γ).cut := play_cut_congr (hut γ)
  intro hmem
  by_cases hinf : (Iio γ).Infinite
  · have hact : Active h (u γ) γ := Active.congr (fun β hβ ↦ (hut γ β hβ).symm) ⟨hinf, hγ⟩
    by_cases hA : A (u γ) γ ∈ 𝒰
    · have htγ : t γ = true := by rw [ht γ]; exact decide_eq_true ⟨hact, hA⟩
      obtain ⟨r, ⟨ε, hε, h1⟩, ε', hε', h2⟩ := 𝒰.nonempty_of_mem (inter_mem hmem hA)
      have hε : ε ∈ e (play h t) γ := hε
      rw [hcut] at hε'
      rcases (hgood.le_of_mem hε).eq_or_lt with rfl | hlt
      · rcases hε' with rfl | hε'
        · exact h2.1 ((Bool.eq_false_iff.mpr fun h3 ↦ h1.1 (h3.trans htγ.symm)).trans
            (huα ε').symm)
        · have h3 := hgood.sub ε' hε'
          exact h2.1 ((h1.2 ε' h3).trans (hut ε ε' h3).symm)
      · have h3 : ε ∉ (play h t γ).cut := (mem_e_of_side (by rw [play_side, htγ]) hlt).mp hε
        have h4 : First r.val (u γ) ε := h1.congr fun β hβ ↦ (hut γ β (hβ.trans_lt hlt)).symm
        rcases hε' with rfl | hε'
        · exact hlt.ne (h4.unique h2)
        · exact h3 (h4.unique h2 ▸ hε')
    · have htγ : t γ = false := by rw [ht γ]; exact decide_eq_false fun h1 ↦ hA h1.2
      have hu : ∀ β ≤ γ, t β = u γ β := fun β hβ ↦ by
        rcases hβ.eq_or_lt with rfl | hlt
        · rw [htγ, huα]
        · exact (hut γ β hlt).symm
      refine hA (mem_of_superset hmem ?_)
      rintro r ⟨ε, hε, h1⟩
      have hε : ε ∈ e (play h t) γ := hε
      refine ⟨ε, ?_, h1.congr fun β hβ ↦ hu β (hβ.trans (hgood.le_of_mem hε))⟩
      rw [hcut]
      rcases (hgood.le_of_mem hε).eq_or_lt with h2 | h2
      · exact Or.inl h2
      · exact Or.inr ((mem_e_of_not_side (by rw [play_side, htγ]) h2).mp hε)
  · obtain ⟨r, ε, hε, h1⟩ := 𝒰.nonempty_of_mem hmem
    exact hinf ((active_of_first h1).1.mono (Iio_subset_Iio (hgood.le_of_mem hε)))

end TopologyByExample.OpenProblems.Resolved.CoherentEfimov
