/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.OpenProblems.Solutions.DisjointLocalPiBase.Basic

/-!
# Disjoint local `π`-bases in compact spaces of countable tightness

H. Barriga-Acosta and A. Dow, *Discrete selectivity and disjoint local `π`-bases* (preprint
dated July 22, 2025; read in full), Theorem 3.2: in a compact space, every point either has a
countable disjoint local `π`-base or there is a free `ω₁`-sequence. Corollary 3.3: in a compact
space of countable tightness every point has a countable disjoint local `π`-base. This answers
Question 5.9 of Gruenhage and Tkachuk (Quaestiones Math. 47 (2024); not read).

* `exists_isFreeSeq_of_not_hasDisjointLocalPiBase`: in a compact Hausdorff space, a point with
  no disjoint local `π`-base yields a free `ω₁`-sequence.
* `not_countablyTightSpace_of_isFreeSeq`: a compact space with a free `ω₁`-sequence is not
  countably tight (the standard argument). The same statement, for sequences indexed by a
  different model of `ω₁`, is
  `TopologyByExample.CompactHausdorff.not_countablyTightSpace_of_isFreeSeq`; it is restated here
  for the type `TopologyByExample.OmegaOne` used in the construction.
* `hasDisjointLocalPiBase_of_countablyTightSpace`: Corollary 3.3, without the countability of
  the `π`-base (which is not needed here).

What follows the preprint: the transfinite choice of functions `f α` vanishing at the point,
with the pattern `f ξ = 0` on the later sets and `f ξ = 1` on the earlier ones (items (2), (5)
and Claim 3.2.1 there), and the final verification that the chosen points form a free
sequence. The agents' own changes: the countable elementary submodels of the preprint are
replaced by the sets `zOn f S β`, defined from the chosen functions alone, and Proposition 3.1
of the preprint is replaced by `hasDisjointLocalPiBase_of_piNetwork`. Not claimed as new; not
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.DisjointLocalPiBase

variable {X : Type} [TopologicalSpace X]

/-- An `ω₁`-sequence is *free* if at every stage the closures of the initial segment and of the
tail are disjoint. -/
def IsFreeSeq (y : OmegaOne → X) : Prop :=
  ∀ ξ : OmegaOne, Disjoint (closure (y '' Iio ξ)) (closure (y '' Ici ξ))

/-- A compact space with a free `ω₁`-sequence is not countably tight. -/
theorem not_countablyTightSpace_of_isFreeSeq [CompactSpace X] {y : OmegaOne → X}
    (hy : IsFreeSeq y) : ¬ CountablyTightSpace X := by
  intro hct
  have hne : (⋂ ξ : OmegaOne, closure (y '' Ici ξ)).Nonempty := by
    refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ ?_
      (fun ξ ↦ ⟨y ξ, subset_closure ⟨ξ, mem_Ici.2 le_rfl, rfl⟩⟩)
      (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
    exact Antitone.directed_ge fun a b hab ↦ closure_mono (image_mono (Ici_subset_Ici.2 hab))
  obtain ⟨z, hz⟩ := hne
  have hz0 : z ∈ closure (range y) :=
    closure_mono (image_subset_range y _) (mem_iInter.1 hz (Classical.arbitrary _))
  obtain ⟨C, hCsub, hCc, hzC⟩ := hct.out (range y) z hz0
  have hidx : ∀ c : C, ∃ ξ, y ξ = c.val := fun c ↦ hCsub c.property
  choose idx hidx using hidx
  have : Countable C := hCc.to_subtype
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range idx)
  obtain ⟨ξ, hξ⟩ := exists_gt b
  have hCξ : C ⊆ y '' Iio ξ := fun c hc ↦
    ⟨idx ⟨c, hc⟩, (hb ⟨⟨c, hc⟩, rfl⟩).trans_lt hξ, hidx ⟨c, hc⟩⟩
  exact Set.disjoint_left.1 (hy ξ) (closure_mono hCξ hzC) (mem_iInter.1 hz ξ)

/-- The set where `f ξ = 0` for `ξ ∈ S` with `ξ ≤ β` and `f ξ = 1` for `ξ ∈ S` with
`β < ξ`. -/
def zOn (f : OmegaOne → X → ℝ) (S : Set OmegaOne) (β : OmegaOne) : Set X :=
  {y | ∀ ξ ∈ S, (ξ ≤ β → f ξ y = 0) ∧ (β < ξ → f ξ y = 1)}

omit [TopologicalSpace X] in
/-- `zOn f S β` shrinks as `S` grows. -/
theorem zOn_anti {f : OmegaOne → X → ℝ} {S T : Set OmegaOne} (h : S ⊆ T) (β : OmegaOne) :
    zOn f T β ⊆ zOn f S β := fun _ hy ξ hξ ↦ hy ξ (h hξ)

omit [TopologicalSpace X] in
/-- `zOn f S β` depends only on the functions at the stages in `S`. -/
theorem zOn_congr {f g : OmegaOne → X → ℝ} {S : Set OmegaOne} (hfg : ∀ ξ ∈ S, f ξ = g ξ)
    (β : OmegaOne) : zOn f S β = zOn g S β := by
  ext y
  refine forall₂_congr fun ξ hξ ↦ ?_
  rw [hfg ξ hξ]

/-- `zOn f S β` is closed when the functions at the stages in `S` are continuous. -/
theorem isClosed_zOn {f : OmegaOne → X → ℝ} {S : Set OmegaOne}
    (hf : ∀ ξ ∈ S, Continuous (f ξ)) (β : OmegaOne) : IsClosed (zOn f S β) := by
  have heq : zOn f S β =
      ⋂ ξ ∈ S, (if ξ ≤ β then f ξ ⁻¹' {0} else f ξ ⁻¹' {1}) := by
    ext y
    simp only [zOn, mem_iInter]
    refine forall₂_congr fun ξ _ ↦ ?_
    by_cases h : ξ ≤ β
    · simp [h, not_lt.2 h]
    · simp [h, not_le.1 h]
  rw [heq]
  refine isClosed_biInter fun ξ hξ ↦ ?_
  split_ifs
  · exact isClosed_singleton.preimage (hf ξ hξ)
  · exact isClosed_singleton.preimage (hf ξ hξ)

/-- The requirement on the function chosen at stage `α`: it is continuous, vanishes at `x`, and
takes the value `1` somewhere on each set `zOn f (Iio α) β`, `β < α`. -/
def Good (x : X) (f : OmegaOne → X → ℝ) (α : OmegaOne) (h : X → ℝ) : Prop :=
  Continuous h ∧ h x = 0 ∧ ∀ β < α, ∃ y ∈ zOn f (Iio α) β, h y = 1

/-- `Good` at stage `α` depends only on the functions at the earlier stages. -/
theorem good_congr {x : X} {f g : OmegaOne → X → ℝ} {α : OmegaOne} {h : X → ℝ}
    (hfg : ∀ ξ < α, f ξ = g ξ) : Good x f α h ↔ Good x g α h := by
  simp only [Good, zOn_congr (S := Iio α) hfg]

/-- If the functions at the stages of a lower set `S` satisfy `Good`, every `zOn f S β` with
`β ∈ S` is nonempty, by compactness. -/
theorem nonempty_zOn [CompactSpace X] {x : X} {f : OmegaOne → X → ℝ} {S : Set OmegaOne}
    (hS : ∀ ξ ∈ S, Iic ξ ⊆ S) (hgood : ∀ ξ ∈ S, Good x f ξ (f ξ)) {β : OmegaOne}
    (hβ : β ∈ S) : (zOn f S β).Nonempty := by
  have heq : zOn f S β = ⋂ ξ : S, zOn f (Iic ξ) β := by
    ext y
    simp only [zOn, mem_iInter, mem_Iic]
    exact ⟨fun hy ξ ξ' hξ' ↦ hy ξ' (hS ξ ξ.property hξ'), fun hy ξ hξ ↦ hy ⟨ξ, hξ⟩ ξ le_rfl⟩
  have hcl : ∀ ξ : S, IsClosed (zOn f (Iic ξ) β) := fun ξ ↦
    isClosed_zOn (fun ξ' h ↦ (hgood ξ' (hS _ ξ.property h)).1) β
  have : Nonempty S := ⟨⟨β, hβ⟩⟩
  rw [heq]
  refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ ?_ ?_
    (fun ξ ↦ (hcl ξ).isCompact) hcl
  · exact Antitone.directed_ge fun a b hab ↦ zOn_anti (Iic_subset_Iic.2 hab) β
  · intro ξ
    rcases le_or_gt (ξ : OmegaOne) β with h | h
    · refine ⟨x, fun ξ' hξ' ↦ ⟨fun _ ↦ (hgood ξ' (hS _ ξ.property hξ')).2.1, fun h' ↦ ?_⟩⟩
      exact absurd (h'.trans_le ((mem_Iic.1 hξ').trans h)) (lt_irrefl _)
    · obtain ⟨y, hy, hy1⟩ := (hgood ξ ξ.property).2.2 β h
      refine ⟨y, fun ξ' hξ' ↦ ?_⟩
      rcases (mem_Iic.1 hξ').lt_or_eq with h' | h'
      · exact hy ξ' h'
      · rw [h']
        exact ⟨fun h'' ↦ absurd h'' (not_le.2 h), fun _ ↦ hy1⟩

omit [TopologicalSpace X] in
/-- On the countable initial segment `Iio α`, the sets `zSet` of `Basic` are the sets
`zOn f (Iio α) β`. -/
theorem zSet_eq_zOn (f : OmegaOne → X → ℝ) {α : OmegaOne} (β : Iio α) :
    zSet (fun ξ : Iio α ↦ f ξ) β = zOn f (Iio α) β := by
  ext y
  simp only [zSet, zOn, mem_ofPred_eq, Subtype.forall]
  rfl

/-- The heart of the construction: if `x` has no disjoint local `π`-base and the earlier
stages satisfy `Good`, a function satisfying `Good` at stage `α` exists. -/
theorem exists_good [CompactSpace X] [T2Space X] {x : X} (hND : ¬ HasDisjointLocalPiBase x)
    {f : OmegaOne → X → ℝ} {α : OmegaOne} (ih : ∀ ξ < α, Good x f ξ (f ξ)) :
    ∃ h, Good x f α h := by
  have hne : ∀ β < α, (zOn f (Iio α) β).Nonempty := fun β hβ ↦
    nonempty_zOn (fun ξ hξ _ h ↦ lt_of_le_of_lt (mem_Iic.1 h) hξ) ih hβ
  have hnet : ∃ W, IsOpen W ∧ x ∈ W ∧ ∀ β < α, ¬ zOn f (Iio α) β ⊆ W := by
    by_contra hcon
    push Not at hcon
    apply hND
    have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    refine hasDisjointLocalPiBase_of_piNetwork (I := Iio α) (fun ξ ↦ f ξ)
      (fun ξ ↦ (ih ξ ξ.property).1) (fun β ↦ ?_) (fun W hW hxW ↦ ?_)
    · rw [zSet_eq_zOn]
      exact hne β β.property
    · obtain ⟨β, hβ, hsub⟩ := hcon W hW hxW
      exact ⟨⟨β, hβ⟩, (zSet_eq_zOn f ⟨β, hβ⟩) ▸ hsub⟩
  obtain ⟨W, hW, hxW, hW'⟩ := hnet
  obtain ⟨h, hh0, hh1, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
    hW.isClosed_compl (disjoint_singleton_left.2 (not_not.2 hxW))
  refine ⟨h, h.continuous, by simpa using hh0 (mem_singleton x), fun β hβ ↦ ?_⟩
  obtain ⟨y, hyZ, hyW⟩ := not_subset.1 (hW' β hβ)
  exact ⟨y, hyZ, by simpa using hh1 hyW⟩

/-- Extend a family given on `Iio α` by zero. -/
noncomputable def extend (α : OmegaOne) (g : ∀ ξ, ξ < α → X → ℝ) : OmegaOne → X → ℝ :=
  fun ξ ↦ if h : ξ < α then g ξ h else 0

open Classical in
/-- One step of the recursion: a function satisfying `Good`, if there is one. -/
noncomputable def step (x : X) (α : OmegaOne) (g : ∀ ξ, ξ < α → X → ℝ) : X → ℝ :=
  if h : ∃ k, Good x (extend α g) α k then h.choose else 0

/-- The functions chosen by transfinite recursion over `ω₁`. -/
noncomputable def seqF (x : X) : OmegaOne → X → ℝ :=
  wellFounded_lt.fix (fun α g ↦ step x α g)

/-- The recursion equation for `seqF`. -/
theorem seqF_eq (x : X) (α : OmegaOne) : seqF x α = step x α (fun ξ _ ↦ seqF x ξ) :=
  wellFounded_lt.fix_eq _ α

/-- Every stage of the recursion satisfies `Good`. -/
theorem good_seqF [CompactSpace X] [T2Space X] {x : X} (hND : ¬ HasDisjointLocalPiBase x)
    (α : OmegaOne) : Good x (seqF x) α (seqF x α) := by
  induction α using WellFoundedLT.induction with
  | _ α ih =>
    have hcongr : ∀ k, Good x (extend α fun ξ _ ↦ seqF x ξ) α k ↔ Good x (seqF x) α k :=
      fun k ↦ good_congr fun ξ hξ ↦ by simp [extend, hξ]
    obtain ⟨k, hk⟩ := exists_good hND ih
    have hex : ∃ k, Good x (extend α fun ξ _ ↦ seqF x ξ) α k := ⟨k, (hcongr k).2 hk⟩
    rw [seqF_eq, step]
    split
    · exact (hcongr _).1 (Classical.choose_spec ‹_›)
    · exact absurd hex ‹_›

/-- Barriga-Acosta–Dow, Theorem 3.2 (in the form needed here): in a compact Hausdorff space, a
point without a disjoint local `π`-base yields a free `ω₁`-sequence. -/
theorem exists_isFreeSeq_of_not_hasDisjointLocalPiBase [CompactSpace X] [T2Space X] {x : X}
    (hND : ¬ HasDisjointLocalPiBase x) : ∃ y : OmegaOne → X, IsFreeSeq y := by
  have hg := good_seqF hND
  have hne : ∀ β, (zOn (seqF x) univ β).Nonempty := fun β ↦
    nonempty_zOn (fun _ _ ↦ subset_univ _) (fun ξ _ ↦ hg ξ) (mem_univ β)
  choose y hy using hne
  refine ⟨y, fun ξ ↦ ?_⟩
  have hc := (hg ξ).1
  have h1 : y '' Iio ξ ⊆ seqF x ξ ⁻¹' {1} := by
    rintro _ ⟨β, hβ, rfl⟩
    exact (hy β ξ trivial).2 hβ
  have h0 : y '' Ici ξ ⊆ seqF x ξ ⁻¹' {0} := by
    rintro _ ⟨η, hη, rfl⟩
    exact (hy η ξ trivial).1 hη
  refine Disjoint.mono (closure_minimal h1 (isClosed_singleton.preimage hc))
    (closure_minimal h0 (isClosed_singleton.preimage hc)) ?_
  refine Set.disjoint_left.2 fun z hz1 hz0 ↦ ?_
  simp only [mem_preimage, mem_singleton_iff] at hz1 hz0
  rw [hz1] at hz0
  exact one_ne_zero hz0

/-- Barriga-Acosta–Dow, Corollary 3.3 (without countability of the `π`-base): every point of a
compact Hausdorff space of countable tightness has a disjoint local `π`-base. -/
theorem hasDisjointLocalPiBase_of_countablyTightSpace [CompactSpace X] [T2Space X]
    [CountablyTightSpace X] (x : X) : HasDisjointLocalPiBase x := by
  by_contra h
  obtain ⟨y, hy⟩ := exists_isFreeSeq_of_not_hasDisjointLocalPiBase h
  exact not_countablyTightSpace_of_isFreeSeq hy ‹_›

end TopologyByExample.DisjointLocalPiBase
