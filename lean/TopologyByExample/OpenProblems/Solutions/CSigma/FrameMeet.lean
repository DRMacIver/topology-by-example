/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ScottSober.Sober
public import TopologyByExample.OpenProblems.Solutions.CSigma.FrameProfile

/-!
# The profile lattice is meet-continuous and Scott sober

For a frame `A`, the complete lattice `WithBot (Profile A)` of finite-support profiles with a new
bottom (Chen–He, *Cσ-unique dcpos: intrinsic characterizations and counterexamples*,
arXiv:2609.40191, preprint, Section 6.2) satisfies the frame law `x ⊓ sSup D = ⨆ d ∈ D, x ⊓ d`
for every set `D` (part of their Theorem 6.3, stated there for the coordinate frame `Down(R)`;
the argument works over any frame `A`), so in particular it is meet-continuous. We prove the
inequality `≤`, the other one holding in every complete lattice; as in Chen–He's proof, the
case of `x = ⊥` or of a set `D` without profiles is immediate, and otherwise the meet of two
profiles is their coordinatewise meet and the join of the profiles in `D` is coordinatewise, so
the law follows from the frame law of `A` coordinate by coordinate. When `A` is countable, the
lattice is countable, so by Xu–Ji's theorem (`isSoberSpace_of_countable`; X. Xu, W. Ji,
*Every countable meet-continuous lattice is Scott sober*, arXiv:2609.19612, preprint,
Theorem 1.1) its Scott space is sober; this is how Chen–He obtain sobriety in the proof of their
Theorem 6.11.

The arXiv versions (v1) of Chen–He and of Xu–Ji, both unrefereed preprints, were read
directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
  TopologyByExample.OpenProblems.Solutions.ScottSober

namespace TopologyByExample.OpenProblems.Solutions.CSigma

variable {A : Type} [Order.Frame A]

/-- The coordinatewise meet of two profiles. -/
def profileInf (f g : Profile A) : Profile A :=
  Profile.mk (fun s ↦ f.val s ⊓ g.val s) (supp f.val ∪ supp g.val) (f.property.union g.property)
    fun s hs ↦ by
      by_contra h
      simp only [mem_union, mem_supp, not_or, not_not] at h
      exact hs (by rw [h.1, h.2, inf_top_eq])

/-- The coordinates of `profileInf f g`. -/
theorem profileInf_val (f g : Profile A) (s : ℕ) :
    (profileInf f g).val s = f.val s ⊓ g.val s := rfl

/-- **Chen–He, Theorem 6.3 (frame law, one inequality).** Meets distribute over arbitrary joins
in `WithBot (Profile A)`; in particular this lattice is meet-continuous. -/
theorem inf_sSup_le_withBotProfile (x : WithBot (Profile A)) (D : Set (WithBot (Profile A))) :
    x ⊓ sSup D ≤ ⨆ d ∈ D, x ⊓ d := by
  induction x using WithBot.recBotCoe with
  | bot => rw [bot_inf_eq]; exact bot_le
  | coe f =>
    by_cases hD : (profs D).Nonempty
    · obtain ⟨f₀, h₀⟩ := hD
      set h := Profile.sup (profs D) f₀ h₀
      have hLUB : IsLUB D (h : WithBot (Profile A)) := isLUB_coe_sup D f₀ h₀
      rw [← hLUB.unique (isLUB_sSup D)]
      have hlow : ∀ d ∈ profs D, ((profileInf f d : Profile A) : WithBot (Profile A)) ≤
          ⨆ d ∈ D, (f : WithBot (Profile A)) ⊓ d := fun d hd ↦
        le_iSup₂_of_le (f := fun d (_ : d ∈ D) ↦ (f : WithBot (Profile A)) ⊓ d) _ hd
          (le_inf (WithBot.coe_le_coe.2 fun s ↦ inf_le_left)
            (WithBot.coe_le_coe.2 fun s ↦ inf_le_right))
      obtain ⟨v, hv⟩ : ∃ v : Profile A, ⨆ d ∈ D, (f : WithBot (Profile A)) ⊓ d = v := by
        induction hw : ⨆ d ∈ D, (f : WithBot (Profile A)) ⊓ d using WithBot.recBotCoe with
        | bot => exact absurd (hw ▸ hlow f₀ h₀) (WithBot.not_coe_le_bot _)
        | coe v => exact ⟨v, rfl⟩
      rw [hv] at hlow ⊢
      induction hz : (f : WithBot (Profile A)) ⊓ (h : WithBot (Profile A))
        using WithBot.recBotCoe with
      | bot => exact bot_le
      | coe g =>
        have hgf : g ≤ f := WithBot.coe_le_coe.1 (hz ▸ inf_le_left)
        have hgh : g ≤ h := WithBot.coe_le_coe.1 (hz ▸ inf_le_right)
        refine WithBot.coe_le_coe.2 fun s ↦ ?_
        calc g.val s ≤ f.val s ⊓ h.val s := le_inf (hgf s) (hgh s)
          _ = f.val s ⊓ ⨆ d ∈ profs D, d.val s := by rw [eq_iSup_of_isLUB hLUB s]
          _ = ⨆ d ∈ profs D, f.val s ⊓ d.val s := inf_iSup₂_eq _
          _ ≤ v.val s := iSup₂_le fun d hd ↦ WithBot.coe_le_coe.1 (hlow d hd) s
    · rw [← (isLUB_bot_of_profs_eq D (not_nonempty_iff_eq_empty.1 hD)).unique (isLUB_sSup D),
        inf_bot_eq]
      exact bot_le

/-- `WithBot (Profile A)` is meet-continuous. -/
theorem meetContinuous_withBotProfile : MeetContinuous (WithBot (Profile A)) :=
  fun x D _ _ ↦ inf_sSup_le_withBotProfile x D

/-- Profiles over a countable lattice, with a new bottom, form a countable set. -/
instance [Countable A] : Countable (WithBot (Profile A)) :=
  inferInstanceAs (Countable (Option (Profile A)))

/-- **Chen–He, Theorem 6.11 (sobriety).** Over a countable frame, the Scott space of
`WithBot (Profile A)` is sober. -/
theorem isSoberSpace_withBotProfile [Countable A] :
    @IsSoberSpace (WithBot (Profile A)) (scottTop (WithBot (Profile A))) :=
  isSoberSpace_of_countable meetContinuous_withBotProfile

end TopologyByExample.OpenProblems.Solutions.CSigma
