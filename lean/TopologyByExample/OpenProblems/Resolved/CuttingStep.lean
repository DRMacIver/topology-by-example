/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CuttingNear

/-!
# Cutting nearby compact sets

If a compact set is changed a little, then the result of the cut at a point splits into a lower part
and an upper part such that the lower part is close to the original result or lies in a given
neighbourhood of the point, should the point be the least element of the set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactSelection

namespace Tournament

variable {X : Type} [TopologicalSpace X] (T : Tournament X)

/-- A set is the union of a lower and an upper closed part, the lower one being nonempty and in
`𝒲` or contained in `U`. -/
def Splits (𝒲 : Set (Set X)) (U S : Set X) : Prop :=
  ∃ P Q, IsClosed P ∧ IsClosed Q ∧ P.Nonempty ∧ T.Before P Q ∧ S = P ∪ Q ∧ (P ∈ 𝒲 ∨ P ⊆ U)

variable {T}

theorem splits_of {𝒲 : Set (Set X)} {U S : Set X} (hS : IsClosed S) (hn : S.Nonempty)
    (h : S ∈ 𝒲 ∨ S ⊆ U) : T.Splits 𝒲 U S :=
  ⟨S, ∅, hS, isClosed_empty, hn, fun _ _ _ h ↦ h.elim, (union_empty S).symm, h⟩

/-- A split set remains split after a cut, provided the lower parts near the original set do. -/
theorem Splits.cut [T2Space X] {𝒲 𝒲₁ : Set (Set X)} {U S : Set X} {d : X} (hS : IsCompact S)
    (h : T.Splits 𝒲 U S)
    (h𝒲 : ∀ P ∈ 𝒲, IsCompact P → P.Nonempty → T.Splits 𝒲₁ U (T.cut P d)) :
    T.Splits 𝒲₁ U (T.cut S d) := by
  obtain ⟨P, Q, hP, hQ, hPn, hPQ, rfl, hW⟩ := h
  have hPc : IsCompact P := hS.of_isClosed_subset hP subset_union_left
  have hcut : T.cut (P ∪ Q) d = T.cut P d ∪ (T.cut (P ∪ Q) d ∩ Q) := by
    rw [← cut_union_inter hP hPn hPQ, ← inter_union_distrib_left]
    exact (inter_eq_left.mpr (cut_subset (hP.union hQ))).symm
  have hcl : IsClosed (T.cut (P ∪ Q) d ∩ Q) := (isCompact_cut hS).isClosed.inter hQ
  rcases hW with hW | hW
  · obtain ⟨P₁, Q₁, hP₁, hQ₁, hn, hb, he, h1⟩ := h𝒲 P hW hPc hPn
    refine ⟨P₁, Q₁ ∪ (T.cut (P ∪ Q) d ∩ Q), hP₁, hQ₁.union hcl, hn, ?_, ?_, h1⟩
    · rintro p hp q (hq | hq)
      · exact hb p hp q hq
      · exact hPQ p (cut_subset hP (he ▸ Or.inl hp : p ∈ T.cut P d)) q hq.2
    · rw [← union_assoc, ← he]
      exact hcut
  · exact ⟨_, _, (isCompact_cut hPc).isClosed, hcl, cut_nonempty hPn,
      hPQ.mono (cut_subset hP) inter_subset_right, hcut, Or.inr ((cut_subset hP).trans hW)⟩

/-- The two parts of a compact set in two open sets one of which is below the other are closed. -/
theorem isClosed_parts [T2Space X] {P A B : Set X} (hP : IsCompact P) (hA : IsOpen A)
    (hB : IsOpen B) (h : T.Before A B) (hPAB : P ⊆ A ∪ B) : IsClosed (P ∩ A) ∧ IsClosed (P ∩ B) ∧
      P = P ∩ A ∪ P ∩ B := by
  have h1 : P ∩ A = P \ B := by
    ext x
    exact and_congr_right fun hx ↦ ⟨fun h1 h2 ↦ h.disjoint.le_bot ⟨h1, h2⟩,
      fun h2 ↦ (hPAB hx).resolve_right h2⟩
  have h2 : P ∩ B = P \ A := by
    ext x
    exact and_congr_right fun hx ↦ ⟨fun h1 h2 ↦ h.disjoint.le_bot ⟨h2, h1⟩,
      fun h2 ↦ (hPAB hx).resolve_left h2⟩
  refine ⟨h1 ▸ (hP.diff hB).isClosed, h2 ▸ (hP.diff hA).isClosed, ?_⟩
  rw [← inter_union_distrib_left, inter_eq_left.mpr hPAB]

variable [T2Space X]

/-- The cut at a point outside the set. -/
theorem cut_near_of_notMem {S U : Set X} {d : X} (hS : IsCompact S) (hd : d ∉ S)
    {𝒲 : Set (Set X)} (h : 𝒲 ∈ near (T.cut S d)) :
    ∀ᶠ P in near S, IsCompact P → P.Nonempty → T.Splits 𝒲 U (T.cut P d) := by
  have hSd : S ⊆ T.lower d ∪ T.upper d := fun x hx ↦ mem_lower_or_upper_of_notMem hx hd
  have hev : ∀ᶠ P in near S, P ⊆ T.lower d ∪ T.upper d :=
    near_subset ((isOpen_lower d).union (isOpen_upper d)) hSd
  have hdP {P : Set X} (hP : P ⊆ T.lower d ∪ T.upper d) : d ∉ P := fun hc ↦
    (hP hc).elim (notMem_lower d) (notMem_upper d)
  by_cases hg : T.Good S d
  · rw [cut_of_good hd hg] at h
    have ht := tendsto_inter (isOpen_upper d) (isOpen_lower d) (disjoint_lower_upper d).symm
      (union_comm (T.lower d) (T.upper d) ▸ hSd)
    filter_upwards [good_near hS hd, hev, ht h] with P h1 h2 h3 hPc hPn
    refine splits_of (isCompact_cut hPc).isClosed (cut_nonempty hPn) (Or.inl ?_)
    rw [cut_of_good (hdP h2) (h1.mpr hg)]
    exact h3
  · rw [cut_of_not_good hd hg] at h
    have ht := tendsto_inter (isOpen_lower d) (isOpen_upper d) (disjoint_lower_upper d) hSd
    filter_upwards [good_near hS hd, hev, ht h] with P h1 h2 h3 hPc hPn
    refine splits_of (isCompact_cut hPc).isClosed (cut_nonempty hPn) (Or.inl ?_)
    rw [cut_of_not_good (hdP h2) (mt h1.mp hg)]
    exact h3

omit [T2Space X] in
theorem subset_three (S : Set X) (d : X) : S ⊆ T.lower d ∪ {d} ∪ T.upper d := fun x _ ↦ by
  by_cases h : x = d
  · exact Or.inl (Or.inr h)
  · exact (mem_lower_or_upper h).imp_left Or.inl

/-- Near a set that contains `d` and points below `d`, the lower part is kept. -/
theorem cut_eq_near {S : Set X} {d : X} (hS : IsCompact S) (hd : d ∈ S)
    (hl : (S ∩ T.lower d).Nonempty) :
    ∀ᶠ P in near S, IsCompact P → (P ∩ T.lower d).Nonempty ∧
      T.cut P d = closure (P ∩ T.lower d) := by
  obtain ⟨l₀, hl₀, hl₀d⟩ := hl
  obtain ⟨O, U₀, hO, hU₀, hlO, hdU₀, hOU⟩ := Before.exists_open (T := T) (A := {l₀}) (B := {d})
    (by rintro _ rfl _ rfl; exact hl₀d) isCompact_singleton isCompact_singleton
  have hC : IsCompact (S \ (T.lower d ∪ U₀)) := hS.diff ((isOpen_lower d).union hU₀)
  obtain ⟨U₁, W, hU₁, hW, hdU₁, hCW, hUW⟩ := Before.exists_open (T := T) (A := {d})
    (B := S \ (T.lower d ∪ U₀)) (by
      rintro _ rfl x hx
      refine (mem_lower_or_upper fun he ↦ hx.2 (Or.inr ?_)).resolve_left fun h ↦ hx.2 (Or.inl h)
      exact he ▸ hdU₀ rfl) isCompact_singleton hC
  filter_upwards [near_meets (hO.inter (isOpen_lower d)) ⟨l₀, hl₀, hlO rfl, hl₀d⟩,
    near_meets (hU₁.inter hU₀) ⟨d, hd, hdU₁ rfl, hdU₀ rfl⟩,
    near_subset (((isOpen_lower d).union hU₀).union hW) (fun x hx ↦ by
      by_cases h : x ∈ T.lower d ∪ U₀
      · exact Or.inl h
      · exact Or.inr (hCW ⟨hx, h⟩) : S ⊆ T.lower d ∪ U₀ ∪ W)]
    with P ⟨l, hlP, hlO, hld⟩ ⟨e, heP, heU₁, heU₀⟩ hPs hPc
  refine ⟨⟨l, hlP, hld⟩, ?_⟩
  by_cases hdP : d ∈ P
  · exact cut_of_mem hdP ⟨l, hlP, hld⟩
  have hlow {r} (hr : r ∈ T.lowest P d) : r ∉ U₀ ∧ r ∈ W := by
    have h1 : r ∉ U₀ := fun h ↦ T.asymm (hOU l hlO r h) (hr.2 l ⟨hlP, hld⟩)
    refine ⟨h1, (hPs hr.1.1).resolve_left fun h ↦ h.elim (fun h ↦ ?_) h1⟩
    exact (disjoint_lower_upper d).le_bot ⟨h, hr.1.2⟩
  have hng : ¬T.Good P d := by
    rintro ⟨⟨r, hr⟩, hg⟩
    rcases mem_lower_or_upper_of_notMem (T := T) heP hdP with he | he
    · exact T.asymm (hr.2 e ⟨heP, he⟩) (hUW e heU₁ r (hlow hr).2)
    · rcases hg e ⟨heP, he⟩ with h | ⟨r', hr', hre⟩
      · exact (hlow h).1 heU₀
      · exact T.asymm hre (hUW e heU₁ r' (hlow hr').2)
  rw [cut_of_not_good hdP hng]
  exact (isCompact_lower hPc hdP).isClosed.closure_eq.symm

/-- The cut at a point of the set with points below it. -/
theorem cut_near_of_mem {S U : Set X} {d : X} (hS : IsCompact S) (hd : d ∈ S)
    (hl : (S ∩ T.lower d).Nonempty) {𝒲 : Set (Set X)} (h : 𝒲 ∈ near (T.cut S d)) :
    ∀ᶠ P in near S, IsCompact P → P.Nonempty → T.Splits 𝒲 U (T.cut P d) := by
  rw [cut_of_mem hd hl] at h
  have hcl {P : Set X} (hP : IsCompact P) : closure (P ∩ T.lower d) ⊆ P :=
    closure_minimal inter_subset_left hP.isClosed
  let F : Filter (Set X) := near S ⊓ 𝓟 {P | IsCompact P}
  have hF {p : Set X → Prop} (hp : ∀ᶠ P in near S, p P) : ∀ᶠ P in F, p P :=
    hp.filter_mono inf_le_left
  have hFc : ∀ᶠ P in F, IsCompact P := mem_inf_of_right (mem_principal_self _)
  suffices hs : ∀ᶠ P in F, P.Nonempty → T.Splits 𝒲 U (T.cut P d) by
    filter_upwards [eventually_inf_principal.mp hs] with P hP hPc hPn
    exact hP hPc hPn
  by_cases hdT : d ∈ closure (S ∩ T.lower d)
  · have ht : Tendsto (fun P ↦ closure (P ∩ T.lower d)) F
        (near (closure (S ∩ T.lower d))) := by
      refine tendsto_near (fun O hO hsub ↦ ?_) fun O hO ⟨x, hx, hxO⟩ ↦ ?_
      · filter_upwards [hFc, hF (near_subset (hO.union (isOpen_upper d)) (fun x hx ↦ by
          rcases subset_three (T := T) S d hx with (h | h) | h
          · exact Or.inl (hsub (subset_closure ⟨hx, h⟩))
          · exact Or.inl (h ▸ hsub hdT)
          · exact Or.inr h : S ⊆ O ∪ T.upper d))] with P hPc hP x hx
        rcases closure_lower_subset P d hx with hxl | hxd
        · exact (hP (hcl hPc hx)).resolve_right fun h ↦
            (disjoint_lower_upper d).le_bot ⟨hxl, h⟩
        · exact hxd ▸ hsub hdT
      · obtain ⟨y, hyO, hy⟩ := mem_closure_iff.mp hx O hO hxO
        filter_upwards [hF (near_meets ((isOpen_lower d).inter hO) ⟨y, hy.1, hy.2, hyO⟩)]
          with P ⟨z, hz, hzl, hzO⟩
        exact ⟨z, subset_closure ⟨hz, hzl⟩, hzO⟩
    filter_upwards [hFc, hF (cut_eq_near hS hd hl), ht h] with P hPc h1 h2 hPn
    refine splits_of (isCompact_cut hPc).isClosed (cut_nonempty hPn) (Or.inl ?_)
    rw [(h1 hPc).2]
    exact h2
  · have hTl : closure (S ∩ T.lower d) ⊆ T.lower d := fun x hx ↦
      (closure_lower_subset S d hx).resolve_right fun hxd ↦ hdT (hxd ▸ hx)
    have hTc : IsCompact (closure (S ∩ T.lower d)) :=
      hS.of_isClosed_subset isClosed_closure (hcl hS)
    obtain ⟨A, B, hA, hB, hTA, hdB, hAB⟩ := Before.exists_open (T := T)
      (A := closure (S ∩ T.lower d)) (B := {d}) (by rintro x hx _ rfl; exact hTl hx) hTc
      isCompact_singleton
    have hdA : d ∉ A := fun h ↦ hAB.disjoint.le_bot ⟨h, hdB rfl⟩
    have hcov {O : Set X} (hsub : closure (S ∩ T.lower d) ⊆ O) :
        S ⊆ A ∩ O ∪ B ∪ T.upper d := fun x hx ↦ by
      rcases subset_three (T := T) S d hx with (h | h) | h
      · exact Or.inl (Or.inl ⟨hTA (subset_closure ⟨hx, h⟩), hsub (subset_closure ⟨hx, h⟩)⟩)
      · exact Or.inl (Or.inr (h ▸ hdB rfl))
      · exact Or.inr h
    have hsub₂ {O P : Set X} (hPc : IsCompact P) (hP : P ⊆ A ∩ O ∪ B ∪ T.upper d) :
        closure (P ∩ T.lower d) ⊆ A ∩ O ∪ B := fun x hx ↦ by
      rcases closure_lower_subset P d hx with hxl | hxd
      · exact (hP (hcl hPc hx)).resolve_right fun h ↦ (disjoint_lower_upper d).le_bot ⟨hxl, h⟩
      · exact Or.inr (hxd ▸ hdB rfl)
    have ht : Tendsto (fun P ↦ closure (P ∩ T.lower d) ∩ A) F
        (near (closure (S ∩ T.lower d))) := by
      refine tendsto_near (fun O hO hsub ↦ ?_) fun O hO ⟨x, hx, hxO⟩ ↦ ?_
      · filter_upwards [hFc, hF (near_subset (((hA.inter hO).union hB).union (isOpen_upper d))
          (hcov hsub))] with P hPc hP x hx
        exact ((hsub₂ hPc hP hx.1).resolve_right fun h ↦
          hAB.disjoint.le_bot ⟨hx.2, h⟩).2
      · obtain ⟨y, hyO, hy⟩ := mem_closure_iff.mp hx O hO hxO
        filter_upwards [hF (near_meets ((isOpen_lower d).inter (hO.inter hA))
          ⟨y, hy.1, hy.2, hyO, hTA (subset_closure hy)⟩)] with P ⟨z, hz, hzl, hzO, hzA⟩
        exact ⟨z, ⟨subset_closure ⟨hz, hzl⟩, hzA⟩, hzO⟩
    filter_upwards [hFc, hF (cut_eq_near hS hd hl), ht h,
      hF (near_subset (((hA.inter isOpen_univ).union hB).union (isOpen_upper d))
        (hcov (subset_univ _))),
      ht (near_meets (S := closure (S ∩ T.lower d)) isOpen_univ
        (by simpa using hl.closure))] with P hPc h1 h2 h3 h4 hPn
    rw [(h1 hPc).2]
    have hcs : closure (P ∩ T.lower d) ⊆ A ∪ B := by
      simpa using hsub₂ hPc h3
    obtain ⟨h5, h6, h7⟩ := isClosed_parts
      (hPc.of_isClosed_subset isClosed_closure (hcl hPc)) hA hB hAB hcs
    have h8 : (closure (P ∩ T.lower d) ∩ A).Nonempty := by
      simpa using (show ((closure (P ∩ T.lower d) ∩ A) ∩ univ).Nonempty from h4)
    exact ⟨_, _, h5, h6, h8, hAB.mono inter_subset_right inter_subset_right, h7, Or.inl h2⟩

/-- The cut at the least point of the set. -/
theorem cut_near_of_least {S U : Set X} {d : X} (hS : IsCompact S) (hd : d ∈ S)
    (hl : ¬(S ∩ T.lower d).Nonempty) (hU : IsOpen U) (hdU : d ∈ U)
    {𝒲 : Set (Set X)} (h : 𝒲 ∈ near (T.cut S d)) :
    ∀ᶠ P in near S, IsCompact P → P.Nonempty → T.Splits 𝒲 U (T.cut P d) := by
  rw [cut_of_least hd hl] at h
  have hSd {x} (hx : x ∈ S) : x = d ∨ x ∈ T.upper d := by
    rcases subset_three (T := T) S d hx with (h | h) | h
    · exact (hl ⟨x, hx, h⟩).elim
    · exact Or.inl h
    · exact Or.inr h
  by_cases hi : d ∈ closure (S ∩ T.upper d)
  · have ht : Tendsto (· ∩ T.upper d) (near S) (near S) := by
      refine tendsto_near (fun O hO hsub ↦ ?_) fun O hO ⟨x, hx, hxO⟩ ↦ ?_
      · filter_upwards [near_subset hO hsub] with P hP
        exact inter_subset_left.trans hP
      · obtain ⟨y, hy, hyu, hyO⟩ : ∃ y ∈ S, y ∈ T.upper d ∧ y ∈ O := by
          rcases hSd hx with rfl | hxu
          · obtain ⟨y, hyO, hy⟩ := mem_closure_iff.mp hi O hO hxO
            exact ⟨y, hy.1, hy.2, hyO⟩
          · exact ⟨x, hx, hxu, hxO⟩
        filter_upwards [near_meets ((isOpen_upper d).inter hO) ⟨y, hy, hyu, hyO⟩]
          with P ⟨z, hz, hzu, hzO⟩
        exact ⟨z, ⟨hz, hzu⟩, hzO⟩
    filter_upwards [h, ht h, near_subset (hU.union (isOpen_upper d)) (fun x hx ↦
      (hSd hx).imp_left fun h : x = d ↦ h ▸ hdU : S ⊆ U ∪ T.upper d)] with P h1 h2 h3 hPc hPn
    refine splits_of (isCompact_cut hPc).isClosed (cut_nonempty hPn) ?_
    have h4 : P ∩ T.lower d ⊆ U := fun x hx ↦ (h3 hx.1).resolve_right fun h ↦
      (disjoint_lower_upper d).le_bot ⟨hx.2, h⟩
    by_cases hdP : d ∈ P
    · by_cases hPl : (P ∩ T.lower d).Nonempty
      · rw [cut_of_mem hdP hPl]
        refine Or.inr fun x hx ↦ ?_
        have hxP : x ∈ P := closure_minimal inter_subset_left hPc.isClosed hx
        rcases closure_lower_subset P d hx with hxl | hxd
        · exact h4 ⟨hxP, hxl⟩
        · exact hxd ▸ hdU
      · rw [cut_of_least hdP hPl]
        exact Or.inl h1
    · by_cases hg : T.Good P d
      · rw [cut_of_good hdP hg]
        exact Or.inl h2
      · rw [cut_of_not_good hdP hg]
        exact Or.inr h4
  · have hcl : closure (S ∩ T.upper d) ⊆ T.upper d := fun x hx ↦ by
      have hxS : x ∈ S := closure_minimal inter_subset_left hS.isClosed hx
      exact (hSd hxS).resolve_left fun h ↦ hi (h ▸ hx)
    obtain ⟨A, B, hA, hB, hdA, hTB, hAB⟩ := Before.exists_open (T := T) (A := {d})
      (B := closure (S ∩ T.upper d)) (by rintro _ rfl x hx; exact hcl hx) isCompact_singleton
      (hS.of_isClosed_subset isClosed_closure
        (closure_minimal inter_subset_left hS.isClosed))
    filter_upwards [near_meets (hA.inter hU) ⟨d, hd, hdA rfl, hdU⟩,
      near_subset ((hA.inter hU).union hB) (fun x hx ↦ (hSd hx).imp
        (fun h : x = d ↦ h ▸ ⟨hdA rfl, hdU⟩) fun h ↦ hTB (subset_closure ⟨hx, h⟩) :
          S ⊆ A ∩ U ∪ B)] with P h1 h2 hPc hPn
    have hb : T.Before (A ∩ U) B := hAB.mono inter_subset_left subset_rfl
    obtain ⟨h3, h4, h5⟩ := isClosed_parts hPc (hA.inter hU) hB hb h2
    refine Splits.cut (𝒲 := ∅) hPc ⟨_, _, h3, h4, h1, hb.mono inter_subset_right
      inter_subset_right, h5, Or.inr (inter_subset_right.trans inter_subset_right)⟩ ?_
    exact fun _ h ↦ h.elim

/-- Cutting a compact set close to a given one. -/
theorem cut_near {S U : Set X} {d : X} (hS : IsCompact S) (hU : IsOpen U)
    (hdU : d ∈ S → ¬(S ∩ T.lower d).Nonempty → d ∈ U) {𝒲 : Set (Set X)}
    (h : 𝒲 ∈ near (T.cut S d)) :
    ∀ᶠ P in near S, IsCompact P → P.Nonempty → T.Splits 𝒲 U (T.cut P d) := by
  by_cases hd : d ∈ S
  · by_cases hl : (S ∩ T.lower d).Nonempty
    · exact cut_near_of_mem hS hd hl h
    · exact cut_near_of_least hS hd hl hU (hdU hd hl) h
  · exact cut_near_of_notMem hS hd h

end Tournament

end TopologyByExample.OpenProblems.Resolved.CompactSelection
