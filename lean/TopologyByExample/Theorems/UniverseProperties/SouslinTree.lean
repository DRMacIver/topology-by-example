/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.Topology.Order.OrderClosed
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.Axioms.BinarySouslinTree

/-!
# A Souslin tree from an ordered space

A linearly ordered space with the countable chain condition which is not separable gives a normal
binary Souslin tree. This is the classical passage from a Souslin line to a Souslin tree.

Remove the closure of a maximal disjoint family of separable open sets. In what is left, `Y`, no
nonempty open set is separable. It follows that any countably many disjoint open families with
dense union in `Y` have a common refinement: a nonempty open interval which avoids countable
cofinal and coinitial subsets of all their convex components lies in one member of each family. So
we may halve open sets `ω₁` times. At limit stages take the interior of the intersection along each
branch. The branches where this is nonempty form the tree.

## Main results

* `SuslinLine.existsBinarySouslinTree_of_refinement`: the tree from the refinement property.
* `SuslinLine.existsBinarySouslinTree_of_not_separable`: the tree from an ordered space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.SuslinLine

/-- The countable chain condition, as used in the statements of the library. -/
@[expose] def OpenCcc (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

/-- There is a maximal disjoint family of sets with a given property. -/
theorem exists_maximal_disjoint {X : Type*} (P : Set X → Prop) :
    ∃ M : Set (Set X), (∀ U ∈ M, P U) ∧ M.PairwiseDisjoint id ∧
      ∀ U, P U → (∀ V ∈ M, Disjoint U V) → U ∈ M := by
  obtain ⟨M, hM⟩ := zorn_subset {M : Set (Set X) | (∀ U ∈ M, P U) ∧ M.PairwiseDisjoint id}
    fun c hc hchain ↦ ⟨⋃₀ c, ⟨fun U ⟨m, hm, hU⟩ ↦ (hc hm).1 U hU,
      (pairwiseDisjoint_sUnion hchain.directedOn).2 fun m hm ↦ (hc hm).2⟩,
      fun m hm ↦ subset_sUnion_of_mem hm⟩
  refine ⟨M, hM.prop.1, hM.prop.2, fun U hU hd ↦ ?_⟩
  refine hM.le_of_ge ⟨?_, ?_⟩ (subset_insert U M) (mem_insert U M)
  · rintro V (rfl | hV)
    exacts [hU, hM.prop.1 V hV]
  · exact hM.prop.2.insert fun V hV _ ↦ hd V hV

section Tree

variable {X : Type*} [TopologicalSpace X]

/-- The sets along the branch `f`. At each stage take the interior of the intersection of the
chosen halves of the earlier sets. -/
private noncomputable def branch (Y : Set X) (S : Set X → Bool → Set X) (f : OmegaOne → Bool) :
    OmegaOne → Set X :=
  wellFounded_lt.fix fun α b ↦ interior (⋂ β, ⋂ h : β < α, S (b β h) (f β)) ∩ Y

variable {Y : Set X} {S : Set X → Bool → Set X}

private theorem branch_eq (f : OmegaOne → Bool) (α : OmegaOne) :
    branch Y S f α = interior (⋂ β < α, S (branch Y S f β) (f β)) ∩ Y :=
  wellFounded_lt.fix_eq _ _

private theorem branch_subset (f : OmegaOne → Bool) {α β : OmegaOne} (h : β < α) :
    branch Y S f α ⊆ S (branch Y S f β) (f β) := by
  rw [branch_eq f α]
  exact inter_subset_left.trans (interior_subset.trans (iInter₂_subset β h))

private theorem branch_congr {f g : OmegaOne → Bool} (α : OmegaOne) (h : ∀ β < α, f β = g β) :
    branch Y S f α = branch Y S g α := by
  induction α using WellFoundedLT.induction with
  | _ α ih =>
    rw [branch_eq, branch_eq]
    congr 2
    refine iInter₂_congr fun β hβ ↦ ?_
    rw [ih β hβ fun γ hγ ↦ h γ (hγ.trans hβ), h β hβ]

private theorem isOpen_branch (hY : IsOpen Y) (f : OmegaOne → Bool) (α : OmegaOne) :
    IsOpen (branch Y S f α) := by
  rw [branch_eq]
  exact isOpen_interior.inter hY

private theorem branch_subset_base (f : OmegaOne → Bool) (α : OmegaOne) :
    branch Y S f α ⊆ Y := by
  rw [branch_eq]
  exact inter_subset_right

/-- Branches whose sets meet agree below the smaller level. -/
private theorem agree (hd : ∀ U, Disjoint (S U false) (S U true)) {f g : OmegaOne → Bool}
    {α β : OmegaOne} (h : (branch Y S f α ∩ branch Y S g β).Nonempty) :
    ∀ γ, γ < α → γ < β → f γ = g γ := by
  intro γ
  induction γ using WellFoundedLT.induction with
  | _ γ ih =>
    intro ha hb
    by_contra hne
    obtain ⟨x, hx, hy⟩ := h
    have hx := branch_subset f ha hx
    have hy := branch_subset g hb hy
    rw [branch_congr γ fun δ hδ ↦ ih δ hδ (hδ.trans ha) (hδ.trans hb)] at hx
    cases hf : f γ <;> cases hg : g γ <;> simp only [hf, hg] at hx hy
    · exact hne (hf.trans hg.symm)
    · exact disjoint_left.mp (hd _) hx hy
    · exact disjoint_left.mp (hd _) hy hx
    · exact hne (hf.trans hg.symm)

/-- The sets at each level are dense. -/
private theorem exists_branch
    (hH : ∀ 𝒜 : ℕ → Set (Set X), (∀ n, ∀ U ∈ 𝒜 n, IsOpen U) → (∀ n, (𝒜 n).PairwiseDisjoint id) →
      (∀ n, Y ⊆ closure (⋃₀ 𝒜 n)) → ∀ U ⊆ Y, IsOpen U → U.Nonempty →
        ∃ W ⊆ U, IsOpen W ∧ W.Nonempty ∧ ∀ n, ∃ A ∈ 𝒜 n, W ⊆ A)
    (hY : IsOpen Y) (ho : ∀ U i, IsOpen (S U i)) (hs : ∀ U i, S U i ⊆ U)
    (hd : ∀ U, Disjoint (S U false) (S U true))
    (hdense : ∀ U ⊆ Y, IsOpen U → U.Nonempty → U ⊆ closure (S U false ∪ S U true))
    (α : OmegaOne) : ∀ U ⊆ Y, IsOpen U → U.Nonempty →
      ∃ f, ∃ W ⊆ U, IsOpen W ∧ W.Nonempty ∧ W ⊆ branch Y S f α := by
  induction α using WellFoundedLT.induction with
  | _ α ih =>
    intro U hUY hU hne
    rcases (Iio α).eq_empty_or_nonempty with he | hα
    · refine ⟨fun _ ↦ false, U, subset_rfl, hU, hne, ?_⟩
      rw [branch_eq]
      have hi : ⋂ β < α, S (branch Y S (fun _ ↦ false) β) false = univ :=
        eq_univ_of_forall fun x ↦ mem_iInter₂.mpr fun β hβ ↦
          (eq_empty_iff_forall_notMem.mp he β hβ).elim
      simpa [hi] using hUY
    obtain ⟨e, he⟩ := (OmegaOne.countable_Iio α).exists_eq_range hα
    have heα (n : ℕ) : e n < α := by
      rw [← mem_Iio, he]
      exact mem_range_self n
    let 𝒜 (n : ℕ) : Set (Set X) :=
      range fun p : (OmegaOne → Bool) × Bool ↦ S (branch Y S p.1 (e n)) p.2
    have h1 (n : ℕ) : ∀ U ∈ 𝒜 n, IsOpen U := by
      rintro _ ⟨p, rfl⟩
      exact ho _ _
    have h2 (n : ℕ) : (𝒜 n).PairwiseDisjoint id := by
      rintro _ ⟨⟨f, i⟩, rfl⟩ _ ⟨⟨g, j⟩, rfl⟩ hfg
      refine disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp ?_)
      rintro ⟨x, hx, hy⟩
      have hb : branch Y S f (e n) = branch Y S g (e n) :=
        branch_congr _ fun γ hγ ↦ agree hd ⟨x, hs _ _ hx, hs _ _ hy⟩ γ hγ hγ
      simp only [id, hb] at hx hy hfg
      cases i <;> cases j
      · exact hfg rfl
      · exact disjoint_left.mp (hd _) hx hy
      · exact disjoint_left.mp (hd _) hy hx
      · exact hfg rfl
    have h3 (n : ℕ) : Y ⊆ closure (⋃₀ 𝒜 n) := by
      intro x hx
      refine mem_closure_iff.mpr fun O hO hxO ↦ ?_
      obtain ⟨f, V, hVO, hV, ⟨y, hy⟩, hVf⟩ := ih (e n) (heα n) (O ∩ Y) inter_subset_right
        (hO.inter hY) ⟨x, hxO, hx⟩
      obtain ⟨z, hzV, hz⟩ := mem_closure_iff.mp
        (hdense _ (branch_subset_base f (e n)) (isOpen_branch hY f _) ⟨y, hVf hy⟩ (hVf hy)) V hV hy
      refine ⟨z, (hVO hzV).1, ?_⟩
      rcases hz with hz | hz
      exacts [⟨_, ⟨(f, false), rfl⟩, hz⟩, ⟨_, ⟨(f, true), rfl⟩, hz⟩]
    obtain ⟨W, hWU, hW, hWne, hWA⟩ := hH 𝒜 h1 h2 h3 U hUY hU hne
    have key : ∀ β, ∃ (g : OmegaOne → Bool) (i : Bool), β < α → W ⊆ S (branch Y S g β) i := by
      intro β
      by_cases hβ : β < α
      · obtain ⟨n, rfl⟩ : β ∈ range e := he ▸ hβ
        obtain ⟨_, ⟨p, rfl⟩, hp⟩ := hWA n
        exact ⟨p.1, p.2, fun _ ↦ hp⟩
      · exact ⟨fun _ ↦ false, false, fun h ↦ (hβ h).elim⟩
    choose g i hgi using key
    obtain ⟨w, hw⟩ := hWne
    have hig {γ β : OmegaOne} (hγ : γ < β) (hβ : β < α) : i γ = g β γ := by
      have h1 := hgi γ (hγ.trans hβ) hw
      have h2 := branch_subset (g β) hγ (hs _ _ (hgi β hβ hw))
      have hb : branch Y S (g γ) γ = branch Y S (g β) γ :=
        branch_congr _ fun δ hδ ↦ agree hd ⟨w, hs _ _ h1, hs _ _ h2⟩ δ hδ hδ
      rw [hb] at h1
      cases h3 : i γ <;> cases h4 : g β γ <;> simp only [h3, h4] at h1 h2
      · rfl
      · exact (disjoint_left.mp (hd _) h1 h2).elim
      · exact (disjoint_left.mp (hd _) h2 h1).elim
      · rfl
    refine ⟨i, W, hWU, hW, ⟨w, hw⟩, ?_⟩
    rw [branch_eq]
    refine subset_inter (interior_maximal (subset_iInter₂ fun β hβ ↦ ?_) hW) (hWU.trans hUY)
    rw [branch_congr β fun γ hγ ↦ hig hγ hβ]
    exact hgi β hβ

/-- The padded sequence of the first `α` values of `f`. -/
private noncomputable def code (f : OmegaOne → Bool) (α : OmegaOne) : Lex (OmegaOne → ℤ) :=
  toLex fun γ ↦ open Classical in if γ < α then (if f γ then 1 else -1) else 0

private theorem code_of_lt (f : OmegaOne → Bool) {α γ : OmegaOne} (h : γ < α) :
    (code f α) γ = if f γ then 1 else -1 := by
  change (if _ then _ else _) = _
  rw [ite_eq_left h]

private theorem code_of_le (f : OmegaOne → Bool) {α γ : OmegaOne} (h : α ≤ γ) :
    (code f α) γ = 0 := by
  change (if _ then _ else _) = _
  rw [ite_eq_right h.not_gt]

private theorem code_agree {f g : OmegaOne → Bool} {α β γ : OmegaOne} (hα : γ < α) (hβ : γ < β)
    (h : (code f α) γ = (code g β) γ) : f γ = g γ := by
  rw [code_of_lt f hα, code_of_lt g hβ] at h
  cases hf : f γ <;> cases hg : g γ <;> simp [hf, hg] at h ⊢

private theorem code_level_le {f g : OmegaOne → Bool} {α β : OmegaOne} (h : code f α = code g β) :
    α ≤ β := by
  by_contra! hlt
  have h1 := congrFun h β
  rw [code_of_lt f hlt, code_of_le g le_rfl] at h1
  split_ifs at h1; simp at h1

/-- A ccc space with an open subset `Y` in which nonempty open sets can be halved, and in which
countably many disjoint open families with dense union have a common refinement, gives a normal
binary Souslin tree. -/
theorem existsBinarySouslinTree_of_refinement (hccc : OpenCcc X) (hY : IsOpen Y)
    (hne : Y.Nonempty)
    (hsplit : ∀ U ⊆ Y, IsOpen U → U.Nonempty → ∃ V W : Set X, IsOpen V ∧ IsOpen W ∧ V.Nonempty ∧
      W.Nonempty ∧ V ⊆ U ∧ W ⊆ U ∧ Disjoint V W ∧ U ⊆ closure (V ∪ W))
    (hH : ∀ 𝒜 : ℕ → Set (Set X), (∀ n, ∀ U ∈ 𝒜 n, IsOpen U) → (∀ n, (𝒜 n).PairwiseDisjoint id) →
      (∀ n, Y ⊆ closure (⋃₀ 𝒜 n)) → ∀ U ⊆ Y, IsOpen U → U.Nonempty →
        ∃ W ⊆ U, IsOpen W ∧ W.Nonempty ∧ ∀ n, ∃ A ∈ 𝒜 n, W ⊆ A) :
    ExistsBinarySouslinTree := by
  classical
  have hS (U : Set X) : ∃ s : Bool → Set X, (∀ i, IsOpen (s i)) ∧ (∀ i, s i ⊆ U) ∧
      Disjoint (s false) (s true) ∧ (U ⊆ Y → IsOpen U → U.Nonempty →
        (∀ i, (s i).Nonempty) ∧ U ⊆ closure (s false ∪ s true)) := by
    by_cases hU : U ⊆ Y ∧ IsOpen U ∧ U.Nonempty
    · obtain ⟨V, W, hV, hW, hVn, hWn, hVU, hWU, hd, hc⟩ := hsplit U hU.1 hU.2.1 hU.2.2
      exact ⟨fun i ↦ cond i W V, by simp [hV, hW], by simp [hVU, hWU], hd,
        fun _ _ _ ↦ ⟨by simp [hVn, hWn], hc⟩⟩
    · exact ⟨fun _ ↦ ∅, by simp, by simp, by simp, fun h1 h2 h3 ↦ (hU ⟨h1, h2, h3⟩).elim⟩
  choose S ho hs hd hS using hS
  have hdense := exists_branch hH hY ho hs hd fun U h1 h2 h3 ↦ (hS U h1 h2 h3).2
  let B := branch Y S
  have hBo (f α) : IsOpen (B f α) := isOpen_branch hY f α
  have hmono (f : OmegaOne → Bool) {α β : OmegaOne} (h : β ≤ α) : B f α ⊆ B f β := by
    rcases h.eq_or_lt with rfl | h
    · rfl
    · exact (branch_subset f h).trans (hs _ _)
  let N : Set (Lex (OmegaOne → ℤ)) := {t | ∃ f α, (B f α).Nonempty ∧ t = code f α}
  choose F height hB hcode using fun t : N ↦ t.property
  have hheight {t : N} {f : OmegaOne → Bool} {α : OmegaOne} (h : t.val = code f α) :
      height t = α :=
    (code_level_le ((hcode t).symm.trans h)).antisymm (code_level_le (h.symm.trans (hcode t)))
  have hval (t : N) {a : OmegaOne} (ha : a < height t) :
      t.val a = if F t a then 1 else -1 := by
    rw [hcode t]
    exact code_of_lt _ ha
  -- The node given by the first `α` values of a function.
  have hnode (f : OmegaOne → Bool) {α : OmegaOne} (h : (B f α).Nonempty) :
      ∃ s : N, height s = α ∧ ∀ a < α, s.val a = if f a then 1 else -1 :=
    ⟨⟨code f α, f, α, h, rfl⟩, hheight rfl, fun a ha ↦ code_of_lt f ha⟩
  have hmeet {s t : N} (h : (B (F s) (height s) ∩ B (F t) (height t)).Nonempty)
      (hle : height s ≤ height t) : IsPrefix height s t :=
    ⟨hle, fun a ha ↦ by
      rw [hval s ha, hval t (ha.trans_le hle), agree hd h a ha (ha.trans_le hle)]⟩
  refine ⟨⟨N, ⟨code (fun _ ↦ false) ⊥, fun _ ↦ false, ⊥, ?_, rfl⟩, height, fun t a ha ↦ ?_,
    fun t a ha ↦ ?_, fun t a ha ↦ ?_, fun t e he ↦ ?_, fun t a ha ↦ ?_, fun A hA ↦ ?_⟩⟩
  · change (branch Y S _ ⊥).Nonempty
    rw [branch_eq]
    simpa using hne
  · rw [hval t ha]
    split_ifs <;> simp
  · rw [hcode t]
    exact code_of_le _ ha
  · obtain ⟨s, rfl, hs⟩ := hnode (F t) ((hB t).mono (hmono _ ha))
    exact ⟨s, rfl, ha, fun a h ↦ by rw [hs a h, hval t (h.trans_le ha)]⟩
  · let f := Function.update (F t) (height t) (decide (e = 1))
    have hf {a : OmegaOne} (ha : a < height t) : f a = F t a :=
      Function.update_of_ne ha.ne _ _
    have hBf : B f (height t) = B (F t) (height t) := branch_congr _ fun a ha ↦ hf ha
    obtain ⟨x, hx⟩ := (hS _ (branch_subset_base _ _) (hBo f (height t))
      (hBf.symm ▸ hB t : (B f (height t)).Nonempty)).1
      (f (height t))
    have hsucc : S (B f (height t)) (f (height t)) ⊆ B f (Order.succ (height t)) := by
      change _ ⊆ branch Y S f _
      rw [branch_eq]
      refine subset_inter (interior_maximal (subset_iInter₂ fun β hβ ↦ ?_) (ho _ _))
        ((hs _ _).trans (branch_subset_base _ _))
      rcases (Order.lt_succ_iff.mp hβ).eq_or_lt with rfl | hβ
      · rfl
      · exact (hs _ _).trans (branch_subset f hβ)
    obtain ⟨s, h1, hs⟩ := hnode f ⟨x, hsucc hx⟩
    have hlt := Order.lt_succ (height t)
    refine ⟨s, h1, ⟨h1 ▸ hlt.le, fun a ha ↦ ?_⟩, ?_⟩
    · rw [hs a (ha.trans hlt), hval t ha, hf ha]
    · rw [hs _ hlt]
      rcases he with rfl | rfl <;> simp [f]
  · obtain ⟨g, W, hWU, -, ⟨x, hx⟩, hWg⟩ := hdense a _ (branch_subset_base (F t) (height t))
      (hBo _ _) (hB t)
    obtain ⟨s, rfl, hs⟩ := hnode g ⟨x, hWg hx⟩
    exact ⟨s, rfl, ha, fun b hb ↦ by
      rw [hs b (hb.trans_le ha), hval t hb, agree hd ⟨x, hWU hx, hWg hx⟩ b hb (hb.trans_le ha)]⟩
  · have hdisj {s t : N} (hsA : s ∈ A) (htA : t ∈ A) (hst : s ≠ t) :
        ¬(B (F s) (height s) ∩ B (F t) (height t)).Nonempty := fun h ↦ by
      rcases le_total (height s) (height t) with hle | hle
      · exact hA s hsA t htA hst (hmeet h hle)
      · exact hA t htA s hsA hst.symm (hmeet (inter_comm _ _ ▸ h) hle)
    refine countable_of_injective_of_countable_image (f := fun t ↦ B (F t) (height t)) ?_
      (hccc _ ?_ ?_)
    · intro s hsA t htA h
      by_contra hst
      refine hdisj hsA htA hst ?_
      change B (F s) (height s) = B (F t) (height t) at h
      rw [← h, inter_self]
      exact hB s
    · rintro _ ⟨t, -, rfl⟩
      exact ⟨hBo _ _, hB t⟩
    · rintro _ ⟨s, hsA, rfl⟩ _ ⟨t, htA, rfl⟩ hst
      exact disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp
        (hdisj hsA htA fun h ↦ hst (h ▸ rfl)))

end Tree

section Order

variable {X : Type*} [LinearOrder X] [TopologicalSpace X] [OrderTopology X]

/-- In an ordered ccc space every set has a countable cofinal subset. -/
theorem OpenCcc.exists_countable_cofinal (hccc : OpenCcc X) (C : Set X) :
    ∃ E ⊆ C, E.Countable ∧ ∀ p ∈ C, ∃ e ∈ E, p ≤ e := by
  rcases isEmpty_or_nonempty X with _ | _
  · exact ⟨∅, empty_subset C, countable_empty, fun p ↦ isEmptyElim p⟩
  obtain ⟨M, hM, hd, hmax⟩ := exists_maximal_disjoint
    fun U : Set X ↦ ∃ a ∈ C, ∃ b ∈ C, U = Ioo a b ∧ (Ioo a b).Nonempty
  have hMc : M.Countable := hccc M (fun U hU ↦ by
    obtain ⟨a, -, b, -, rfl, h⟩ := hM U hU
    exact ⟨isOpen_Ioo, h⟩) hd
  choose! a ha b hb hU hne using hM
  by_cases h : ∀ p ∈ C, ∃ e ∈ b '' M, p ≤ e
  · exact ⟨b '' M, image_subset_iff.mpr hb, hMc.image b, h⟩
  push Not at h
  obtain ⟨p, hp, hlt⟩ := h
  by_cases hq : ∃ q ∈ C, p < q
  · obtain ⟨q, hq, hpq⟩ := hq
    refine ⟨{q}, singleton_subset_iff.mpr hq, countable_singleton q, fun r hr ↦ ⟨q, rfl, ?_⟩⟩
    by_contra! hqr
    have hmem := hmax (Ioo p r) ⟨p, hp, r, hr, rfl, q, hpq, hqr⟩ fun V hV ↦ by
      rw [hU V hV]
      exact disjoint_left.mpr fun x hx hx' ↦
        (hx'.2.trans (hlt _ (mem_image_of_mem b hV))).not_gt hx.1
    have hlast := hlt _ (mem_image_of_mem b hmem)
    have hq' : q ∈ Ioo (a (Ioo p r)) (b (Ioo p r)) := hU _ hmem ▸ ⟨hpq, hqr⟩
    exact (hq'.2.trans hlast).not_gt hpq
  · push Not at hq
    exact ⟨{p}, singleton_subset_iff.mpr hp, countable_singleton p, fun r hr ↦ ⟨p, rfl, hq r hr⟩⟩

/-- In an ordered ccc space every set has a countable coinitial subset. -/
theorem OpenCcc.exists_countable_coinitial (hccc : OpenCcc X) (C : Set X) :
    ∃ E ⊆ C, E.Countable ∧ ∀ p ∈ C, ∃ e ∈ E, e ≤ p :=
  OpenCcc.exists_countable_cofinal (X := Xᵒᵈ) hccc C

/-- A convex component of an open set is open. -/
private theorem isOpen_component {U : Set X} (hU : IsOpen U) (x : X) :
    IsOpen (ordConnectedComponent U x) := by
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  rw [ordConnectedComponent_eq hy]
  exact ordConnectedComponent_mem_nhds.mpr (hU.mem_nhds (ordConnectedComponent_subset hy))

/-- A linearly ordered space with the countable chain condition which is not separable gives a
normal binary Souslin tree. -/
theorem existsBinarySouslinTree_of_not_separable (hccc : OpenCcc X) (hX : ¬SeparableSpace X) :
    ExistsBinarySouslinTree := by
  obtain ⟨M, hM, hd, hmax⟩ := exists_maximal_disjoint
    fun U : Set X ↦ IsOpen U ∧ U.Nonempty ∧ IsSeparable U
  have hMc : M.Countable := hccc M (fun U hU ↦ ⟨(hM U hU).1, (hM U hU).2.1⟩) hd
  have hG : IsSeparable (⋃₀ M) := by
    have := hMc.to_subtype
    rw [sUnion_eq_iUnion]
    exact .iUnion fun U ↦ (hM U U.property).2.2
  let Y := (closure (⋃₀ M))ᶜ
  have hY : IsOpen Y := isClosed_closure.isOpen_compl
  have hns {U : Set X} (hUY : U ⊆ Y) (hU : IsOpen U) (hne : U.Nonempty) : ¬IsSeparable U := by
    intro hs
    have hmem := hmax U ⟨hU, hne, hs⟩ fun V hV ↦ disjoint_left.mpr fun x hx hxV ↦
      hUY hx (subset_closure ⟨V, hV, hxV⟩)
    obtain ⟨x, hx⟩ := hne
    exact hUY hx (subset_closure ⟨U, hmem, hx⟩)
  refine existsBinarySouslinTree_of_refinement (Y := Y) hccc hY ?_ ?_ ?_
  · by_contra he
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at he
    obtain ⟨E, hE, h⟩ := hG
    refine hX ⟨E, hE, dense_iff_closure_eq.mpr (univ_subset_iff.mp ?_)⟩
    rw [← he]
    exact closure_minimal h isClosed_closure
  · intro U hUY hU hne
    have hnt : U.Nontrivial := by
      by_contra hn
      exact hns hUY hU hne (not_nontrivial_iff.mp hn).countable.isSeparable
    obtain ⟨x, hx, y, hy, hxy⟩ := hnt
    obtain ⟨V, W, hV, hW, hxV, hyW, hVW⟩ := t2_separation hxy
    refine ⟨U ∩ V, U ∩ (closure (U ∩ V))ᶜ, hU.inter hV, hU.inter isClosed_closure.isOpen_compl,
      ⟨x, hx, hxV⟩, ⟨y, hy, fun h ↦ ?_⟩, inter_subset_left, inter_subset_left, ?_, ?_⟩
    · obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp h W hW hyW
      exact disjoint_left.mp hVW hz'.2 hz
    · exact disjoint_left.mpr fun z hz hz' ↦ hz'.2 (subset_closure hz)
    · intro z hz
      by_cases h : z ∈ closure (U ∩ V)
      · exact closure_mono subset_union_left h
      · exact subset_closure (Or.inr ⟨hz, h⟩)
  · intro 𝒜 ho hdisj hdense U hUY hU hne
    let ℬ (n : ℕ) : Set (Set X) := {C | ∃ A ∈ 𝒜 n, ∃ x ∈ A, C = ordConnectedComponent A x}
    have hℬ (n : ℕ) : (ℬ n).Countable := by
      refine hccc _ ?_ ?_
      · rintro _ ⟨A, hA, x, hx, rfl⟩
        exact ⟨isOpen_component (ho n A hA) x, nonempty_ordConnectedComponent.mpr hx⟩
      · rintro _ ⟨A, hA, x, hx, rfl⟩ _ ⟨A', hA', y, hy, rfl⟩ hne
        refine disjoint_left.mpr fun z hz hz' ↦ hne ?_
        have hAA : A = A' := (hdisj n).elim_set hA hA' z (ordConnectedComponent_subset hz)
          (ordConnectedComponent_subset hz')
        subst hAA
        change z ∈ ordConnectedComponent A x at hz
        change z ∈ ordConnectedComponent A y at hz'
        rw [ordConnectedComponent_eq hz, ordConnectedComponent_eq hz']
    choose L hLC hLc hL using hccc.exists_countable_cofinal
    choose K hKC hKc hK using hccc.exists_countable_coinitial
    let E : Set X := ⋃ n, ⋃ C ∈ ℬ n, L C ∪ K C
    have hE : E.Countable := countable_iUnion fun n ↦ (hℬ n).biUnion fun C _ ↦ (hLc C).union (hKc C)
    obtain ⟨x, hx, hxE⟩ := not_subset.mp fun h ↦ hns hUY hU hne ⟨E, hE, h⟩
    let O := U ∩ (closure E)ᶜ
    have hO : IsOpen O := hU.inter isClosed_closure.isOpen_compl
    let W := ordConnectedComponent O x
    have hWO : W ⊆ O := ordConnectedComponent_subset
    have hW : IsOpen W := isOpen_component hO x
    have hxW : x ∈ W := self_mem_ordConnectedComponent.mpr ⟨hx, hxE⟩
    have hWE {e : X} (he : e ∈ E) : e ∉ W := fun h ↦ (hWO h).2 (subset_closure he)
    refine ⟨W, hWO.trans inter_subset_left, hW, ⟨x, hxW⟩, fun n ↦ ?_⟩
    obtain ⟨p, hpW, A, hA, hpA⟩ := mem_closure_iff.mp (hdense n (hUY hx)) W hW hxW
    refine ⟨A, hA, fun w hw ↦ ?_⟩
    let C := ordConnectedComponent A p
    have hC : C ∈ ℬ n := ⟨A, hA, p, hpA, rfl⟩
    have hpC : p ∈ C := self_mem_ordConnectedComponent.mpr hpA
    have hconv {O : Set X} {z : X} : OrdConnected (ordConnectedComponent O z) := inferInstance
    have hsub {e : X} (he : e ∈ L C ∪ K C) : e ∉ W :=
      hWE (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨C, hC, he⟩⟩)
    refine ordConnectedComponent_subset (x := p) ?_
    rcases le_total p w with h | h
    · obtain ⟨e, he, hpe⟩ := hL C p hpC
      have hwe : w ≤ e := by
        by_contra! hlt
        exact hsub (Or.inl he) (hconv.out hpW hw ⟨hpe, hlt.le⟩)
      exact hconv.out hpC (hLC C he) ⟨h, hwe⟩
    · obtain ⟨e, he, hpe⟩ := hK C p hpC
      have hwe : e ≤ w := by
        by_contra! hlt
        exact hsub (Or.inr he) (hconv.out hw hpW ⟨hlt.le, hpe⟩)
      exact hconv.out (hKC C he) hpC ⟨hwe, h⟩

end Order

end TopologyByExample.SuslinLine
