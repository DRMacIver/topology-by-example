/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.Spaces.OmegaOne

/-!
# Closures of discrete sets in the path space of a Luzin tree

Consider more than `ℵ₁` different subsets `x α` of `ω₁`, as branches of the tree of their initial
segments. Suppose that every node lies on one of `ℵ₁` fixed branches, that every cofinal branch of
the tree is one of the sets `x α`, and that every dense set of nodes is met by all but `ℵ₁` of them.
The closure of the set of these branches in the space of all sets of nodes is a compactum with more
than `ℵ₁` points. If the continuum hypothesis holds, then closures of its discrete subsets have at
most `ℵ₁` points.

The example is due to A. Dow, *Closures of discrete sets in compact spaces*, Studia Sci. Math.
Hungar. 42 (2005), Theorem 12, where the tree is a generic Kurepa tree.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.LuzinTree

variable {I : Type}

/-- The sets `x α` and `x β` have the same elements below `δ`. -/
def Agree (x : I → OmegaOne → Prop) (δ : OmegaOne) (α β : I) : Prop :=
  ∀ ξ < δ, x α ξ ↔ x β ξ

namespace Agree

variable {x : I → OmegaOne → Prop} {δ η : OmegaOne} {α β γ : I}

theorem symm (h : Agree x δ α β) : Agree x δ β α := fun ξ hξ ↦ (h ξ hξ).symm

theorem trans (h : Agree x δ α β) (h' : Agree x δ β γ) : Agree x δ α γ :=
  fun ξ hξ ↦ (h ξ hξ).trans (h' ξ hξ)

theorem mono (h : Agree x δ α β) (hη : η ≤ δ) : Agree x η α β :=
  fun ξ hξ ↦ h ξ (hξ.trans_le hη)

end Agree

/-- A family of more than `ℵ₁` branches of a tree with `ℵ₁` nodes in which dense sets of nodes are
met by almost all branches and there are no other cofinal branches. -/
structure Family (x : I → OmegaOne → Prop) (e : OmegaOne → I) : Prop where
  /-- There are many branches. -/
  large : ℵ₁ < #I
  /-- The branches are different. -/
  injective : Function.Injective x
  /-- There are no other cofinal branches. -/
  guess : ∀ d : I → OmegaOne, ∃ δ, ∀ β, ∃ α, d α < δ ∧ Agree x δ α β
  /-- Every node lies on one of the branches `e a`. -/
  rep : ∀ β δ, ∃ a, Agree x δ (e a) β
  /-- A dense set of nodes is met by all but `ℵ₁` branches. -/
  dense : ∀ D : Set (OmegaOne × OmegaOne),
    (∀ a δ, ∃ p ∈ D, δ ≤ p.2 ∧ Agree x δ (e a) (e p.1)) →
      #{β | ∀ p ∈ D, ¬ Agree x p.2 (e p.1) β} ≤ ℵ₁

variable {x : I → OmegaOne → Prop} {e : OmegaOne → I}

/-- Every node of the branch lies on more than `ℵ₁` branches. -/
def Good (x : I → OmegaOne → Prop) (β : I) : Prop := ∀ δ, ℵ₁ < #{γ | Agree x δ γ β}

/-- The set of nodes of a branch. -/
noncomputable def path (x : I → OmegaOne → Prop) (e : OmegaOne → I) (β : I) :
    OmegaOne × OmegaOne → Bool := by
  classical
  exact fun p ↦ decide (Agree x p.2 (e p.1) β)

theorem path_eq_true {β : I} {p : OmegaOne × OmegaOne} :
    path x e β p = true ↔ Agree x p.2 (e p.1) β := by
  classical
  simp [path]

theorem path_congr {β γ : I} {p : OmegaOne × OmegaOne} (h : Agree x p.2 β γ) :
    path x e β p = path x e γ p := by
  rw [Bool.eq_iff_iff, path_eq_true, path_eq_true]
  exact ⟨fun h' ↦ h'.trans h, fun h' ↦ h'.trans h.symm⟩

/-- The closure of the set of good branches. -/
abbrev Space (x : I → OmegaOne → Prop) (e : OmegaOne → I) : Type :=
  closure (range fun β : {β // Good x β} ↦ path x e β.val)

instance : CompactSpace (Space x e) := isCompact_iff_compactSpace.1 isClosed_closure.isCompact

/-- A good branch as a point of the space. -/
noncomputable def pt {β : I} (hβ : Good x β) : Space x e :=
  ⟨path x e β, subset_closure ⟨⟨β, hβ⟩, rfl⟩⟩

private theorem mk_nodes : #(OmegaOne × OmegaOne) = ℵ₁ := by
  have h : #OmegaOne = ℵ₁ := (mk_toType _).trans (Ordinal.card_omega 1)
  rw [mk_prod, h, lift_id, mul_eq_self aleph0_lt_aleph_one.le]

private theorem isOpen_coordinate (p : OmegaOne × OmegaOne) (b : Bool) :
    IsOpen {P : Space x e | P.val p = b} :=
  (isOpen_discrete ({b} : Set Bool)).preimage
    ((continuous_apply p).comp (continuous_subtypeVal (p := (· ∈ closure (range fun
      β : {β // Good x β} ↦ path x e β.val)))))

variable (H : Family x e)

include H

private theorem small_bad : #{β | ¬ Good x β} ≤ ℵ₁ := by
  classical
  let s (p : OmegaOne × OmegaOne) : Set I :=
    if #{γ | Agree x p.2 γ (e p.1)} ≤ ℵ₁ then {γ | Agree x p.2 γ (e p.1)} else ∅
  have hs (p) : #(s p) ≤ ℵ₁ := by
    unfold s
    split_ifs with h
    · exact h
    · simp
  have hsub : {β | ¬ Good x β} ⊆ ⋃ p, s p := by
    intro β hβ
    obtain ⟨δ, hδ⟩ := not_forall.1 hβ
    obtain ⟨a, ha⟩ := H.rep β δ
    have he : {γ | Agree x δ γ (e a)} = {γ | Agree x δ γ β} := by
      ext γ
      exact ⟨fun h ↦ h.trans ha, fun h ↦ h.trans ha.symm⟩
    refine mem_iUnion.2 ⟨(a, δ), ?_⟩
    unfold s
    rw [ite_eq_left (by rw [he]; exact not_lt.1 hδ)]
    exact ha.symm
  refine (mk_le_mk_of_subset hsub).trans
    ((mk_iUnion_le_sum_mk).trans ((sum_le_sum _ _ hs).trans ?_))
  rw [sum_const', mk_nodes, mul_eq_self aleph0_lt_aleph_one.le]

private theorem exists_good {A : Set I} (hA : ℵ₁ < #A) :
    ∃ β ∈ A, ∃ γ ∈ A, Good x β ∧ Good x γ ∧ β ≠ γ := by
  have h : ℵ₁ < #(A \ {β | ¬ Good x β} : Set I) := by
    by_contra! hle
    refine absurd ?_ (not_le.2 hA)
    refine (mk_le_mk_of_subset (subset_sdiff_union A {β | ¬ Good x β})).trans
      ((mk_union_le _ _).trans ?_)
    exact (add_le_add hle (small_bad H)).trans (add_eq_self aleph0_lt_aleph_one.le).le
  obtain ⟨β, γ, hne⟩ := one_lt_iff_nontrivial.1 (one_lt_aleph0.trans (aleph0_lt_aleph_one.trans h))
  exact ⟨β, β.property.1, γ, γ.property.1, not_not.1 β.property.2, not_not.1 γ.property.2,
    fun h ↦ hne (Subtype.ext h)⟩

private theorem path_injective : Function.Injective (path x e) := by
  intro β γ h
  refine H.injective (funext fun ξ ↦ propext ?_)
  obtain ⟨δ, hδ⟩ := exists_gt ξ
  obtain ⟨a, ha⟩ := H.rep β δ
  have h₁ : path x e β (a, δ) = true := path_eq_true.2 ha
  rw [h] at h₁
  exact (ha.symm.trans (path_eq_true.1 h₁)) ξ hδ

/-- The space has more than `ℵ₁` points. -/
theorem large_space : ℵ₁ < #(Space x e) := by
  have h : ℵ₁ < #{β | Good x β} := by
    by_contra! hle
    refine absurd ?_ (not_le.2 H.large)
    rw [← mk_univ, ← compl_union_self {β | Good x β}]
    exact (mk_union_le _ _).trans ((add_le_add (small_bad H) hle).trans
      (add_eq_self aleph0_lt_aleph_one.le).le)
  refine h.trans_le (mk_le_of_injective (f := fun β : {β | Good x β} ↦ (pt β.property : Space x e))
    fun β γ hβγ ↦ ?_)
  exact Subtype.ext (path_injective H (congrArg Subtype.val hβγ))

omit H in
/-- Cones are contained in the neighbourhoods of the points of the family. -/
private theorem exists_cone {U : Set (Space x e)} (hU : IsOpen U) {β : I} (hβ : Good x β)
    (h : pt hβ ∈ U) : ∃ δ, ∀ γ (hγ : Good x γ), Agree x δ γ β → pt hγ ∈ U := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.1 hO _ h
  obtain ⟨δ, hδ⟩ := (F.image Prod.snd).exists_le
  refine ⟨δ, fun γ hγ hag ↦ hsub fun p hp ↦ ?_⟩
  have : path x e γ p = path x e β p :=
    path_congr (hag.mono (hδ _ (Finset.mem_image_of_mem _ hp)))
  change path x e γ p ∈ u p
  rw [this]
  exact (hu p hp).2

omit H in
private theorem exists_pt {U : Set (Space x e)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ β, ∃ hβ : Good x β, pt hβ ∈ U := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨⟨P, hP⟩, hPO⟩ := hne
  obtain ⟨_, hQ, ⟨β, rfl⟩⟩ := mem_closure_iff.1 hP O hO hPO
  exact ⟨β.val, β.property, hQ⟩

private theorem not_isolated (P : Space x e) : ¬ IsOpen {P} := by
  intro h
  obtain ⟨β, hβ, hP⟩ := exists_pt h (singleton_nonempty P)
  obtain ⟨δ, hδ⟩ := exists_cone h hβ hP
  obtain ⟨γ, hγ, γ', hγ', hg, hg', hne⟩ := exists_good H (hβ δ)
  have := (hδ γ hg hγ).trans (hδ γ' hg' hγ').symm
  exact hne (path_injective H (congrArg Subtype.val this))

private theorem interior_closure_eq_empty {D : Set (Space x e)} (hD : IsDiscrete D) :
    interior (closure D) = ∅ := by
  by_contra hne
  obtain ⟨P, hP⟩ := ne_empty_iff_nonempty.1 hne
  obtain ⟨d, hdU, hd⟩ := mem_closure_iff.1 (interior_subset hP) _ isOpen_interior hP
  have := hD.to_subtype
  obtain ⟨V, hV, hVd⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨d, hd⟩} : Set D))
  have hiff (y : Space x e) (hy : y ∈ D) : y ∈ V ↔ y = d := by
    have := congrArg (fun s : Set D ↦ (⟨y, hy⟩ : D) ∈ s) hVd
    simpa using this
  refine not_isolated H d ?_
  convert hV.inter (isOpen_interior (s := closure D))
  have hsub : ({d} : Set (Space x e)) ⊆ V ∩ interior (closure D) :=
    singleton_subset_iff.2 ⟨(hiff d hd).2 rfl, hdU⟩
  refine hsub.antisymm fun y hy ↦ ?_
  by_contra hyd
  obtain ⟨z, ⟨⟨hzV, -⟩, hzd⟩, hzD⟩ := mem_closure_iff.1 (interior_subset hy.2)
    ((V ∩ interior (closure D)) ∩ {d}ᶜ) ((hV.inter isOpen_interior).inter isOpen_compl_singleton)
    ⟨hy, hyd⟩
  exact hzd ((hiff z hzD).1 hzV)

/-- A closed set with empty interior contains at most `ℵ₁` of the branches. -/
private theorem small_nowhere_dense {C : Set (Space x e)} (hC : IsClosed C) (hi : interior C = ∅) :
    #{β | ∃ hβ : Good x β, pt hβ ∈ C} ≤ ℵ₁ := by
  let D : Set (OmegaOne × OmegaOne) :=
    {p | ∀ γ (hγ : Good x γ), Agree x p.2 (e p.1) γ → pt hγ ∉ C}
  refine (mk_le_mk_of_subset ?_).trans (H.dense D fun a δ ↦ ?_)
  · rintro β ⟨hβ, hβC⟩ p hp hag
    exact hp β hβ hag hβC
  by_cases h : (a, δ) ∈ D
  · exact ⟨(a, δ), h, le_rfl, fun _ _ ↦ Iff.rfl⟩
  have h' : ∃ γ, ∃ hγ : Good x γ, Agree x δ (e a) γ ∧ pt hγ ∈ C := by
    by_contra! hcon
    exact h fun γ hγ hag ↦ hcon γ hγ hag
  obtain ⟨γ, hγ, hag, -⟩ := h'
  let O : Set (Space x e) := {P | P.val (a, δ) = true}
  have hO : IsOpen O := isOpen_coordinate (a, δ) true
  have hne : (O ∩ Cᶜ).Nonempty := by
    by_contra hcon
    have hsub : O ⊆ interior C := interior_maximal (fun P hP ↦ by
      by_contra hPC
      exact hcon ⟨P, hP, hPC⟩) hO
    rw [hi] at hsub
    exact hsub (a := pt hγ) (path_eq_true.2 hag)
  obtain ⟨β, hβ, hβO⟩ := exists_pt (hO.inter hC.isOpen_compl) hne
  obtain ⟨η, hη⟩ := exists_cone (hO.inter hC.isOpen_compl) hβ hβO
  obtain ⟨b, hb⟩ := H.rep β (max δ η)
  have hβa : Agree x δ (e a) β := path_eq_true.1 hβO.1
  refine ⟨(b, max δ η), fun γ' hγ' hag' ↦ (hη γ' hγ' ?_).2, le_max_left _ _,
    hβa.trans (hb.mono (le_max_left _ _)).symm⟩
  exact (hag'.symm.trans hb).mono (le_max_right _ _)

omit H in
/-- On two coordinates every point of the space looks like a good branch. -/
private theorem exists_two (P : Space x e) (p q : OmegaOne × OmegaOne) :
    ∃ β, Good x β ∧ path x e β p = P.val p ∧ path x e β q = P.val q := by
  have ho : IsOpen {Q : Space x e | Q.val p = P.val p ∧ Q.val q = P.val q} :=
    (isOpen_coordinate p _).inter (isOpen_coordinate q _)
  obtain ⟨β, hβ, h⟩ := exists_pt ho ⟨P, rfl, rfl⟩
  exact ⟨β, hβ, h⟩

omit H in
private theorem agree_of_mem {P : Space x e} {p q : OmegaOne × OmegaOne} (hp : P.val p = true)
    (hq : P.val q = true) {δ : OmegaOne} (h : δ ≤ p.2) (h' : δ ≤ q.2) :
    Agree x δ (e p.1) (e q.1) := by
  obtain ⟨β, -, h₁, h₂⟩ := exists_two P p q
  exact ((path_eq_true.1 (h₁.trans hp)).mono h).trans ((path_eq_true.1 (h₂.trans hq)).mono h').symm

omit H in
private theorem mem_of_agree {P : Space x e} {p q : OmegaOne × OmegaOne} (hq : P.val q = true)
    (h : p.2 ≤ q.2) (hag : Agree x p.2 (e p.1) (e q.1)) : P.val p = true := by
  obtain ⟨β, -, h₁, h₂⟩ := exists_two P p q
  rw [← h₁, path_eq_true]
  exact hag.trans ((path_eq_true.1 (h₂.trans hq)).mono h)

/-- A point of the space with nodes on cofinally many levels is a good branch. -/
private theorem exists_eq_pt {P : Space x e} (hP : ∀ δ, ∃ p, P.val p = true ∧ δ ≤ p.2) :
    ∃ β, ∃ hβ : Good x β, P = pt hβ := by
  choose q hq hle using hP
  choose s hs using fun ξ : OmegaOne ↦ exists_gt ξ
  let b (ξ : OmegaOne) : Prop := x (e (q (s ξ)).1) ξ
  have hb {p : OmegaOne × OmegaOne} (hp : P.val p = true) {ξ : OmegaOne} (hξ : ξ < p.2) :
      x (e p.1) ξ ↔ b ξ := by
    have := agree_of_mem hp (hq (s ξ)) (min_le_left p.2 (q (s ξ)).2) (min_le_right _ _)
    exact this ξ (lt_min hξ ((hs ξ).trans_le (hle _)))
  have hex : ∃ α, ∀ ξ, x α ξ ↔ b ξ := by
    by_contra! hcon
    choose d hd using hcon
    obtain ⟨δ, hδ⟩ := H.guess d
    obtain ⟨α, hα, hag⟩ := hδ (e (q δ).1)
    have h₁ := (hag (d α) hα).trans (hb (hq δ) (hα.trans_le (hle δ)))
    rcases hd α with h | h
    · exact h.2 (h₁.1 h.1)
    · exact h.1 (h₁.2 h.2)
  obtain ⟨α, hα⟩ := hex
  have hαq (δ : OmegaOne) : Agree x δ (e (q δ).1) α := fun ξ hξ ↦
    (hb (hq δ) (hξ.trans_le (hle δ))).trans (hα ξ).symm
  have hgood : Good x α := by
    intro δ
    obtain ⟨β, hβ, h₁, -⟩ := exists_two P (q δ) (q δ)
    have hag : Agree x δ α β :=
      (hαq δ).symm.trans ((path_eq_true.1 (h₁.trans (hq δ))).mono (hle δ))
    refine (hβ δ).trans_le (mk_le_mk_of_subset fun γ hγ ↦ ?_)
    exact Agree.trans hγ hag.symm
  refine ⟨α, hgood, Subtype.ext (funext fun p ↦ ?_)⟩
  rw [Bool.eq_iff_iff]
  change _ ↔ path x e α p = true
  rw [path_eq_true]
  constructor
  · exact fun hp ξ hξ ↦ (hb hp hξ).trans (hα ξ).symm
  · exact fun hag ↦ mem_of_agree (hq p.2) (hle p.2) (hag.trans (hαq p.2).symm)

omit H in
/-- Under the continuum hypothesis there are few points which are not cofinal branches. -/
private theorem small_bounded (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    #{P : Space x e | ∃ δ, ∀ p, P.val p = true → p.2 < δ} ≤ ℵ₁ := by
  classical
  let g (s : ℕ → OmegaOne × OmegaOne) (p : OmegaOne × OmegaOne) : Bool :=
    decide (∃ n, p.2 ≤ (s n).2 ∧ Agree x p.2 (e p.1) (e (s n).1))
  have hsub : Subtype.val '' {P : Space x e | ∃ δ, ∀ p, P.val p = true → p.2 < δ} ⊆ range g := by
    rintro _ ⟨P, ⟨δ, hδ⟩, rfl⟩
    let L : Set OmegaOne := {η | ∃ a, P.val (a, η) = true}
    have hL : L.Countable := (OmegaOne.countable_Iio δ).mono fun η ⟨a, ha⟩ ↦ hδ _ ha
    have hLne : L.Nonempty := by
      let z : OmegaOne × OmegaOne := (Classical.arbitrary _, ⊥)
      obtain ⟨β, -, h₁, -⟩ := exists_two P z z
      exact ⟨⊥, z.1, by
        rw [← h₁, path_eq_true]
        exact fun ξ hξ ↦ absurd hξ not_lt_bot⟩
    obtain ⟨l, hl⟩ := hL.exists_eq_range hLne
    choose a ha using fun n ↦ (hl ▸ mem_range_self n : l n ∈ L)
    refine ⟨fun n ↦ (a n, l n), funext fun p ↦ ?_⟩
    rw [Bool.eq_iff_iff]
    simp only [g, decide_eq_true_eq]
    constructor
    · rintro ⟨n, hn, hag⟩
      exact mem_of_agree (ha n) hn hag
    · intro hp
      have : p.2 ∈ L := ⟨p.1, hp⟩
      rw [hl] at this
      obtain ⟨n, hn⟩ := this
      exact ⟨n, hn.ge, agree_of_mem hp (ha n) le_rfl hn.ge⟩
  rw [← mk_image_eq Subtype.val_injective]
  refine (mk_le_mk_of_subset hsub).trans (mk_range_le.trans ?_)
  rw [← power_def, mk_nodes, mk_nat, ← hCH, continuum_power_aleph0]

/-- Under the continuum hypothesis closures of discrete sets have at most `ℵ₁` points. -/
theorem small_closure (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) {D : Set (Space x e)} (hD : IsDiscrete D) :
    #(closure D) ≤ ℵ₁ := by
  classical
  let A : Set I := {β | ∃ hβ : Good x β, pt hβ ∈ closure D}
  let f (β : A) : Space x e := pt β.property.choose
  have hsub : closure D ⊆ {P | ∃ δ, ∀ p, P.val p = true → p.2 < δ} ∪ range f := by
    intro P hP
    by_cases h : ∃ δ, ∀ p, P.val p = true → p.2 < δ
    · exact Or.inl h
    · push Not at h
      obtain ⟨β, hβ, rfl⟩ := exists_eq_pt H h
      exact Or.inr ⟨⟨β, hβ, hP⟩, rfl⟩
  refine (mk_le_mk_of_subset hsub).trans ((mk_union_le _ _).trans ?_)
  refine (add_le_add (small_bounded hCH) (mk_range_le.trans
    (small_nowhere_dense H isClosed_closure (interior_closure_eq_empty H hD)))).trans ?_
  exact (add_eq_self aleph0_lt_aleph_one.le).le

/-- The space refutes the statement of TBE-OP-2639. -/
theorem not_attained (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ CompactaAndHomogeneity.HartDiscreteSubsetClosureFullCardinality := by
  intro h
  obtain ⟨D, hD, hc⟩ := h (Space x e) inferInstance inferInstance
  exact absurd (hc ▸ small_closure H hCH hD) (not_le.2 (large_space H))

/-- The space refutes the statement of TBE-OP-0776. -/
theorem not_sup (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ CompactaAndHomogeneity.ArhangelskiiDiscreteClosureCardinalityGx := by
  intro h
  refine absurd ?_ (not_le.2 (large_space H))
  rw [← h (Space x e) inferInstance inferInstance]
  refine csSup_le' ?_
  rintro _ ⟨D, hD, rfl⟩
  exact small_closure H hCH hD

end TopologyByExample.OpenProblems.Resolved.LuzinTree
