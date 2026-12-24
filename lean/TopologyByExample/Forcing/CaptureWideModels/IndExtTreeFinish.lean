/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeClose

/-!
# Generic-filter identification and `IndGenAt` for Case 1 Souslin-tree (`S`) steps

Proves the filter-coupling identities for a Case 1 Souslin-tree (`S`)
successor step `δ → insert δ δ` of `RemapStageData.push_tree_remap`:

1. `elem_generic_inter`: for any ccc forcing `P` with `P.P, P.le ∈ N`, the
   intersection `G ∩ N` of a full `s.middle`-generic filter `G` with `N` is
   `N`-generic.
2. `elem_generic_eq_of_subset`: two `N`-generic filters on `P` with
   `F₁ ⊆ F₂` are equal.
3. `G₀'_elem_eq_couple`: identifies `G₀' ∩ N` with
   `coupleTreeFilter S S' X 0 N (G₀ ∩ N) (treeBranchNodes Ω π K)`.
4. `indGenAt_tree_step`: preserves `IndGenAt` with `V₀' = V₀`.
5. `elem_generic_eq_couple_of_extends`: identifies any `N`-generic `G_x'` on
   `(S'.iters n).poset` extending `G₀' ∩ N` with
   `coupleTreeFilter S S' X n N (G_x' ∩ P_n) (treeBranchNodes Ω π K)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBranch
open CreatureQSet TagPartition ZFFormula CaptureGuides

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. General `IsElemGeneric` helpers -/

set_option linter.longDeclaration false in
/-- Intersecting a full `M`-generic filter `G` on a ccc poset `P` with a
countable elementary submodel `N ≺ H(θ)^M` yields an `N`-generic filter. -/
theorem elem_generic_inter {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {N θ : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hccc : HasCCC M.carrier P)
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N) (h1N : P.one ∈ N)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    IsElemGeneric P N { p | p ∈ G ∧ p ∈ N } := by
  have hωθ : ZFSet.omega.{u} ∈ θ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ heredCardLtIn M.carrier θ } :=
    fun _ _ hu hv ↦ hH _ hu hv
  refine ⟨fun p hp ↦ ⟨hG.subset hp.1, hp.2⟩, ⟨hG.one_mem, h1N⟩,
    fun hp hqP hqN hle ↦ ⟨hG.upward hp.1 hqP hle, hqN⟩, ?_, ?_⟩
  · rintro p q ⟨hpG, hpN⟩ ⟨hqG, hqN⟩
    obtain ⟨w, hwG, hwp, hwq⟩ := hG.directed hpG hqG
    let D := ZFSet.sep (fun r ↦ P.Le r p ∧ P.Le r q) P.P
    have hD_m : D ∈ M.carrier := by
      have _ := TransitiveModel.trans (heredCardLtIn_mem hθM) (hEl.1 hpN)
      have _ := TransitiveModel.trans (heredCardLtIn_mem hθM) (hEl.1 hqN)
      have hleP := CapturePatterns.le_def P
      exact sep_mem_of_definable (by zfdef [hleP]) P.P_mem
    have hDN : D ∈ N := by
      let φ : ZFFormula :=
        .and (.ex (.and (isPair 1 3 0) (.mem 0 2)))
             (.ex (.and (isPair 1 4 0) (.mem 0 2)))
      have hDH : D ∈ heredCardLtIn M.carrier θ :=
        subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hD_m (hEl.1 hPN) ZFSet.sep_subset
      refine elemSubmodel_sep_mem hEl hH (φ := φ)
        (ρ := envCons P.le (envCons p (fun _ ↦ q)))
        (fun i ↦ by rcases i with _ | _ | _ <;> assumption)
        hPN hDH ZFSet.sep_subset fun r hrP ↦ ?_
      rw [ZFSet.mem_sep]
      simp only [φ, realize_and, realize_ex, realize_mem, envCons_zero, envCons_succ]
      constructor
      · rintro ⟨_, h1, h2⟩
        exact ⟨⟨ZFSet.pair r p, hH _ (hEl.1 hLeN) h1,
            (realize_isPair hT (x := 1) (y := 3) (p := 0)
              (ρ := envCons (ZFSet.pair r p) (envCons r (envCons P.le (envCons p (fun _ ↦ q)))))
              (hH _ (hEl.1 hLeN) h1)).mpr rfl, h1⟩,
          ⟨ZFSet.pair r q, hH _ (hEl.1 hLeN) h2,
            (realize_isPair hT (x := 1) (y := 4) (p := 0)
              (ρ := envCons (ZFSet.pair r q) (envCons r (envCons P.le (envCons p (fun _ ↦ q)))))
              (hH _ (hEl.1 hLeN) h2)).mpr rfl, h2⟩⟩
      · rintro ⟨⟨z1, hz1, hp1, hm1⟩, ⟨z2, hz2, hp2, hm2⟩⟩
        have e1 : z1 = ZFSet.pair r p := by
          simpa only [envCons_zero, envCons_succ] using
            (realize_isPair hT (x := 1) (y := 3) (p := 0) hz1).mp hp1
        have e2 : z2 = ZFSet.pair r q := by
          simpa only [envCons_zero, envCons_succ] using
            (realize_isPair hT (x := 1) (y := 4) (p := 0) hz2).mp hp2
        exact ⟨hrP, by change ZFSet.pair r p ∈ P.le; rwa [← e1],
          by change ZFSet.pair r q ∈ P.le; rwa [← e2]⟩
    let E := ZFSet.sep (fun r ↦ P.Le r p ∧ P.Le r q ∨ (¬ P.Compat r p ∨ ¬ P.Compat r q)) P.P
    have hE_m : E ∈ M.carrier := by
      have _ : p ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hpN)).1
      have _ : q ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hqN)).1
      have _ := P.P_mem
      have hleP := CapturePatterns.le_def P
      have hcp : Definable2 M.carrier P.Compat := by
        unfold ForcingPoset.Compat; zfdef [hleP]
      have hE_def : Definable1 M.carrier fun r ↦
          P.Le r p ∧ P.Le r q ∨ (¬ P.Compat r p ∨ ¬ P.Compat r q) := by
        zfdef [hleP, hcp]
      exact sep_mem_of_definable hE_def P.P_mem
    have hEN : E ∈ N := by
      have hEH : E ∈ heredCardLtIn M.carrier θ :=
        subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hE_m (hEl.1 hPN) ZFSet.sep_subset
      let φc (v : ℕ) : ZFFormula :=
        .ex (.and (.mem 0 5)
          (.and (.ex (.and (isPair 1 2 0) (.mem 0 3)))
                (.ex (.and (isPair 1 v 0) (.mem 0 3)))))
      let φ : ZFFormula :=
        .or (.and (.ex (.and (isPair 1 3 0) (.mem 0 2)))
                  (.ex (.and (isPair 1 4 0) (.mem 0 2))))
            (.or (.not (φc 4)) (.not (φc 5)))
      refine elemSubmodel_sep_mem hEl hH (φ := φ)
        (ρ := envCons P.le (envCons p (envCons q (fun _ ↦ P.P))))
        (fun i ↦ by rcases i with _ | _ | _ | _ <;> assumption)
        hPN hEH ZFSet.sep_subset fun r hrP ↦ ?_
      have hle_p : (∃ z ∈ heredCardLtIn M.carrier θ,
            Realize { w | w ∈ heredCardLtIn M.carrier θ } (isPair 1 3 0)
              (envCons z (envCons r (envCons P.le (envCons p (envCons q (fun _ ↦ P.P)))))) ∧
              z ∈ P.le) ↔ P.Le r p :=
        ⟨fun ⟨z, hz, hp, hm⟩ ↦ by
            have he : z = ZFSet.pair r p := by
              simpa only [envCons_zero, envCons_succ] using
                (realize_isPair hT (x := 1) (y := 3) (p := 0) hz).mp hp
            change ZFSet.pair r p ∈ P.le; rwa [← he],
          fun h ↦ by
            have hm : ZFSet.pair r p ∈ P.le := h
            exact ⟨ZFSet.pair r p, hH _ (hEl.1 hLeN) hm,
              (realize_isPair hT (x := 1) (y := 3) (p := 0) (hH _ (hEl.1 hLeN) hm)).mpr rfl, hm⟩⟩
      have hle_q : (∃ z ∈ heredCardLtIn M.carrier θ,
            Realize { w | w ∈ heredCardLtIn M.carrier θ } (isPair 1 4 0)
              (envCons z (envCons r (envCons P.le (envCons p (envCons q (fun _ ↦ P.P)))))) ∧
              z ∈ P.le) ↔ P.Le r q :=
        ⟨fun ⟨z, hz, hp, hm⟩ ↦ by
            have he : z = ZFSet.pair r q := by
              simpa only [envCons_zero, envCons_succ] using
                (realize_isPair hT (x := 1) (y := 4) (p := 0) hz).mp hp
            change ZFSet.pair r q ∈ P.le; rwa [← he],
          fun h ↦ by
            have hm : ZFSet.pair r q ∈ P.le := h
            exact ⟨ZFSet.pair r q, hH _ (hEl.1 hLeN) hm,
              (realize_isPair hT (x := 1) (y := 4) (p := 0) (hH _ (hEl.1 hLeN) hm)).mpr rfl, hm⟩⟩
      have hcmp_p : Realize { w | w ∈ heredCardLtIn M.carrier θ } (φc 4)
            (envCons r (envCons P.le (envCons p (envCons q (fun _ ↦ P.P))))) ↔ P.Compat r p := by
        simp only [φc, realize_ex, realize_and, realize_mem, envCons_zero, envCons_succ]
        constructor
        · rintro ⟨u, _, huP, ⟨z1, hz1, hp1, hm1⟩, ⟨z2, hz2, hp2, hm2⟩⟩
          have e1 : z1 = ZFSet.pair u r := by
            simpa only [envCons_zero, envCons_succ] using
              (realize_isPair hT (x := 1) (y := 2) (p := 0) hz1).mp hp1
          have e2 : z2 = ZFSet.pair u p := by
            simpa only [envCons_zero, envCons_succ] using
              (realize_isPair hT (x := 1) (y := 4) (p := 0) hz2).mp hp2
          exact ⟨u, huP, by change ZFSet.pair u r ∈ P.le; rwa [← e1],
            by change ZFSet.pair u p ∈ P.le; rwa [← e2]⟩
        · rintro ⟨u, huP, h1u, h2u⟩
          have h1m : ZFSet.pair u r ∈ P.le := h1u
          have h2m : ZFSet.pair u p ∈ P.le := h2u
          exact ⟨u, hH _ (hEl.1 hPN) huP, huP,
            ⟨ZFSet.pair u r, hH _ (hEl.1 hLeN) h1m,
              (realize_isPair hT (x := 1) (y := 2) (p := 0) (hH _ (hEl.1 hLeN) h1m)).mpr rfl, h1m⟩,
            ⟨ZFSet.pair u p, hH _ (hEl.1 hLeN) h2m,
              (realize_isPair hT (x := 1) (y := 4) (p := 0) (hH _ (hEl.1 hLeN) h2m)).mpr rfl, h2m⟩⟩
      have hcmp_q : Realize { w | w ∈ heredCardLtIn M.carrier θ } (φc 5)
            (envCons r (envCons P.le (envCons p (envCons q (fun _ ↦ P.P))))) ↔ P.Compat r q := by
        simp only [φc, realize_ex, realize_and, realize_mem, envCons_zero, envCons_succ]
        constructor
        · rintro ⟨u, _, huP, ⟨z1, hz1, hp1, hm1⟩, ⟨z2, hz2, hp2, hm2⟩⟩
          have e1 : z1 = ZFSet.pair u r := by
            simpa only [envCons_zero, envCons_succ] using
              (realize_isPair hT (x := 1) (y := 2) (p := 0) hz1).mp hp1
          have e2 : z2 = ZFSet.pair u q := by
            simpa only [envCons_zero, envCons_succ] using
              (realize_isPair hT (x := 1) (y := 5) (p := 0) hz2).mp hp2
          exact ⟨u, huP, by change ZFSet.pair u r ∈ P.le; rwa [← e1],
            by change ZFSet.pair u q ∈ P.le; rwa [← e2]⟩
        · rintro ⟨u, huP, h1u, h2u⟩
          have h1m : ZFSet.pair u r ∈ P.le := h1u
          have h2m : ZFSet.pair u q ∈ P.le := h2u
          exact ⟨u, hH _ (hEl.1 hPN) huP, huP,
            ⟨ZFSet.pair u r, hH _ (hEl.1 hLeN) h1m,
              (realize_isPair hT (x := 1) (y := 2) (p := 0) (hH _ (hEl.1 hLeN) h1m)).mpr rfl, h1m⟩,
            ⟨ZFSet.pair u q, hH _ (hEl.1 hLeN) h2m,
              (realize_isPair hT (x := 1) (y := 5) (p := 0) (hH _ (hEl.1 hLeN) h2m)).mpr rfl, h2m⟩⟩
      rw [ZFSet.mem_sep]
      simp only [φ, realize_or, realize_and, realize_not]
      exact ⟨fun ⟨_, h⟩ ↦ h.imp (fun ⟨h1, h2⟩ ↦ ⟨hle_p.mpr h1, hle_q.mpr h2⟩)
          (fun h ↦ h.imp (not_congr hcmp_p).mpr (not_congr hcmp_q).mpr),
        fun h ↦ ⟨hrP, h.imp (fun ⟨h1, h2⟩ ↦ ⟨hle_p.mp h1, hle_q.mp h2⟩)
          (fun h ↦ h.imp (not_congr hcmp_p).mp (not_congr hcmp_q).mp)⟩⟩
    have hED : P.IsDense E := fun r hr ↦ by
      by_cases h1 : P.Compat r p
      · obtain ⟨u, huP, hur, hup⟩ := h1
        by_cases h2 : P.Compat u q
        · obtain ⟨v, hvP, hvu, hvq⟩ := h2
          exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, .inl ⟨hvu.trans hup, hvq⟩⟩, hvu.trans hur⟩
        · exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, .inr (.inr h2)⟩, hur⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr (.inl h1)⟩, P.le_refl r hr⟩
    obtain ⟨𝒜, h𝒜N, h𝒜E, h𝒜subN, h𝒜cnt, h𝒜anti, h𝒜max⟩ :=
      exists_elem_max_antichain_countable hccc hθM hθReg h1θ hEl hPN hLeN hEN ZFSet.sep_subset hED
    let F := ZFSet.sep (fun r ↦ ∃ a ∈ 𝒜, P.Le r a) P.P
    have hFM : F ∈ M.carrier := by
      have _ : 𝒜 ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 h𝒜N)).1
      have hleP := CapturePatterns.le_def P
      exact sep_mem_of_definable (by zfdef [hleP]) P.P_mem
    have hFD : P.IsDense F := fun r hr ↦ by
      obtain ⟨a, ha, u, huP, hur, hua⟩ := h𝒜max r hr
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, a, ha, hua⟩, hur⟩
    obtain ⟨r₀, hr₀G, hr₀F⟩ := hG.meets_dense F hFM hFD
    obtain ⟨a, ha𝒜, hra⟩ := (ZFSet.mem_sep.mp hr₀F).2
    have haG : a ∈ G := hG.upward hr₀G (ZFSet.sep_subset (h𝒜E ha𝒜)) hra
    have haN : a ∈ N := h𝒜subN ha𝒜
    rcases (ZFSet.mem_sep.mp (h𝒜E ha𝒜)).2 with ⟨hap, haq⟩ | hno | hno
    · exact ⟨a, ⟨haG, haN⟩, hap, haq⟩
    · obtain ⟨u, huG, hua, hup⟩ := hG.directed haG hpG
      exact (hno ⟨u, hG.subset huG, hua, hup⟩).elim
    · obtain ⟨u, huG, hua, huq⟩ := hG.directed haG hqG
      exact (hno ⟨u, hG.subset huG, hua, huq⟩).elim
  · intro D hDN hDD
    have hI_m : D ∩ P.P ∈ M.carrier := by
      have _ : D ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hDN)).1
      have heq : D ∩ P.P = ZFSet.sep (fun r ↦ r ∈ D) P.P :=
        ZFSet.ext fun r ↦ by simp [ZFSet.mem_inter, and_comm]
      rw [heq]; exact sep_mem_of_definable (by zfdef) P.P_mem
    have hI_N : D ∩ P.P ∈ N := by
      have hIH : D ∩ P.P ∈ heredCardLtIn M.carrier θ :=
        subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hI_m (hEl.1 hPN)
          fun _ hz ↦ (ZFSet.mem_inter.mp hz).2
      refine elemSubmodel_sep_mem hEl hH (φ := .mem 0 1)
        (ρ := fun _ ↦ D) (fun _ ↦ hDN) hPN hIH (fun _ hz ↦ (ZFSet.mem_inter.mp hz).2) fun r hr ↦ by
        simp only [ZFSet.mem_inter, realize_mem, envCons_zero, envCons_succ]
        exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, hr⟩⟩
    have hI_D : P.IsDense (D ∩ P.P) := fun r hr ↦ by
      obtain ⟨d, hd, hdr⟩ := hDD r hr
      exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hdr.mem_left⟩, hdr⟩
    obtain ⟨𝒜, h𝒜N, h𝒜I, h𝒜subN, _, _, h𝒜max⟩ :=
      exists_elem_max_antichain_countable hccc hθM hθReg h1θ hEl hPN hLeN hI_N
        (fun _ hz ↦ (ZFSet.mem_inter.mp hz).2) hI_D
    let E := ZFSet.sep (fun r ↦ ∃ a ∈ 𝒜, P.Le r a) P.P
    have hEM : E ∈ M.carrier := by
      have _ := TransitiveModel.trans (heredCardLtIn_mem hθM) (hEl.1 h𝒜N)
      have hleP := CapturePatterns.le_def P
      exact sep_mem_of_definable (by zfdef [hleP]) P.P_mem
    have hED : P.IsDense E := fun r hr ↦ by
      obtain ⟨a, ha, u, huP, hur, hua⟩ := h𝒜max r hr
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, a, ha, hua⟩, hur⟩
    obtain ⟨r₀, hr₀G, hr₀E⟩ := hG.meets_dense E hEM hED
    obtain ⟨a, ha𝒜, hra⟩ := (ZFSet.mem_sep.mp hr₀E).2
    have haI := ZFSet.mem_inter.mp (h𝒜I ha𝒜)
    exact ⟨a, ⟨hG.upward hr₀G haI.2 hra, h𝒜subN ha𝒜⟩, haI.1⟩

/-- Two `N`-generic filters on a forcing poset `P` with `F₁ ⊆ F₂` are equal. -/
theorem elem_generic_eq_of_subset {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {N θ : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N)
    {F₁ F₂ : Set ZFSet.{u}}
    (h1 : IsElemGeneric P N F₁) (h2 : IsElemGeneric P N F₂) (hsub : F₁ ⊆ F₂) :
    F₁ = F₂ := by
  refine Set.ext fun p ↦ ⟨fun h ↦ hsub h, fun hp2 ↦ ?_⟩
  by_contra hp1
  obtain ⟨hpP, hpN⟩ := h2.subset p hp2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ heredCardLtIn M.carrier θ } :=
    fun _ _ hu hv ↦ hH _ hu hv
  let D := ZFSet.sep (fun r ↦ P.Le r p ∨ ¬ P.Compat r p) P.P
  have hDM : D ∈ M.carrier := by
    have _ : p ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hpN)).1
    have _ := P.P_mem
    have hleP := CapturePatterns.le_def P
    have hcp : Definable2 M.carrier P.Compat := by
      unfold ForcingPoset.Compat; zfdef [hleP]
    have hD_def : Definable1 M.carrier fun r ↦ P.Le r p ∨ ¬ P.Compat r p := by
      zfdef [hleP, hcp]
    exact sep_mem_of_definable hD_def P.P_mem
  have hDN : D ∈ N := by
    let φ : ZFFormula :=
      .or (.ex (.and (isPair 1 3 0) (.mem 0 2)))
          (.not (.ex (.and (.mem 0 4)
            (.and (.ex (.and (isPair 1 2 0) (.mem 0 3)))
                  (.ex (.and (isPair 1 4 0) (.mem 0 3)))))))
    have hDH : D ∈ heredCardLtIn M.carrier θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM (hEl.1 hPN) ZFSet.sep_subset
    refine elemSubmodel_sep_mem hEl hH (φ := φ)
      (ρ := envCons P.le (envCons p (fun _ ↦ P.P)))
      (fun i ↦ by rcases i with _ | _ | _ <;> assumption)
      hPN hDH ZFSet.sep_subset fun r hrP ↦ ?_
    rw [ZFSet.mem_sep]
    simp only [φ, realize_or, realize_not, realize_ex, realize_and, realize_mem,
      envCons_zero, envCons_succ]
    have hiff_le : (∃ z ∈ heredCardLtIn M.carrier θ,
        Realize { w | w ∈ heredCardLtIn M.carrier θ } (isPair 1 3 0)
          (envCons z (envCons r (envCons P.le (envCons p (fun _ ↦ P.P))))) ∧ z ∈ P.le) ↔
        P.Le r p :=
      ⟨fun ⟨z, hz, hzp, hzm⟩ ↦ by
          have he : z = ZFSet.pair r p := by
            simpa only [envCons_zero, envCons_succ] using
              (realize_isPair hT (x := 1) (y := 3) (p := 0) hz).mp hzp
          change ZFSet.pair r p ∈ P.le; rwa [← he],
       fun h ↦ by
          have hm : ZFSet.pair r p ∈ P.le := h
          exact ⟨ZFSet.pair r p, hH _ (hEl.1 hLeN) hm,
            (realize_isPair hT (x := 1) (y := 3) (p := 0) (hH _ (hEl.1 hLeN) hm)).mpr rfl, hm⟩⟩
    have hiff_comp : (∃ u ∈ heredCardLtIn M.carrier θ, u ∈ P.P ∧
        (∃ z ∈ heredCardLtIn M.carrier θ,
          Realize { w | w ∈ heredCardLtIn M.carrier θ } (isPair 1 2 0)
            (envCons z (envCons u (envCons r (envCons P.le (envCons p (fun _ ↦ P.P)))))) ∧
            z ∈ P.le) ∧
        (∃ z ∈ heredCardLtIn M.carrier θ,
          Realize { w | w ∈ heredCardLtIn M.carrier θ } (isPair 1 4 0)
            (envCons z (envCons u (envCons r (envCons P.le (envCons p (fun _ ↦ P.P)))))) ∧
            z ∈ P.le)) ↔
        P.Compat r p :=
      ⟨fun ⟨u, _, huP, ⟨z1, hz1, hp1, hm1⟩, ⟨z2, hz2, hp2, hm2⟩⟩ ↦ by
          have e1 : z1 = ZFSet.pair u r := by
            simpa only [envCons_zero, envCons_succ] using
              (realize_isPair hT (x := 1) (y := 2) (p := 0) hz1).mp hp1
          have e2 : z2 = ZFSet.pair u p := by
            simpa only [envCons_zero, envCons_succ] using
              (realize_isPair hT (x := 1) (y := 4) (p := 0) hz2).mp hp2
          exact ⟨u, huP, by change ZFSet.pair u r ∈ P.le; rwa [← e1],
            by change ZFSet.pair u p ∈ P.le; rwa [← e2]⟩,
       fun ⟨u, huP, h1u, h2u⟩ ↦ by
          have h1m : ZFSet.pair u r ∈ P.le := h1u
          have h2m : ZFSet.pair u p ∈ P.le := h2u
          exact ⟨u, hH _ (hEl.1 hPN) huP, huP,
            ⟨ZFSet.pair u r, hH _ (hEl.1 hLeN) h1m,
              (realize_isPair hT (x := 1) (y := 2) (p := 0) (hH _ (hEl.1 hLeN) h1m)).mpr rfl, h1m⟩,
            ⟨ZFSet.pair u p, hH _ (hEl.1 hLeN) h2m,
              (realize_isPair hT (x := 1) (y := 4) (p := 0) (hH _ (hEl.1 hLeN) h2m)).mpr rfl, h2m⟩⟩⟩
    exact ⟨fun ⟨_, h⟩ ↦ h.imp hiff_le.mpr (not_congr hiff_comp).mpr,
      fun h ↦ ⟨hrP, h.imp hiff_le.mp (not_congr hiff_comp).mp⟩⟩
  have hDD : P.IsDense D := fun r hr ↦ by
    by_cases h : P.Compat r p
    · obtain ⟨u, huP, hur, hup⟩ := h
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, .inl hup⟩, hur⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr h⟩, P.le_refl r hr⟩
  obtain ⟨r, hr1, hrD⟩ := h1.meets_dense D hDN hDD
  rcases (ZFSet.mem_sep.mp hrD).2 with hrp | hnc
  · exact hp1 (h1.upward hr1 hpP hpN hrp)
  · obtain ⟨u, hu2, hur, hup⟩ := h2.directed (hsub hr1) hp2
    exact hnc ⟨u, (h2.subset u hu2).1, hur, hup⟩

/-! ### 2. `D_fa` density inside `N` -/

/-- For any `p = (a, u) ∈ (S'.iters n).poset.P ∩ N` with `δ ∈ dom u`, there exists
`γ ∈ aleph1In s.middle.carrier ∩ N` and `r ∈ G_x` forcing `fromAboveRecordD0`
on `apply (X n) (apply u δ)` at level `γ`. -/
theorem elem_fromAbove_hit {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {U X : ℕ → ZFSet.{u}} {n : ℕ}
    (H : CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (hUN : U n ∈ gm.middleSubmodel) (hXN : X n ∈ gm.middleSubmodel)
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    {a u : ZFSet.{u}} (hpP : ZFSet.pair a u ∈ (S'.iters n).poset.P)
    (hpN : ZFSet.pair a u ∈ gm.middleSubmodel) (hδu : δ ∈ dom u) :
    ∃ γ ∈ aleph1In s.middle.carrier, γ ∈ gm.middleSubmodel ∧
      ∃ r ∈ G_x,
        D0F.fromAboveRecordD0.Forces (normPoset (S.iters n).poset)
          (normElem (S.iters n).poset.one r)
          (envCons (check (normPoset (S.iters n).poset).one (aleph1In s.middle.carrier))
            (envCons (U n) (envCons (apply (X n) (apply u δ))
              (envCons (check (normPoset (S.iters n).poset).one γ)
                (fun _ ↦ check (normPoset (S.iters n).poset).one ZFSet.omega.{u}))))) := by
  let P := (S.iters n).poset
  let PN := normPoset P
  let Ω := aleph1In s.middle.carrier
  let N := gm.middleSubmodel
  let Hr := heredCardLtIn s.middle.carrier θ
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ Hr } := fun _ _ hu hv ↦ hHTrans _ hu hv
  have hEl := mp.elem.2.2
  have hPN := mp.iterP_mem n
  have h1PN := iter_one_mem_elem mp n
  have h0N := empty_mem_elem mp
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix.aleph1]; exact h1θ
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  have hΩN := elemSubmodel_aleph1In_mem hθM hθReg h1θ hEl ⟨P.P, hPN⟩
  have hωN := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨P.P, hPN⟩
  have hQPN := normPoset_P_mem_N hθM hθReg hωθ hEl P hPN h1PN
  have hQLN := normPoset_le_mem_N hθM hθReg hωθ hEl P hPN (mp.iterLe_mem n) h1PN
  have h1eq : PN.one = ∅ := normPoset_one P
  have h𝒜N : ({ZFSet.pair a u} : ZFSet.{u}) ∈ N :=
    elemSubmodel_insert_mem_h hθM hθReg hωθ hEl hpN h0N
  have h𝒜sub : ({ZFSet.pair a u} : ZFSet.{u}) ⊆ (S'.iters n).poset.P :=
    fun _ hz ↦ (ZFSet.mem_singleton.mp hz) ▸ hpP
  have h𝒜cnt : IsCountableIn s.middle.carrier ({ZFSet.pair a u} : ZFSet.{u}) :=
    isCountableIn_of_hasInjectionIn
      (singleton_mem (TransitiveModel.trans (S'.iters n).poset.P_mem hpP))
      omega_mem
      ⟨{ZFSet.pair (ZFSet.pair a u) ∅},
        singleton_mem (pair_mem (TransitiveModel.trans (S'.iters n).poset.P_mem hpP) (empty_mem _)),
        ⟨⟨fun _ hz ↦ by
            rw [ZFSet.mem_singleton.mp hz]
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, zfNat_mem_omega 0⟩,
          fun _ hz ↦ by
            rw [ZFSet.mem_singleton.mp hz]
            exact ⟨∅, ZFSet.mem_singleton.mpr rfl,
              fun _ hy ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩,
          fun _ h1 _ h2 _ _ _ _ ↦
            (ZFSet.mem_singleton.mp h1).trans (ZFSet.mem_singleton.mp h2).symm⟩⟩
      isCountableIn_omega
  obtain ⟨γ, hγΩ, hγN, hfa_d⟩ := exists_elem_from_bound mp H hUN hXN h𝒜N h𝒜sub h𝒜cnt
  have hγM : γ ∈ s.middle.carrier := TransitiveModel.trans aleph1In_mem hγΩ
  obtain ⟨_, hu⟩ := ZFSet.pair_mem_prod.mp hpP
  have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
    (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
  have ⟨_, huN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hpN
  have heuN := elemSubmodel_apply_mem_h hθM hθReg hEl huN hδN
  have hRN := elemSubmodel_apply_mem_h hθM hθReg hEl hXN heuN
  have hckΩN := check_mem_N hθM hθReg hωθ hEl h0N hΩN
  have hckγN := check_mem_N hθM hθReg hωθ hEl h0N hγN
  have hckωN := check_mem_N hθM hθReg hωθ hEl h0N hωN
  let ρ := envCons (check PN.one Ω) (envCons (U n) (envCons (apply (X n) (apply u δ))
    (envCons (check PN.one γ) (fun _ ↦ check PN.one ZFSet.omega.{u}))))
  have hρM : ∀ i, ρ i ∈ s.middle.carrier := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ <;>
      first | exact check_mem PN.one_mem aleph1In_mem | exact H.tree.mem
            | exact apply_mem H.mem (TransitiveModel.trans (entries_mem true) heu)
            | exact check_mem PN.one_mem hγM | exact check_mem PN.one_mem omega_mem
  let D := ZFSet.sep (fun r ↦ D0F.fromAboveRecordD0.Forces PN (normElem P.one r) ρ) P.P
  have hDM : D ∈ s.middle.carrier := by
    have hne := definable2_normElem_tg P.one P.one_mem
    have hf := D0F.definable_forces PN PN.P_mem PN.le_mem PN.one_mem D0F.fromAboveRecordD0
    have hcore : DefinablePred s.middle.carrier fun env ↦
        D0F.fromAboveRecordD0.Forces PN (normElem P.one (env 0)) (fun i ↦ env (i + 1)) :=
      (DefinablePred.ex ((hne.reindex fun | 0 => 0 | 1 => 1 | m => m).and
        (hf.reindex fun | 0 => 0 | j + 1 => j + 2))).of_iff fun env henv ↦
        ⟨fun ⟨_, _, hx, hf⟩ ↦ hx ▸ hf, fun hf ↦
          ⟨normElem P.one (env 0),
            by unfold normElem; split_ifs
               · exact empty_mem _
               · exact singleton_mem (henv 0), rfl, hf⟩⟩
    exact sep_mem_of_definable (definable1_of_pred_params hcore hρM) P.P_mem
  have hDN : D ∈ N := by
    obtain ⟨φF, hφF⟩ := exists_formula_d0f_forces_H (M := s.middle.carrier) D0F.fromAboveRecordD0
    have hPFF : PureFormula (fun T σ ↦ Realize T φF σ) := ⟨φF, fun _ _ _ _ ↦ Iff.rfl⟩
    let hPF_d := PureFormula.ex
      ((pfNormElemTG.reindex fun | 0 => 0 | 1 => 9 | 2 => 1 | _ => 8).and
       (hPFF.reindex fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 4 | 4 => 5 | 5 => 6 | 6 => 7 | _ => 10))
    obtain ⟨φD, hφD⟩ := hPF_d
    let pvec : ℕ → ZFSet.{u} := fun i ↦ match i with
      | 0 => PN.P | 1 => PN.le | 2 => check ∅ Ω | 3 => U n
      | 4 => apply (X n) (apply u δ) | 5 => check ∅ γ | 6 => P.one
      | 7 => ∅ | _ => check ∅ ZFSet.omega.{u}
    have hpvN : ∀ i, pvec i ∈ N := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ <;> assumption
    have hDH : D ∈ Hr :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM (hEl.1 hPN) ZFSet.sep_subset
    refine elemSubmodel_sep_mem hEl hHTrans (φ := φD) (ρ := pvec) hpvN hPN hDH
      ZFSet.sep_subset fun r hrP ↦ ?_
    have hrH := hHTrans _ (hEl.1 hPN) hrP
    have hnrH := normElem_mem_Hr_tg hθM hθReg hωθ P (hEl.1 hPN) hrP
    rw [ZFSet.mem_sep, hφD { z | z ∈ Hr } hT (envCons r pvec)
      (fun i ↦ by cases i with | zero => exact hrH | succ j => exact hEl.1 (hpvN j))]
    have hre_ne : ∀ x, envCons x (envCons r pvec) ∘
        (fun | 0 => 0 | 1 => 9 | 2 => 1 | _ => 8) =
        envCons x (envCons ∅ (envCons r (fun _ ↦ P.one))) :=
      fun _ ↦ by funext i; rcases i with _ | _ | _ | _ <;> rfl
    have hre_F : ∀ x, envCons x (envCons r pvec) ∘
        (fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 4 | 4 => 5 | 5 => 6 | 6 => 7 | _ => 10) =
        envCons PN.P (envCons PN.le (envCons x (envCons (check ∅ Ω) (envCons (U n)
          (envCons (apply (X n) (apply u δ)) (envCons (check ∅ γ)
            (fun _ ↦ check ∅ ZFSet.omega.{u}))))))) :=
      fun _ ↦ by funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
    constructor
    · rintro ⟨_, hf⟩
      refine ⟨normElem P.one r, hnrH, ?_, ?_⟩
      · rw [hre_ne]; simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using
          (pfNormElemTG_iff hθM hθReg hnrH hrH).mpr rfl
      · rw [hre_F]
        have hallH : ∀ i, envCons PN.P (envCons PN.le (envCons (normElem P.one r)
            (envCons (check ∅ Ω) (envCons (U n) (envCons (apply (X n) (apply u δ))
              (envCons (check ∅ γ) (fun _ ↦ check ∅ ZFSet.omega.{u}))))))) i ∈ Hr := fun i ↦ by
          rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;>
            first | exact hEl.1 hQPN | exact hEl.1 hQLN | exact hnrH | exact hEl.1 hckΩN
                  | exact hEl.1 hUN | exact hEl.1 hRN | exact hEl.1 hckγN | exact hEl.1 hckωN
        exact (hφF hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) _ rfl rfl hallH).mpr
          (by simpa only [ρ, h1eq, envCons_zero, envCons_succ] using hf)
    · rintro ⟨x, hxH, hxeq, hf⟩
      have hxe' : (r = P.one ∧ x = ∅) ∨ (r ≠ P.one ∧ ∀ z ∈ Hr, z ∈ x ↔ z = r) := by
        rw [hre_ne] at hxeq; simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using hxeq
      have heq := (pfNormElemTG_iff hθM hθReg hxH hrH).mp hxe'
      rw [heq] at hxH hf; rw [hre_F] at hf
      have hallH : ∀ i, envCons PN.P (envCons PN.le (envCons (normElem P.one r)
          (envCons (check ∅ Ω) (envCons (U n) (envCons (apply (X n) (apply u δ))
            (envCons (check ∅ γ) (fun _ ↦ check ∅ ZFSet.omega.{u}))))))) i ∈ Hr := fun i ↦ by
        rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;>
          first | exact hEl.1 hQPN | exact hEl.1 hQLN | exact hxH | exact hEl.1 hckΩN
                | exact hEl.1 hUN | exact hEl.1 hRN | exact hEl.1 hckγN | exact hEl.1 hckωN
      exact ⟨hrP, by simpa only [ρ, h1eq, envCons_zero, envCons_succ] using
        (hφF hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) _ rfl rfl hallH).mp hf⟩
  have hDD : P.IsDense D := fun q hq ↦ by
    obtain ⟨r, hrP, hrq, hfa⟩ := hfa_d a u (ZFSet.mem_singleton.mpr rfl) hδu q hq
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, hfa⟩, hrq⟩
  obtain ⟨r, hrG, hrD⟩ := hGx.meets_dense D hDN hDD
  exact ⟨γ, hγΩ, hγN, r, hrG, (ZFSet.mem_sep.mp hrD).2⟩

/-! ### 3. `G₀'_elem_eq_couple` and `indGenAt_tree_step` -/

set_option linter.longDeclaration false in
/-- Identifies `G₀' ∩ N` with `coupleTreeFilter S S' X 0 N (G₀ ∩ N) (treeBranchNodes Ω π K)`. -/
theorem G₀'_elem_eq_couple {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    {U X : ℕ → ZFSet.{u}}
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (horder_eq : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      val (normFilter (S.iters (n + (k + 1))).poset G) (U (n + (k + 1))) =
      val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (U n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (hccc : ∀ n, HasCCC s.middle.carrier (S.iters n).poset)
    (hccc' : ∀ n, HasCCC s.middle.carrier (S'.iters n).poset)
    (hUN : ∀ n, U n ∈ gm.middleSubmodel) (hXN : ∀ n, X n ∈ gm.middleSubmodel)
    (hiterP'N : ∀ n, (S'.iters n).poset.P ∈ gm.middleSubmodel)
    (hiterLe'N : ∀ n, (S'.iters n).poset.le ∈ gm.middleSubmodel)
    {G₀' : Set ZFSet.{u}} (hG₀' : IsGeneric (S'.iters 0).poset G₀') :
    let G₀ : Set ZFSet.{u} := { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' }
    let hG₀ : IsGeneric (S.iters 0).poset G₀ :=
      (pair_succ_proj_generic (S.iters 0) (S'.iters 0) (hres 0) hG₀').1
    let hGn := normFilter_generic hG₀
    let K : Set ZFSet.{u} :=
      { R | R ∈ ((H 0).tree.poset hGn).P ∧
        ∃ a u, ZFSet.pair a u ∈ G₀' ∧ δ ∈ dom u ∧
          val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u δ)) ⊆ R }
    let Ω := aleph1In s.middle.carrier
    let π := apply (val (normFilter (S.iters 0).poset G₀) (U 0)) Ω
    { p | p ∈ G₀' ∧ p ∈ gm.middleSubmodel } =
      coupleTreeFilter S S' X 0 gm.middleSubmodel
        { p | p ∈ G₀ ∧ p ∈ gm.middleSubmodel } (treeBranchNodes Ω π K) := by
  intro G₀ hG₀ hGn K Ω π
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix.aleph1]; exact h1θ
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  obtain ⟨_, hK, _, _⟩ := pair_tree_extension hδ hres H htest_iff 0 hG₀'
  have hG₀N := elem_generic_inter hθM hθReg h1θ hEl (hccc 0)
    (mp.iterP_mem 0) (mp.iterLe_mem 0) (iter_one_mem_elem mp 0) hG₀
  have h1PN'0 : (S'.iters 0).poset.one ∈ N := iter_one_mem_elem mp 0
  have hG₀'N := elem_generic_inter hθM hθReg h1θ hEl (hccc' 0)
    (hiterP'N 0) (hiterLe'N 0) h1PN'0 hG₀'
  have hExt0 : ExtendsElem S 0 0 N G₀ { p | p ∈ G₀ ∧ p ∈ N } := fun p hpP hpN ↦ by
    constructor
    · intro hpG
      exact ⟨p, ⟨hpG, hpN⟩, by rw [S.apply_emb_zero 0 hpP]; exact (S.iters 0).poset.le_refl p hpP⟩
    · rintro ⟨q, ⟨hqG, _⟩, hqp⟩
      rw [S.apply_emb_zero 0 hpP] at hqp
      exact hG₀.upward hqG hpP hqp
  have hcouple := coupleTreeFilter_isElemGeneric mp hδ hres H horder_eq htest_iff hccc'
    hUN hXN hiterP'N hiterLe'N hG₀ hK hG₀N hExt0
  refine elem_generic_eq_of_subset hθM hθReg hEl (hiterP'N 0) (hiterLe'N 0) hG₀'N hcouple ?_
  rintro p ⟨hpG', hpN⟩
  have hpP : p ∈ (S'.iters 0).poset.P := hG₀'.subset hpG'
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
  have ⟨haN, huN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hpN
  have hur : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters 0).mem)
  have hprP : ZFSet.pair a (restrict u δ) ∈ (S.iters 0).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩
  have hprN := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN
    (elemSubmodel_restrict_mem_h hθM hθReg hEl huN hδN)
  have hlt_eq : ∀ l ∈ δ, apply (S'.books 0) l = apply (S.books 0) l := fun l hl ↦ by
    have hm := pair_apply_mem (S.iters 0).fn ((S.iters 0).domain hl)
    have h2 : ZFSet.pair l (apply (S.books 0) l) ∈ restrict (S'.books 0) δ := by
      rw [hres 0]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters 0).fn (mem_restrict.mp h2).1
  have hpr_le : (S'.iters 0).poset.Le (ZFSet.pair a u) (ZFSet.pair a (restrict u δ)) :=
    (S'.iters 0).le_iff.mpr ⟨ha, hu, ha,
      mem_pool.mpr ((mem_pool.mp hur).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h),
      (extraZeroLift s c 0).le_refl a ha,
      (S'.iters 0).extends_of_subset ha (mem_pool.mp hu)
        ((mem_pool.mp hur).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
        fun _ h ↦ (mem_restrict.mp h).1⟩
  have hpr_in : ZFSet.pair a (restrict u δ) ∈ G₀ := ⟨hprP, hG₀'.upward hpG' hpr_le.mem_right hpr_le⟩
  refine ⟨hpP, hpN, a, u, rfl, ⟨hpr_in, hprN⟩, fun hδu ↦ ?_⟩
  obtain ⟨γ, hγΩ, hγN, r_fa, hrfaG, hfa⟩ :=
    elem_fromAbove_hit mp (H 0) (hUN 0) (hXN 0) hG₀N hpP hpN hδu
  have hL := ((H 0).tree.system hGn).levels
  obtain ⟨l, hlω, hnb⟩ := treeBranchNodes_exists_level hL hK hγΩ
  have hωN := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨_, mp.iterP_mem 0⟩
  have hlN : l ∈ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega hlω
  have hnodeN : ZFSet.pair γ l ∈ N := elemSubmodel_pair_mem hθM hθReg hωθ hEl hγN hlN
  have hnodeM : ZFSet.pair γ l ∈ s.middle.carrier :=
    pair_mem (TransitiveModel.trans aleph1In_mem hγΩ) (TransitiveModel.trans omega_mem hlω)
  have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
    (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
  have heuN := elemSubmodel_apply_mem_h hθM hθReg hEl huN hδN
  -- `val G₀n (apply (X 0) (apply u δ)) ∈ K`, so it meets `cone Ω π γ l ∈ K` above `γ`,
  -- hence `(γ, l) ∈ val G₀n (apply (X 0) (apply u δ))` by `fromAbove`.
  have hR_val_K : val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u δ)) ∈ K := by
    obtain ⟨η, hη, ξ, hξ, he_eq⟩ := ZFSet.mem_prod.mp heu
    have hReg := ((H 0).valid hGn hη hξ).1
    rw [← he_eq] at hReg
    have hΩW : Ω ∈ (s.middle.extend (normPoset (S.iters 0).poset) hGn).carrier :=
      subset_genericExtension _ hGn.one_mem aleph1In_mem
    exact ⟨(mem_regions hΩW).mpr ((mem_regions hΩW).mp hReg), a, u, hpG', hδu, fun _ h ↦ h⟩
  have hnb_save := hnb
  obtain ⟨_, α', _, k', _, he_pair, hck_in_K⟩ := hnb
  have hck_eq : cone Ω π γ l = cone Ω π α' k' := by
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he_pair; rfl
  rw [← hck_eq] at hck_in_K
  obtain ⟨W', hW'K, hW'R, hW'c⟩ := hK.directed hR_val_K hck_in_K
  obtain ⟨ρ, hρΩ, t, htω, hρW'⟩ := exists_cone hL (hK.subset hW'K)
  have hsub_R : cone Ω π ρ t ⊆ val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u δ)) :=
    ((le_order hL).mp (hρW'.trans hW'R)).2.2
  have hsub_c : cone Ω π ρ t ⊆ cone Ω π γ l :=
    ((le_order hL).mp (hρW'.trans hW'c)).2.2
  have hρt_in_c : ZFSet.pair ρ t ∈ cone Ω π ρ t :=
    mem_cone.mpr ⟨hρΩ, htω, fun _ h ↦ h, hL.refl ρ hρΩ t htω⟩
  have hρt_R : ZFSet.pair ρ t ∈ val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u δ)) :=
    hsub_R hρt_in_c
  have hγρ : γ ⊆ ρ := (mem_cone.mp (hsub_c hρt_in_c)).2.2.1
  have hdown : down π ρ γ t = l := (mem_cone.mp (hsub_c hρt_in_c)).2.2.2
  have hnode_in : ZFSet.pair γ l ∈
      val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u δ)) := by
    have hρM_fa : ∀ i, envCons (check (normPoset (S.iters 0).poset).one Ω)
        (envCons (U 0) (envCons (apply (X 0) (apply u δ))
          (envCons (check (normPoset (S.iters 0).poset).one γ)
            (fun _ ↦ check (normPoset (S.iters 0).poset).one ZFSet.omega.{u})))) i ∈
        s.middle.carrier := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ <;>
        first | exact check_mem (normPoset _).one_mem aleph1In_mem | exact (H 0).tree.mem
              | exact apply_mem (H 0).mem (TransitiveModel.trans (entries_mem true) heu)
              | exact check_mem (normPoset _).one_mem (TransitiveModel.trans aleph1In_mem hγΩ)
              | exact check_mem (normPoset _).one_mem omega_mem
    have hρN_fa : ∀ i, IsName (normPoset (S.iters 0).poset).P
        (envCons (check (normPoset (S.iters 0).poset).one Ω)
          (envCons (U 0) (envCons (apply (X 0) (apply u δ))
            (envCons (check (normPoset (S.iters 0).poset).one γ)
              (fun _ ↦ check (normPoset (S.iters 0).poset).one ZFSet.omega.{u})))) i) :=
      fun i ↦ by
        rcases i with _ | _ | _ | _ | _ <;>
          first | exact isName_check (normPoset _).one_mem_P Ω | exact (H 0).tree.isName
                | exact ((H 0).name heu).isName | exact isName_check (normPoset _).one_mem_P γ
                | exact isName_check (normPoset _).one_mem_P ZFSet.omega.{u}
    have hcomp_eq : val (normFilter (S.iters 0).poset G₀) ∘
        envCons (check (normPoset (S.iters 0).poset).one Ω)
          (envCons (U 0) (envCons (apply (X 0) (apply u δ))
            (envCons (check (normPoset (S.iters 0).poset).one γ)
              (fun _ ↦ check (normPoset (S.iters 0).poset).one ZFSet.omega.{u})))) =
        envCons Ω (envCons (val (normFilter (S.iters 0).poset G₀) (U 0))
          (envCons (val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u δ)))
            (envCons γ (fun _ ↦ ZFSet.omega.{u})))) := by
      funext i; rcases i with _ | _ | _ | _ | _ <;>
        first | exact val_check (one := (normPoset _).one) hGn.one_mem _ | rfl
    have hev := (D0F.truth_lemma hGn D0F.fromAboveRecordD0 hρM_fa hρN_fa).mpr
      ⟨_, ⟨r_fa, hrfaG.1, rfl⟩, hfa⟩
    rw [hcomp_eq] at hev
    have hfa_w := (D0F.eval_fromAboveRecordD0 hL hγΩ).mp hev
    exact hdown ▸ (hfa_w ρ hρΩ hγρ t htω).mp hρt_R
  obtain ⟨r_d, hrdG, hdec⟩ := elem_decide_node_in_region mp (H 0) (hXN 0) hG₀N
    hnodeM hnodeN heu heuN
  rcases hdec with hpos | hneg
  · exact ⟨ZFSet.pair γ l, hnb_save, hnodeN, r_d, hrdG,
      forcesMem_of_d0f_mem (H 0) (hG₀N.subset r_d hrdG).1 hnodeM heu hpos⟩
  · exfalso
    have hρM0 : ∀ i, envCons (check (normPoset (S.iters 0).poset).one (ZFSet.pair γ l))
        (fun _ ↦ apply (X 0) (apply u δ)) i ∈ s.middle.carrier := fun i ↦ by
      cases i
      · exact check_mem (normPoset _).one_mem hnodeM
      · exact apply_mem (H 0).mem (TransitiveModel.trans (entries_mem true) heu)
    have hρN0 : ∀ i, IsName (normPoset (S.iters 0).poset).P
        (envCons (check (normPoset (S.iters 0).poset).one (ZFSet.pair γ l))
          (fun _ ↦ apply (X 0) (apply u δ)) i) := fun i ↦ by
      cases i
      · exact isName_check (normPoset _).one_mem_P _
      · exact ((H 0).name heu).isName
    have hnot := (D0F.truth_lemma hGn (D0F.mem 0 1).not hρM0 hρN0).mpr
      ⟨_, ⟨r_d, hrdG.1, rfl⟩, hneg⟩
    exact hnot (by
      simpa only [D0F.eval, Function.comp_apply, envCons_zero, envCons_succ,
        val_check (one := (normPoset _).one) hGn.one_mem] using hnode_in)

set_option linter.longDeclaration false in
/-- Identifies any `N`-generic `G_x'` on `(S'.iters n).poset` extending
`G₀' ∩ N` with `coupleTreeFilter S S' X n N (G_x' ∩ P_n) (treeBranchNodes Ω π K)`. -/
theorem elem_generic_eq_couple_of_extends {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hδ : δ ∈ s.base.κ)
    (hkind_fn : IsFunction S.kinds) (hkind_dom : δ ⊆ dom S.kinds)
    (hkinds' : S'.kinds = insert (ZFSet.pair δ CoordKind.tree.toZF) (restrict S.kinds δ))
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    {U X : ℕ → ZFSet.{u}}
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G) (apply (X (n + (k + 1))) e) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (apply (X n) e))
    (horder_eq : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      val (normFilter (S.iters (n + (k + 1))).poset G) (U (n + (k + 1))) =
      val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (U n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (hccc : ∀ n, HasCCC s.middle.carrier (S.iters n).poset)
    (hccc' : ∀ n, HasCCC s.middle.carrier (S'.iters n).poset)
    (hUN : ∀ n, U n ∈ gm.middleSubmodel) (hXN : ∀ n, X n ∈ gm.middleSubmodel)
    (hiterP'N : ∀ n, (S'.iters n).poset.P ∈ gm.middleSubmodel)
    (hiterLe'N : ∀ n, (S'.iters n).poset.le ∈ gm.middleSubmodel)
    {G₀' : Set ZFSet.{u}} (hG₀' : IsGeneric (S'.iters 0).poset G₀')
    {n : ℕ} {G_x' : Set ZFSet.{u}}
    (hGx' : IsElemGeneric (S'.iters n).poset gm.middleSubmodel G_x')
    (hExt0n' : ExtendsElem S' 0 n gm.middleSubmodel G₀' G_x') :
    let G₀ : Set ZFSet.{u} := { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' }
    let hG₀ : IsGeneric (S.iters 0).poset G₀ :=
      (pair_succ_proj_generic (S.iters 0) (S'.iters 0) (hres 0) hG₀').1
    let hGn := normFilter_generic hG₀
    let K : Set ZFSet.{u} :=
      { R | R ∈ ((H 0).tree.poset hGn).P ∧
        ∃ a u, ZFSet.pair a u ∈ G₀' ∧ δ ∈ dom u ∧
          val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u δ)) ⊆ R }
    let Ω := aleph1In s.middle.carrier
    let π := apply (val (normFilter (S.iters 0).poset G₀) (U 0)) Ω
    let G_x : Set ZFSet.{u} := { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_x' }
    IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x ∧
    ExtendsElem S 0 n gm.middleSubmodel G₀ G_x ∧
    G_x' = coupleTreeFilter S S' X n gm.middleSubmodel G_x (treeBranchNodes Ω π K) := by
  intro G₀ hG₀ hGn K Ω π G_x
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix.aleph1]; exact h1θ
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  have h0N := empty_mem_elem mp
  obtain ⟨_, hK, _, _⟩ := pair_tree_extension hδ hres H htest_iff 0 hG₀'
  have hG₀_eq := G₀'_elem_eq_couple mp hδ hres H horder_eq htest_iff hccc hccc'
    hUN hXN hiterP'N hiterLe'N hG₀'
  have hlt_eq : ∀ m, ∀ l ∈ δ, apply (S'.books m) l = apply (S.books m) l := fun m l hl ↦ by
    have hm := pair_apply_mem (S.iters m).fn ((S.iters m).domain hl)
    have h2 : ZFSet.pair l (apply (S.books m) l) ∈ restrict (S'.books m) δ := by
      rw [hres m]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters m).fn (mem_restrict.mp h2).1
  have hle_sub : ∀ m, ∀ p q, (S.iters m).poset.Le p q ↔ (S'.iters m).poset.Le p q ∧
      p ∈ (S.iters m).poset.P ∧ q ∈ (S.iters m).poset.P := fun m p q ↦ by
    constructor
    · intro h
      have hp1 : p ∈ (S.iters m).poset.P := h.mem_left
      have hq1 : q ∈ (S.iters m).poset.P := h.mem_right
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp1
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hq1
      have h1 := (S.iters m).le_iff.mp h
      refine ⟨(S'.iters m).le_iff.mpr ⟨ha,
        mem_pool.mpr ((mem_pool.mp hu).mono fun _ hz ↦ ZFSet.mem_insert_of_mem _ hz),
        hb,
        mem_pool.mpr ((mem_pool.mp hv).mono fun _ hz ↦ ZFSet.mem_insert_of_mem _ hz),
        h1.2.2.2.2.1, h1.2.2.2.2.2.1, fun l hl ↦ ?_⟩, hp1, hq1⟩
      have hld := (mem_pool.mp hv).bound hl
      simpa only [PairTest, hlt_eq m l hld] using h1.2.2.2.2.2.2 l hl
    · rintro ⟨h, hp1, hq1⟩
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp1
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hq1
      have h1 := (S'.iters m).le_iff.mp h
      exact (S.iters m).le_iff.mpr ⟨ha, hu, hb, hv, h1.2.2.2.2.1, h1.2.2.2.2.2.1,
        fun l hl ↦ by
          have hld := (mem_pool.mp hv).bound hl
          simpa only [PairTest, hlt_eq m l hld] using h1.2.2.2.2.2.2 l hl⟩
  -- `G_x` is `N`-generic on `(S.iters n).poset`.
  have hGx : IsElemGeneric (S.iters n).poset N G_x := by
    refine ⟨fun p hp ↦ ⟨hp.1, (hGx'.subset p hp.2).2⟩,
      ⟨(S.iters n).poset.one_mem_P, hGx'.one_mem⟩,
      fun hp hqP hqN hle ↦
        let hle' := (hle_sub n _ _).mp hle
        ⟨hqP, hGx'.upward hp.2 hle'.1.mem_right hqN hle'.1⟩,
      fun hp hq ↦ ?_,
      fun D hDN hDD ↦ ?_⟩
    · obtain ⟨w, hwG, hwp, hwq⟩ := hGx'.directed hp.2 hq.2
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hGx'.subset w hwG).1
      have hvr : restrict v δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hv).cut (S.iters n).mem)
      have hwN := (hGx'.subset _ hwG).2
      have ⟨hbN, hvN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hwN
      have hwrN := elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN
        (elemSubmodel_restrict_mem_h hθM hθReg hEl hvN hδN)
      have hwrP : ZFSet.pair b (restrict v δ) ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨hb, hvr⟩
      have hwr_le : (S'.iters n).poset.Le (ZFSet.pair b v) (ZFSet.pair b (restrict v δ)) :=
        (S'.iters n).le_iff.mpr ⟨hb, hv, hb,
          mem_pool.mpr ((mem_pool.mp hvr).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h),
          (extraZeroLift s c n).le_refl b hb,
          (S'.iters n).extends_of_subset hb (mem_pool.mp hv)
            ((mem_pool.mp hvr).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
            fun _ h ↦ (mem_restrict.mp h).1⟩
      have hle_res : ∀ p ∈ (S.iters n).poset.P,
          (S'.iters n).poset.Le (ZFSet.pair b v) p →
          (S.iters n).poset.Le (ZFSet.pair b (restrict v δ)) p := fun p hp1 hbp ↦ by
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp1
        have h1 := (S'.iters n).le_iff.mp hbp
        exact (S.iters n).le_iff.mpr ⟨hb, hvr, ha, hu, h1.2.2.2.2.1,
          fun l hl ↦ by
            have hld := (mem_pool.mp hu).bound hl
            obtain ⟨y, hy⟩ := mem_dom.mp (h1.2.2.2.2.2.1 hl)
            exact mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩,
          fun l hl ↦ by
            have hld := (mem_pool.mp hu).bound hl
            have hrl : restrict (restrict v δ) l = restrict v l := by
              ext z; simp only [mem_restrict]
              exact ⟨fun ⟨⟨h1, _⟩, j, hj, y, he⟩ ↦ ⟨h1, j, hj, y, he⟩,
                fun ⟨h1, j, hj, y, he⟩ ↦
                  ⟨⟨h1, j, (S.iters n).ord.isTransitive l hld hj, y, he⟩, j, hj, y, he⟩⟩
            have hvl := apply_eq_of_mem (mem_pool.mp hvr).fn
              (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hv).fn
                (h1.2.2.2.2.2.1 hl), hld⟩)
            rw [hrl, hvl]; simpa only [PairTest, hlt_eq n l hld] using h1.2.2.2.2.2.2 l hl⟩
      exact ⟨ZFSet.pair b (restrict v δ), ⟨hwrP, hGx'.upward hwG hwr_le.mem_right hwrN hwr_le⟩,
        hle_res _ hp.1 hwp, hle_res _ hq.1 hwq⟩
    · let D' := ZFSet.sep (fun p ↦ ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
        p = ZFSet.pair a u ∧ ZFSet.pair a (restrict u δ) ∈ D) (S'.iters n).poset.P
      have hD'M : D' ∈ s.middle.carrier := by
        have _ : D ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hDN)).1
        have hδM : δ ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hδN)).1
        have _ := (extraZeroLift s c n).P_mem
        have _ := s.base.pool_mem (insert_mem hδM hδM)
        have _ := mp.elem.1
        exact sep_mem_of_definable (by zfdef) (S'.iters n).poset.P_mem
      have hD'N : D' ∈ N := by
        have hH := heredCardLtIn_isTransitive hθM hθReg.1
        have hT : IsTransitiveClass { z | z ∈ heredCardLtIn s.middle.carrier θ } :=
          fun _ _ hu hv ↦ hH _ hu hv
        have hDH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hD'M (hEl.1 (hiterP'N n))
          ZFSet.sep_subset
        have hpoolN : s.base.pool (insert δ δ) ∈ N := by
          have hδM : δ ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hδN)).1
          have hpoolM : s.base.pool (insert δ δ) ∈ s.middle.carrier :=
            s.base.pool_mem (insert_mem hδM hδM)
          have hP'H := hEl.1 (hiterP'N n)
          have hpoolH : s.base.pool (insert δ δ) ∈ heredCardLtIn s.middle.carrier θ :=
            subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hpoolM
              (sUnion_mem_heredCardLtIn hθM hθReg hωθ
                (sUnion_mem_heredCardLtIn hθM hθReg hωθ hP'H))
              fun u hu ↦ by
                have hp := ZFSet.pair_mem_prod.mpr ⟨(extraZeroLift s c n).one_mem_P, hu⟩
                exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr
                  ⟨_, hp, ZFSet.mem_pair.mpr (.inr rfl)⟩, ZFSet.mem_pair.mpr (.inr rfl)⟩
          let hφ_ran : ZFFormula :=
            .all (.iff (.mem 0 1) (.ex (.and (.mem 0 3) (.ex (isPair 0 2 1)))))
          have hφ_iff : ∀ y ∈ heredCardLtIn s.middle.carrier θ,
              Realize { w | w ∈ heredCardLtIn s.middle.carrier θ } hφ_ran
                (envCons y (fun _ ↦ (S'.iters n).poset.P)) ↔ y = s.base.pool (insert δ δ) := by
            intro y hyH
            simp only [hφ_ran, realize_all, realize_iff, realize_mem, realize_ex, realize_and,
              envCons_zero, envCons_succ]
            constructor
            · intro hyR; refine ZFSet.ext fun u ↦ ?_
              constructor
              · intro hu
                have huH := hH _ hyH hu
                obtain ⟨p, hpH, hp, a, _, he⟩ := (hyR u huH).mp hu
                have hpe : p = ZFSet.pair a u := by
                  simpa only [envCons_zero, envCons_succ] using
                    (realize_isPair hT (x := 0) (y := 2) (p := 1) hpH).mp he
                exact (ZFSet.pair_mem_prod.mp (hpe ▸ hp)).2
              · intro hu
                have hp := ZFSet.pair_mem_prod.mpr ⟨(extraZeroLift s c n).one_mem_P, hu⟩
                have hpH := hH _ hP'H hp
                have huH := hH _ (hH _ hpH (ZFSet.mem_pair.mpr (.inr rfl)))
                  (ZFSet.mem_pair.mpr (.inr rfl))
                exact (hyR u huH).mpr ⟨ZFSet.pair (extraZeroLift s c n).one u, hpH, hp,
                  (extraZeroLift s c n).one,
                  hH _ (hH _ hpH (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
                  (realize_isPair hT (x := 0) (y := 2) (p := 1) hpH).mpr rfl⟩
            · intro he u huH; subst he
              constructor
              · intro hu
                have hp := ZFSet.pair_mem_prod.mpr ⟨(extraZeroLift s c n).one_mem_P, hu⟩
                have hpH := hH _ hP'H hp
                exact ⟨ZFSet.pair (extraZeroLift s c n).one u, hpH, hp,
                  (extraZeroLift s c n).one,
                  hH _ (hH _ hpH (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
                  (realize_isPair hT (x := 0) (y := 2) (p := 1) hpH).mpr rfl⟩
              · rintro ⟨p, hpH, hp, a, _, he⟩
                have hpe : p = ZFSet.pair a u := by
                  simpa only [envCons_zero, envCons_succ] using
                    (realize_isPair hT (x := 0) (y := 2) (p := 1) hpH).mp he
                exact (ZFSet.pair_mem_prod.mp (hpe ▸ hp)).2
          obtain ⟨y, hyN, hyR⟩ := elemSubmodel_witness hEl (φ := hφ_ran)
            (ρ := fun _ ↦ (S'.iters n).poset.P) (fun _ ↦ hiterP'N n)
            ⟨s.base.pool (insert δ δ), hpoolH, (hφ_iff _ hpoolH).mpr rfl⟩
          exact ((hφ_iff y (hEl.1 hyN)).mp hyR) ▸ hyN
        let φr : ZFFormula :=
          .ex (.and (.mem 0 2) (.ex (.and (.mem 0 4) (.and (isPair 1 0 2)
            (.ex (.and (.all (.iff (.mem 0 1)
              (.and (.mem 0 2) (.ex (.and (.mem 0 8) (.ex (isPair 1 0 2)))))))
              (.ex (.and (isPair 3 1 0) (.mem 0 8)))))))))
        refine elemSubmodel_sep_mem hEl hH (φ := φr)
          (ρ := envCons (extraZeroLift s c n).P (envCons (s.base.pool (insert δ δ))
            (envCons δ (fun _ ↦ D))))
          (fun i ↦ by rcases i with _ | _ | _ | _ <;>
            first | exact mp.baseP_mem n | exact hpoolN | exact hδN | exact hDN)
          (hiterP'N n) hDH ZFSet.sep_subset fun p hpP ↦ ?_
        have hpH := hH _ (hEl.1 (hiterP'N n)) hpP
        rw [ZFSet.mem_sep]
        simp only [φr, realize_ex, realize_and, realize_mem, realize_all, realize_iff,
          envCons_zero, envCons_succ]
        constructor
        · rintro ⟨_, a, ha, u, hu, hp, hzm⟩
          have haH := hH _ (hEl.1 (mp.baseP_mem n)) ha
          have huH := hH _ (hEl.1 hpoolN) hu
          have hurH : restrict u δ ∈ heredCardLtIn s.middle.carrier θ :=
            subset_mem_heredCardLtIn_of_mem hθM hθReg.1
              (restrict_mem (TransitiveModel.trans (heredCardLtIn_mem hθM) huH)
                (TransitiveModel.trans (heredCardLtIn_mem hθM) (hEl.1 hδN)))
              huH (fun _ hz ↦ (mem_restrict.mp hz).1)
          refine ⟨a, haH, ha, u, huH, hu,
            (realize_isPair hT (x := 1) (y := 0) (p := 2)
              (ρ := envCons u (envCons a (envCons p _))) hpH).mpr hp,
            restrict u δ, hurH, fun w hwH ↦ ?_,
            ZFSet.pair a (restrict u δ), hH _ (hEl.1 hDN) hzm,
            (realize_isPair hT (x := 3) (y := 1) (p := 0)
              (ρ := envCons (ZFSet.pair a (restrict u δ)) (envCons (restrict u δ)
                (envCons u (envCons a (envCons p _))))) (hH _ (hEl.1 hDN) hzm)).mpr rfl, hzm⟩
          constructor
          · intro hw
            obtain ⟨hwu, j, hj, y, hwy⟩ := mem_restrict.mp hw
            have hjH := hH _ (hEl.1 hδN) hj
            have hyH := hH _ (hH _ (hwy ▸ hwH) (ZFSet.mem_pair.mpr (.inr rfl)))
              (ZFSet.mem_pair.mpr (.inr rfl))
            exact ⟨hwu, j, hjH, hj, y, hyH,
              (realize_isPair hT (x := 1) (y := 0) (p := 2)
                (ρ := envCons y (envCons j (envCons w (envCons (restrict u δ)
                  (envCons u (envCons a (envCons p _))))))) hwH).mpr hwy⟩
          · rintro ⟨hwu, j, _, hj, y, _, hwy⟩
            exact mem_restrict.mpr ⟨hwu, j, hj, y,
              (realize_isPair hT (x := 1) (y := 0) (p := 2)
                (ρ := envCons y (envCons j (envCons w (envCons (restrict u δ)
                  (envCons u (envCons a (envCons p _))))))) hwH).mp hwy⟩
        · rintro ⟨a, _, ha, u, huH, hu, hp, ur, hurH, hdef, z, hzH, hzp, hzm⟩
          have hp_eq := (realize_isPair hT (x := 1) (y := 0) (p := 2)
            (ρ := envCons u (envCons a (envCons p _))) hpH).mp hp
          have hureq : ur = restrict u δ := ZFSet.ext fun w ↦ by
            constructor
            · intro hw
              have hwH := hH _ hurH hw
              obtain ⟨hwu, j, _, hj, y, _, hwy⟩ := (hdef w hwH).mp hw
              exact mem_restrict.mpr ⟨hwu, j, hj, y,
                (realize_isPair hT (x := 1) (y := 0) (p := 2)
                  (ρ := envCons y (envCons j (envCons w (envCons ur
                    (envCons u (envCons a (envCons p _))))))) hwH).mp hwy⟩
            · intro hw
              obtain ⟨hwu, j, hj, y, hwy⟩ := mem_restrict.mp hw
              have hwH := hH _ huH hwu
              have hjH := hH _ (hEl.1 hδN) hj
              have hyH := hH _ (hH _ (hwy ▸ hwH) (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_pair.mpr (.inr rfl))
              exact (hdef w hwH).mpr ⟨hwu, j, hjH, hj, y, hyH,
                (realize_isPair hT (x := 1) (y := 0) (p := 2)
                  (ρ := envCons y (envCons j (envCons w (envCons ur
                    (envCons u (envCons a (envCons p _))))))) hwH).mpr hwy⟩
          have hzeq : z = ZFSet.pair a ur := by
            simpa only [envCons_zero, envCons_succ] using
              (realize_isPair hT (x := 3) (y := 1) (p := 0) hzH).mp hzp
          exact ⟨hpP, a, ha, u, hu, hp_eq, by rw [← hureq, ← hzeq]; exact hzm⟩
      have hD'D : (S'.iters n).poset.IsDense D' := fun p hp ↦ by
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
        have hur : restrict u δ ∈ s.base.pool δ :=
          mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
        obtain ⟨d, hdD, hdle⟩ :=
          hDD (ZFSet.pair a (restrict u δ)) (ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩)
        obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hdle.mem_left
        by_cases hδu : δ ∈ dom u
        · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
            (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
          exact ⟨ZFSet.pair b (insert (ZFSet.pair δ (apply u δ)) v),
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb,
              mem_pool.mpr (PairStageData.valid_insert_entry_pub hδ (mem_pool.mp hv) heu)⟩,
              b, hb, insert (ZFSet.pair δ (apply u δ)) v,
              mem_pool.mpr (PairStageData.valid_insert_entry_pub hδ (mem_pool.mp hv) heu),
              rfl, by rw [restrict_insert_self_iet hv]; exact hdD⟩,
            le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ (hlt_eq n) hb hv ha hu heu hdle
              fun _ ↦ (htest_iff n b hb v hv (apply u δ) heu (apply u δ) heu).mpr
                (((H n).row_iff
                  (mem_normDom.mpr ⟨ZFSet.pair b v, ZFSet.pair_mem_prod.mpr ⟨hb, hv⟩, rfl⟩)
                  heu heu).mpr fun _ _ _ _ h ↦ h)⟩
        · have hsub_u : u ⊆ restrict u δ := fun z hz ↦ by
            obtain ⟨l, y, rfl⟩ := (mem_pool.mp hu).fn.1 z hz
            rcases ZFSet.mem_insert_iff.mp
                ((mem_pool.mp hu).bound (mem_dom.mpr ⟨y, hz⟩)) with rfl | hld
            · exact (hδu (mem_dom.mpr ⟨y, hz⟩)).elim
            · exact pair_mem_restrict.mpr ⟨hz, hld⟩
          have hle_bv : (S'.iters n).poset.Le (ZFSet.pair b v) (ZFSet.pair a u) := by
            have h1 := (hle_sub n _ _).mp hdle |>.1
            have h2 : (S'.iters n).poset.Le (ZFSet.pair a (restrict u δ)) (ZFSet.pair a u) :=
              (S'.iters n).le_iff.mpr ⟨ha,
                mem_pool.mpr ((mem_pool.mp hur).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h),
                ha, hu, (extraZeroLift s c n).le_refl a ha,
                (S'.iters n).extends_of_subset ha
                  ((mem_pool.mp hur).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
                  (mem_pool.mp hu) hsub_u⟩
            exact h1.trans h2
          refine ⟨ZFSet.pair b v, ZFSet.mem_sep.mpr ⟨hle_bv.mem_left, b, hb, v,
            mem_pool.mpr ((mem_pool.mp hv).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h),
            rfl, ?_⟩, hle_bv⟩
          have hrv : restrict v δ = v := ZFSet.ext fun z ↦
            ⟨fun h ↦ (mem_restrict.mp h).1, fun h ↦ by
              obtain ⟨l, y, rfl⟩ := (mem_pool.mp hv).fn.1 z h
              exact pair_mem_restrict.mpr ⟨h, (mem_pool.mp hv).bound (mem_dom.mpr ⟨y, h⟩)⟩⟩
          rw [hrv]; exact hdD
      obtain ⟨p, hpG, hpD'⟩ := hGx'.meets_dense D' hD'N hD'D
      obtain ⟨hpP, a, ha, u, hu, rfl, hresD⟩ := ZFSet.mem_sep.mp hpD'
      have ⟨haN, huN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl (hGx'.subset _ hpG).2
      have hprN := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN
        (elemSubmodel_restrict_mem_h hθM hθReg hEl huN hδN)
      have hur : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
      have hprP : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩
      have hpr_le : (S'.iters n).poset.Le (ZFSet.pair a u) (ZFSet.pair a (restrict u δ)) :=
        (S'.iters n).le_iff.mpr ⟨ha, hu, ha,
          mem_pool.mpr ((mem_pool.mp hur).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h),
          (extraZeroLift s c n).le_refl a ha,
          (S'.iters n).extends_of_subset ha (mem_pool.mp hu)
            ((mem_pool.mp hur).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
            fun _ h ↦ (mem_restrict.mp h).1⟩
      exact ⟨ZFSet.pair a (restrict u δ), ⟨hprP, hGx'.upward hpG hpr_le.mem_right hprN hpr_le⟩,
        hresD⟩
  -- `ExtendsElem S 0 n N G₀ G_x`.
  have hExt0n : ExtendsElem S 0 n N G₀ G_x := fun p hpP hpN ↦ by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
    have hp'P : ZFSet.pair a u ∈ (S'.iters 0).poset.P := ZFSet.pair_mem_prod.mpr
      ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)⟩
    obtain ⟨a', u', hpe1, hpe2, _⟩ := tree_emb_pair_eq hkind_fn hkind_dom hkinds' 0 n ha
      (ZFSet.pair_mem_prod.mp hp'P).2
    have hru : restrict u δ = u := ZFSet.ext fun z ↦
      ⟨fun h ↦ (mem_restrict.mp h).1, fun h ↦ by
        obtain ⟨l, y, rfl⟩ := (mem_pool.mp hu).fn.1 z h
        exact pair_mem_restrict.mpr ⟨h, (mem_pool.mp hu).bound (mem_dom.mpr ⟨y, h⟩)⟩⟩
    rw [hru] at hpe2
    have hpe_eq : apply (S'.emb 0 n).fn (ZFSet.pair a u) =
        apply (S.emb 0 n).fn (ZFSet.pair a u) := by
      have hno : ¬ δ ∈ dom u := fun h ↦ ZFSet.mem_irrefl δ ((mem_pool.mp hu).bound h)
      have hru' : restrict u' δ = u' := ZFSet.ext fun z ↦
        ⟨fun h ↦ (mem_restrict.mp h).1, fun h ↦ by
          obtain ⟨l, y, rfl⟩ := (mem_pool.mp (ZFSet.pair_mem_prod.mp
            (hpe1 ▸ apply_mem_codomain (S'.emb 0 n).isFunc hp'P)).2).fn.1 z h
          rcases ZFSet.mem_insert_iff.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp
            (hpe1 ▸ apply_mem_codomain (S'.emb 0 n).isFunc hp'P)).2).bound
            (mem_dom.mpr ⟨y, h⟩)) with rfl | hld
          · exfalso
            cases n with
            | zero =>
              rw [S'.apply_emb_zero 0 hp'P] at hpe1
              exact hno ((ZFSet.pair_inj.mp hpe1).2 ▸ mem_dom.mpr ⟨y, h⟩)
            | succ m =>
              rw [S'.apply_emb_succ 0 m hp'P,
                apply_remapGraph P_tag S'.kinds_mem 1 (S'.iters 0) (S'.iters (0 + (m + 1)))
                  (padRightEmbedLift s c 0 (m + 1)) ha (ZFSet.pair_mem_prod.mp hp'P).2] at hpe1
              have hmem := (ZFSet.pair_inj.mp hpe1).2 ▸ h
              rw [mem_remapCondAt (mem_pool.mp hu).fn] at hmem
              obtain ⟨l', e', hl', hpe⟩ := hmem
              exact hno ((ZFSet.pair_inj.mp hpe).1.symm ▸ mem_dom.mpr ⟨e', hl'⟩)
          · exact pair_mem_restrict.mpr ⟨h, hld⟩⟩
      rw [hpe1, hpe2, hru']
    constructor
    · intro hpG0
      obtain ⟨q, hqG', hqle⟩ := (hExt0n' _ hp'P hpN).mp hpG0.2
      rw [hpe_eq] at hqle
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hGx'.subset q hqG').1
      have hvr : restrict v δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hv).cut (S.iters n).mem)
      have hbN := (elemSubmodel_pair_proj_mem hθM hθReg hEl (hGx'.subset _ hqG').2).1
      have hvN := (elemSubmodel_pair_proj_mem hθM hθReg hEl (hGx'.subset _ hqG').2).2
      have hwrN := elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN
        (elemSubmodel_restrict_mem_h hθM hθReg hEl hvN hδN)
      have hwrP : ZFSet.pair b (restrict v δ) ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨hb, hvr⟩
      have hwr_le : (S'.iters n).poset.Le (ZFSet.pair b v) (ZFSet.pair b (restrict v δ)) :=
        (S'.iters n).le_iff.mpr ⟨hb, hv, hb,
          mem_pool.mpr ((mem_pool.mp hvr).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h),
          (extraZeroLift s c n).le_refl b hb,
          (S'.iters n).extends_of_subset hb (mem_pool.mp hv)
            ((mem_pool.mp hvr).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
            fun _ h ↦ (mem_restrict.mp h).1⟩
      have hembP : apply (S.emb 0 n).fn (ZFSet.pair a u) ∈ (S.iters n).poset.P := by
        simpa only [Nat.zero_add] using apply_mem_codomain (S.emb 0 n).isFunc hpP
      have hqle' : (S'.iters n).poset.Le (ZFSet.pair b v)
          (apply (S.emb 0 n).fn (ZFSet.pair a u)) := by
        simpa only [Nat.zero_add] using hqle
      have hle_s : (S.iters n).poset.Le (ZFSet.pair b (restrict v δ))
          (apply (S.emb 0 n).fn (ZFSet.pair a u)) := by
        obtain ⟨b', hb', v', hv', hbeq⟩ := ZFSet.mem_prod.mp hembP
        rw [hbeq] at hqle' ⊢
        have h1 := (S'.iters n).le_iff.mp hqle'
        exact (S.iters n).le_iff.mpr ⟨hb, hvr, hb', hv', h1.2.2.2.2.1,
          fun l hl ↦ by
            have hld := (mem_pool.mp hv').bound hl
            obtain ⟨y, hy⟩ := mem_dom.mp (h1.2.2.2.2.2.1 hl)
            exact mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩,
          fun l hl ↦ by
            have hld := (mem_pool.mp hv').bound hl
            have hrl : restrict (restrict v δ) l = restrict v l := by
              ext z; simp only [mem_restrict]
              exact ⟨fun ⟨⟨h1, _⟩, j, hj, y, he⟩ ↦ ⟨h1, j, hj, y, he⟩,
                fun ⟨h1, j, hj, y, he⟩ ↦
                  ⟨⟨h1, j, (S.iters n).ord.isTransitive l hld hj, y, he⟩, j, hj, y, he⟩⟩
            have hvl := apply_eq_of_mem (mem_pool.mp hvr).fn
              (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hv).fn
                (h1.2.2.2.2.2.1 hl), hld⟩)
            rw [hrl, hvl]; simpa only [PairTest, hlt_eq n l hld] using h1.2.2.2.2.2.2 l hl⟩
      refine ⟨ZFSet.pair b (restrict v δ),
        ⟨hwrP, hGx'.upward hqG' hwr_le.mem_right hwrN hwr_le⟩, ?_⟩
      simpa only [Nat.zero_add] using hle_s
    · rintro ⟨q, hqG, hqle⟩
      have hqle_n : (S.iters n).poset.Le q (apply (S.emb 0 n).fn (ZFSet.pair a u)) := by
        simpa only [Nat.zero_add] using hqle
      have hqle' := ((hle_sub n _ _).mp hqle_n).1
      rw [← hpe_eq] at hqle'
      have hqle'' : (S'.iters (0 + n)).poset.Le q
          (apply (S'.emb 0 n).fn (ZFSet.pair a u)) := by
        simpa only [Nat.zero_add] using hqle'
      exact ⟨hpP, (hExt0n' _ hp'P hpN).mpr ⟨q, hqG.2, hqle''⟩⟩
  have hcouple := coupleTreeFilter_isElemGeneric mp hδ hres H horder_eq htest_iff hccc'
    hUN hXN hiterP'N hiterLe'N hG₀ hK hGx hExt0n
  have hG₀N := elem_generic_inter hθM hθReg h1θ hEl (hccc 0)
    (mp.iterP_mem 0) (mp.iterLe_mem 0) (iter_one_mem_elem mp 0) hG₀
  refine ⟨hGx, hExt0n,
    elem_generic_eq_of_subset hθM hθReg hEl (hiterP'N n) (hiterLe'N n) hGx' hcouple ?_⟩
  intro p hpG'
  obtain ⟨hpP, hpN⟩ := hGx'.subset p hpG'
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
  have ⟨haN, huN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hpN
  have hur : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
  have hprP : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩
  have hprN := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN
    (elemSubmodel_restrict_mem_h hθM hθReg hEl huN hδN)
  have hpr_le : (S'.iters n).poset.Le (ZFSet.pair a u) (ZFSet.pair a (restrict u δ)) :=
    (S'.iters n).le_iff.mpr ⟨ha, hu, ha,
      mem_pool.mpr ((mem_pool.mp hur).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h),
      (extraZeroLift s c n).le_refl a ha,
      (S'.iters n).extends_of_subset ha (mem_pool.mp hu)
        ((mem_pool.mp hur).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
        fun _ h ↦ (mem_restrict.mp h).1⟩
  have hpr_in : ZFSet.pair a (restrict u δ) ∈ G_x :=
    ⟨hprP, hGx'.upward hpG' hpr_le.mem_right hprN hpr_le⟩
  refine ⟨hpP, hpN, a, u, rfl, hpr_in, fun hδu ↦ ?_⟩
  obtain ⟨γ, hγΩ, hγN, r_fa, hrfaG, hfa⟩ :=
    elem_fromAbove_hit mp (H n) (hUN n) (hXN n) hGx hpP hpN hδu
  have hL := ((H 0).tree.system hGn).levels
  obtain ⟨l, hlω, hnb⟩ := treeBranchNodes_exists_level hL hK hγΩ
  have hωN := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨_, mp.iterP_mem n⟩
  have hlN : l ∈ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega hlω
  have hnodeN : ZFSet.pair γ l ∈ N := elemSubmodel_pair_mem hθM hθReg hωθ hEl hγN hlN
  have hnodeM : ZFSet.pair γ l ∈ s.middle.carrier :=
    pair_mem (TransitiveModel.trans aleph1In_mem hγΩ) (TransitiveModel.trans omega_mem hlω)
  have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
    (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
  have heuN := elemSubmodel_apply_mem_h hθM hθReg hEl huN hδN
  obtain ⟨r_d, hrdG, hdec⟩ := elem_decide_node_in_region mp (H n) (hXN n) hGx
    hnodeM hnodeN heu heuN
  rcases hdec with hpos | hneg
  · exact ⟨ZFSet.pair γ l, hnb, hnodeN, r_d, hrdG,
      forcesMem_of_d0f_mem (H n) (hGx.subset r_d hrdG).1 hnodeM heu hpos⟩
  · exfalso
    obtain ⟨r_c0, hrc0G, e_c0, he_c0, he_c0N, hfc0⟩ :=
      exists_entry_cone_in_gx mp (H 0) (hUN 0) (hXN 0) hG₀N hγΩ hγN hlω
    obtain ⟨a_c0, ha_c0, u_c0, hu_c0, rfl⟩ := ZFSet.mem_prod.mp (hG₀N.subset r_c0 hrc0G).1
    have hpc0_ins := le_insert_entry_iet (S'.iters 0) hδ ha_c0 hu_c0 he_c0
    have ⟨hac0N, huc0N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl (hG₀N.subset _ hrc0G).2
    have hpc0N : ZFSet.pair a_c0 (insert (ZFSet.pair δ e_c0) u_c0) ∈ N :=
      elemSubmodel_pair_mem hθM hθReg hωθ hEl hac0N
        (elemSubmodel_insert_mem_h hθM hθReg hωθ hEl
          (elemSubmodel_pair_mem hθM hθReg hωθ hEl hδN he_c0N) huc0N)
    have hpc0_in_couple : ZFSet.pair a_c0 (insert (ZFSet.pair δ e_c0) u_c0) ∈
        coupleTreeFilter S S' X 0 N { p | p ∈ G₀ ∧ p ∈ N } (treeBranchNodes Ω π K) :=
      ⟨hpc0_ins.1, hpc0N, a_c0, insert (ZFSet.pair δ e_c0) u_c0, rfl,
        by rw [restrict_insert_self_iet hu_c0]; exact hrc0G,
        fun _ ↦ ⟨ZFSet.pair γ l, hnb, hnodeN, ZFSet.pair a_c0 u_c0, hrc0G,
          by rw [apply_insert_self_iet hu_c0]
             exact forces_mem_of_cone (H 0) (hG₀N.subset _ hrc0G).1 he_c0 hγΩ hlω hfc0⟩⟩
    have hpc0_in_G₀' : ZFSet.pair a_c0 (insert (ZFSet.pair δ e_c0) u_c0) ∈ G₀' :=
      (hG₀_eq.symm ▸ hpc0_in_couple).1
    obtain ⟨p₁, hp₁G, hp₁le⟩ := (hExt0n' _ hpc0_ins.1 hpc0N).mp hpc0_in_G₀'
    have hp₁le' : (S'.iters n).poset.Le p₁
        (apply (S'.emb 0 n).fn (ZFSet.pair a_c0 (insert (ZFSet.pair δ e_c0) u_c0))) := by
      simpa only [Nat.zero_add] using hp₁le
    obtain ⟨p₂, hp₂G, hp₂1, hp₂p⟩ := hGx'.directed hp₁G hpG'
    obtain ⟨p₃, hp₃G, hp₃2, hp₃fa⟩ := hGx'.directed hp₂G hrfaG.2
    obtain ⟨p₄, hp₄G, hp₄3, hp₄d⟩ := hGx'.directed hp₃G hrdG.2
    obtain ⟨b, hb, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hGx'.subset p₄ hp₄G).1
    have hwr : restrict w δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hw).cut (S.iters n).mem)
    have hbrP : ZFSet.pair b (restrict w δ) ∈ (S.iters n).poset.P :=
      ZFSet.pair_mem_prod.mpr ⟨hb, hwr⟩
    obtain ⟨a_cn, u_cn, hpe1, hpe2, hδ_eq⟩ := tree_emb_pair_eq hkind_fn hkind_dom hkinds' 0 n
      ha_c0 (ZFSet.pair_mem_prod.mp hpc0_ins.1).2
    rw [restrict_insert_self_iet hu_c0] at hpe2
    obtain ⟨hδ_cn, hcn_eq⟩ := hδ_eq (mem_dom.mpr ⟨e_c0, ZFSet.mem_insert _ _⟩)
    rw [apply_insert_self_iet hu_c0] at hcn_eq
    have hpe1' : apply (S'.emb 0 n).fn (ZFSet.pair a_c0 (insert (ZFSet.pair δ e_c0) u_c0)) =
        ZFSet.pair a_cn u_cn := by simpa only [Nat.zero_add] using hpe1
    have h4_pc : (S'.iters n).poset.Le (ZFSet.pair b w) (ZFSet.pair a_cn u_cn) :=
      hpe1' ▸ ((hp₄3.trans hp₃2).trans hp₂1).trans hp₁le'
    have h4_p : (S'.iters n).poset.Le (ZFSet.pair b w) (ZFSet.pair a u) :=
      (hp₄3.trans hp₃2).trans hp₂p
    have hδw : δ ∈ dom w := ((S'.iters n).le_iff.mp h4_p).2.2.2.2.2.1 hδu
    have hew := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hw).sub
      (pair_apply_mem (mem_pool.mp hw).fn hδw))).2
    have hsub_u : ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair b (restrict w δ)))
        (ZFSet.pair (apply w δ) (apply u δ)) ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (X n) true :=
      (htest_iff n b hb (restrict w δ) hwr (apply w δ) hew (apply u δ) heu).mp
        (((S'.iters n).le_iff.mp h4_p).2.2.2.2.2.2 δ hδu)
    have hsub_c_row : ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair b (restrict w δ)))
        (ZFSet.pair (apply w δ) e_c0) ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (X n) true :=
      (htest_iff n b hb (restrict w δ) hwr (apply w δ) hew e_c0 he_c0).mp
        (hcn_eq ▸ ((S'.iters n).le_iff.mp h4_pc).2.2.2.2.2.2 δ hδ_cn)
    have hle_res_of : ∀ r, r ∈ (S.iters n).poset.P →
        (S'.iters n).poset.Le (ZFSet.pair b w) r →
        (S.iters n).poset.Le (ZFSet.pair b (restrict w δ)) r := fun r hrP hle' ↦ by
      obtain ⟨ar, har, ur, hur, rfl⟩ := ZFSet.mem_prod.mp hrP
      have h1 := (S'.iters n).le_iff.mp hle'
      exact (S.iters n).le_iff.mpr ⟨hb, hwr, har, hur, h1.2.2.2.2.1,
        fun l hl ↦ by
          have hld := (mem_pool.mp hur).bound hl
          obtain ⟨y, hy⟩ := mem_dom.mp (h1.2.2.2.2.2.1 hl)
          exact mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩,
        fun l hl ↦ by
          have hld := (mem_pool.mp hur).bound hl
          have hrl : restrict (restrict w δ) l = restrict w l := by
            ext z; simp only [mem_restrict]
            exact ⟨fun ⟨⟨h1, _⟩, j, hj, y, he⟩ ↦ ⟨h1, j, hj, y, he⟩,
              fun ⟨h1, j, hj, y, he⟩ ↦
                ⟨⟨h1, j, (S.iters n).ord.isTransitive l hld hj, y, he⟩, j, hj, y, he⟩⟩
          have hwl := apply_eq_of_mem (mem_pool.mp hwr).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hw).fn
              (h1.2.2.2.2.2.1 hl), hld⟩)
          rw [hrl, hwl]; simpa only [PairTest, hlt_eq n l hld] using h1.2.2.2.2.2.2 l hl⟩
    have hbr_fa := hle_res_of r_fa (hGx.subset r_fa hrfaG).1 (hp₄3.trans hp₃fa)
    have hbr_d := hle_res_of r_d (hGx.subset r_d hrdG).1 hp₄d
    have hbr_c : (S.iters n).poset.Le (ZFSet.pair b (restrict w δ))
        (apply (S.emb 0 n).fn (ZFSet.pair a_c0 u_c0)) := by
      have hembP : apply (S.emb 0 n).fn (ZFSet.pair a_c0 u_c0) ∈ (S.iters n).poset.P := by
        simpa only [Nat.zero_add] using
          apply_mem_codomain (S.emb 0 n).isFunc (hG₀N.subset _ hrc0G).1
      have hpe2' : apply (S.emb 0 n).fn (ZFSet.pair a_c0 u_c0) =
          ZFSet.pair a_cn (restrict u_cn δ) := by simpa only [Nat.zero_add] using hpe2
      rw [hpe2'] at hembP ⊢
      obtain ⟨hac', huc'⟩ := ZFSet.pair_mem_prod.mp hembP
      have h1 := (S'.iters n).le_iff.mp h4_pc
      exact (S.iters n).le_iff.mpr ⟨hb, hwr, hac', huc', h1.2.2.2.2.1,
        fun l hl ↦ by
          have hld := (mem_pool.mp huc').bound hl
          obtain ⟨y, hy⟩ := mem_dom.mp (h1.2.2.2.2.2.1 (by
            obtain ⟨z, hz⟩ := mem_dom.mp hl; exact mem_dom.mpr ⟨z, (mem_restrict.mp hz).1⟩))
          exact mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩,
        fun l hl ↦ by
          have hld := (mem_pool.mp huc').bound hl
          have hlu : l ∈ dom u_cn := by
            obtain ⟨z, hz⟩ := mem_dom.mp hl; exact mem_dom.mpr ⟨z, (mem_restrict.mp hz).1⟩
          have hrl : restrict (restrict w δ) l = restrict w l := by
            ext z; simp only [mem_restrict]
            exact ⟨fun ⟨⟨h1, _⟩, j, hj, y, he⟩ ↦ ⟨h1, j, hj, y, he⟩,
              fun ⟨h1, j, hj, y, he⟩ ↦
                ⟨⟨h1, j, (S.iters n).ord.isTransitive l hld hj, y, he⟩, j, hj, y, he⟩⟩
          have hwl := apply_eq_of_mem (mem_pool.mp hwr).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hw).fn
              (h1.2.2.2.2.2.1 hlu), hld⟩)
          have huc_l := apply_eq_of_mem (mem_pool.mp huc').fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp h1.2.2.2.1).fn hlu, hld⟩)
          rw [hrl, hwl, huc_l]; simpa only [PairTest, hlt_eq n l hld] using h1.2.2.2.2.2.2 l hlu⟩
    have hfa_br := hfa.mono ((normPoset_le hbrP (hGx.subset r_fa hrfaG).1).mpr hbr_fa)
    have hfm_node := forces_node_of_cone_sub_and_fromAbove (H n) hbrP heu hew hγΩ hlω hfa_br hsub_u
      fun G₁ hG₁n hbrG₁ ↦ by
        let G₁_raw : Set ZFSet.{u} :=
          { r | r ∈ (S.iters n).poset.P ∧ normElem (S.iters n).poset.one r ∈ G₁ }
        have hG₁_raw : IsGeneric (S.iters n).poset G₁_raw := by
          refine ⟨⟨fun _ h ↦ h.1, ⟨(S.iters n).poset.one_mem_P, by
              have : normElem (S.iters n).poset.one (S.iters n).poset.one =
                  (normPoset (S.iters n).poset).one := by simp [normElem, normPoset_one]
              rw [this]; exact hG₁n.one_mem⟩,
            fun {p q} hp hq hle ↦ ⟨hq, hG₁n.upward hp.2 (mem_normDom.mpr ⟨_, hq, rfl⟩)
              ((normPoset_le hp.1 hq).mpr hle)⟩,
            fun {p q} hp hq ↦ by
              obtain ⟨z, hz, hzp, hzq⟩ := hG₁n.directed hp.2 hq.2
              obtain ⟨r, hr, rfl⟩ := mem_normDom.mp (hG₁n.subset hz)
              exact ⟨r, ⟨hr, hz⟩, (normPoset_le hr hp.1).mp hzp,
                (normPoset_le hr hq.1).mp hzq⟩⟩,
            fun D hDM hDD ↦ by
              let DN := ZFSet.sep (fun z ↦ ∃ r ∈ D, z = normElem (S.iters n).poset.one r)
                (normPoset (S.iters n).poset).P
              have hDNM : DN ∈ s.middle.carrier := by
                have hne := definable2_normElem_tg (S.iters n).poset.one (S.iters n).poset.one_mem
                exact sep_mem_of_definable (by zfdef [hne]) (normPoset (S.iters n).poset).P_mem
              obtain ⟨z, hzG, hzD⟩ := hG₁n.meets_dense DN hDNM fun z hz ↦ by
                obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hz
                obtain ⟨r, hrD, hrq⟩ := hDD q hq
                exact ⟨normElem (S.iters n).poset.one r,
                  ZFSet.mem_sep.mpr ⟨mem_normDom.mpr ⟨r, hrq.mem_left, rfl⟩, r, hrD, rfl⟩,
                  (normPoset_le hrq.mem_left hq).mpr hrq⟩
              obtain ⟨r, hrD, rfl⟩ := (ZFSet.mem_sep.mp hzD).2
              have hrP : r ∈ (S.iters n).poset.P := by
                obtain ⟨r', hr', he⟩ := mem_normDom.mp (hG₁n.subset hzG)
                have hrr' : r = r' := by
                  by_cases h1 : r = (S.iters n).poset.one
                  · subst h1
                    by_contra hne
                    have hne' : r' ≠ (S.iters n).poset.one := fun h ↦ hne h.symm
                    simp only [normElem, ite_eq_right hne', ite_true] at he
                    exact ZFSet.notMem_empty r' (by rw [he]; exact ZFSet.mem_singleton.mpr rfl)
                  · by_cases h2 : r' = (S.iters n).poset.one
                    · subst h2; simp only [normElem, ite_eq_right h1, ite_true] at he
                      exact (ZFSet.notMem_empty r
                        (by rw [← he]; exact ZFSet.mem_singleton.mpr rfl)).elim
                    · simp only [normElem, ite_eq_right h1, ite_eq_right h2] at he
                      exact ZFSet.mem_singleton.mp (he ▸ ZFSet.mem_singleton.mpr rfl)
                exact hrr' ▸ hr'
              exact ⟨r, ⟨hrP, hzG⟩, hrD⟩⟩
        have hG₁_eq : normFilter (S.iters n).poset G₁_raw = G₁ := Set.ext fun z ↦
          ⟨fun ⟨_, hr, he⟩ ↦ he ▸ hr.2,
           fun hz ↦ by
             obtain ⟨r, hr, rfl⟩ := mem_normDom.mp (hG₁n.subset hz)
             exact ⟨r, ⟨hr, hz⟩, rfl⟩⟩
        rw [← hG₁_eq] at hbrG₁ ⊢
        have hbr_in_raw : ZFSet.pair b (restrict w δ) ∈ G₁_raw := by
          obtain ⟨r, hr, he⟩ := hbrG₁
          have hrr : ZFSet.pair b (restrict w δ) = r := by
            by_cases h1 : ZFSet.pair b (restrict w δ) = (S.iters n).poset.one
            · by_cases h2 : r = (S.iters n).poset.one
              · exact h1.trans h2.symm
              · simp only [normElem, ite_eq_left h1, ite_eq_right h2] at he
                exact (ZFSet.notMem_empty r (he ▸ ZFSet.mem_singleton.mpr rfl)).elim
            · by_cases h2 : r = (S.iters n).poset.one
              · simp only [normElem, ite_eq_right h1, ite_eq_left h2] at he
                exact (ZFSet.notMem_empty _ (he.symm ▸ ZFSet.mem_singleton.mpr rfl)).elim
              · simp only [normElem, ite_eq_right h1, ite_eq_right h2] at he
                exact ZFSet.mem_singleton.mp (he ▸ ZFSet.mem_singleton.mpr rfl)
          exact hrr ▸ hr
        have hsub_ec : val (normFilter (S.iters n).poset G₁_raw) (apply (X n) (apply w δ)) ⊆
            val (normFilter (S.iters n).poset G₁_raw) (apply (X n) e_c0) :=
          ((H n).row_iff (mem_normDom.mpr ⟨ZFSet.pair b (restrict w δ), hbrP, rfl⟩) hew he_c0).mp
            hsub_c_row _ (normFilter_generic hG₁_raw) hbrG₁
        have heq_ec : val (normFilter (S.iters n).poset G₁_raw) (apply (X n) e_c0) =
            cone Ω (apply (val (normFilter (S.iters n).poset G₁_raw) (U n)) Ω) γ l := by
          have hρMc : ∀ i, envCons (check (normPoset (S.iters 0).poset).one Ω)
              (envCons (U 0) (envCons (apply (X 0) e_c0)
                (envCons (check (normPoset (S.iters 0).poset).one γ)
                  (envCons (check (normPoset (S.iters 0).poset).one l)
                    (fun _ ↦ check (normPoset (S.iters 0).poset).one ZFSet.omega.{u}))))) i ∈
              s.middle.carrier := fun i ↦ by
            rcases i with _ | _ | _ | _ | _ | _ <;>
              first | exact check_mem (normPoset _).one_mem aleph1In_mem | exact (H 0).tree.mem
                    | exact apply_mem (H 0).mem (TransitiveModel.trans (entries_mem true) he_c0)
                    | exact check_mem (normPoset _).one_mem (TransitiveModel.trans aleph1In_mem hγΩ)
                    | exact check_mem (normPoset _).one_mem (TransitiveModel.trans omega_mem hlω)
                    | exact check_mem (normPoset _).one_mem omega_mem
          have hρNc : ∀ i, IsName (normPoset (S.iters 0).poset).P
              (envCons (check (normPoset (S.iters 0).poset).one Ω)
                (envCons (U 0) (envCons (apply (X 0) e_c0)
                  (envCons (check (normPoset (S.iters 0).poset).one γ)
                    (envCons (check (normPoset (S.iters 0).poset).one l)
                      (fun _ ↦ check (normPoset (S.iters 0).poset).one ZFSet.omega.{u}))))) i) :=
            fun i ↦ by
              rcases i with _ | _ | _ | _ | _ | _ <;>
                first | exact isName_check (normPoset _).one_mem_P Ω | exact (H 0).tree.isName
                      | exact ((H 0).name he_c0).isName
                      | exact isName_check (normPoset _).one_mem_P γ
                      | exact isName_check (normPoset _).one_mem_P l
                      | exact isName_check (normPoset _).one_mem_P ZFSet.omega.{u}
          cases n with
          | zero =>
            have hrc0_in : ZFSet.pair a_c0 u_c0 ∈ G₁_raw :=
              hG₁_raw.upward hbr_in_raw (hG₀N.subset _ hrc0G).1
                (by rwa [S.apply_emb_zero 0 (hG₀N.subset _ hrc0G).1] at hbr_c)
            have hG₁n' := normFilter_generic hG₁_raw
            have hcomp_c : val (normFilter (S.iters 0).poset G₁_raw) ∘
                envCons (check (normPoset (S.iters 0).poset).one Ω)
                  (envCons (U 0) (envCons (apply (X 0) e_c0)
                    (envCons (check (normPoset (S.iters 0).poset).one γ)
                      (envCons (check (normPoset (S.iters 0).poset).one l)
                        (fun _ ↦ check (normPoset (S.iters 0).poset).one ZFSet.omega.{u}))))) =
                envCons Ω (envCons (val (normFilter (S.iters 0).poset G₁_raw) (U 0))
                  (envCons (val (normFilter (S.iters 0).poset G₁_raw) (apply (X 0) e_c0))
                    (envCons γ (envCons l (fun _ ↦ ZFSet.omega.{u}))))) := by
              funext i; rcases i with _ | _ | _ | _ | _ | _ <;>
                first | exact val_check (one := (normPoset _).one) hG₁n'.one_mem _ | rfl
            have hev := (D0F.truth_lemma hG₁n' D0F.coneEqRecordD0 hρMc hρNc).mpr
              ⟨_, ⟨ZFSet.pair a_c0 u_c0, hrc0_in, rfl⟩, hfc0⟩
            rw [hcomp_c] at hev
            exact (D0F.eval_coneEqRecordD0 ((H 0).tree.system hG₁n').levels hγΩ hlω).mp hev
          | succ m =>
            have hG₁_raw' : IsGeneric (S.iters (0 + (m + 1))).poset G₁_raw := by
              simpa only [Nat.zero_add] using hG₁_raw
            have hval_m := hval 0 m G₁_raw hG₁_raw' e_c0 he_c0
            have hord_m := horder_eq 0 m G₁_raw hG₁_raw'
            simp only [Nat.zero_add] at hval_m hord_m
            rw [hval_m, hord_m]
            have hGpre := (S.emb 0 (m + 1)).preimage_isGeneric hG₁_raw'
            have hGpren := normFilter_generic hGpre
            have hrc0_in : ZFSet.pair a_c0 u_c0 ∈ (S.emb 0 (m + 1)).preimage G₁_raw :=
              ⟨(hG₀N.subset _ hrc0G).1, hG₁_raw.upward hbr_in_raw hbr_c.mem_right hbr_c⟩
            have hcomp_c : val (normFilter (S.iters 0).poset ((S.emb 0 (m + 1)).preimage G₁_raw)) ∘
                envCons (check (normPoset (S.iters 0).poset).one Ω)
                  (envCons (U 0) (envCons (apply (X 0) e_c0)
                    (envCons (check (normPoset (S.iters 0).poset).one γ)
                      (envCons (check (normPoset (S.iters 0).poset).one l)
                        (fun _ ↦ check (normPoset (S.iters 0).poset).one ZFSet.omega.{u}))))) =
                envCons Ω (envCons (val (normFilter (S.iters 0).poset
                  ((S.emb 0 (m + 1)).preimage G₁_raw)) (U 0))
                  (envCons (val (normFilter (S.iters 0).poset
                    ((S.emb 0 (m + 1)).preimage G₁_raw)) (apply (X 0) e_c0))
                    (envCons γ (envCons l (fun _ ↦ ZFSet.omega.{u}))))) := by
              funext i; rcases i with _ | _ | _ | _ | _ | _ <;>
                first | exact val_check (one := (normPoset _).one) hGpren.one_mem _ | rfl
            have hev := (D0F.truth_lemma hGpren D0F.coneEqRecordD0 hρMc hρNc).mpr
              ⟨_, ⟨ZFSet.pair a_c0 u_c0, hrc0_in, rfl⟩, hfc0⟩
            rw [hcomp_c] at hev
            exact (D0F.eval_coneEqRecordD0 ((H 0).tree.system hGpren).levels hγΩ hlω).mp hev
        exact heq_ec ▸ hsub_ec
    obtain ⟨G_bad, hG_bad, hbr_bad⟩ := exists_generic s.middle (S.iters n).poset hbrP
    have hG_badn := normFilter_generic hG_bad
    have hρMd : ∀ i, envCons (check (normPoset (S.iters n).poset).one (ZFSet.pair γ l))
        (fun _ ↦ apply (X n) (apply u δ)) i ∈ s.middle.carrier := fun i ↦ by
      cases i
      · exact check_mem (normPoset _).one_mem hnodeM
      · exact apply_mem (H n).mem (TransitiveModel.trans (entries_mem true) heu)
    have hρNd : ∀ i, IsName (normPoset (S.iters n).poset).P
        (envCons (check (normPoset (S.iters n).poset).one (ZFSet.pair γ l))
          (fun _ ↦ apply (X n) (apply u δ)) i) := fun i ↦ by
      cases i
      · exact isName_check (normPoset _).one_mem_P _
      · exact ((H n).name heu).isName
    have hnot := (D0F.truth_lemma hG_badn (D0F.mem 0 1).not hρMd hρNd).mpr
      ⟨_, ⟨ZFSet.pair b (restrict w δ), hbr_bad, rfl⟩,
        hneg.mono ((normPoset_le hbrP (hGx.subset r_d hrdG).1).mpr hbr_d)⟩
    have htr := truth_mem hG_badn (hρMd 0) (hρMd 1) (hρNd 0) (hρNd 1)
    simp only [envCons_zero, envCons_succ] at htr
    rw [val_check hG_badn.one_mem] at htr
    have hin := htr.mpr ⟨_, ⟨ZFSet.pair b (restrict w δ), hbr_bad, rfl⟩, hfm_node⟩
    exact hnot (by
      simpa only [D0F.eval, Function.comp_apply, envCons_zero, envCons_succ,
        val_check (one := (normPoset _).one) hG_badn.one_mem] using hin)

end TopologyByExample.Forcing.CaptureWideModels
