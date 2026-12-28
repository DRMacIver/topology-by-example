/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ExtentFrames
import Mathlib.Tactic

/-!
# One more dense set, for sets with more points than the bound on the extent

Let `κ` be a regular cardinal and `Q` a nonempty set of `λ > κ` points in a regular `T₁` space, such
that every subset with `κ` points has an accumulation point in `Q` and every nonempty relatively
open part of `Q` has `λ` points. If all subsets of `Q` in the class of `κ` have `n` disjoint dense
subsets, and those with fewer than `λ` points have infinitely many, then some nonempty subset of `Q`
has `n + 1` disjoint dense subsets.

## References

* I. Juhász, L. Soukup, Z. Szentmiklóssy, *Regular spaces of small extent are ω-resolvable*,
  Fund. Math. 228 (2015), 27–46, Theorem 3.1, Case 2.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Cardinal Filter Topology Order

namespace TopologyByExample.OpenProblems.Resolved.ExtentResolvability

variable {X : Type} [TopologicalSpace X] [T3Space X] {κ l : Cardinal.{0}}

/-- A set of small extent that is covered by disjoint relatively open sets with fewer than `κ`
points has fewer than `κ` points in any closed set covered by them. -/
theorem mk_lt_of_disjoint_open (hκ : κ.IsRegular) {Z C : Set X} (hZ : ExtentLE κ Z)
    (hC : IsClosed C) {S : Set (Set X)} (hS : ∀ B ∈ S, ∃ G, IsOpen G ∧ B = G ∩ Z ∧ #B < κ)
    (hd : ∀ B ∈ S, ∀ B' ∈ S, (B ∩ B').Nonempty → B = B') (hCS : C ∩ Z ⊆ ⋃₀ S) :
    #(C ∩ Z : Set X) < κ := by
  let S' : Set (Set X) := {B ∈ S | (B ∩ C).Nonempty}
  have hp : ∀ B : S', ∃ x, x ∈ B.val ∩ C := fun B ↦ B.property.2
  choose p hp using hp
  have hpi : Injective p := fun B B' h ↦ Subtype.ext
    (hd _ B.property.1 _ B'.property.1 ⟨p B, (hp B).1, by rw [h]; exact (hp B').1⟩)
  have hSZ : ∀ B ∈ S, B ⊆ Z := fun B hB ↦ by
    obtain ⟨G, _, h, _⟩ := hS B hB
    rw [h]
    exact inter_subset_right
  have hS' : #S' < κ := by
    by_contra! hle
    obtain ⟨x, hx⟩ := hZ (range p) (range_subset_iff.mpr fun B ↦ hSZ _ B.property.1 (hp B).1)
      (by rwa [mk_range_eq p hpi])
    have hxC : x ∈ C := closure_minimal (range_subset_iff.mpr fun B ↦ (hp B).2) hC
      (acc_subset_closure Z _ hx)
    obtain ⟨B, hB, hxB⟩ := hCS ⟨hxC, hx.1⟩
    obtain ⟨G, hG, hBG, _⟩ := hS B hB
    have h := acc_inter_open hG hx (by rw [hBG] at hxB; exact hxB.1)
    have hs : (G ∩ range p).Subsingleton := by
      have key : ∀ B' : S', p B' ∈ G → B'.val = B := fun B' hB' ↦
        hd _ B'.property.1 _ hB ⟨p B', (hp B').1, by
          rw [hBG]
          exact ⟨hB', hSZ _ B'.property.1 (hp B').1⟩⟩
      rintro _ ⟨hy, B₁, rfl⟩ _ ⟨hz, B₂, rfl⟩
      exact congrArg p (Subtype.ext ((key B₁ hy).trans (key B₂ hz).symm))
    rw [acc_eq_empty_of_subsingleton hs] at h
    exact h
  refine (mk_le_mk_of_subset ?_).trans_lt
    ((card_biUnion_lt_iff_forall_of_isRegular hκ hS' (t := fun B _ ↦ B)).mpr fun B hB ↦ ?_)
  · intro x hx
    obtain ⟨B, hB, hxB⟩ := hCS hx
    exact mem_biUnion (show B ∈ S' from ⟨hB, x, hxB, hx.1⟩) hxB
  · obtain ⟨_, _, _, h⟩ := hS B hB.1
    exact h

/-- One more dense set, when the set has more points than the bound on the extent. -/
theorem exists_res_succ_of_lt (hκ : κ.IsRegular) (hκl : κ < l) {Q : Set X} (hQ : #Q ≤ l)
    (hne : Q.Nonempty) (hL : ExtentLE κ Q) (hd : Dispersed l Q)
    (IH : ∀ A ⊆ Q, #A < l → Large κ A → Res ℕ A) (n : ℕ)
    (hn : ∀ A ⊆ Q, Large κ A → Res (Fin n) A) : ∃ B ⊆ Q, B.Nonempty ∧ Res (Fin (n + 1)) B := by
  classical
  by_contra! hno
  have hno' : ∀ B ⊆ Q, B.Nonempty → ¬ Res ℕ B := fun B hB hB' h ↦ hno B hB hB' (h.fin_of_nat _)
  have hl : ℵ₀ ≤ l := hκ.aleph0_le.trans hκl.le
  obtain ⟨V, T, D, ρ, hV, hVQ, hVT, hTV, hTQ, hTc, hDT, hTD, ha, hb, hc⟩ :=
    exists_frame (isRegular_succ hκ.aleph0_le) (succ_le_of_lt hκl) hQ hne hno'
  have hTL : ExtentLE κ T := hL.of_closed hTQ hTc
  have hTd : Dispersed l T := hd.of_regular hV hVT hTV
  have hTne : T.Nonempty := hVQ.mono hVT
  -- few ranks occur in the dense set
  let s := ρ '' D
  have hs : #s < κ := by
    by_contra! hle
    obtain ⟨E, hED, hE⟩ := (surjOn_image ρ D).exists_bijOn_subset
    have hEκ : κ ≤ #E := hle.trans
      ((mk_le_mk_of_subset hE.image_eq.ge).trans mk_image_le)
    obtain ⟨E', hE'E, hE'⟩ := le_mk_iff_exists_subset.mp hEκ
    have h1 := acc_eq_empty_of_injOn hDT hb hc (hE'E.trans hED) (hE.injOn.mono hE'E)
      (by rw [hE']; exact lt_succ κ)
    have h2 := hTL E' ((hE'E.trans hED).trans hDT) hE'.ge
    rw [h1] at h2
    exact h2.ne_empty rfl
  -- the pieces
  let Z := fun i ↦ {x ∈ T | ρ x = i ∧ x ∈ closure {z ∈ D | ρ z ≤ i}}
  have hZT : ∀ i, Z i ⊆ T := fun i x hx ↦ hx.1
  have hZc : ∀ i, ∀ E ⊆ Z i, #E ≤ κ → ∀ x ∈ T, x ∈ closure E → x ∈ Z i := by
    intro i E hE hEκ x hx hxE
    have hxi : x ∈ closure {z ∈ D | ρ z ≤ i} :=
      closure_minimal (fun y hy ↦ (hE hy).2.2) isClosed_closure hxE
    refine ⟨hx, le_antisymm ?_ ?_, hxi⟩
    · by_contra! hlt
      refine hc x hx (closure_mono ?_ hxi)
      rintro z ⟨hz, hz'⟩
      exact ⟨hz, hz'.trans_lt hlt⟩
    · by_contra! hlt
      exact hb x hx E (hE.trans (hZT i)) (lt_succ_iff.mpr hEκ)
        (fun y hy ↦ hlt.trans_eq (hE hy).2.1.symm) hxE
  have hZL : ∀ i, ExtentLE κ (Z i) := by
    intro i A hA hAκ
    obtain ⟨E, hEA, hE⟩ := le_mk_iff_exists_subset.mp hAκ
    obtain ⟨x, hx⟩ := hTL E (hEA.trans (hA.trans (hZT i))) hE.ge
    exact ⟨x, hZc i E (hEA.trans hA) hE.le x hx.1 (acc_subset_closure T E hx),
      hx.2.mono (principal_mono.mpr hEA)⟩
  have hZl : ∀ i, #(Z i) < l := fun i ↦ by
    refine (mk_le_mk_of_subset ?_).trans_lt (ha i)
    exact fun x hx ↦ ⟨hTQ hx.1, hx.2.1.le⟩
  let W := ⋃ i ∈ s, Z i
  have hWT : W ⊆ T := iUnion₂_subset fun i _ ↦ hZT i
  have hDW : D ⊆ W := fun x hx ↦ mem_biUnion (mem_image_of_mem ρ hx)
    ⟨hDT hx, rfl, subset_closure ⟨hx, le_rfl⟩⟩
  -- sets with at most `κ` points are nowhere dense
  have hnd : ∀ H ⊆ W, #H ≤ κ → ∀ G, IsOpen G → (G ∩ T).Nonempty → ¬ G ∩ T ⊆ closure H := by
    rintro H hH hHκ G hG ⟨x, hxG, hxT⟩ hGH
    let H₁ := {z ∈ H | ρ z < ρ x}
    let H₂ := {z ∈ H | ρ x < ρ z}
    have hHT := hH.trans hWT
    have h₁ : x ∉ closure H₁ := fun h ↦ by
      refine hc x hxT (closure_minimal ?_ isClosed_closure h)
      rintro z ⟨hz, hzx⟩
      obtain ⟨i, _, hzi⟩ := mem_iUnion₂.mp (hH hz)
      refine closure_mono ?_ hzi.2.2
      rintro y ⟨hy, hyi⟩
      exact ⟨hy, hyi.trans_lt (hzi.2.1.symm.trans_lt hzx)⟩
    have h₂ : x ∉ closure H₂ := hb x hxT H₂ ((sep_subset _ _).trans hHT)
      ((mk_le_mk_of_subset (sep_subset _ _)).trans_lt (lt_succ_iff.mpr hHκ))
      (by rintro z ⟨_, hz⟩; exact hz)
    let G' := G ∩ ((closure H₁)ᶜ ∩ (closure H₂)ᶜ)
    have hG' : IsOpen G' := hG.inter (isClosed_closure.isOpen_compl.inter
      isClosed_closure.isOpen_compl)
    have hsub : G' ∩ T ⊆ {y ∈ Q | ρ y ≤ ρ x} := by
      rintro y ⟨⟨hyG, hy₁, hy₂⟩, hyT⟩
      refine ⟨hTQ hyT, ?_⟩
      have hyH := hGH ⟨hyG, hyT⟩
      have hcov : H ⊆ H₁ ∪ (H₂ ∪ {z ∈ H | ρ z = ρ x}) := fun z hz ↦ by
        rcases lt_trichotomy (ρ z) (ρ x) with h | h | h
        exacts [Or.inl ⟨hz, h⟩, Or.inr (Or.inr ⟨hz, h⟩), Or.inr (Or.inl ⟨hz, h⟩)]
      have h := closure_mono hcov hyH
      rw [closure_union, closure_union] at h
      have h' := (h.resolve_left hy₁).resolve_left hy₂
      refine (hZc (ρ x) {z ∈ H | ρ z = ρ x} ?_
        ((mk_le_mk_of_subset (sep_subset _ _)).trans hHκ) y hyT h').2.1.le
      rintro z ⟨hz, hzx⟩
      obtain ⟨i, _, hzi⟩ := mem_iUnion₂.mp (hH hz)
      obtain rfl : i = ρ x := hzi.2.1.symm.trans hzx
      exact hzi
    exact ((hTd G' hG' ⟨x, ⟨hxG, h₁, h₂⟩, hxT⟩).trans (mk_le_mk_of_subset hsub)).not_gt (ha _)
  -- the pieces have small open parts everywhere
  have hsm : ∀ i, ∀ G, IsOpen G → (G ∩ Z i).Nonempty →
      ∃ G' ⊆ G, IsOpen G' ∧ (G' ∩ Z i).Nonempty ∧ #(G' ∩ Z i : Set X) < κ := by
    rintro i G hG ⟨x, hxG, hxZ⟩
    by_contra! hno₁
    obtain ⟨G₀, hG₀, hxG₀, hGG₀⟩ := exists_open_closure_subset hG hxG
    refine hno' (closure (G₀ ∩ Z i) ∩ Z i) (inter_subset_right.trans ((hZT i).trans hTQ))
      ⟨x, subset_closure ⟨hxG₀, hxZ⟩, hxZ⟩ (IH _ (inter_subset_right.trans ((hZT i).trans hTQ))
        ((mk_le_mk_of_subset inter_subset_right).trans_lt (hZl i)) ⟨?_, ?_⟩)
    · exact (hZL i).of_closed inter_subset_right fun y hy hyc ↦
        ⟨closure_minimal inter_subset_left isClosed_closure hyc, hy⟩
    · rintro U hU ⟨y, hyU, hyc, hyZ⟩
      obtain ⟨z, hzU, hzG, hzZ⟩ := mem_closure_iff.mp hyc U hU hyU
      refine (hno₁ (U ∩ G₀) (inter_subset_right.trans (subset_closure.trans hGG₀))
        (hU.inter hG₀) ⟨z, ⟨hzU, hzG⟩, hzZ⟩).trans (mk_le_mk_of_subset ?_)
      exact fun w hw ↦ ⟨hw.1.1, subset_closure ⟨hw.1.2, hw.2⟩, hw.2⟩
  have hS := fun i ↦ exists_maximal_family fun B : Set X ↦
    ∃ G, IsOpen G ∧ B = G ∩ Z i ∧ #B < κ
  choose S hSP hSd hSm using hS
  let E := ⋃ i ∈ s, ⋃₀ S i
  let F := ⋃ i ∈ s, Z i \ ⋃₀ S i
  have hSZ : ∀ i, ⋃₀ S i ⊆ Z i := fun i ↦ sUnion_subset fun B hB ↦ by
    obtain ⟨G, _, h, _⟩ := hSP i B hB
    rw [h]
    exact inter_subset_right
  have hFW : F ⊆ W := iUnion₂_mono fun i _ ↦ sdiff_subset
  have hTW : T ⊆ closure W := hTD.trans (closure_mono hDW)
  have hTE : T ⊆ closure E := by
    refine hTW.trans (closure_minimal (iUnion₂_subset fun i hi x hx ↦ ?_) isClosed_closure)
    rw [mem_closure_iff]
    intro U hU hxU
    obtain ⟨G', hG'U, hG', hG'Z, hlt⟩ := hsm i U hU ⟨x, hxU, hx⟩
    obtain ⟨B, hB, y, hyG, hyB⟩ := hSm i _ ⟨G', hG', rfl, hlt⟩ hG'Z
    exact ⟨y, hG'U hyG.1, mem_biUnion hi ⟨B, hB, hyB⟩⟩
  have hTF : T ⊆ closure F := by
    intro x hxT
    rw [mem_closure_iff]
    intro U hU hxU
    by_contra hUF
    obtain ⟨V₀, hV₀, hxV₀, hVU₀⟩ := exists_open_closure_subset hU hxU
    have hsmall : #(closure V₀ ∩ W : Set X) < κ := by
      rw [inter_iUnion₂]
      refine (card_biUnion_lt_iff_forall_of_isRegular hκ hs).mpr fun i hi ↦ ?_
      refine mk_lt_of_disjoint_open hκ (hZL i) isClosed_closure (hSP i) (hSd i) fun y hy ↦ ?_
      by_contra hyS
      exact hUF ⟨y, hVU₀ hy.1, mem_biUnion hi ⟨hy.2, hyS⟩⟩
    refine hnd (V₀ ∩ W) inter_subset_right ((mk_le_mk_of_subset
      (inter_subset_inter_left _ subset_closure)).trans hsmall.le) V₀ hV₀ ⟨x, hxV₀, hxT⟩
      (inter_subset_closure_inter hV₀ hTW)
  have hFL : Large κ F := by
    refine ⟨ExtentLE.biUnion hκ hs fun i _ ↦ (hZL i).of_closed sdiff_subset fun x hx hxc ↦
      ⟨hx, fun ⟨B, hB, hxB⟩ ↦ ?_⟩, ?_⟩
    · obtain ⟨G, hG, hBG, _⟩ := hSP i B hB
      obtain ⟨y, hyG, hyZ, hyS⟩ := mem_closure_iff.mp hxc G hG (by rw [hBG] at hxB; exact hxB.1)
      exact hyS ⟨B, hB, by rw [hBG]; exact ⟨hyG, hyZ⟩⟩
    · rintro G hG ⟨x, hxG, hxF⟩
      by_contra! hlt
      exact hnd (G ∩ F) (inter_subset_right.trans hFW) hlt.le G hG ⟨x, hxG, hWT (hFW hxF)⟩
        (inter_subset_closure_inter hG hTF)
  refine hno T hTQ hTne ((hn F (hFW.trans (hWT.trans hTQ)) hFL).succ (B := E) ?_ (hFW.trans hWT)
    (iUnion₂_subset fun i _ ↦ (hSZ i).trans (hZT i)) hTF hTE)
  rw [disjoint_left]
  intro x hxF hxE
  obtain ⟨i, _, hxi, hxS⟩ := mem_iUnion₂.mp hxF
  obtain ⟨j, _, hxj⟩ := mem_iUnion₂.mp hxE
  obtain rfl : i = j := hxi.2.1.symm.trans (hSZ j hxj).2.1
  exact hxS hxj

end TopologyByExample.OpenProblems.Resolved.ExtentResolvability
