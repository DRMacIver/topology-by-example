/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0219.Lemma54
public import Mathlib.SetTheory.Ordinal.Family

/-!
# Patrakeev's Lemma 4.9: transfinite peeling

Under the reverse induction hypothesis and the induction hypothesis on `|A|`, a subset `T` of a
cube (inside `P`, an `({0, …, m-1} \ A)`-broom, with `box t m ⊆ N t` on `T`) splits as `T \ Q`,
covered by the `N`-neighbourhoods of a closed discrete subset of the closure of `T`, and a rest
`Q ⊆ T` lying in its own crown with no closure point in its bottom (`lemma_4_9`).

As in the paper, `T` is peeled transfinitely: `T_α` is `T` minus the neighbourhoods of the sets
given by Lemmas 5.4 and 5.5 at all earlier stages (`T_α := T ∩ ⋂ β < α, step T_β`, a single
formula covering successor and limit stages). The sequence is indexed by all of `Ordinal.{0}`;
it must stop (`T_γ` disjoint from the neighbourhoods chosen at stage `γ`) because there is no
injection of the ordinals into the space. Any such `γ` works (the paper takes the least). The
closed discreteness of the union of the chosen sets is proved by taking the least stage at which
`r` becomes an accumulation point and then using `pair_lemma`, in place of the paper's
subsequences.

## References

* M. Patrakeev, "Reverse induction proof of D property of the countable power of the Sorgenfrey
  line", Acta Math. Hungar. 165 (2021), 112–133, arXiv:2004.10775: Lemma 4.9 and its proof in
  Section 5. Read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.Patrakeev

namespace Cube

variable {K : Cube}

theorem biUnion_closure_subset {ι : Type*} (p : ι → Prop) (E : ι → Set SPow) :
    (⋃ (β) (_ : p β), closure (E β)) ⊆ closure (⋃ (β) (_ : p β), E β) :=
  iUnion₂_subset fun β h => closure_mono (subset_iUnion₂ (s := fun β (_ : p β) => E β) β h)

/-- **Patrakeev's Lemma 4.9.** -/
theorem lemma_4_9 {N : SPow → Set SPow} (hN : IsNA N) {n : ℕ} {P : Set SPow}
    (hP : IsClosed P) (hRIH : RIH N n P) {l : ℕ} (hIH : ∀ k < l, Star N P k)
    (hl : K.A.card = l) (hnm : n < K.m) (hAm : ∀ i ∈ K.A, i < K.m) {T : Set SPow}
    (hTP : T ⊆ P) (hTZ : T ⊆ K.Z) (hTb : IsBroom {i | i < K.m ∧ i ∉ K.A} T)
    (hTN : ∀ t ∈ T, box t K.m ⊆ N t) :
    ∃ Q ⊆ T, ∃ D, IsClosedDiscrete D ∧ D ⊆ closure T ∧ T \ Q ⊆ ⋃ d ∈ D, N d ∧
      Q ⊆ K.crown Q ∧ closure Q ∩ K.bottom Q = ∅ := by
  classical
  have hF : ∀ T' ⊆ T, ∃ F, IsClosedDiscrete F ∧ F ⊆ closure (T' ∩ K.edge T') ∧
      T' ∩ K.edge T' ⊆ ⋃ f ∈ F, N f := fun T' h =>
    lemma_5_4 hP hIH hl hAm (h.trans hTP) (hTb.mono h) fun t ht => hTN t (h ht)
  have hG : ∀ T' ⊆ T, ∃ G, IsClosedDiscrete G ∧ G ⊆ closure T' ∩ K.bottom T' ∧
      closure T' ∩ K.bottom T' ⊆ ⋃ g ∈ G, N g := fun T' h =>
    lemma_5_5 hP hRIH hnm (h.trans hTP) (hTb.mono h)
  choose! Ff hFcd hFsub hFcov using hF
  choose! Gf hGcd hGsub hGcov using hG
  let cov : Set SPow → Set SPow := fun T' => ⋃ d ∈ Ff T' ∪ Gf T', N d
  have hcov_open : ∀ T', IsOpen (cov T') := fun T' => isOpen_biUnion fun d _ => (hN d).2
  let step : Set SPow → Set SPow := fun T' => T' \ cov T'
  let seq : Ordinal.{0} → Set SPow := wellFounded_lt.fix
    (fun α IH => T ∩ ⋂ (β : Ordinal.{0}) (h : β < α), step (IH β h))
  have hseq : ∀ α, seq α = T ∩ ⋂ (β : Ordinal.{0}) (_ : β < α), step (seq β) :=
    fun α => wellFounded_lt.fix_eq _ α
  have hseqT : ∀ α, seq α ⊆ T := fun α => by rw [hseq α]; exact inter_subset_left
  have hseq_step : ∀ β α, β < α → seq α ⊆ step (seq β) := by
    intro β α h x hx
    rw [hseq α] at hx
    exact mem_iInter₂.1 hx.2 β h
  have hseq_anti : ∀ β α, β ≤ α → seq α ⊆ seq β := by
    intro β α h
    rcases h.lt_or_eq with h | rfl
    · exact (hseq_step β α h).trans sdiff_subset
    · exact subset_rfl
  -- a stage where nothing is removed
  obtain ⟨γ, hγ⟩ : ∃ γ, ∀ x ∈ seq γ, x ∉ cov (seq γ) := by
    by_contra hno
    push Not at hno
    choose x hxs hxc using hno
    refine not_injective_of_ordinal x fun β α he => ?_
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact (hseq_step β α h (hxs α)).2 (he ▸ hxc β)
    · exact (hseq_step α β h (hxs β)).2 (he.symm ▸ hxc α)
  let Fa : Ordinal.{0} → Set SPow := fun α => Ff (seq α)
  let Ga : Ordinal.{0} → Set SPow := fun α => Gf (seq α)
  let Dle : Ordinal.{0} → Set SPow := fun α => ⋃ (β) (_ : β ≤ α), (Fa β ∪ Ga β)
  refine ⟨seq γ, hseqT γ, Dle γ, ?_, ?_, ?_, ?_, ?_⟩
  rotate_left
  · -- (a)
    intro d hd
    obtain ⟨β, -, hd⟩ := mem_iUnion₂.1 hd
    rcases hd with hd | hd
    · exact closure_mono (inter_subset_left.trans (hseqT β)) (hFsub _ (hseqT β) hd)
    · exact closure_mono (hseqT β) (hGsub _ (hseqT β) hd).1
  · -- (b)
    rintro t ⟨htT, htγ⟩
    obtain ⟨α, hα, hmin⟩ := wellFounded_lt.has_min {α | t ∉ seq α} ⟨γ, htγ⟩
    have hαγ : α ≤ γ := not_lt.1 fun h => hmin γ htγ h
    have hα' : t ∉ seq α := hα
    rw [hseq α] at hα'
    simp only [mem_inter_iff, htT, true_and, mem_iInter₂, not_forall] at hα'
    obtain ⟨β, hβ, htβ⟩ := hα'
    have htseqβ : t ∈ seq β := by
      by_contra h; exact hmin β h hβ
    have htc : t ∈ cov (seq β) := by
      by_contra h; exact htβ ⟨htseqβ, h⟩
    obtain ⟨d, hd, htd⟩ := mem_iUnion₂.1 htc
    exact mem_iUnion₂.2 ⟨d, mem_iUnion₂.2 ⟨β, (hβ.trans_le hαγ).le, hd⟩, htd⟩
  · -- (c)
    refine subset_crown_of_inter_edge ((hseqT γ).trans hTZ) ?_
    rw [eq_empty_iff_forall_notMem]
    rintro x ⟨hxs, hxe⟩
    obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.1 (hFcov _ (hseqT γ) ⟨hxs, hxe⟩)
    exact hγ x hxs (mem_iUnion₂.2 ⟨d, Or.inl hd, hxd⟩)
  · -- (d)
    rw [eq_empty_iff_forall_notMem]
    rintro x hx
    obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.1 (hGcov _ (hseqT γ) hx)
    have hxc : x ∈ cov (seq γ) := mem_iUnion₂.2 ⟨d, Or.inr hd, hxd⟩
    obtain ⟨y, hyc, hys⟩ := mem_closure_iff.1 hx.1 _ (hcov_open _) hxc
    exact hγ y hys hyc
  -- closed discreteness
  have hFaZ : ∀ β, Fa β ⊆ K.Z := fun β =>
    (hFsub _ (hseqT β)).trans (closure_minimal (inter_subset_left.trans
      ((hseqT β).trans hTZ)) K.isClosed_Z)
  have hcd : ∀ β, IsClosedDiscrete (Fa β ∪ Ga β) := fun β =>
    (hFcd _ (hseqT β)).union (hGcd _ (hseqT β))
  intro r hr
  obtain ⟨α, ⟨hαγ, hrα⟩, hmin⟩ := wellFounded_lt.has_min
    {α | α ≤ γ ∧ r ∈ closure (Dle α \ {r})} ⟨γ, le_rfl, hr⟩
  have hbefore : ∀ β < α, r ∉ closure (Dle β \ {r}) := fun β hβ h =>
    hmin β ⟨(hβ.trans_le hαγ).le, h⟩ hβ
  -- the accumulation comes from earlier stages
  let DF : Set SPow := ⋃ (β) (_ : β < α), Fa β
  let DG : Set SPow := ⋃ (β) (_ : β < α), Ga β
  have hsplit : Dle α \ {r} ⊆ (DF \ {r}) ∪ (DG \ {r}) ∪ ((Fa α ∪ Ga α) \ {r}) := by
    rintro y ⟨hy, hyr⟩
    obtain ⟨β, hβ, hyβ⟩ := mem_iUnion₂.1 hy
    rcases hβ.lt_or_eq with hβ | hβ
    · rcases hyβ with hyβ | hyβ
      · exact Or.inl (Or.inl ⟨mem_iUnion₂.2 ⟨β, hβ, hyβ⟩, hyr⟩)
      · exact Or.inl (Or.inr ⟨mem_iUnion₂.2 ⟨β, hβ, hyβ⟩, hyr⟩)
    · exact Or.inr ⟨hβ ▸ hyβ, hyr⟩
  have hr' := closure_mono hsplit hrα
  rw [closure_union, closure_union] at hr'
  -- tails of the earlier stages
  have htail : ∀ (S : Ordinal.{0} → Set SPow), (∀ β, S β ⊆ Fa β ∪ Ga β) →
      r ∈ closure ((⋃ (β) (_ : β < α), S β) \ {r}) →
      ∀ β₀ < α, r ∈ closure (⋃ (β) (_ : β₀ < β ∧ β < α), S β) := by
    intro S hS hrS β₀ hβ₀
    have hsub : (⋃ (β) (_ : β < α), S β) \ {r} ⊆
        (Dle β₀ \ {r}) ∪ ⋃ (β) (_ : β₀ < β ∧ β < α), S β := by
      rintro y ⟨hy, hyr⟩
      obtain ⟨β, hβ, hy⟩ := mem_iUnion₂.1 hy
      by_cases hle : β ≤ β₀
      · exact Or.inl ⟨mem_iUnion₂.2 ⟨β, hle, hS β hy⟩, hyr⟩
      · exact Or.inr (mem_iUnion₂.2 ⟨β, ⟨not_le.1 hle, hβ⟩, hy⟩)
    have := closure_mono hsub hrS
    rw [closure_union] at this
    exact this.resolve_left (hbefore β₀ hβ₀)
  -- the index type of earlier stages
  have hne : ∀ (S : Ordinal.{0} → Set SPow), r ∈ closure ((⋃ (β) (_ : β < α), S β) \ {r}) →
      Nonempty {β : Ordinal.{0} // β < α} := by
    intro S hS
    obtain ⟨y, -, hy, -⟩ := mem_closure_iff_nhds.1 hS univ univ_mem
    obtain ⟨β, hβ, -⟩ := mem_iUnion₂.1 hy
    exact ⟨⟨β, hβ⟩⟩
  have hreindex : ∀ (S : Ordinal.{0} → Set SPow),
      (∀ β₀ < α, r ∈ closure (⋃ (β) (_ : β₀ < β ∧ β < α), S β)) →
      ∀ β₀ : {β : Ordinal.{0} // β < α},
        r ∈ closure (⋃ (β : {β : Ordinal.{0} // β < α}) (_ : β > β₀), S β) := by
    intro S hS β₀
    refine closure_mono ?_ (hS β₀ β₀.property)
    intro y hy
    obtain ⟨β, ⟨h1, h2⟩, hy⟩ := mem_iUnion₂.1 hy
    exact mem_iUnion₂.2 ⟨⟨β, h2⟩, h1, hy⟩
  rcases hr' with (hrF | hrG) | hrα'
  · -- accumulation of the `F`-sets: points of `T_β` in the edge of `T_β`
    let E : Ordinal.{0} → Set SPow := fun β => seq β ∩ K.edge (seq β)
    have htF := htail Fa (fun β => subset_union_left) hrF
    have htE : ∀ β₀ < α, r ∈ closure (⋃ (β) (_ : β₀ < β ∧ β < α), E β) := by
      intro β₀ hβ₀
      refine closure_minimal ?_ isClosed_closure (htF β₀ hβ₀)
      exact (iUnion₂_mono fun β _ => hFsub _ (hseqT β)).trans (biUnion_closure_subset _ _)
    have := hne Fa hrF
    obtain ⟨B, -, β₀, β₁, hβ, q₀, hq₀, q₁, hq₁, -, -, hrel⟩ :=
      pair_lemma K.A r (fun β : {β : Ordinal.{0} // β < α} => E β) (hreindex E htE)
    have hq₁s : q₁ ∈ seq β₀ := hseq_anti _ _ hβ.le hq₁.1
    have hq₁e : q₁ ∈ K.edge (seq β₀) :=
      mem_edge_of_le ((hseqT _).trans hTZ) hq₁s hrel.le hq₀.2
    obtain ⟨d, hd, hq₁d⟩ := mem_iUnion₂.1 (hFcov _ (hseqT _) ⟨hq₁s, hq₁e⟩)
    exact (hseq_step _ _ hβ hq₁.1).2 (mem_iUnion₂.2 ⟨d, Or.inl hd, hq₁d⟩)
  · -- accumulation of the `G`-sets: points in bottoms
    have htG := htail Ga (fun β => subset_union_right) hrG
    have := hne Ga hrG
    obtain ⟨B, -, β₀, β₁, hβ, p₀, hp₀, p₁, hp₁, -, -, hrel⟩ :=
      pair_lemma K.A r (fun β : {β : Ordinal.{0} // β < α} => Ga β) (hreindex Ga htG)
    have hp₀b := (hGsub _ (hseqT _) hp₀).2
    have hp₁cl : p₁ ∈ closure (step (seq β₀)) :=
      closure_mono (hseq_step _ _ hβ) (hGsub _ (hseqT _) hp₁).1
    have hp₁cl' : p₁ ∈ closure (seq β₀) := closure_mono sdiff_subset hp₁cl
    by_cases he : EqOn K.A p₁ p₀
    · have hp₁b : p₁ ∈ K.bottom (seq β₀) := sat_bottom _ p₀ hp₀b p₁ he.symm
      obtain ⟨d, hd, hp₁d⟩ := mem_iUnion₂.1 (hGcov _ (hseqT _) ⟨hp₁cl', hp₁b⟩)
      have hc : p₁ ∈ cov (seq β₀) := mem_iUnion₂.2 ⟨d, Or.inr hd, hp₁d⟩
      obtain ⟨y, hyc, hys⟩ := mem_closure_iff.1 hp₁cl _ (hcov_open _) hc
      exact hys.2 hyc
    · exact not_mem_closure_of_bottom ((hseqT _).trans hTZ) hp₀b hrel.le he hp₁cl'
  · exact hcd α r hrα'

end Cube

end TopologyByExample.Patrakeev
