/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.EfimovPlay

/-!
# The relevant stages of a coherent sequence

For the sequences of simple extensions of Dow and Shelah (*An Efimov space from Martin's Axiom*),
only countably many partitions are relevant at a stage where the earlier points form a σ-compact
space. This is the analogue of their Lemma 4.1. A sequence converging to the point at infinity
either eventually lies below a relevant stage, or consists of points of countable character whose
neighbourhoods are saturated for the relevant partitions. In both cases infinitely many points of
the sequence have countable bases of saturated sets, up to the pieces that contain them.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.CoherentEfimov

variable {Ω : Type*} [LinearOrder Ω] {p : Ω → Stage Ω} {α β γ σ d ε : Ω} {D S : Set Ω}

/-- A countable supremum of stages with σ-compact spaces has a σ-compact space. -/
theorem Sig.of_isLUB (hD : D.Countable) (h : ∀ σ ∈ D, Sig p σ) (hd : IsLUB D d) : Sig p d := by
  choose! C hC hCσ hCx using h
  refine ⟨⋃ σ ∈ D, C σ, hD.biUnion hC, fun β hβ ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨σ, hσ, hβ⟩ := mem_iUnion₂.mp hβ
    exact (hCσ σ hσ β hβ).trans_le (hd.1 hσ)
  · obtain ⟨σ, hσ, hxσ⟩ := (lt_isLUB_iff hd).mp hx
    obtain ⟨β, hβ, hxβ⟩ := hCx σ hσ x hxσ
    exact ⟨β, mem_iUnion₂.mpr ⟨σ, hσ, hβ⟩, hxβ⟩

/-- Countable suprema of relevant stages are relevant. -/
theorem InC.of_isLUB (hD : D.Countable) (h : ∀ σ ∈ D, InC p α σ) (hd : IsLUB D d) :
    InC p α d :=
  ⟨Sig.of_isLUB hD (fun σ hσ ↦ (h σ hσ).1) hd, (isLUB_le_iff hd).mpr fun σ hσ ↦ (h σ hσ).2.1,
    fun δ h1 h2 h3 ↦ (isLUB_le_iff hd).mpr fun σ hσ ↦
      (h σ hσ).2.2 δ ((hd.1 hσ).trans h1) h2 h3⟩

/-- A stage with `side = true` is followed by a stage with a σ-compact space. -/
theorem exists_sig_of_side [WellFoundedLT Ω] (hg : Good p γ) (hs : (p γ).side = true)
    (hγ : γ < α) : ∃ σ, γ < σ ∧ σ ≤ α ∧ Sig p σ := by
  let s := wellFounded_lt.min (Ioi γ) ⟨α, hγ⟩
  have hs1 : γ < s := wellFounded_lt.min_mem (Ioi γ) ⟨α, hγ⟩
  have hs2 : ∀ x, γ < x → s ≤ x := fun x hx ↦ not_lt.mp (wellFounded_lt.not_lt_min (Ioi γ) hx)
  obtain ⟨C, hC, hCγ, hCx⟩ := hg.cover
  refine ⟨s, hs1, hs2 α hγ, insert γ C, hC.insert γ, ?_, fun x hx ↦ ?_⟩
  · rintro β (rfl | hβ)
    · exact hs1
    · exact (hCγ β hβ).trans hs1
  · rcases (not_lt.mp fun h ↦ (hs2 x h).not_gt hx).eq_or_lt with rfl | hxγ
    · exact ⟨x, mem_insert _ _, self_mem_e p x⟩
    · by_cases hx' : x ∈ (p γ).cut
      · obtain ⟨β, hβ, hxβ⟩ := hCx x hx'
        exact ⟨β, mem_insert_of_mem _ hβ, hxβ⟩
      · exact ⟨γ, mem_insert _ _, (mem_e_of_side hs hxγ).mpr hx'⟩

variable [WellFoundedLT Ω]

theorem exists_isLUB (h : ∃ b, ∀ x ∈ D, x ≤ b) : ∃ d, IsLUB D d :=
  ⟨wellFounded_lt.min (upperBounds D) h, wellFounded_lt.min_mem (upperBounds D) h,
    fun _ hx ↦ not_lt.mp (wellFounded_lt.not_lt_min (upperBounds D) hx)⟩

/-- If all stages in an interval have `side = false`, then σ-compactness at its end implies
σ-compactness at its beginning. -/
theorem Sig.of_interval (hg : ∀ γ < ε, Good p γ) (hd : d ≤ ε)
    (hs : ∀ β, d ≤ β → β < ε → (p β).side = false) (h : Sig p ε) : Sig p d := by
  have key : ∀ β < ε, ∃ C : Set Ω, C.Countable ∧ (∀ γ ∈ C, γ < d) ∧
      ∀ x ∈ e p β, x < d → ∃ γ ∈ C, x ∈ e p γ := by
    intro β
    induction β using WellFoundedLT.induction with
    | ind β ih =>
    intro hβ
    rcases lt_or_ge β d with hβd | hβd
    · exact ⟨{β}, countable_singleton β, by simpa using hβd, fun x hx _ ↦ ⟨β, rfl, hx⟩⟩
    · obtain ⟨C, hC, hCβ, hCx⟩ := (hg β hβ).cover
      have ih' : ∀ γ ∈ C, ∃ C : Set Ω, C.Countable ∧ (∀ γ ∈ C, γ < d) ∧
          ∀ x ∈ e p γ, x < d → ∃ γ ∈ C, x ∈ e p γ :=
        fun γ hγ ↦ ih γ (hCβ γ hγ) ((hCβ γ hγ).trans hβ)
      choose! E hE hEd hEx using ih'
      refine ⟨⋃ γ ∈ C, E γ, hC.biUnion hE, fun γ hγ ↦ ?_, fun x hx hxd ↦ ?_⟩
      · obtain ⟨δ, hδ, hγ⟩ := mem_iUnion₂.mp hγ
        exact hEd δ hδ γ hγ
      · obtain ⟨δ, hδ, hxδ⟩ := hCx x
          ((mem_e_of_not_side (hs β hβd hβ) (hxd.trans_le hβd)).mp hx)
        obtain ⟨γ, hγ, hxγ⟩ := hEx δ hδ x hxδ hxd
        exact ⟨γ, mem_iUnion₂.mpr ⟨δ, hδ, hγ⟩, hxγ⟩
  obtain ⟨C, hC, hCε, hCx⟩ := h
  have key' : ∀ γ ∈ C, ∃ C : Set Ω, C.Countable ∧ (∀ γ ∈ C, γ < d) ∧
      ∀ x ∈ e p γ, x < d → ∃ γ ∈ C, x ∈ e p γ := fun γ hγ ↦ key γ (hCε γ hγ)
  choose! E hE hEd hEx using key'
  refine ⟨⋃ γ ∈ C, E γ, hC.biUnion hE, fun γ hγ ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨δ, hδ, hγ⟩ := mem_iUnion₂.mp hγ
    exact hEd δ hδ γ hγ
  · obtain ⟨δ, hδ, hxδ⟩ := hCx x (hx.trans_le hd)
    obtain ⟨γ, hγ, hxγ⟩ := hEx δ hδ x hxδ hx
    exact ⟨γ, mem_iUnion₂.mpr ⟨δ, hδ, hγ⟩, hxγ⟩

/-- Only countably many stages are relevant at a stage with a σ-compact space. -/
theorem countable_inC (α : Ω) (hg : ∀ γ < α, Good p γ) (hα : Sig p α) :
    {σ | InC p α σ}.Countable := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
  let D := {σ | InC p α σ ∧ σ < α}
  suffices hD : D.Countable from
    (hD.insert α).mono fun σ hσ ↦ (hσ.2.1.eq_or_lt).imp id fun h ↦ ⟨hσ, h⟩
  by_contra hunc
  -- no countable set is cofinal
  have hcof : ∀ E ⊆ D, E.Countable → ∃ σ ∈ D, ∀ ρ ∈ E, ρ < σ := by
    intro E hE hEc
    by_contra! h
    refine hunc ((hEc.biUnion fun ρ hρ ↦ ih ρ (hE hρ).2
      (fun γ hγ ↦ hg γ (hγ.trans (hE hρ).2)) (hE hρ).1.1).mono fun σ hσ ↦ ?_)
    obtain ⟨ρ, hρ, hσρ⟩ := h σ hσ
    exact mem_iUnion₂.mpr ⟨ρ, hρ, hσ.1.of_le hσρ (hE hρ).2.le⟩
  obtain ⟨d, hd⟩ := exists_isLUB (D := D) ⟨α, fun x hx ↦ hx.2.le⟩
  have hdα : d ≤ α := (isLUB_le_iff hd).mpr fun x hx ↦ hx.2.le
  have hdD : d ∉ D := fun h ↦ by
    obtain ⟨σ, hσ, h1⟩ := hcof {d} (singleton_subset_iff.mpr h) (countable_singleton d)
    exact (h1 d rfl).not_ge (hd.1 hσ)
  have hside : ∀ δ, d ≤ δ → δ < α → (p δ).side = true → d ≤ (p δ).level :=
    fun δ h1 h2 h3 ↦ (isLUB_le_iff hd).mpr fun σ hσ ↦ hσ.1.2.2 δ ((hd.1 hσ).trans h1) h2 h3
  have hsig : Sig p d := by
    by_cases h : ∃ δ, d ≤ δ ∧ δ < α ∧ (p δ).side = true
    · let δ := wellFounded_lt.min {δ | d ≤ δ ∧ δ < α ∧ (p δ).side = true} h
      have hδ : d ≤ δ ∧ δ < α ∧ (p δ).side = true :=
        wellFounded_lt.min_mem {δ | d ≤ δ ∧ δ < α ∧ (p δ).side = true} h
      have hl := (hg δ hδ.2.1).level_mem
      refine Sig.of_interval (fun γ hγ ↦ hg γ (hγ.trans_le (hl.2.1.trans hδ.2.1.le)))
        (hside δ hδ.1 hδ.2.1 hδ.2.2) (fun β h1 h2 ↦ ?_) hl.1
      by_contra h3
      exact wellFounded_lt.not_lt_min {δ | d ≤ δ ∧ δ < α ∧ (p δ).side = true}
        ⟨h1, (h2.trans_le hl.2.1).trans hδ.2.1, by simpa using h3⟩ (h2.trans_le hl.2.1)
    · push Not at h
      exact Sig.of_interval hg hdα (fun β h1 h2 ↦ by simpa using h β h1 h2) hα
  have hdα' : d = α := hdα.eq_or_lt.resolve_right fun h ↦ hdD ⟨⟨hsig, hdα, hside⟩, h⟩
  obtain ⟨C, hC, hCα, hCx⟩ := hα
  have : ∀ β ∈ C, ∃ σ ∈ D, β < σ := fun β hβ ↦ (lt_isLUB_iff hd).mp ((hCα β hβ).trans_eq hdα'.symm)
  choose! f hf hβf using this
  obtain ⟨σ, hσ, h1⟩ := hcof (f '' C) (image_subset_iff.mpr hf) (hC.image f)
  obtain ⟨β, hβ, hσβ⟩ := hCx σ hσ.2
  exact (((hg β (hCα β hβ)).le_of_mem hσβ).trans_lt (hβf β hβ)).asymm
    (h1 _ (mem_image_of_mem f hβ))

omit [WellFoundedLT Ω] in
theorem Conv.finite_inter (h : Conv p α S) {A : Set Ω} (hA : Bdd p α A) : (S ∩ A).Finite := by
  obtain ⟨F, hF, hFA⟩ := hA
  refine (Set.Finite.biUnion F.finite_toSet fun γ hγ ↦ h.finite γ (hF γ hγ)).subset fun x hx ↦ ?_
  obtain ⟨γ, hγ, hxγ⟩ := hFA x hx.2
  exact mem_iUnion₂.mpr ⟨γ, hγ, hx.1, hxγ⟩

/-- If a convergent sequence eventually lies below some stage with a σ-compact space, then it
eventually lies below a relevant one. -/
theorem Conv.exists_inC (hg : ∀ γ < α, Good p γ) (hS : Conv p α S)
    (h : ∃ τ, Sig p τ ∧ τ ≤ α ∧ (S \ Iio τ).Finite) :
    ∃ τ, InC p α τ ∧ (S \ Iio τ).Finite := by
  let P := {τ | Sig p τ ∧ τ ≤ α ∧ (S \ Iio τ).Finite}
  let τ := wellFounded_lt.min P h
  have hτ : Sig p τ ∧ τ ≤ α ∧ (S \ Iio τ).Finite := wellFounded_lt.min_mem P h
  have hmin : ∀ ρ ∈ P, τ ≤ ρ := fun ρ hρ ↦ not_lt.mp (wellFounded_lt.not_lt_min P hρ)
  refine ⟨τ, ⟨hτ.1, hτ.2.1, ?_⟩, hτ.2.2⟩
  by_contra! hbad
  let Q := {δ | τ ≤ δ ∧ δ < α ∧ (p δ).side = true ∧ (p δ).level < τ}
  let δ := wellFounded_lt.min Q hbad
  have hδ : τ ≤ δ ∧ δ < α ∧ (p δ).side = true ∧ (p δ).level < τ :=
    wellFounded_lt.min_mem Q hbad
  have hτδ : InC p δ τ := ⟨hτ.1, hδ.1, fun ρ h1 h2 h3 ↦ not_lt.mp fun h4 ↦
    wellFounded_lt.not_lt_min Q ⟨h1, h2.trans hδ.2.1, h3, h4⟩ h2⟩
  have hl := (hg δ hδ.2.1).level_mem
  refine (hmin (p δ).level ⟨hl.1, hl.2.1.trans hδ.2.1.le, ?_⟩).not_gt hδ.2.2.2
  refine (hτ.2.2.union (hS.finite δ hδ.2.1)).subset fun x hx ↦ ?_
  by_cases hxτ : x < τ
  · refine Or.inr ⟨hx.1, (mem_e_of_side hδ.2.2.1 (hxτ.trans_le hδ.1)).mpr fun hxc ↦ hx.2 ?_⟩
    exact (hg δ hδ.2.1).level τ hτδ x hxc hxτ
  · exact Or.inl ⟨hx.1, hxτ⟩

/-- The point `x` has a decreasing sequence of saturated compact open neighbourhoods, in the
relevant stages all below `τ`, which is eventually disjoint from every saturated compact open set
not containing `x`. -/
@[expose] def Local (p : Ω → Stage Ω) (α τ x : Ω) : Prop :=
  ∃ c : ℕ → Set Ω, (∀ k, x ∈ c k ∧ Nice p α {σ | InC p α σ} (c k) ∧
    ∀ σ, InC p α σ → ∀ y ∈ c k, y < σ → y < τ) ∧ Antitone c ∧
    ∀ W, Nice p α {σ | InC p α σ} W → x ∉ W → ∃ k, Disjoint (c k) W

/-- Points below a relevant stage. -/
theorem local_of_lt {τ x : Ω} (hg : ∀ γ < α, Good p γ) (hn : Sig p α → Num p α)
    (hτ : InC p α τ) (hx : x < τ) : Local p α τ x := by
  have hnum : ∀ σ, InC p α σ → Num p σ := fun σ hσ ↦ by
    rcases hσ.2.1.eq_or_lt with rfl | h
    · exact hn hσ.1
    · exact (hg σ h).num hσ.1
  let P := {σ | InC p α σ ∧ x < σ}
  have hP : P.Nonempty := ⟨τ, hτ, hx⟩
  let σ := wellFounded_lt.min P hP
  have hσ : InC p α σ ∧ x < σ := wellFounded_lt.min_mem P hP
  have hmin : ∀ ρ, InC p α ρ → x < ρ → σ ≤ ρ :=
    fun ρ h1 h2 ↦ not_lt.mp (wellFounded_lt.not_lt_min P ⟨h1, h2⟩)
  let E := {ρ | InC p σ ρ ∧ ρ < σ}
  have hEx : ∀ ρ ∈ E, ρ ≤ x := fun ρ hρ ↦
    not_lt.mp fun h ↦ (hmin ρ (hσ.1.trans hρ.1) h).not_gt hρ.2
  have hE : E.Countable := (countable_inC σ (fun γ hγ ↦ hg γ (hγ.trans_le hσ.1.2.1))
    hσ.1.1).mono fun ρ hρ ↦ hρ.1
  obtain ⟨d, hd⟩ := exists_isLUB (D := E) ⟨x, hEx⟩
  have hdx : d ≤ x := (isLUB_le_iff hd).mpr hEx
  have hdC : InC p α d := hσ.1.trans (InC.of_isLUB hE (fun ρ hρ ↦ hρ.1) hd)
  have hV := Nice.exists_lt (fun j ↦ (hnum d hdC).nice (D := {σ | InC p α σ}) (fun _ h ↦ h) hdC j)
  have hσN := (hnum σ hσ.1).nice (D := {σ | InC p α σ}) (fun _ h ↦ h) hσ.1 ((p σ).num x)
  refine ⟨fun k ↦ part p σ ((p σ).num x) \ {y | ∃ j < k, y ∈ part p d j}, fun k ↦
    ⟨⟨⟨hσ.2, rfl⟩, ?_⟩, hσN.diff (hV k), fun ρ _ y hy _ ↦ hy.1.1.trans_le (hmin τ hτ hx)⟩, ?_, ?_⟩
  · rintro ⟨j, -, hj⟩
    exact hdx.not_gt hj.1
  · exact fun k l hkl ↦ sdiff_subset_sdiff_right fun y ⟨j, hj, hy⟩ ↦ ⟨j, hj.trans_le hkl, hy⟩
  · intro W hW hxW
    have hA : ∀ y ∈ W ∩ part p σ ((p σ).num x), y < d := by
      intro y hy
      by_contra! hdy
      exact hxW (hW.sat σ hσ.1 y x ⟨hy.2.1, hσ.2, fun ρ h1 h2 ↦
        ⟨(hd.1 ⟨h1, h2⟩).trans hdy, hEx ρ ⟨h1, h2⟩⟩, hy.2.2⟩ hy.1)
    obtain ⟨k, hk⟩ := (hW.bdd.mono inter_subset_left).exists_nat_cover
      (A := W ∩ part p σ ((p σ).num x)) (fun β _ ↦ (hW.resp β).inter (hσN.resp β)) (part p d)
      fun β _ hβA ↦ ⟨(p d).num β, ⟨hA β hβA, rfl⟩, ((hnum d hdC) _).resp β⟩
    exact ⟨k, disjoint_left.mpr fun y hy hyW ↦ hy.2 (hk y ⟨hyW, hy.1⟩)⟩

/-- Points of countable character after all relevant stages. -/
theorem local_of_ge {τ : Ω} (hg : ∀ γ < α, Good p γ) (hγ : γ < α) (hs : (p γ).side = false)
    (hC : ∀ σ, InC p α σ → σ ≤ γ) (hτ : (p γ).level ≤ τ) : Local p α τ γ := by
  have hD : ∀ σ ∈ {σ | InC p α σ}, InC p γ σ := fun σ hσ ↦ InC.of_le hσ (hC σ hσ) hγ.le
  have hgγ : ∀ δ < γ, Good p δ := fun δ hδ ↦ hg δ (hδ.trans hγ)
  have hV : ∃ V : ℕ → Set Ω, (∀ i, Nice p γ {σ | InC p α σ} (V i)) ∧
      ∀ x ∈ (p γ).cut, ∃ i, x ∈ V i := by
    obtain ⟨C, hCc, hCγ, hCx⟩ := (hg γ hγ).cover
    rcases C.eq_empty_or_nonempty with rfl | hne
    · exact ⟨fun _ ↦ ∅, fun _ ↦ Nice.empty, fun x hx ↦ by simpa using hCx x hx⟩
    · obtain ⟨f, rfl⟩ := hCc.exists_eq_range hne
      have : ∀ i, ∃ W, e p (f i) ⊆ W ∧ Nice p γ {σ | InC p α σ} W := fun i ↦
        exists_nice_superset hgγ hD (fun σ hσ ↦ (hg σ ((hC σ hσ).trans_lt hγ)).num hσ.1)
          (hCγ _ (mem_range_self i))
      choose V hV hVn using this
      refine ⟨V, hVn, fun x hx ↦ ?_⟩
      obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hCx x hx
      exact ⟨i, hV i hi⟩
  obtain ⟨V, hV, hVx⟩ := hV
  have hVα : ∀ i, Nice p α {σ | InC p α σ} (V i) :=
    fun i ↦ ⟨(hV i).bdd.of_le hγ.le, (hV i).resp, (hV i).sat⟩
  have heN : Nice p α {σ | InC p α σ} (e p γ) := nice_e hg (fun _ h ↦ h) hγ hC
  refine ⟨fun k ↦ e p γ \ {y | ∃ j < k, y ∈ V j}, fun k ↦ ⟨⟨self_mem_e p γ, ?_⟩,
    heN.diff (Nice.exists_lt hVα k), fun σ hσ y hy hyσ ↦ ?_⟩, ?_, ?_⟩
  · rintro ⟨j, -, hj⟩
    exact ((hV j).bdd.lt hgγ hj).false
  · have hyγ := hyσ.trans_le (hC σ hσ)
    exact ((hg γ hγ).level σ (hD σ hσ) y ((mem_e_of_not_side hs hyγ).mp hy.1) hyσ).trans_le hτ
  · exact fun k l hkl ↦ sdiff_subset_sdiff_right fun y ⟨j, hj, hy⟩ ↦ ⟨j, hj.trans_le hkl, hy⟩
  · intro W hW hγW
    obtain ⟨k, hk⟩ := (hW.bdd.mono inter_subset_left).exists_nat_cover (A := W ∩ e p γ)
      (fun β _ ↦ (hW.resp β).inter (heN.resp β)) V fun β _ hβA ↦ by
        have hβγ : β < γ := ((hg γ hγ).le_of_mem hβA.2).lt_of_ne fun h ↦ hγW (h ▸ hβA.1)
        obtain ⟨j, hj⟩ := hVx β ((mem_e_of_not_side hs hβγ).mp hβA.2)
        exact ⟨j, hj, (hV j).resp β⟩
    exact ⟨k, disjoint_left.mpr fun y hy hyW ↦ hy.2 (hk y ⟨hyW, hy.1⟩)⟩

/-- Infinitely many points of a convergent sequence have suitable neighbourhoods. -/
theorem Conv.exists_local (hg : ∀ γ < α, Good p γ) (hn : Sig p α → Num p α) (hS : Conv p α S) :
    ∃ τ, InC p α τ ∧ ∃ S' ⊆ S, S'.Infinite ∧ ∀ x ∈ S', Local p α τ x := by
  by_cases h : ∃ τ, Sig p τ ∧ τ ≤ α ∧ (S \ Iio τ).Finite
  · obtain ⟨τ, hτ, hfin⟩ := hS.exists_inC hg h
    refine ⟨τ, hτ, S ∩ Iio τ, inter_subset_left, fun h ↦ hS.infinite ?_,
      fun x hx ↦ local_of_lt hg hn hτ hx.2⟩
    exact (h.union hfin).subset fun x hx ↦ by
      by_cases hxτ : x < τ
      · exact Or.inl ⟨hx, hxτ⟩
      · exact Or.inr ⟨hx, hxτ⟩
  · push Not at h
    let S' := {x | x ∈ S ∧ ∀ σ, Sig p σ → σ ≤ α → σ ≤ x}
    have hS' : S'.Infinite := by
      intro hfin
      have h1 : ∀ x ∈ S \ S', ∃ σ, Sig p σ ∧ σ ≤ α ∧ x < σ := by
        intro x hx
        by_contra! h2
        exact hx.2 ⟨hx.1, h2⟩
      choose! f hf hfα hfx using h1
      have hc : (f '' (S \ S')).Countable := (hS.countable.mono sdiff_subset).image f
      obtain ⟨d, hd⟩ := exists_isLUB (D := f '' (S \ S')) ⟨α, forall_mem_image.mpr hfα⟩
      refine h d (Sig.of_isLUB hc (forall_mem_image.mpr hf) hd)
        ((isLUB_le_iff hd).mpr (forall_mem_image.mpr hfα)) (hfin.subset fun x hx ↦ ?_)
      by_contra hxS'
      exact hx.2 ((hfx x ⟨hx.1, hxS'⟩).trans_le (hd.1 (mem_image_of_mem f ⟨hx.1, hxS'⟩)))
    have hside : ∀ γ ∈ S', ∀ δ, γ ≤ δ → δ < α → (p δ).side = false := by
      intro γ hγ δ h1 h2
      by_contra h3
      obtain ⟨σ, h4, h5, h6⟩ := exists_sig_of_side (hg δ h2) (by simpa using h3) h2
      exact ((hγ.2 σ h6 h5).trans h1).not_gt h4
    have hlevel : ∀ γ ∈ S', InC p α (p γ).level := by
      intro γ hγ
      have hγα := hS.lt γ hγ.1
      have hl := (hg γ hγα).level_mem
      refine ⟨hl.1, hl.2.1.trans hγα.le, fun δ h1 h2 h3 ↦ ?_⟩
      rcases lt_or_ge δ γ with h4 | h4
      · exact hl.2.2 δ h1 h4 h3
      · exact absurd h3 (by simp [hside γ hγ δ h4 h2])
    have hc : ((fun γ ↦ (p γ).level) '' S').Countable :=
      (hS.countable.mono fun x (hx : x ∈ S') ↦ hx.1).image _
    obtain ⟨τ, hτ⟩ := exists_isLUB (D := (fun γ ↦ (p γ).level) '' S')
      ⟨α, forall_mem_image.mpr fun γ hγ ↦ (hlevel γ hγ).2.1⟩
    exact ⟨τ, InC.of_isLUB hc (forall_mem_image.mpr hlevel) hτ, S', fun x hx ↦ hx.1, hS',
      fun γ hγ ↦ local_of_ge hg (hS.lt γ hγ.1) (hside γ hγ γ le_rfl (hS.lt γ hγ.1))
        (fun σ hσ ↦ hγ.2 σ hσ.1 hσ.2.1) (hτ.1 (mem_image_of_mem _ hγ))⟩

end TopologyByExample.OpenProblems.Resolved.CoherentEfimov
