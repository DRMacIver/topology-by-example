/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Basic

/-!
# Lindelöf cones with finite selections as a family of countable sets

The strong principle of Lindelöf cones, with finite selections, is equivalent to the existence of a
family of countable subsets of `ω₁` which is closed in the power set of `ω₁` and hereditarily
Lindelöf, whose coordinates are different from each other and from the empty set, and in which the
coordinates have finite selections. The additional clopen sets of the principle are taken as
coordinates as well; since there are only countably many of them, they do not affect the selections.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal TopologicalSpace

namespace TopologyByExample.ConeSpaces

variable {A : Type}

/-- The family `Y` of countable subsets of `A` is closed, each `a` is in a member of `Y`, different
elements of `A` are in different members, and each set `U` of conditions `(p, q)`, which say that
the finite set `p` is contained in a member of `Y` and the finite set `q` is disjoint from it, has a
countable subset `V` such that each member of `Y` with a condition in `U` has one in `V`. -/
def IsConeFamily (Y : Set (Set A)) : Prop :=
  (∀ y ∈ Y, y.Countable) ∧
    (∀ z : Set A, (∀ s : Set A, s.Finite → ∃ y ∈ Y, ∀ a ∈ s, a ∈ y ↔ a ∈ z) → z ∈ Y) ∧
    (∀ a, ∃ y ∈ Y, a ∈ y) ∧ (∀ a b, a ≠ b → ∃ y ∈ Y, ¬(a ∈ y ↔ b ∈ y)) ∧
    ∀ U : Set (Set A × Set A), (∀ p ∈ U, p.1.Finite ∧ p.2.Finite) → ∃ V ⊆ U, V.Countable ∧
      ∀ y ∈ Y, ∀ p ∈ U, p.1 ⊆ y → Disjoint p.2 y → ∃ q ∈ V, q.1 ⊆ y ∧ Disjoint q.2 y

/-- For all sets `D n` of indices there are finite subsets `F n` such that, for each `a` and almost
all `n` with `a ∈ D n`, each member of `Y` which contains `a` meets `F n`. -/
def FamilySelections (Y : Set (Set A)) : Prop :=
  ∀ D : ℕ → Set A, ∃ F : ℕ → Set A, (∀ n, (F n).Finite) ∧ (∀ n, F n ⊆ D n) ∧
    ∀ a, ∃ k, ∀ n ≥ k, a ∈ D n → ∀ y ∈ Y, a ∈ y → ∃ b ∈ F n, b ∈ y

/-- Lindelöf cones with finite selections give a family of countable sets. -/
theorem StrongLindelofCones.exists_family (h : StrongLindelofCones) (hA : #A = ℵ₁) :
    ∃ Y : Set (Set A), IsConeFamily Y ∧ FamilySelections Y := by
  obtain ⟨Y, _, C, B, h, hsel⟩ := h
  have := h.compact
  have := h.lindelof
  let S : Set (Set Y) := range C ∪ range B \ {∅}
  have hSm : #S = ℵ₁ := by
    refine le_antisymm ((mk_union_le _ _).trans ?_) ?_
    · refine (add_le_add (mk_range_le.trans mk_omegaOne.le)
        ((le_aleph0_iff_set_countable.2 ((countable_range B).mono sdiff_subset)).trans
          (aleph0_le_aleph 1))).trans (add_eq_self (aleph0_le_aleph 1)).le
    · rw [← mk_omegaOne, ← mk_range_eq C h.inj]
      exact mk_le_mk_of_subset subset_union_left
  obtain ⟨g⟩ : Nonempty (A ≃ S) := Cardinal.eq.1 (hA.trans hSm.symm)
  let c : A → Set Y := fun a ↦ (g a).val
  have hc (a : A) : IsClopen (c a) := by
    rcases (g a).property with ⟨b, hb⟩ | ⟨⟨n, hn⟩, -⟩
    · exact (show C b = c a from hb) ▸ h.clopen b
    · exact (show B n = c a from hn) ▸ h.clopen' n
  have hne (a : A) : (c a).Nonempty := by
    rcases (g a).property with ⟨b, hb⟩ | ⟨-, hn⟩
    · exact (show C b = c a from hb) ▸ h.nonempty b
    · exact Set.ne_empty_iff_nonempty.1 hn
  have hinj : Function.Injective c := Subtype.val_injective.comp g.injective
  have hcount (y : Y) : {a | y ∈ c a}.Countable := by
    refine countable_of_injective_of_countable_image hinj.injOn
      ((((h.countable y).image C).union (countable_range B)).mono ?_)
    rintro _ ⟨a, ha, rfl⟩
    rcases (g a).property with ⟨b, hb⟩ | ⟨hn, -⟩
    · exact Or.inl ⟨b, (show C b = c a from hb).superset ha, hb⟩
    · exact Or.inr hn
  refine ⟨range fun y ↦ {a | y ∈ c a}, ⟨?_, fun z hz ↦ ?_, fun a ↦ ?_, fun a b hab ↦ ?_,
    fun U hU ↦ ?_⟩, fun D ↦ ?_⟩
  · rintro _ ⟨y, rfl⟩
    exact hcount y
  · obtain ⟨y, -, hy⟩ := isCompact_univ.inter_iInter_nonempty
      (fun a ↦ {y | y ∈ c a ↔ a ∈ z}) (fun a ↦ by
        by_cases ha : a ∈ z
        · simp only [ha, iff_true]
          exact (hc a).isClosed
        · simp only [ha, iff_false]
          exact (hc a).isOpen.isClosed_compl) fun s ↦ by
        obtain ⟨_, ⟨y, rfl⟩, hy⟩ := hz s s.finite_toSet
        exact ⟨y, mem_univ y, mem_iInter₂.2 hy⟩
    exact ⟨y, ext fun a ↦ mem_iInter.1 hy a⟩
  · obtain ⟨y, hy⟩ := hne a
    exact ⟨_, ⟨y, rfl⟩, hy⟩
  · by_contra! hn
    exact hab (hinj (ext fun y ↦ hn _ ⟨y, rfl⟩))
  · obtain ⟨t, ht, htU⟩ := eq_open_union_countable
      (fun p : U ↦ (⋂ a ∈ p.val.1, c a) ∩ ⋂ a ∈ p.val.2, (c a)ᶜ) fun p ↦
        ((hU p p.property).1.isOpen_biInter fun a _ ↦ (hc a).isOpen).inter
          ((hU p p.property).2.isOpen_biInter fun a _ ↦ (hc a).isClosed.isOpen_compl)
    have hm (p : Set A × Set A) (y : Y) : y ∈ (⋂ a ∈ p.1, c a) ∩ ⋂ a ∈ p.2, (c a)ᶜ ↔
        p.1 ⊆ {a | y ∈ c a} ∧ Disjoint p.2 {a | y ∈ c a} := by
      rw [disjoint_left]
      exact and_congr mem_iInter₂ mem_iInter₂
    refine ⟨Subtype.val '' t, image_subset_iff.2 fun p _ ↦ p.property, ht.image _, ?_⟩
    rintro _ ⟨y, rfl⟩ p hp h1 h2
    obtain ⟨q, hq, hyq⟩ := mem_iUnion₂.1
      (htU.superset (mem_iUnion.2 ⟨⟨p, hp⟩, (hm p y).2 ⟨h1, h2⟩⟩))
    exact ⟨q, mem_image_of_mem _ hq, (hm q y).1 hyq⟩
  · obtain ⟨F, hF, hFD, hFc⟩ := hsel fun n ↦ {b | ∃ a ∈ D n, c a = C b}
    have hC (n : ℕ) (b : OmegaOne) : ∃ a, b ∈ F n → a ∈ D n ∧ c a = C b := by
      by_cases hb : b ∈ F n
      · obtain ⟨a, ha⟩ := hFD n hb
        exact ⟨a, fun _ ↦ ha⟩
      · exact ⟨g.symm ⟨C b, .inl ⟨b, rfl⟩⟩, fun h ↦ (hb h).elim⟩
    choose u hu using hC
    refine ⟨fun n ↦ u n '' F n ∪ {a ∈ D n | ∃ m ≤ n, B m = c a}, fun n ↦ ?_, fun n ↦ ?_,
      fun a ↦ ?_⟩
    · refine ((hF n).image _).union (((finite_Iic n).image B).preimage hinj.injOn |>.subset ?_)
      rintro a ⟨-, m, hm, h⟩
      exact ⟨m, hm, h⟩
    · rintro a (⟨b, hb, rfl⟩ | ha)
      exacts [(hu n b hb).1, ha.1]
    · rcases (g a).property with ⟨b, hb⟩ | ⟨⟨m, hm⟩, -⟩
      · obtain ⟨k, hk⟩ := hFc b
        refine ⟨k, fun n hn ha ↦ ?_⟩
        rintro _ ⟨y, rfl⟩ hy
        obtain ⟨b', hb', hy'⟩ := mem_iUnion₂.1 (hk n hn ⟨a, ha, hb.symm⟩ (hb.symm.subset hy))
        exact ⟨u n b', .inl (mem_image_of_mem _ hb'), (hu n b' hb').2.symm.subset hy'⟩
      · refine ⟨m, fun n hn ha y _ hy ↦ ⟨a, .inr ⟨ha, m, hn, hm⟩, hy⟩⟩

/-- A family of countable sets with selections gives Lindelöf cones with finite selections. -/
theorem strongLindelofCones_of_family {Y : Set (Set A)} (h : IsConeFamily Y)
    (hsel : FamilySelections Y) (hA : #A = ℵ₁) : StrongLindelofCones := by
  classical
  obtain ⟨hc, hcl, hne, hsep, hL⟩ := h
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ A) := Cardinal.eq.1 (mk_omegaOne.trans hA.symm)
  let P (x : A → Bool) : Set A := {a | x a = true}
  let X : Set (A → Bool) := {x | P x ∈ Y}
  have hP (z : Set A) : P (fun a ↦ decide (a ∈ z)) = z := by
    ext a
    exact decide_eq_true_iff
  have hXY {y : Set A} (hy : y ∈ Y) : (fun a ↦ decide (a ∈ y)) ∈ X := by
    change P _ ∈ Y
    rwa [hP]
  have hX : IsClosed X := by
    refine isClosed_of_closure_subset fun x hx ↦ hcl _ fun s hs ↦ ?_
    have ho : IsOpen {z : A → Bool | ∀ a ∈ s, z a = x a} := by
      have he : {z : A → Bool | ∀ a ∈ s, z a = x a} = ⋂ a ∈ s, (fun z ↦ z a) ⁻¹' {x a} := by
        ext z
        simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
      rw [he]
      exact hs.isOpen_biInter fun a _ ↦ (isOpen_discrete _).preimage (continuous_apply a)
    obtain ⟨z, hz, hzX⟩ := mem_closure_iff.1 hx _ ho fun _ _ ↦ rfl
    exact ⟨P z, hzX, fun a ha ↦ (congrArg (· = true) (hz a ha)).to_iff⟩
  refine ⟨X, inferInstance, fun a ↦ {x | x.val (e a) = true}, fun _ ↦ univ,
    { compact := isCompact_iff_compactSpace.1 hX.isCompact
      haus := inferInstance
      lindelof := ?_
      clopen := fun a ↦ (isClopen_discrete ({true} : Set Bool)).preimage
        ((continuous_apply (e a)).comp continuous_subtypeVal)
      nonempty := fun a ↦ ?_
      inj := fun a b hab ↦ ?_
      countable := fun x ↦ (hc _ x.property).preimage e.injective
      clopen' := fun _ ↦ isClopen_univ
      separates := fun x y h _ ↦ Subtype.ext (funext fun a ↦ ?_) }, fun D ↦ ?_⟩
  · refine HereditarilyLindelofSpace.of_forall_isOpen fun W _ ↦
      isLindelof_of_countable_subcover fun {ι} O ho hW ↦ ?_
    suffices h : ∃ J : Set ι, J.Countable ∧ ⋃ i, O i ⊆ ⋃ i ∈ J, O i from
      h.imp fun J hJ ↦ ⟨hJ.1, hW.trans hJ.2⟩
    rcases isEmpty_or_nonempty ι with hι | hι
    · exact ⟨∅, countable_empty, iUnion_subset fun i ↦ hι.elim i⟩
    let U : Set (Set A × Set A) := {p | (p.1.Finite ∧ p.2.Finite) ∧
      ∃ i, ∀ x : X, p.1 ⊆ P x → Disjoint p.2 (P x) → x ∈ O i}
    obtain ⟨V, hVU, hVc, hV⟩ := hL U fun p hp ↦ hp.1
    choose! f hf using fun p (hp : p ∈ U) ↦ hp.2
    refine ⟨f '' V, hVc.image f, fun x hx ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    obtain ⟨T, hT, hTO⟩ := isOpen_induced_iff.1 (ho i)
    obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.1 hT x.val (hTO.superset hi)
    have hpU : ((I : Set A) ∩ P x, (I : Set A) \ P x) ∈ U := by
      refine ⟨⟨I.finite_toSet.inter_of_left _, I.finite_toSet.sdiff⟩, i, fun z h1 h2 ↦
        hTO.subset (hI fun a ha ↦ ?_)⟩
      have hz : z.val a = x.val a := by
        by_cases hax : x.val a = true
        · exact (h1 ⟨ha, hax⟩ : z.val a = true).trans hax.symm
        · refine Bool.eq_iff_iff.2 (iff_of_false (fun haz ↦ ?_) hax)
          exact disjoint_left.1 h2 ⟨ha, hax⟩ haz
      exact hz ▸ (hu a ha).2
    obtain ⟨q, hq, h1, h2⟩ := hV _ x.property _ hpU inter_subset_right disjoint_sdiff_left
    exact mem_iUnion₂.2 ⟨f q, mem_image_of_mem f hq, hf q (hVU hq) x h1 h2⟩
  · obtain ⟨y, hy, ha⟩ := hne (e a)
    exact ⟨⟨_, hXY hy⟩, decide_eq_true ha⟩
  · by_contra hne
    obtain ⟨y, hy, hn⟩ := hsep (e a) (e b) fun he ↦ hne (e.injective he)
    refine hn ?_
    have hx := congrArg (fun s : Set X ↦ (⟨_, hXY hy⟩ : X) ∈ s) hab
    simpa only [mem_ofPred_eq, decide_eq_true_eq, eq_iff_iff] using hx
  · obtain ⟨b, rfl⟩ := e.surjective a
    exact Bool.eq_iff_iff.2 (h b)
  · obtain ⟨F, hF, hFD, hFc⟩ := hsel fun n ↦ e '' D n
    refine ⟨fun n ↦ e ⁻¹' F n, fun n ↦ (hF n).preimage e.injective.injOn, fun n a ha ↦ ?_,
      fun a ↦ ?_⟩
    · obtain ⟨b, hb, he⟩ := hFD n ha
      exact e.injective he ▸ hb
    · obtain ⟨k, hk⟩ := hFc (e a)
      refine ⟨k, fun n hn ha x hx ↦ ?_⟩
      obtain ⟨b, hb, hxb⟩ := hk n hn (mem_image_of_mem e ha) _ x.property hx
      obtain ⟨b, rfl⟩ := e.surjective b
      exact mem_iUnion₂.2 ⟨b, hb, hxb⟩

/-- The strong principle of Lindelöf cones is equivalent to the existence of a family of countable
sets with selections on an index set of size `ℵ₁`. -/
theorem strongLindelofCones_iff (hA : #A = ℵ₁) :
    StrongLindelofCones ↔ ∃ Y : Set (Set A), IsConeFamily Y ∧ FamilySelections Y :=
  ⟨fun h ↦ h.exists_family hA, fun ⟨_, h, hs⟩ ↦ strongLindelofCones_of_family h hs hA⟩

end TopologyByExample.ConeSpaces
