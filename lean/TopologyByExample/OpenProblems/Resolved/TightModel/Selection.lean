/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Chain

/-!
# Stationary selections and reflection

In the argument of F. D. Tall, *PFA(S)[S] and locally compact normal spaces*, §2,
the two uses of discrete expansions have a common weaker consequence. On a stationary
subfamily we need only select points from prescribed sets accumulating at the marked
points. Countability is required on each piece of the cover.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

variable {I X : Type} [TopologicalSpace X] {U : I → Set X}

/-- Selection on a small subunion of an indexed cover. The marked points meet each
piece countably. Each selected point is taken in a prescribed set adhering to the
corresponding marked point, and the counts concern indices, allowing repetitions. -/
def Selection (U : I → Set X) : Prop :=
  ∀ (B : Set I), #B ≤ ℵ₁ → ∀ S : Set Idx, IsStationary S →
    ∀ y : Idx → X, InjOn y S → (∀ a ∈ S, y a ∈ part U B) →
    (∀ i ∈ B, {a ∈ S | y a ∈ U i}.Countable) →
    ∀ Z : Idx → Set X, (∀ a ∈ S, y a ∈ closure (Z a)) →
    ∃ E ⊆ S, IsStationary E ∧ ∃ p : Idx → X, (∀ a ∈ E, p a ∈ Z a) ∧
      ∀ i ∈ B, {a ∈ E | p a ∈ U i}.Countable

omit [TopologicalSpace X] in
private theorem count_part {B A : Set I} {S : Set Idx} {p : Idx → X}
    (hp : ∀ i ∈ B, {a ∈ S | p a ∈ U i}.Countable) (ha : A.Countable) (hab : A ⊆ B) :
    {a ∈ S | p a ∈ part U A}.Countable := by
  refine (ha.biUnion (t := fun i _ ↦ {a ∈ S | p a ∈ U i}) fun i hi ↦ hp i (hab hi)).mono ?_
  rintro a ⟨has, ha⟩
  obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.mp ha
  exact mem_iUnion₂.mpr ⟨i, hi, has, hpi⟩

private theorem cover_closure (hs : Selection U) (hu : ⋃ i, U i = Set.univ)
    {A : Set I} (ha : A.Countable) :
    ∃ B : Set I, B.Countable ∧ closure (part U A) ⊆ part U B := by
  classical
  by_contra! hn
  have pick (a : Idx) (g : ∀ b, b < a → X × I) :
      ∃ z : X × I, z.1 ∈ closure (part U A) ∧ z.1 ∈ U z.2 ∧
        z.1 ∉ part U A ∧ ∀ b (h : b < a), z.1 ∉ U (g b h).2 := by
    let r (b : Iio a) := (g b.val b.property).2
    obtain ⟨x, hx, h⟩ := not_subset.mp (hn _ (ha.union (countable_range r)))
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ x)
    refine ⟨(x, i), hx, hi, fun h' ↦ h (part_mono U subset_union_left h'), ?_⟩
    exact fun b hb h' ↦ h (mem_iUnion₂.mpr ⟨r ⟨b, hb⟩, Or.inr (mem_range_self _), h'⟩)
  choose op ho using pick
  let z := WellFoundedLT.fix (motive := fun _ ↦ X × I) op
  let y (a : Idx) := (z a).1
  let r (a : Idx) := (z a).2
  have hz (a : Idx) : y a ∈ closure (part U A) ∧ y a ∈ U (r a) ∧
      y a ∉ part U A ∧ ∀ b < a, y a ∉ U (r b) := by
    have he : z a = op a (fun b _ ↦ z b) :=
      WellFoundedLT.fix_eq (motive := fun _ ↦ X × I) op a
    unfold y r
    rw [he]
    exact ho a (fun b _ ↦ z b)
  have hinj : Injective y := by
    intro a b he
    rcases lt_trichotomy a b with h | h | h
    · exact ((hz b).2.2.2 _ h (he ▸ (hz a).2.1)).elim
    · exact h
    · exact ((hz a).2.2.2 _ h (he.symm ▸ (hz b).2.1)).elim
  let B := A ∪ range r
  have hb : #B ≤ ℵ₁ := (mk_union_le _ _).trans (add_le_of_le aleph0_lt_aleph_one.le
    ((le_aleph0_iff_set_countable.mpr ha).trans aleph0_lt_aleph_one.le)
    (mk_range_le.trans_eq card_index))
  have hst : IsStationary (Set.univ : Set Idx) := by
    intro C hc
    rw [univ_inter]
    exact hc.nonempty
  have hcnt : ∀ i ∈ B, {a ∈ Set.univ | y a ∈ U i}.Countable := by
    rintro i (hi | ⟨b, rfl⟩)
    · exact countable_empty.mono fun a h ↦
        ((hz a).2.2.1 (mem_iUnion₂.mpr ⟨i, hi, h.2⟩)).elim
    · have hc : (Iio b).Countable := countable_coe_iff.mp inferInstance
      refine (hc.insert b).mono fun a h ↦ ?_
      exact (le_of_not_gt fun hba ↦ (hz a).2.2.2 b hba h.2).eq_or_lt
  obtain ⟨E, -, he, p, hp, hc⟩ := hs B hb _ hst y hinj.injOn
    (fun a _ ↦ mem_iUnion₂.mpr ⟨r a, Or.inr (mem_range_self _), (hz a).2.1⟩) hcnt
    (fun _ ↦ part U A) (fun a _ ↦ (hz a).1)
  apply not_countable_of_isStationary he
  refine (count_part (U := U) (S := E) (p := p) hc ha subset_union_left).mono ?_
  exact fun a h ↦ ⟨h, hp a h⟩

/-- The closure of a countable subunion is Lindelöf. -/
theorem Selection.closure_lindelof (hs : Selection U) (hu : ⋃ i, U i = Set.univ)
    (hl : ∀ i, IsLindelof (U i)) {A : Set I} (ha : A.Countable) :
    IsLindelof (closure (part U A)) := by
  obtain ⟨_, hc, hsub⟩ := cover_closure hs hu ha
  exact (lindelof_part hl hc).of_isClosed_subset isClosed_closure hsub

/-- Stationary selection rules out stationarily many bad limit cuts. -/
theorem Selection.nonstationary (hs : Selection U) {f : Idx → Set I}
    (hf : ∀ a, (f a).Countable)
    (hc : ∀ a, closure (part U (before f a)) ⊆ part U (f a)) :
    ¬ IsStationary {a | IsSuccLimit a ∧ ¬ IsClosed (part U (before f a))} := by
  classical
  let V (a : Idx) := part U (before f a)
  let S := {a | IsSuccLimit a ∧ ¬ IsClosed (V a)}
  intro hS
  have hstat : IsStationary S := hS
  have pick (a : S) : ∃ x, x ∈ closure (V a.val) ∧ x ∉ V a.val := by
    apply not_subset.mp
    exact fun h ↦ a.property.2 ((Subset.antisymm h subset_closure) ▸ isClosed_closure)
  choose x hx hx' using pick
  obtain ⟨a₀, ha₀, -⟩ := hstat isClub_limitStages
  let y (a : Idx) := if h : a ∈ S then x ⟨a, h⟩ else x ⟨a₀, ha₀⟩
  have hy (a) (ha : a ∈ S) : y a ∈ closure (V a) ∧ y a ∉ V a := by
    simp only [y, dite_eq_left ha]
    exact ⟨hx ⟨a, ha⟩, hx' ⟨a, ha⟩⟩
  have hmem (a) (ha : a ∈ S) : y a ∈ part U (f a) := hc a (hy _ ha).1
  have hprev {a b} (hab : a < b) : part U (f a) ⊆ V b :=
    part_mono U (fun i hi ↦ mem_before.mpr ⟨a, hab, hi⟩)
  have hinj : InjOn y S := by
    intro a ha b hb he
    rcases lt_trichotomy a b with h | h | h
    · exact ((hy _ hb).2 (he ▸ hprev h (hmem _ ha))).elim
    · exact h
    · exact ((hy _ ha).2 (he.symm ▸ hprev h (hmem _ hb))).elim
  let B := ⋃ a, f a
  have hb : #B ≤ ℵ₁ := small_union fun a ↦
    (le_aleph0_iff_set_countable.mpr (hf a)).trans aleph0_lt_aleph_one.le
  have hcnt : ∀ i ∈ B, {a ∈ S | y a ∈ U i}.Countable := by
    intro i hi
    obtain ⟨b, hbi⟩ := mem_iUnion.mp hi
    have hct : (Iio b).Countable := countable_coe_iff.mp inferInstance
    refine (hct.insert b).mono fun a h ↦ ?_
    exact (le_of_not_gt fun hba ↦ (hy a h.1).2
      (hprev hba (mem_iUnion₂.mpr ⟨i, hbi, h.2⟩))).eq_or_lt
  obtain ⟨E, -, he, p, hp, hcp⟩ := hs B hb S hstat y hinj
    (fun a ha ↦ part_mono U (subset_iUnion f a) (hmem a ha)) hcnt V
    (fun a ha ↦ (hy a ha).1)
  have earlier (a : E) : ∃ b < a.val, p a.val ∈ part U (f b) := by
    obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.mp (hp _ a.property)
    obtain ⟨b, hb, hbi⟩ := mem_before.mp hi
    exact ⟨b, hb, mem_iUnion₂.mpr ⟨i, hbi, hpi⟩⟩
  choose r hr hpr using earlier
  let g (a : Idx) := if h : a ∈ E then r ⟨a, h⟩ else a
  obtain ⟨b, hst⟩ := fodor_omegaOne he (g := g) fun a ha ↦ by
    simp only [g, dite_eq_left ha]
    exact hr ⟨a, ha⟩
  apply not_countable_of_isStationary hst
  refine (count_part (U := U) (S := E) (p := p) hcp (hf b) (subset_iUnion f b)).mono ?_
  rintro a ⟨ha, rfl⟩
  simp only [mem_ofPred, g, dite_eq_left ha]
  exact ⟨ha, hpr ⟨a, ha⟩⟩

/-- Build a chain with closed earlier unions absorbed at each stage. -/
theorem Selection.build_chain (hs : Selection U) (hu : ⋃ i, U i = Set.univ)
    (ho : ∀ i, IsOpen (U i)) (hl : ∀ i, IsLindelof (U i)) {B D : Set I}
    (hb : #B ≤ ℵ₁) (hbd : B ⊆ D) (hd : IsClosed (part U D)) :
    ∃ f : Idx → Set I, (∀ a, f a ⊆ D) ∧ (∀ a, (f a).Countable) ∧
      B ⊆ ⋃ a, f a ∧ ∀ a, closure (part U (before f a)) ⊆ part U (f a) := by
  refine filtration B hb D hbd (fun A Z ↦ closure (part U A) ⊆ part U Z) ?_
  intro A ha hA T ht hT
  have hsub := closure_minimal (part_mono U ha) hd
  obtain ⟨M, hm, hmc, hm'⟩ := (hs.closure_lindelof hu hl hA).elim_countable_subcover_image
    (b := D) (c := U) (fun i _ ↦ ho i) hsub
  exact ⟨T ∪ M, union_subset ht hm, hT.union hmc, subset_union_left,
    hm'.trans (part_mono U subset_union_right)⟩

/-- Reflection reduces paracompactness to stationary selection on small open unions. -/
theorem paracompact_of_selection [RegularSpace X] [CountablyTightSpace X]
    (hr : Reflection) (hs : Selection U) (hu : ⋃ i, U i = Set.univ)
    (ho : ∀ i, IsOpen (U i)) (hl : ∀ i, IsLindelof (U i)) : ParacompactSpace X := by
  let G := {A : Set I | IsClosed (part U A)}
  let Γ := {B : Set I | #B ≤ ℵ₁ ∧ B ∈ G}
  have ext (B : Set I) (hb : #B ≤ ℵ₁) : ∃ D ∈ Γ, B ⊆ D := by
    have htop : IsClosed (part U Set.univ) := by
      simp only [part, mem_univ, iUnion_true, hu, isClosed_univ]
    obtain ⟨f, -, hf, hsub, hcl⟩ := hs.build_chain hu ho hl hb (subset_univ B) htop
    refine ⟨_, ⟨small_union (f := f) (fun a ↦
      (le_aleph0_iff_set_countable.mpr (hf a)).trans aleph0_lt_aleph_one.le), ?_⟩, hsub⟩
    change IsClosed (part U (⋃ a, f a))
    rw [← union_before f, part_union]
    refine closed_union ((part_mono U).comp (mono_before f)) fun a ↦ ?_
    rw [← part_union, union_before]
    exact (hcl a).trans (part_mono U (subset_iUnion f a))
  have chain (f : Idx → Set I) (hm : Monotone f) (hf : ∀ a, f a ∈ Γ) :
      (⋃ a, f a) ∈ Γ := by
    refine ⟨small_union fun a ↦ (hf a).1, ?_⟩
    change IsClosed (part U (⋃ a, f a))
    rw [part_union]
    refine closed_union ((part_mono U).comp hm) fun a ↦ ?_
    have hca : IsClosed (part U (f a)) := (hf a).2
    exact hca.closure_eq.subset.trans (subset_iUnion (fun b ↦ part U (f b)) a)
  have localClub (B) (hb : B ∈ Γ) : ∃ C ⊆ G, ClubOn B C := by
    obtain ⟨f, hfb, hf, hsub, hcl⟩ := hs.build_chain hu ho hl hb.1 Subset.rfl hb.2
    have heq := Subset.antisymm (iUnion_subset hfb) hsub
    obtain ⟨D, hd, hdis⟩ := not_isStationary_iff.mp (hs.nonstationary hf hcl)
    have hc := club_before hf (hd.inter omegaOne_cof_ne_aleph0 isClub_limitStages)
    rw [heq] at hc
    refine ⟨_, ?_, hc⟩
    rintro _ ⟨a, ⟨ha, hal⟩, rfl⟩
    exact of_not_not fun hn ↦ disjoint_left.mp hdis ⟨hal, hn⟩ ha
  obtain ⟨C, hg, hc⟩ := hr I G Γ (fun _ h ↦ h.1) ext chain localClub
  exact paracompact_of_club U ho hl hu hc fun _ h ↦ hg h

end TopologyByExample.TightReflection
