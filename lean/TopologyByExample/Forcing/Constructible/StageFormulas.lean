/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.StageBasics
public import TopologyByExample.Forcing.Satisfaction.Definable

/-!
# Coded formulas in the constructible hierarchy

The set of coded formulas, their depth and their order are elements of a level `L_α` a few steps
above `L_ω`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Every formation sequence `g` over `ω` is hereditarily finite and belongs to `lStage ω`. -/
theorem formationSeq_mem_lStage_omega {g x : ZFSet.{u}} (hg : IsFormationSeq ZFSet.omega g x) :
    g ∈ lStage Ordinal.omega0.{u} := by
  obtain ⟨k, hkw, hgF, _, hStep⟩ := hg
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkw
  have hValMem : ∀ m ≤ n, ∀ y, ZFSet.pair (zfNat.{u} m) y ∈ g →
      y ∈ lStage Ordinal.omega0.{u} := by
    intro m
    refine Nat.strong_induction_on m fun m ih hm y hmy => ?_
    have hmDom : zfNat.{u} m ∈ insert (zfNat.{u} n) (zfNat.{u} n) :=
      (zfNat_mem_iff (m := m) (n := n + 1)).mpr (by omega)
    rcases hStep (zfNat m) hmDom y (mem_ran.mpr ⟨zfNat m, hmy⟩) hmy with
      ⟨i, hiw, j, hjw, h | h⟩ | ⟨m₁, hm₁, y₁, _, hm₁y₁, h | h⟩ |
      ⟨m₁, hm₁, m₂, hm₂, y₁, _, y₂, _, hm₁y₁, hm₂y₂, h⟩
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw; obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjw
      exact h ▸ codeFormula_mem_lStage_omega (.mem i' j')
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw; obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjw
      exact h ▸ codeFormula_mem_lStage_omega (.eq i' j')
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
      have hm₁lt := zfNat_mem_iff.mp hm₁
      have hy1 := ih m₁' hm₁lt (by omega) y₁ hm₁y₁
      exact h ▸ pair_mem_lStage_omega (zfNat_mem_lStage_omega 2) hy1
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
      have hm₁lt := zfNat_mem_iff.mp hm₁
      have hy1 := ih m₁' hm₁lt (by omega) y₁ hm₁y₁
      exact h ▸ pair_mem_lStage_omega (zfNat_mem_lStage_omega 4) hy1
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
      obtain ⟨m₂', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₂ (zfNat_mem_omega m))
      have hm₁lt := zfNat_mem_iff.mp hm₁
      have hm₂lt := zfNat_mem_iff.mp hm₂
      have hy1 := ih m₁' hm₁lt (by omega) y₁ hm₁y₁
      have hy2 := ih m₂' hm₂lt (by omega) y₂ hm₂y₂
      exact h ▸ pair_mem_lStage_omega (zfNat_mem_lStage_omega 3) (pair_mem_lStage_omega hy1 hy2)
  have hBuild : ∀ r ≤ n + 1, restrict g (zfNat.{u} r) ∈ lStage Ordinal.omega0.{u} := by
    intro r; induction r with
    | zero =>
      intro _
      have heq : restrict g (zfNat.{u} 0) = ∅ := by
        ext p; simp only [mem_restrict, ZFSet.notMem_empty, iff_false]
        rintro ⟨_, _, hk, _, _⟩; exact ZFSet.notMem_empty _ hk
      exact heq ▸ empty_mem_lStage_omega
    | succ r ih =>
      intro hr
      have hrDom : zfNat.{u} r ∈ insert (zfNat.{u} n) (zfNat.{u} n) :=
        (zfNat_mem_iff (m := r) (n := n + 1)).mpr (by omega)
      obtain ⟨y, hry, _⟩ := hgF.2 (zfNat r) hrDom
      have heq : restrict g (zfNat.{u} (r + 1)) =
          insert (ZFSet.pair (zfNat.{u} r) y) (restrict g (zfNat.{u} r)) := by
        ext p; rw [mem_restrict, ZFSet.mem_insert_iff, mem_restrict]
        constructor
        · rintro ⟨hpg, m, hmr1, v, rfl⟩
          rcases ZFSet.mem_insert_iff.mp hmr1 with rfl | hmr
          · exact Or.inl (congrArg (ZFSet.pair _) ((isFunction_of_isFunc hgF).2 _ _ _ hpg hry))
          · exact Or.inr ⟨hpg, m, hmr, v, rfl⟩
        · rintro (rfl | ⟨hpg, m, hmr, v, rfl⟩)
          · exact ⟨hry, zfNat r, ZFSet.mem_insert _ _, y, rfl⟩
          · exact ⟨hpg, m, ZFSet.mem_insert_of_mem _ hmr, v, rfl⟩
      rw [heq]
      exact insert_mem_lStage_omega
        (pair_mem_lStage_omega (zfNat_mem_lStage_omega r) (hValMem r (by omega) y hry))
        (ih (by omega))
  have hgEq : g = restrict g (zfNat.{u} (n + 1)) := by
    ext p; rw [mem_restrict]
    exact ⟨fun hpg => let ⟨m, hm, v, _, heq⟩ := ZFSet.mem_prod.mp (hgF.1 hpg);
      ⟨hpg, m, hm, v, heq⟩, And.left⟩
  exact hgEq ▸ hBuild (n + 1) le_rfl

theorem codedFormulas_mem_lStage :
    codedFormulas.{u} ∈ lStage (ordAddNat Ordinal.omega0.{u} 2) := by
  let α := ordAddNat Ordinal.omega0.{u} 1
  have hW : ZFSet.omega.{u} ∈ lStage α := omega_mem_lStage_omega_succ
  have hL : lStage Ordinal.omega0.{u} ∈ lStage α := lStage_mem_lStage_succ Ordinal.omega0
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ g ∈ ρ 2, IsFormationSeq (ρ 1) g (ρ 0)) :=
    PureDelta0.bex 2 (pureDelta0_isFormationSeq 2 0 1)
  have hEq : codedFormulas.{u} =
      ZFSet.sep (fun x => ∃ g ∈ lStage Ordinal.omega0.{u}, IsFormationSeq ZFSet.omega g x)
        (lStage α) := by
    ext x; rw [ZFSet.mem_sep]
    constructor
    · intro hx
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hx
      have hxm : codeFormula.{u} φ ∈ lStage α :=
        lStage_mono (Order.le_succ _) (codeFormula_mem_lStage_omega φ)
      obtain ⟨g, _, hg⟩ := exists_formationSeq_in (T := Set.univ)
        (fun _ _ _ _ => trivial) trivial (fun _ _ _ _ => trivial) (fun _ _ => trivial) φ
      exact ⟨hxm, g, formationSeq_mem_lStage_omega hg, hg⟩
    · rintro ⟨_, g, _, hg⟩; exact mem_codedFormulas_of_isFormationSeq hg
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 hP [ZFSet.omega, lStage Ordinal.omega0]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl <;> assumption)

/-- Finite local depth witness on `ran g` for a formation sequence `g`. -/
private def IsLocalDepth (w g d : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (ran g) w d ∧
  (∀ c ∈ ran g, ∀ i ∈ w, ∀ j ∈ w,
    (c = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∨ c = ZFSet.pair (zfNat 1) (ZFSet.pair i j)) →
      ZFSet.pair c (zfNat 0) ∈ d) ∧
  (∀ c ∈ ran g, ∀ c₁ ∈ ran g, ∀ m ∈ w,
    (c = ZFSet.pair (zfNat 2) c₁ ∨ c = ZFSet.pair (zfNat 4) c₁) →
      ZFSet.pair c₁ m ∈ d → ZFSet.pair c (insert m m) ∈ d) ∧
  (∀ c ∈ ran g, ∀ c₁ ∈ ran g, ∀ c₂ ∈ ran g, ∀ m₁ ∈ w, ∀ m₂ ∈ w,
    c = ZFSet.pair (zfNat 3) (ZFSet.pair c₁ c₂) →
      ZFSet.pair c₁ m₁ ∈ d → ZFSet.pair c₂ m₂ ∈ d →
        ZFSet.pair c (insert (m₁ ∪ m₂) (m₁ ∪ m₂)) ∈ d)

private theorem pureDelta0_isLocalDepth (w g d : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsLocalDepth (ρ w) (ρ g) (ρ d)) := by
  have hFunc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.IsFunc (ran (ρ g)) (ρ w) (ρ d)) := by
    have h := (PureDelta0.ball d (PureDelta0.bex_pair 0
      ((PureDelta0.mem_ran 1 (g + 3)).and (PureDelta0.mem 0 (w + 3))))).and
      (PureDelta0.ball_ran g (PureDelta0.bex (w + 1) ((PureDelta0.pair_mem 1 0 (d + 2)).and
        (PureDelta0.ball (w + 2) ((PureDelta0.pair_mem 2 0 (d + 3)).imp (PureDelta0.eq 0 1))))))
    refine h.of_iff fun ρ => ⟨?_, ?_⟩
    · rintro ⟨hSub, hTot⟩
      refine ⟨fun p hp => ?_, fun c hc => ?_⟩
      · obtain ⟨c, m, rfl, hc, hm⟩ := hSub p hp
        exact ZFSet.pair_mem_prod.mpr ⟨hc, hm⟩
      · obtain ⟨m, _, hcm, hu⟩ := hTot c hc
        refine ⟨m, hcm, fun m' hm' => ?_⟩
        obtain ⟨_, m'', hp, _, hm''⟩ := hSub _ hm'
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
        exact hu m' hm'' hm'
    · rintro ⟨hSub, hTot⟩
      refine ⟨fun p hp => ?_, fun c hc => ?_⟩
      · obtain ⟨c, hc, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hSub hp)
        exact ⟨c, m, rfl, hc, hm⟩
      · obtain ⟨m, hcm, hu⟩ := hTot c hc
        exact ⟨m, (ZFSet.pair_mem_prod.mp (hSub hcm)).2, hcm, fun m' _ hm' => hu m' hm'⟩
  have hAt : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ c ∈ ran (ρ g), ∀ i ∈ ρ w, ∀ j ∈ ρ w,
        (c = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∨ c = ZFSet.pair (zfNat 1) (ZFSet.pair i j)) →
          ZFSet.pair c (zfNat 0) ∈ ρ d) := by
    have hPair0 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ 2) (zfNat.{u} 0) ∈ ρ (d + 3)) :=
      (PureDelta0.bex_pair_mem (d + 3) ((PureDelta0.eq 1 4).and (PureDelta0.isNat 0 0))).of_iff
        fun ρ => ⟨fun ⟨a, b, hp, h1, h2⟩ => by
            simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at hp; exact hp,
          fun hp => ⟨ρ 2, zfNat 0, hp, rfl, rfl⟩⟩
    exact PureDelta0.ball_ran g (PureDelta0.ball (w + 1) (PureDelta0.ball (w + 2)
      (((PureDelta0.isTaggedPair 0 1 0 2).or (PureDelta0.isTaggedPair 1 1 0 2)).imp hPair0)))
  have hUn : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ c ∈ ran (ρ g), ∀ c₁ ∈ ran (ρ g), ∀ m ∈ ρ w,
        (c = ZFSet.pair (zfNat 2) c₁ ∨ c = ZFSet.pair (zfNat 4) c₁) →
          ZFSet.pair c₁ m ∈ ρ d → ZFSet.pair c (insert m m) ∈ ρ d) := by
    have hPairS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ 2) (insert (ρ 0) (ρ 0)) ∈ ρ (d + 3)) :=
      (PureDelta0.bex_pair_mem (d + 3) ((PureDelta0.eq 1 4).and (PureDelta0.isSucc 2 0))).of_iff
        fun ρ => ⟨fun ⟨a, b, hp, h1, h2⟩ => by
            simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at hp; exact hp,
          fun hp => ⟨ρ 2, insert (ρ 0) (ρ 0), hp, rfl, rfl⟩⟩
    exact PureDelta0.ball_ran g (PureDelta0.ball_ran (g + 1) (PureDelta0.ball (w + 2)
      (((PureDelta0.isTagged 2 1 2).or (PureDelta0.isTagged 4 1 2)).imp
        ((PureDelta0.pair_mem 1 0 (d + 3)).imp hPairS))))
  have hBin : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ c ∈ ran (ρ g), ∀ c₁ ∈ ran (ρ g), ∀ c₂ ∈ ran (ρ g), ∀ m₁ ∈ ρ w, ∀ m₂ ∈ ρ w,
        c = ZFSet.pair (zfNat 3) (ZFSet.pair c₁ c₂) →
          ZFSet.pair c₁ m₁ ∈ ρ d → ZFSet.pair c₂ m₂ ∈ ρ d →
            ZFSet.pair c (insert (m₁ ∪ m₂) (m₁ ∪ m₂)) ∈ ρ d) := by
    have hPairU : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ 4) (insert (ρ 1 ∪ ρ 0) (ρ 1 ∪ ρ 0)) ∈ ρ (d + 5)) :=
      (PureDelta0.bex_pair_mem (d + 5) ((PureDelta0.eq 1 6).and
        (PureDelta0.bex 0 ((PureDelta0.isUnion 4 3 0).and (PureDelta0.isSucc 0 1))))).of_iff
        fun ρ => ⟨fun ⟨a, b, hp, h1, u, _, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at h1 hu hv; rw [h1, hv, hu] at hp; exact hp,
          fun hp => ⟨ρ 4, insert (ρ 1 ∪ ρ 0) (ρ 1 ∪ ρ 0), hp, rfl, ρ 1 ∪ ρ 0,
            ZFSet.mem_insert _ _, rfl, rfl⟩⟩
    exact PureDelta0.ball_ran g (PureDelta0.ball_ran (g + 1) (PureDelta0.ball_ran (g + 2)
      (PureDelta0.ball (w + 3) (PureDelta0.ball (w + 4)
        ((PureDelta0.isTaggedPair 3 3 2 4).imp ((PureDelta0.pair_mem 3 1 (d + 5)).imp
          ((PureDelta0.pair_mem 2 0 (d + 5)).imp hPairU)))))))
  exact (hFunc.and (hAt.and (hUn.and hBin))).of_iff fun _ => Iff.rfl

/-- Every element of `ran g` for a formation sequence `g` over `ω` is a coded formula. -/
theorem ran_formationSeq_subset_codedFormulas {g x : ZFSet.{u}}
    (hg : IsFormationSeq ZFSet.omega g x) : ran g ⊆ codedFormulas.{u} := by
  obtain ⟨k, hkw, hgF, _, hgStep⟩ := hg
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkw
  have hAll : ∀ j ≤ n, ∀ y, ZFSet.pair (zfNat.{u} j) y ∈ g → y ∈ codedFormulas.{u} := by
    intro j; refine Nat.strong_induction_on j fun j ih hj y hjy => ?_
    have hjd : zfNat.{u} j ∈ insert (zfNat.{u} n) (zfNat.{u} n) :=
      (zfNat_mem_iff (m := j) (n := n + 1)).mpr (by omega)
    rcases hgStep (zfNat j) hjd y (mem_ran.mpr ⟨zfNat j, hjy⟩) hjy with
      ⟨i, hiw, j', hjw, h | h⟩ | ⟨m₁, hm₁, y₁, _, hm₁y₁, h | h⟩ |
      ⟨m₁, hm₁, m₂, hm₂, y₁, _, y₂, _, hm₁y₁, hm₂y₂, h⟩
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw; obtain ⟨j'', rfl⟩ := mem_omega_iff.mp hjw
      exact h ▸ codeFormula_mem_codedFormulas (.mem i' j'')
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw; obtain ⟨j'', rfl⟩ := mem_omega_iff.mp hjw
      exact h ▸ codeFormula_mem_codedFormulas (.eq i' j'')
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega j))
      have hm₁lt := zfNat_mem_iff.mp hm₁
      obtain ⟨ψ₁, hψ₁⟩ := mem_codedFormulas.mp (ih m₁' hm₁lt (by omega) y₁ hm₁y₁)
      exact h ▸ hψ₁ ▸ codeFormula_mem_codedFormulas (.not ψ₁)
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega j))
      have hm₁lt := zfNat_mem_iff.mp hm₁
      obtain ⟨ψ₁, hψ₁⟩ := mem_codedFormulas.mp (ih m₁' hm₁lt (by omega) y₁ hm₁y₁)
      exact h ▸ hψ₁ ▸ codeFormula_mem_codedFormulas (.ex ψ₁)
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega j))
      obtain ⟨m₂', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₂ (zfNat_mem_omega j))
      have hm₁lt := zfNat_mem_iff.mp hm₁
      have hm₂lt := zfNat_mem_iff.mp hm₂
      obtain ⟨ψ₁, hψ₁⟩ := mem_codedFormulas.mp (ih m₁' hm₁lt (by omega) y₁ hm₁y₁)
      obtain ⟨ψ₂, hψ₂⟩ := mem_codedFormulas.mp (ih m₂' hm₂lt (by omega) y₂ hm₂y₂)
      exact h ▸ hψ₁ ▸ hψ₂ ▸ codeFormula_mem_codedFormulas (.and ψ₁ ψ₂)
  intro c hc
  obtain ⟨m, hmc⟩ := mem_ran.mp hc
  have hmd := (ZFSet.pair_mem_prod.mp (hgF.1 hmc)).1
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive.mem_trans hmd (zfNat_mem_omega (n + 1)))
  exact hAll r (Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hmd)) c hmc

/-- Helper: every finite set of elements of `lStage ω` lies in `lStage ω`. -/
theorem finite_mem_lStage_omega {s : ZFSet.{u}}
    (hs : ∃ l : List ZFSet.{u}, ∀ z, z ∈ s ↔ z ∈ l)
    (hsub : s ⊆ lStage Ordinal.omega0.{u}) : s ∈ lStage Ordinal.omega0.{u} := by
  obtain ⟨l, hl⟩ := hs
  have hBuild : ∀ (L : List ZFSet.{u}), (∀ x ∈ L, x ∈ lStage Ordinal.omega0.{u}) →
      ZFSet.sep (fun z => z ∈ L) (lStage Ordinal.omega0.{u}) ∈ lStage Ordinal.omega0.{u} := by
    intro L; induction L with
    | nil =>
      intro _
      have h0 : ZFSet.sep (fun z => z ∈ ([] : List ZFSet.{u})) (lStage Ordinal.omega0.{u}) = ∅ := by
        ext z; simp only [List.not_mem_nil, ZFSet.mem_sep, and_false, ZFSet.notMem_empty]
      exact h0 ▸ empty_mem_lStage_omega
    | cons a t ih =>
      intro hL
      have heq : ZFSet.sep (fun z => z ∈ (a :: t)) (lStage Ordinal.omega0.{u}) =
          insert a (ZFSet.sep (fun z => z ∈ t) (lStage Ordinal.omega0.{u})) := by
        ext z; simp only [ZFSet.mem_sep, List.mem_cons, ZFSet.mem_insert_iff]
        constructor
        · rintro ⟨hz, rfl | hzt⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨hz, hzt⟩
        · rintro (rfl | ⟨hz, hzt⟩)
          · exact ⟨hL z (List.mem_cons_self ..), Or.inl rfl⟩
          · exact ⟨hz, Or.inr hzt⟩
      rw [heq]
      exact insert_mem_lStage_omega (hL a (List.mem_cons_self ..))
        (ih fun x hx => hL x (List.mem_cons_of_mem a hx))
  have hsEq : s = ZFSet.sep (fun z => z ∈ l) (lStage Ordinal.omega0.{u}) := by
    ext z; rw [ZFSet.mem_sep, hl z]
    exact ⟨fun h => ⟨hsub ((hl z).mpr h), h⟩, And.right⟩
  rw [hsEq]
  exact hBuild l fun x hx => hsub ((hl x).mpr hx)

/-- Every formation sequence `g` has finite range `ran g` (enumerable as a `List`). -/
theorem ran_formationSeq_finite {g x : ZFSet.{u}}
    (hg : IsFormationSeq ZFSet.omega g x) :
    ∃ l : List ZFSet.{u}, ∀ z, z ∈ ran g ↔ z ∈ l := by
  obtain ⟨k, hkw, hgF, _, _⟩ := hg
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkw
  refine ⟨(List.range (n + 1)).map (fun m => apply g (zfNat.{u} m)), fun z => ?_⟩
  rw [List.mem_map, mem_ran]
  constructor
  · rintro ⟨m, hmz⟩
    have hmd := (ZFSet.pair_mem_prod.mp (hgF.1 hmz)).1
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hmd (zfNat_mem_omega (n + 1)))
    exact ⟨r, List.mem_range.mpr (zfNat_mem_iff.mp hmd),
      apply_eq_of_mem (isFunction_of_isFunc hgF) hmz⟩
  · rintro ⟨r, hr, rfl⟩
    have hrm : zfNat.{u} r ∈ insert (zfNat.{u} n) (zfNat.{u} n) :=
      zfNat_mem_iff.mpr (List.mem_range.mp hr)
    exact ⟨zfNat r, pair_apply_mem (isFunction_of_isFunc hgF) ((dom_eq_of_isFunc hgF).symm ▸ hrm)⟩

theorem formDepth_mem_lStage :
    formDepth.{u} ∈ lStage (ordAddNat Ordinal.omega0.{u} 2) := by
  let α := ordAddNat Ordinal.omega0.{u} 1
  have hW : ZFSet.omega.{u} ∈ lStage α := omega_mem_lStage_omega_succ
  have hL : lStage Ordinal.omega0.{u} ∈ lStage α := lStage_mem_lStage_succ Ordinal.omega0
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c d, ρ 0 = ZFSet.pair c d ∧ ∃ g ∈ ρ 2, ∃ dw ∈ ρ 2,
        IsFormationSeq (ρ 1) g c ∧ IsLocalDepth (ρ 1) g dw ∧ ρ 0 ∈ dw) :=
    PureDelta0.bex_pair 0 (PureDelta0.bex 4 (PureDelta0.bex 5
      ((pureDelta0_isFormationSeq 5 1 3).and
        ((pureDelta0_isLocalDepth 5 1 0).and (PureDelta0.mem 4 0)))))
  have hEq : formDepth.{u} =
      ZFSet.sep (fun p => ∃ c d, p = ZFSet.pair c d ∧
        ∃ g ∈ lStage Ordinal.omega0.{u}, ∃ dw ∈ lStage Ordinal.omega0.{u},
          IsFormationSeq ZFSet.omega g c ∧ IsLocalDepth ZFSet.omega g dw ∧ p ∈ dw) (lStage α) := by
    ext p; rw [ZFSet.mem_sep, mem_formDepth]
    constructor
    · rintro ⟨φ, rfl⟩
      have hpL : ZFSet.pair (codeFormula.{u} φ) (zfNat (formDepthNat φ)) ∈ lStage α :=
        lStage_mono (Order.le_succ _)
          (pair_mem_lStage_omega (codeFormula_mem_lStage_omega φ) (zfNat_mem_lStage_omega _))
      obtain ⟨g, _, hg⟩ := exists_formationSeq_in (T := Set.univ)
        (fun _ _ _ _ => trivial) trivial (fun _ _ _ _ => trivial) (fun _ _ => trivial) φ
      have hgL := formationSeq_mem_lStage_omega hg
      let dw := restrict formDepth.{u} (ran g)
      have hdwMem : ∀ q, q ∈ dw ↔ ∃ c ∈ ran g, ∃ ψ : ZFFormula,
          c = codeFormula.{u} ψ ∧ q = ZFSet.pair c (zfNat.{u} (formDepthNat ψ)) := by
        intro q; rw [mem_restrict]
        constructor
        · rintro ⟨hq, c, hc, v, rfl⟩
          obtain ⟨ψ, hp⟩ := mem_formDepth.mp hq
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact ⟨codeFormula ψ, hc, ψ, rfl, rfl⟩
        · rintro ⟨c, hc, ψ, rfl, rfl⟩
          exact ⟨pair_mem_formDepth.mpr rfl, codeFormula ψ, hc, zfNat (formDepthNat ψ), rfl⟩
      have hdwL : dw ∈ lStage Ordinal.omega0.{u} := by
        obtain ⟨l, hl⟩ := ran_formationSeq_finite hg
        refine finite_mem_lStage_omega
          ⟨l.map (fun c => ZFSet.pair c (apply formDepth.{u} c)), fun q => ?_⟩
          (fun q hq => by
            obtain ⟨_, _, ψ, rfl, rfl⟩ := (hdwMem q).mp hq
            exact pair_mem_lStage_omega (codeFormula_mem_lStage_omega ψ) (zfNat_mem_lStage_omega _))
        rw [List.mem_map, hdwMem]
        constructor
        · rintro ⟨c, hc, ψ, rfl, rfl⟩
          have hF := (isFormDepth_iff (D := formDepth.{u})).mpr rfl |>.1
          exact ⟨codeFormula ψ, (hl _).mp hc, congrArg (ZFSet.pair _)
            (apply_eq_of_mem (isFunction_of_isFunc hF) (pair_mem_formDepth.mpr rfl))⟩
        · rintro ⟨c, hcl, rfl⟩
          have hcRan := (hl c).mpr hcl
          obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hcRan)
          have hF := (isFormDepth_iff (D := formDepth.{u})).mpr rfl |>.1
          exact ⟨codeFormula ψ, hcRan, ψ, rfl, congrArg (ZFSet.pair _)
            (apply_eq_of_mem (isFunction_of_isFunc hF) (pair_mem_formDepth.mpr rfl))⟩
      have hdwLocal : IsLocalDepth ZFSet.omega g dw := by
        have hF := (isFormDepth_iff (D := formDepth.{u})).mpr rfl
        refine ⟨⟨fun q hq => ?_, fun c hc => ?_⟩, fun c hc i hi j hj h => ?_,
          fun c hc c₁ hc₁ m hm h h1 => ?_, fun c hc c₁ hc₁ c₂ hc₂ m₁ hm₁ m₂ hm₂ h h1 h2 => ?_⟩
        · obtain ⟨c, hc, ψ, rfl, rfl⟩ := (hdwMem q).mp hq
          exact ZFSet.pair_mem_prod.mpr ⟨hc, zfNat_mem_omega _⟩
        · obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hc)
          exact ⟨zfNat (formDepthNat ψ), (hdwMem _).mpr ⟨_, hc, ψ, rfl, rfl⟩,
            fun v hv => pair_mem_formDepth.mp (mem_restrict.mp hv).1⟩
        · rcases h with rfl | rfl
          · exact mem_restrict.mpr ⟨(hF.2.1 i hi j hj).1, _, hc, _, rfl⟩
          · exact mem_restrict.mpr ⟨(hF.2.1 i hi j hj).2, _, hc, _, rfl⟩
        · obtain ⟨_, _, ψ₁, rfl, hp⟩ := (hdwMem _).mp h1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rcases h with rfl | rfl
          · exact mem_restrict.mpr
              ⟨(hF.2.2.1 _ (codeFormula_mem_codedFormulas ψ₁) _ hm
                (pair_mem_formDepth.mpr rfl)).1, _, hc, _, rfl⟩
          · exact mem_restrict.mpr
              ⟨(hF.2.2.1 _ (codeFormula_mem_codedFormulas ψ₁) _ hm
                (pair_mem_formDepth.mpr rfl)).2, _, hc, _, rfl⟩
        · obtain ⟨_, _, ψ₁, rfl, hp1⟩ := (hdwMem _).mp h1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
          obtain ⟨_, _, ψ₂, rfl, hp2⟩ := (hdwMem _).mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
          subst h
          exact mem_restrict.mpr
            ⟨hF.2.2.2 _ (codeFormula_mem_codedFormulas ψ₁) _ (codeFormula_mem_codedFormulas ψ₂)
              _ hm₁ _ hm₂ (pair_mem_formDepth.mpr rfl) (pair_mem_formDepth.mpr rfl), _, hc, _, rfl⟩
      refine ⟨hpL, codeFormula φ, zfNat (formDepthNat φ), rfl, g, hgL, dw, hdwL, hg, hdwLocal,
        (hdwMem _).mpr ⟨codeFormula φ, mem_ran.mpr ⟨hg.choose, hg.choose_spec.2.2.1⟩, φ, rfl, rfl⟩⟩
    · rintro ⟨_, c, d, rfl, g, _, dw, _, hg, hdw, hmem⟩
      obtain ⟨k, hkw, hgF, _, hStep⟩ := hg
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkw
      have hAgree : ∀ m ≤ n, ∀ y, ZFSet.pair (zfNat.{u} m) y ∈ g →
          ∃ ψ : ZFFormula, y = codeFormula.{u} ψ ∧
            ZFSet.pair y (zfNat.{u} (formDepthNat ψ)) ∈ dw := by
        intro m
        refine Nat.strong_induction_on m fun m ih hm y hmy => ?_
        have hmd : zfNat.{u} m ∈ insert (zfNat.{u} n) (zfNat.{u} n) :=
          (zfNat_mem_iff (m := m) (n := n + 1)).mpr (by omega)
        have hyRan : y ∈ ran g := mem_ran.mpr ⟨zfNat m, hmy⟩
        rcases hStep (zfNat m) hmd y hyRan hmy with
          ⟨i, hiw, j, hjw, h | h⟩ | ⟨m₁, hm₁, y₁, hy₁Ran, hm₁y₁, h | h⟩ |
          ⟨m₁, hm₁, m₂, hm₂, y₁, hy₁Ran, y₂, hy₂Ran, hm₁y₁, hm₂y₂, h⟩
        · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw; obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjw
          exact ⟨.mem i' j', h, hdw.2.1 y hyRan _ hiw _ hjw (Or.inl h)⟩
        · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw; obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjw
          exact ⟨.eq i' j', h, hdw.2.1 y hyRan _ hiw _ hjw (Or.inr h)⟩
        · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
          have hm₁lt : m₁' < m := zfNat_mem_iff.mp hm₁
          obtain ⟨ψ₁, rfl, h1⟩ := ih m₁' hm₁lt (by omega) y₁ hm₁y₁
          exact ⟨.not ψ₁, h, hdw.2.2.1 y hyRan _ hy₁Ran _ (zfNat_mem_omega _) (Or.inl h) h1⟩
        · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
          have hm₁lt : m₁' < m := zfNat_mem_iff.mp hm₁
          obtain ⟨ψ₁, rfl, h1⟩ := ih m₁' hm₁lt (by omega) y₁ hm₁y₁
          exact ⟨.ex ψ₁, h, hdw.2.2.1 y hyRan _ hy₁Ran _ (zfNat_mem_omega _) (Or.inr h) h1⟩
        · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
          obtain ⟨m₂', rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hm₂ (zfNat_mem_omega m))
          have hm₁lt : m₁' < m := zfNat_mem_iff.mp hm₁
          have hm₂lt : m₂' < m := zfNat_mem_iff.mp hm₂
          obtain ⟨ψ₁, rfl, h1⟩ := ih m₁' hm₁lt (by omega) y₁ hm₁y₁
          obtain ⟨ψ₂, rfl, h2⟩ := ih m₂' hm₂lt (by omega) y₂ hm₂y₂
          have hMax : zfNat.{u} (formDepthNat ψ₁) ∪ zfNat.{u} (formDepthNat ψ₂) =
              zfNat.{u} (max (formDepthNat ψ₁) (formDepthNat ψ₂)) := by
            rcases le_total (formDepthNat ψ₁) (formDepthNat ψ₂) with hle | hle
            · rw [max_eq_right hle]; ext z; rw [ZFSet.mem_union]
              exact ⟨fun hz => hz.elim (fun hz => by
                obtain ⟨r, rfl⟩ := mem_omega_iff.mp
                  (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega _))
                exact zfNat_mem_iff.mpr
                  (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hle)) id, Or.inr⟩
            · rw [max_eq_left hle]; ext z; rw [ZFSet.mem_union]
              exact ⟨fun hz => hz.elim id (fun hz => by
                obtain ⟨r, rfl⟩ := mem_omega_iff.mp
                  (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega _))
                exact zfNat_mem_iff.mpr
                  (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hle)), Or.inl⟩
          have hres := hdw.2.2.2 y hyRan _ hy₁Ran _ hy₂Ran _ (zfNat_mem_omega _) _
            (zfNat_mem_omega _) h h1 h2
          rw [hMax] at hres
          exact ⟨.and ψ₁ ψ₂, h, hres⟩
      have hcRan : c ∈ ran g := (ZFSet.pair_mem_prod.mp (hdw.1.1 hmem)).1
      obtain ⟨m, hmc⟩ := mem_ran.mp hcRan
      have hmd := (ZFSet.pair_mem_prod.mp (hgF.1 hmc)).1
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hmd (zfNat_mem_omega (n + 1)))
      obtain ⟨ψ, rfl, hψ⟩ :=
        hAgree r (Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hmd)) c hmc
      have hdeq : d = zfNat (formDepthNat ψ) := (isFunction_of_isFunc hdw.1).2 _ _ _ hmem hψ
      exact ⟨ψ, hdeq ▸ rfl⟩
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 hP [ZFSet.omega, lStage Ordinal.omega0]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl <;> assumption)

/-- Every formation sequence `g` whose last entry is `codeFormula (.and φ ψ)` has `ran g` closed
under subformulas (every subformula of any element of `ran g` lies in `ran g`). -/
theorem ran_formationSeq_subformula_closed {g x : ZFSet.{u}}
    (hg : IsFormationSeq ZFSet.omega g x) :
    (∀ φ, codeFormula.{u} (.not φ) ∈ ran g → codeFormula.{u} φ ∈ ran g) ∧
    (∀ φ, codeFormula.{u} (.ex φ) ∈ ran g → codeFormula.{u} φ ∈ ran g) ∧
    (∀ φ ψ, codeFormula.{u} (.and φ ψ) ∈ ran g →
      codeFormula.{u} φ ∈ ran g ∧ codeFormula.{u} ψ ∈ ran g) := by
  obtain ⟨k, hkw, hgF, _, hgStep⟩ := hg
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkw
  have hCheck : ∀ c ∈ ran g,
      (∀ φ, c = codeFormula.{u} (.not φ) → codeFormula.{u} φ ∈ ran g) ∧
      (∀ φ, c = codeFormula.{u} (.ex φ) → codeFormula.{u} φ ∈ ran g) ∧
      (∀ φ ψ, c = codeFormula.{u} (.and φ ψ) →
        codeFormula.{u} φ ∈ ran g ∧ codeFormula.{u} ψ ∈ ran g) := by
    intro c hc
    obtain ⟨m, hmc⟩ := mem_ran.mp hc
    have hmd := (ZFSet.pair_mem_prod.mp (hgF.1 hmc)).1
    rcases hgStep m hmd c hc hmc with
      ⟨_, _, _, _, h | h⟩ | ⟨_, _, y₁, hy₁, _, h | h⟩ | ⟨_, _, _, _, y₁, hy₁, y₂, hy₂, _, _, h⟩
    · refine ⟨fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun _ _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim⟩
    · refine ⟨fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun _ _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim⟩
    · refine ⟨fun φ heq => by
          have := (ZFSet.pair_inj.mp (heq.symm.trans h)).2; exact this ▸ hy₁,
        fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun _ _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim⟩
    · refine ⟨fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun φ heq => by
          have := (ZFSet.pair_inj.mp (heq.symm.trans h)).2; exact this ▸ hy₁,
        fun _ _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim⟩
    · refine ⟨fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun φ ψ heq => by
          obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (heq.symm.trans h)).2
          exact ⟨h1 ▸ hy₁, h2 ▸ hy₂⟩⟩
  exact ⟨fun φ h => (hCheck _ h).1 φ rfl, fun φ h => (hCheck _ h).2.1 φ rfl,
    fun φ ψ h => (hCheck _ h).2.2 φ ψ rfl⟩

/-- Restricting `formOrder` to `ran g × ran g` for a formation sequence `g` satisfies
`IsFormOrder`. -/
private theorem isFormOrder_restrict_ran_formationSeq {g x : ZFSet.{u}}
    (hg : IsFormationSeq ZFSet.omega g x) :
    IsFormOrder ZFSet.omega (ran g) formDepth
      (ZFSet.sep (fun q => q ∈ formOrder.{u}) (ZFSet.prod (ran g) (ran g))) := by
  let o := ZFSet.sep (fun q => q ∈ formOrder.{u}) (ZFSet.prod (ran g) (ran g))
  have hSubCl := ran_formationSeq_subformula_closed hg
  have hFull := (isFormOrder_iff (O := formOrder.{u})).mpr rfl
  refine ⟨fun q hq => ?_, fun c₁ hc₁ c₂ hc₂ d₁ hd₁ d₂ hd₂ h1 h2 => ?_⟩
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hq).1
    exact ⟨a, ha, b, hb, rfl⟩
  · have hFullIff := hFull.2 c₁ (ran_formationSeq_subset_codedFormulas hg hc₁)
      c₂ (ran_formationSeq_subset_codedFormulas hg hc₂) d₁ hd₁ d₂ hd₂ h1 h2
    have hmemO : ZFSet.pair c₁ c₂ ∈ o ↔ ZFSet.pair c₁ c₂ ∈ formOrder.{u} := by
      simp only [o, ZFSet.mem_sep, ZFSet.pair_mem_prod, hc₁, hc₂, and_self, true_and]
    rw [hmemO, hFullIff]
    apply or_congr_right; apply and_congr_right; intro _
    apply or_congr_right; apply or_congr_right; apply or_congr
    · constructor
      · rintro ⟨a, haC, b, hbC, (⟨h1', h2'⟩ | ⟨h1', h2'⟩), hord⟩
        · obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp haC
          obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp hbC
          have haG := hSubCl.1 χ₁ (by rw [codeFormula, ← h1']; exact hc₁)
          have hbG := hSubCl.1 χ₂ (by rw [codeFormula, ← h2']; exact hc₂)
          exact ⟨_, haG, _, hbG, Or.inl ⟨h1', h2'⟩,
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haG, hbG⟩, hord⟩⟩
        · obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp haC
          obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp hbC
          have haG := hSubCl.2.1 χ₁ (by rw [codeFormula, ← h1']; exact hc₁)
          have hbG := hSubCl.2.1 χ₂ (by rw [codeFormula, ← h2']; exact hc₂)
          exact ⟨_, haG, _, hbG, Or.inr ⟨h1', h2'⟩,
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haG, hbG⟩, hord⟩⟩
      · rintro ⟨a, haG, b, hbG, htag, hord⟩
        exact ⟨a, ran_formationSeq_subset_codedFormulas hg haG,
          b, ran_formationSeq_subset_codedFormulas hg hbG, htag, (ZFSet.mem_sep.mp hord).2⟩
    · constructor
      · rintro ⟨a₁, ha₁C, a₂, ha₂C, b₁, hb₁C, b₂, hb₂C, h1', h2', hord⟩
        obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp ha₁C
        obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp ha₂C
        obtain ⟨η₁, rfl⟩ := mem_codedFormulas.mp hb₁C
        obtain ⟨η₂, rfl⟩ := mem_codedFormulas.mp hb₂C
        obtain ⟨ha₁G, ha₂G⟩ := hSubCl.2.2 χ₁ χ₂ (by rw [codeFormula, ← h1']; exact hc₁)
        obtain ⟨hb₁G, hb₂G⟩ := hSubCl.2.2 η₁ η₂ (by rw [codeFormula, ← h2']; exact hc₂)
        refine ⟨_, ha₁G, _, ha₂G, _, hb₁G, _, hb₂G, h1', h2', ?_⟩
        rcases hord with hL | ⟨heq, hR⟩
        · exact Or.inl (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha₁G, hb₁G⟩, hL⟩)
        · exact Or.inr ⟨heq, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha₂G, hb₂G⟩, hR⟩⟩
      · rintro ⟨a₁, ha₁G, a₂, ha₂G, b₁, hb₁G, b₂, hb₂G, h1', h2', hord⟩
        refine ⟨a₁, ran_formationSeq_subset_codedFormulas hg ha₁G,
          a₂, ran_formationSeq_subset_codedFormulas hg ha₂G,
          b₁, ran_formationSeq_subset_codedFormulas hg hb₁G,
          b₂, ran_formationSeq_subset_codedFormulas hg hb₂G, h1', h2', ?_⟩
        rcases hord with hL | ⟨heq, hR⟩
        · exact Or.inl (ZFSet.mem_sep.mp hL).2
        · exact Or.inr ⟨heq, (ZFSet.mem_sep.mp hR).2⟩

/-- Any relation `o` satisfying `IsFormOrder ZFSet.omega (ran g) formDepth o` agrees with
`formLt` on pairs of codes in `ran g`. -/
private theorem isFormOrder_agree_ran_formationSeq {g x o : ZFSet.{u}}
    (hg : IsFormationSeq ZFSet.omega g x) (ho : IsFormOrder ZFSet.omega (ran g) formDepth o) :
    ∀ φ ψ : ZFFormula, codeFormula.{u} φ ∈ ran g → codeFormula.{u} ψ ∈ ran g →
      (ZFSet.pair (codeFormula.{u} φ) (codeFormula.{u} ψ) ∈ o ↔ formLt φ ψ) := by
  have hSubCl := ran_formationSeq_subformula_closed hg
  have hSubC := ran_formationSeq_subset_codedFormulas hg
  suffices h : ∀ d, ∀ φ ψ : ZFFormula, formDepthNat φ = d →
      codeFormula.{u} φ ∈ ran g → codeFormula.{u} ψ ∈ ran g →
      (ZFSet.pair (codeFormula.{u} φ) (codeFormula.{u} ψ) ∈ o ↔ formLt φ ψ) from
    fun φ ψ => h (formDepthNat φ) φ ψ rfl
  intro d; refine Nat.strong_induction_on d fun d ih φ ψ hφd hφG hψG => ?_
  have hRel := ho.2 _ hφG _ hψG _ (zfNat_mem_omega _) _ (zfNat_mem_omega _)
    (pair_mem_formDepth.mpr rfl) (pair_mem_formDepth.mpr rfl)
  have hFull := ((isFormOrder_iff (O := formOrder.{u})).mpr rfl).2
    _ (codeFormula_mem_codedFormulas φ) _ (codeFormula_mem_codedFormulas ψ)
    _ (zfNat_mem_omega _) _ (zfNat_mem_omega _)
    (pair_mem_formDepth.mpr rfl) (pair_mem_formDepth.mpr rfl)
  rw [hRel, ← pair_mem_formOrder, hFull]
  apply or_congr_right; apply and_congr_right; intro _
  apply or_congr_right; apply or_congr_right; apply or_congr
  · constructor
    · rintro ⟨a, haG, b, hbG, htag, hord⟩
      obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp (hSubC haG)
      obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp (hSubC hbG)
      have hdlt : formDepthNat χ₁ < d := by
        rcases htag with ⟨h1, _⟩ | ⟨h1, _⟩
        · cases φ <;> try (exfalso; exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1)
          have := codeFormula_injective (ZFSet.pair_inj.mp h1).2
          subst this; simp only [formDepthNat] at hφd; omega
        · cases φ <;> try (exfalso; exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1)
          have := codeFormula_injective (ZFSet.pair_inj.mp h1).2
          subst this; simp only [formDepthNat] at hφd; omega
      exact ⟨_, codeFormula_mem_codedFormulas χ₁, _, codeFormula_mem_codedFormulas χ₂, htag,
        pair_mem_formOrder.mpr ((ih _ hdlt χ₁ χ₂ rfl haG hbG).mp hord)⟩
    · rintro ⟨a, haC, b, hbC, htag, hord⟩
      obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp haC
      obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp hbC
      rcases htag with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · have haG := hSubCl.1 χ₁ (by rw [codeFormula, ← h1]; exact hφG)
        have hbG := hSubCl.1 χ₂ (by rw [codeFormula, ← h2]; exact hψG)
        have hdlt : formDepthNat χ₁ < d := by
          cases φ <;> try (exfalso; exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1)
          have := codeFormula_injective (ZFSet.pair_inj.mp h1).2
          subst this; simp only [formDepthNat] at hφd; omega
        exact ⟨_, haG, _, hbG, Or.inl ⟨h1, h2⟩,
          (ih _ hdlt χ₁ χ₂ rfl haG hbG).mpr (pair_mem_formOrder.mp hord)⟩
      · have haG := hSubCl.2.1 χ₁ (by rw [codeFormula, ← h1]; exact hφG)
        have hbG := hSubCl.2.1 χ₂ (by rw [codeFormula, ← h2]; exact hψG)
        have hdlt : formDepthNat χ₁ < d := by
          cases φ <;> try (exfalso; exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1)
          have := codeFormula_injective (ZFSet.pair_inj.mp h1).2
          subst this; simp only [formDepthNat] at hφd; omega
        exact ⟨_, haG, _, hbG, Or.inr ⟨h1, h2⟩,
          (ih _ hdlt χ₁ χ₂ rfl haG hbG).mpr (pair_mem_formOrder.mp hord)⟩
  · constructor
    · rintro ⟨a₁, ha₁G, a₂, ha₂G, b₁, hb₁G, b₂, hb₂G, h1, h2, hord⟩
      obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp (hSubC ha₁G)
      obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp (hSubC ha₂G)
      obtain ⟨η₁, rfl⟩ := mem_codedFormulas.mp (hSubC hb₁G)
      obtain ⟨η₂, rfl⟩ := mem_codedFormulas.mp (hSubC hb₂G)
      have hdlt1 : formDepthNat χ₁ < d ∧ formDepthNat χ₂ < d := by
        cases φ <;> try (exfalso; exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1)
        obtain ⟨e1, e2⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h1).2
        rw [codeFormula_injective e1, codeFormula_injective e2] at hφd
        simp only [formDepthNat] at hφd; omega
      refine ⟨_, codeFormula_mem_codedFormulas χ₁, _, codeFormula_mem_codedFormulas χ₂,
        _, codeFormula_mem_codedFormulas η₁, _, codeFormula_mem_codedFormulas η₂, h1, h2, ?_⟩
      rcases hord with hL | ⟨heq, hR⟩
      · exact Or.inl (pair_mem_formOrder.mpr ((ih _ hdlt1.1 χ₁ η₁ rfl ha₁G hb₁G).mp hL))
      · exact Or.inr ⟨heq, pair_mem_formOrder.mpr ((ih _ hdlt1.2 χ₂ η₂ rfl ha₂G hb₂G).mp hR)⟩
    · rintro ⟨a₁, ha₁C, a₂, ha₂C, b₁, hb₁C, b₂, hb₂C, h1, h2, hord⟩
      obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp ha₁C
      obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp ha₂C
      obtain ⟨η₁, rfl⟩ := mem_codedFormulas.mp hb₁C
      obtain ⟨η₂, rfl⟩ := mem_codedFormulas.mp hb₂C
      obtain ⟨ha₁G, ha₂G⟩ := hSubCl.2.2 χ₁ χ₂ (by rw [codeFormula, ← h1]; exact hφG)
      obtain ⟨hb₁G, hb₂G⟩ := hSubCl.2.2 η₁ η₂ (by rw [codeFormula, ← h2]; exact hψG)
      have hdlt1 : formDepthNat χ₁ < d ∧ formDepthNat χ₂ < d := by
        cases φ <;> try (exfalso; exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1)
        obtain ⟨e1, e2⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h1).2
        rw [codeFormula_injective e1, codeFormula_injective e2] at hφd
        simp only [formDepthNat] at hφd; omega
      refine ⟨_, ha₁G, _, ha₂G, _, hb₁G, _, hb₂G, h1, h2, ?_⟩
      rcases hord with hL | ⟨heq, hR⟩
      · exact Or.inl ((ih _ hdlt1.1 χ₁ η₁ rfl ha₁G hb₁G).mpr (pair_mem_formOrder.mp hL))
      · exact Or.inr ⟨heq, (ih _ hdlt1.2 χ₂ η₂ rfl ha₂G hb₂G).mpr (pair_mem_formOrder.mp hR)⟩

theorem formOrder_mem_lStage :
    formOrder.{u} ∈ lStage (ordAddNat Ordinal.omega0.{u} 3) := by
  let α := ordAddNat Ordinal.omega0.{u} 2
  have hW : ZFSet.omega.{u} ∈ lStage α :=
    lStage_mono (Order.le_succ _) omega_mem_lStage_omega_succ
  have hL : lStage Ordinal.omega0.{u} ∈ lStage α :=
    lStage_mono (Order.le_succ _) (lStage_mem_lStage_succ Ordinal.omega0)
  have hD : formDepth.{u} ∈ lStage α := formDepth_mem_lStage
  have hIsRan : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 = ran (ρ 1)) :=
    ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
      (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1))).of_iff fun ρ => by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨h1, h2⟩; ext z; exact ⟨h1 z, h2 z⟩
        · intro heq; rw [heq]; exact ⟨fun _ h => h, fun _ h => h⟩
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c₁ c₂, ρ 0 = ZFSet.pair c₁ c₂ ∧
        ∃ g ∈ ρ 2, ∃ U ∈ ρ 2, ∃ o ∈ ρ 2,
          IsFormationSeq (ρ 1) g (ZFSet.pair (zfNat 3) (ZFSet.pair c₁ c₂)) ∧
          U = ran g ∧ IsFormOrder (ρ 1) U (ρ 3) o ∧ ρ 0 ∈ o) := by
    have hFormAnd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        IsFormationSeq (ρ 6) (ρ 2) (ZFSet.pair (zfNat 3) (ZFSet.pair (ρ 4) (ρ 3)))) :=
      (PureDelta0.bex_ran 2 ((PureDelta0.isTaggedPair 3 5 4 0).and
        (pureDelta0_isFormationSeq 7 3 0))).of_iff fun ρ =>
          ⟨fun ⟨z, _, hz, hg⟩ => by
            simp only [envCons_zero, envCons_succ] at hz hg; exact hz ▸ hg,
           fun hg => ⟨_, mem_ran.mpr ⟨hg.choose, hg.choose_spec.2.2.1⟩, rfl, hg⟩⟩
    exact PureDelta0.bex_pair 0 (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 6
      (hFormAnd.and ((hIsRan.reindex fun | 0 => 1 | 1 => 2 | n => n).and
        ((pureDelta0_isFormOrder 6 1 8 0).and (PureDelta0.mem 5 0)))))))
  have hEq : formOrder.{u} =
      ZFSet.sep (fun p => ∃ c₁ c₂, p = ZFSet.pair c₁ c₂ ∧
        ∃ g ∈ lStage Ordinal.omega0.{u}, ∃ U ∈ lStage Ordinal.omega0.{u},
        ∃ o ∈ lStage Ordinal.omega0.{u},
          IsFormationSeq ZFSet.omega g (ZFSet.pair (zfNat 3) (ZFSet.pair c₁ c₂)) ∧
          U = ran g ∧ IsFormOrder ZFSet.omega U formDepth o ∧ p ∈ o) (lStage α) := by
    ext p; rw [ZFSet.mem_sep]
    constructor
    · intro hp
      obtain ⟨c₁, hc₁, c₂, hc₂, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hc₁
      obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hc₂
      have hpL : ZFSet.pair (codeFormula.{u} φ) (codeFormula.{u} ψ) ∈ lStage α :=
        lStage_mono (ordAddNat_le_of_le (by omega : 0 ≤ 2))
          (pair_mem_lStage_omega (codeFormula_mem_lStage_omega φ) (codeFormula_mem_lStage_omega ψ))
      obtain ⟨g, _, hg⟩ := exists_formationSeq_in (T := Set.univ)
        (fun _ _ _ _ => trivial) trivial (fun _ _ _ _ => trivial) (fun _ _ => trivial) (.and φ ψ)
      have hgL := formationSeq_mem_lStage_omega hg
      have hUL : ran g ∈ lStage Ordinal.omega0.{u} :=
        finite_mem_lStage_omega (ran_formationSeq_finite hg) fun c hc => by
          obtain ⟨χ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hc)
          exact codeFormula_mem_lStage_omega χ
      let o := ZFSet.sep (fun q => q ∈ formOrder.{u}) (ZFSet.prod (ran g) (ran g))
      have hoL : o ∈ lStage Ordinal.omega0.{u} := by
        classical
        obtain ⟨l, hl⟩ := ran_formationSeq_finite hg
        refine finite_mem_lStage_omega
          ⟨(l.flatMap fun a => l.map fun b => ZFSet.pair a b).filter
            (fun q => decide (q ∈ formOrder.{u})), fun q => ?_⟩
          (fun q hq => by
            obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hq).1
            obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg ha)
            obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hb)
            exact pair_mem_lStage_omega (codeFormula_mem_lStage_omega χ₁)
              (codeFormula_mem_lStage_omega χ₂))
        simp only [o, ZFSet.mem_sep, ZFSet.mem_prod, List.mem_filter, List.mem_flatMap,
          List.mem_map, decide_eq_true_eq]
        constructor
        · rintro ⟨⟨a, ha, b, hb, rfl⟩, hqo⟩
          exact ⟨⟨a, (hl a).mp ha, b, (hl b).mp hb, rfl⟩, hqo⟩
        · rintro ⟨⟨a, ha, b, hb, rfl⟩, hqo⟩
          exact ⟨⟨a, (hl a).mpr ha, b, (hl b).mpr hb, rfl⟩, hqo⟩
      have hAndRan : codeFormula.{u} (.and φ ψ) ∈ ran g :=
        mem_ran.mpr ⟨hg.choose, hg.choose_spec.2.2.1⟩
      obtain ⟨hφG, hψG⟩ := (ran_formationSeq_subformula_closed hg).2.2 φ ψ hAndRan
      exact ⟨hpL, _, _, rfl, g, hgL, ran g, hUL, o, hoL, hg, rfl,
        isFormOrder_restrict_ran_formationSeq hg,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hφG, hψG⟩, hp⟩⟩
    · rintro ⟨_, c₁, c₂, rfl, g, _, U, _, o, _, hg, rfl, ho, hmem⟩
      obtain ⟨a, haG, b, hbG, hp⟩ := ho.1 _ hmem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg haG)
      obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hbG)
      exact pair_mem_formOrder.mpr (isFormOrder_agree_ran_formationSeq hg ho φ ψ haG hbG |>.mp hmem)
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 hP [ZFSet.omega, lStage Ordinal.omega0, formDepth]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl <;> assumption)

end TopologyByExample.Forcing
