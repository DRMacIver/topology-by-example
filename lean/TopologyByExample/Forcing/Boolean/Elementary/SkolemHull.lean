/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.Axioms
public import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.Layer012
import TopologyByExample.Forcing.Layer018

/-!
# Cardinality and definability of `skolemHull` in arbitrary transitive models

Proves `size_aleph1_skolemHull` (without `V = L`) and `definable2_skolemHull`
for arbitrary `[TransitiveModel V]`, using `FormulaMeta`'s `pure_delta0` tactic.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

/-- Convert any `PureDelta0` predicate into a parameter-free `DefinablePred`. -/
theorem pureDelta0_toDef {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) : DefinablePred V P := by
  obtain ⟨φ, hφ⟩ := hP.toPureFormula
  exact ⟨φ.reindex (fun i ↦ 2 * i), fun _ ↦ ∅, fun _ ↦ empty_mem V, fun ρ hρ ↦ by
    rw [realize_reindex]
    have hc : interleave ρ (fun _ ↦ ∅) ∘ (fun i ↦ 2 * i) = ρ :=
      funext fun i ↦ interleave_even ρ (fun _ ↦ ∅) i
    rw [hc]; exact (hφ V (fun _ _ hu hv ↦ trans hu hv) ρ hρ).symm⟩

/-- Convert a `PureDelta0` predicate into a `DefinablePred` binding `ls` after the first
`k` free variables. -/
theorem pureDelta0_toDefParams {V : Set ZFSet.{u}} [TransitiveModel V] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P)
    (ls : List ZFSet.{u}) (hls : ∀ z ∈ ls, z ∈ V) :
    DefinablePred V (fun ρ ↦ P (fun i ↦ if i < k then ρ i else ls.getD (i - k) ∅)) := by
  obtain ⟨φ, hφ⟩ := hP.toPureFormula
  let ps : ℕ → ZFSet.{u} := fun i ↦ ls.getD i ∅
  have hps : ∀ i, ps i ∈ V := fun i ↦ by
    dsimp only [ps]
    induction ls generalizing i with
    | nil => exact empty_mem V
    | cons a l ih =>
      cases i with
      | zero => exact hls a (by simp)
      | succ i => exact ih (fun z hz ↦ hls z (by simp [hz])) i
  let sh : ℕ → ℕ := fun i ↦ if i < k then 2 * i else 2 * (i - k) + 1
  refine ⟨φ.reindex sh, ps, hps, fun ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  have hc : interleave ρ ps ∘ sh = fun i ↦ if i < k then ρ i else ps (i - k) := by
    funext i; dsimp only [Function.comp_apply, sh]; split_ifs
    · exact interleave_even ρ ps i
    · exact interleave_odd ρ ps (i - k)
  rw [hc]
  exact (hφ V (fun _ _ hu hv ↦ trans hu hv) (fun i ↦ if i < k then ρ i else ps (i - k))
    fun i ↦ by split_ifs <;> [exact hρ _; exact hps _]).symm

/-- The graph of a transfinite recursion is a function. -/
theorem isFunction_wfRecGraph (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (a : ZFSet.{u}) :
    IsFunction (wfRecGraph G a) := by
  refine ⟨fun z hz ↦ let ⟨x, _, h⟩ := mem_wfRecGraph.mp hz; ⟨x, wfRec G x, h⟩,
    fun _ _ _ h1 h2 ↦ ?_⟩
  obtain ⟨_, _, e1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
  obtain ⟨_, _, e2⟩ := mem_wfRecGraph.mp h2; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2; rfl

/-- `⋃₀ (α⁺) = α` for every ordinal `α`. -/
theorem sUnion_insert_self {α : ZFSet.{u}} (hα : α.IsOrdinal) :
    ZFSet.sUnion (insert α α) = α := by
  ext z; rw [ZFSet.mem_sUnion]; constructor
  · rintro ⟨w, hw, hzw⟩
    exact (ZFSet.mem_insert_iff.mp hw).elim (fun h ↦ h ▸ hzw) (fun h ↦ hα.isTransitive _ h hzw)
  · exact fun hz ↦ ⟨α, ZFSet.mem_insert α α, hz⟩

private theorem size_prod_aleph1 {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (ha : a ∈ V) (hb : b ∈ V)
    (h1 : HasInjectionIn V a (aleph1In V)) (h2 : HasInjectionIn V b (aleph1In V)) :
    HasInjectionIn V (ZFSet.prod a b) (aleph1In V) := by
  let a₁ := aleph1In V; have ha₁ : a₁ ∈ V := aleph1In_mem
  obtain ⟨f, hfM, hf⟩ := h1; obtain ⟨g, hgM, hg⟩ := h2
  let h := ZFSet.sep (fun pr ↦ ∃ x ∈ a, ∃ y ∈ b, ∃ u ∈ a₁, ∃ v ∈ a₁,
      pr = ZFSet.pair (ZFSet.pair x y) (ZFSet.pair u v) ∧
      ZFSet.pair x u ∈ f ∧ ZFSet.pair y v ∈ g)
    (ZFSet.prod (ZFSet.prod a b) (ZFSet.prod a₁ a₁))
  have hhM : h ∈ V := by
    have hD : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ∃ u ∈ ρ 3, ∃ v ∈ ρ 3,
          ρ 0 = ZFSet.pair (ZFSet.pair x y) (ZFSet.pair u v) ∧
          ZFSet.pair x u ∈ ρ 4 ∧ ZFSet.pair y v ∈ ρ 5 := by
      pure_delta0
    exact sep_mem_of_definable ((pureDelta0_toDefParams 1 hD [a, b, a₁, f, g] (by
      simp [ha, hb, ha₁, hfM, hgM])).of_iff fun _ _ ↦ by
      simp) (prod_mem (prod_mem ha hb) (prod_mem ha₁ ha₁))
  have hAB : HasInjectionIn V (ZFSet.prod a b) (ZFSet.prod a₁ a₁) := by
    refine ⟨h, hhM, ⟨ZFSet.sep_subset, fun xy hxy ↦ ?_⟩, fun p1 hp1 p2 hp2 uv _ h1 h2 ↦ ?_⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hxy
      obtain ⟨u, hxu, huU⟩ := hf.1.2 x hx; obtain ⟨v, hyv, hvU⟩ := hg.1.2 y hy
      have hu : u ∈ a₁ := (ZFSet.pair_mem_prod.mp (hf.1.1 hxu)).2
      have hv : v ∈ a₁ := (ZFSet.pair_mem_prod.mp (hg.1.1 hyv)).2
      refine ⟨ZFSet.pair u v, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hxy, ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩⟩, x, hx, y, hy, u, hu, v, hv, rfl, hxu, hyv⟩,
        fun uv' h' ↦ ?_⟩
      obtain ⟨_, _, _, _, _, u', _, v', _, e, hxu', hyv'⟩ := ZFSet.mem_sep.mp h'
      obtain ⟨e1, e2⟩ := ZFSet.pair_inj.mp e; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
      rw [e2, huU u' hxu', hvU v' hyv']
    · obtain ⟨_, x1, hx1, y1, hy1, u1, hu1, v1, hv1, e1, hxu1, hyv1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, x2, hx2, y2, hy2, u2, _, v2, _, e2, hxu2, hyv2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨e1a, e1b⟩ := ZFSet.pair_inj.mp e1; obtain ⟨e2a, e2b⟩ := ZFSet.pair_inj.mp e2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e1b.symm.trans e2b)
      rw [e1a, e2a, hf.2 x1 hx1 x2 hx2 u1 hu1 hxu1 hxu2, hg.2 y1 hy1 y2 hy2 v1 hv1 hyv1 hyv2]
  exact hasInjectionIn_trans (prod_mem ha hb) (prod_mem ha₁ ha₁) ha₁ hAB
    (hasInjectionIn_card_prod_self ha₁ isCardinalIn_aleph1In omega_subset_aleph1In)

private def SkolemWit (A R F S Y C w x : ZFSet.{u}) : Prop :=
  ∃ c ∈ C, ∃ s ∈ F, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
    (∃ s' ∈ F, IsConsFinSeq w A x s s' ∧ ZFSet.pair c s' ∈ S) ∧
    (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
      ∀ s' ∈ F, IsConsFinSeq w A x' s s' → ZFSet.pair c s' ∉ S)

private theorem d0_skolemWit :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      SkolemWit (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 0) := by
  unfold SkolemWit
  pure_delta0 [pureDelta0_isConsFinSeq]

private theorem size_aleph1_skolemStep {V : Set ZFSet.{u}} [TransitiveModel V]
    {A R Y : ZFSet.{u}} (hAM : A ∈ V) (hRM : R ∈ V) (hYM : Y ∈ V) (hYA : Y ⊆ A)
    (hWO : IsStrictWellOrder A R) (hYsz : HasInjectionIn V Y (aleph1In V)) :
    HasInjectionIn V (skolemStep A R (finSeqs A) (satRel A) Y) (aleph1In V) := by
  let a₁ := aleph1In V; have ha₁ : a₁ ∈ V := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ V := omega_mem; have hCM : codedFormulas.{u} ∈ V := codedFormulas_mem
  have hFM : finSeqs A ∈ V := finSeqs_mem_of_mem hAM; have hSM : satRel A ∈ V := satRel_mem hAM
  have hFYM : finSeqs Y ∈ V := finSeqs_mem_of_mem hYM
  have hFYsz : HasInjectionIn V (finSeqs Y) a₁ :=
    hasInjectionIn_trans hFYM (finSeqs_mem_of_mem ha₁) ha₁
      (hasInjectionIn_finSeqs_map hYM ha₁ hYsz)
      (hasInjectionIn_finSeqs_card ha₁ isCardinalIn_aleph1In omega_subset_aleph1In
        (finSeqs_mem_of_mem ha₁))
  let D := ZFSet.prod codedFormulas.{u} (finSeqs Y)
  have hDM : D ∈ V := prod_mem hCM hFYM
  have hDsz : HasInjectionIn V D a₁ := size_prod_aleph1 hCM hFYM
    (hasInjectionIn_trans hCM hW ha₁ isCountableIn_codedFormulas
      (hasInjectionIn_of_subset hW omega_subset_aleph1In)) hFYsz
  let Z := ZFSet.sep (SkolemWit A R (finSeqs A) (satRel A) Y codedFormulas.{u} ZFSet.omega.{u}) A
  have hZM : Z ∈ V := sep_mem_of_definable
    ((pureDelta0_toDefParams 1 d0_skolemWit
      [A, R, finSeqs A, satRel A, Y, codedFormulas.{u}, ZFSet.omega.{u}]
      (by simp [hAM, hRM, hFM, hSM, hYM, hCM, hW])).of_iff fun _ _ ↦ by simp) hAM
  have hZsz : HasInjectionIn V Z a₁ := by
    rcases ZFSet.eq_empty_or_nonempty Z with hZ0 | ⟨x₀, hx₀Z⟩
    · rw [hZ0]; exact hasInjectionIn_of_subset (empty_mem V) (ZFSet.empty_subset _)
    · let g := ZFSet.sep (fun pr ↦ ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs Y, ∃ x ∈ Z,
          pr = ZFSet.pair (ZFSet.pair c s) x ∧
          (((∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A x s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
            (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
              ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A x' s s' →
                ZFSet.pair c s' ∉ satRel A)) ∨
           ((∀ y ∈ A, ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A y s s' →
               ZFSet.pair c s' ∉ satRel A) ∧ x = x₀)))
        (ZFSet.prod D Z)
      have hx₀M := trans hZM hx₀Z
      have hgM : g ∈ V := by
        have hD : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
            ∃ c ∈ ρ 1, ∃ s ∈ ρ 2, ∃ x ∈ ρ 3, ρ 0 = ZFSet.pair (ZFSet.pair c s) x ∧
              (((∃ s' ∈ ρ 4, IsConsFinSeq (ρ 5) (ρ 6) x s s' ∧ ZFSet.pair c s' ∈ ρ 7) ∧
                (∀ x' ∈ ρ 6, ZFSet.pair x' x ∈ ρ 8 →
                  ∀ s' ∈ ρ 4, IsConsFinSeq (ρ 5) (ρ 6) x' s s' → ZFSet.pair c s' ∉ ρ 7)) ∨
               ((∀ y ∈ ρ 6, ∀ s' ∈ ρ 4, IsConsFinSeq (ρ 5) (ρ 6) y s s' →
                   ZFSet.pair c s' ∉ ρ 7) ∧ x = ρ 9)) := by
          pure_delta0 [pureDelta0_isConsFinSeq]
        exact sep_mem_of_definable ((pureDelta0_toDefParams 1 hD
          [codedFormulas.{u}, finSeqs Y, Z, finSeqs A, ZFSet.omega.{u}, A, satRel A, R, x₀]
          (by simp [hCM, hFYM, hZM, hFM, hW, hAM, hSM, hRM, hx₀M])).of_iff fun _ _ ↦ by
          simp) (prod_mem hDM hZM)
      have hSurj : HasSurjectionIn V D Z := by
        refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun cs hcs ↦ ?_⟩, fun x hxZ ↦ ?_⟩
        · obtain ⟨c, hcC, s, hsFY, rfl⟩ := ZFSet.mem_prod.mp hcs
          by_cases hex : ∃ y ∈ A, ∃ s' ∈ finSeqs A,
              IsConsFinSeq ZFSet.omega.{u} A y s s' ∧ ZFSet.pair c s' ∈ satRel A
          · let S : Set { z : ZFSet.{u} // z ∈ A } := { y | ∃ s' ∈ finSeqs A,
              IsConsFinSeq ZFSet.omega.{u} A y.val s s' ∧ ZFSet.pair c s' ∈ satRel A }
            have hSne : S.Nonempty := let ⟨y, hyA, h⟩ := hex; ⟨⟨y, hyA⟩, h⟩
            let ySub := hWO.2.2.2.2.min S hSne
            have hyWit := hWO.2.2.2.2.min_mem S hSne
            have hyMin : ∀ x' ∈ A, ZFSet.pair x' ySub.val ∈ R →
                ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A x' s s' →
                  ZFSet.pair c s' ∉ satRel A := fun x' hx' hlt s' hs' hc hs ↦
              hWO.2.2.2.2.not_lt_min S (x := ⟨x', hx'⟩) ⟨s', hs', hc, hs⟩ hlt
            have hsFA : s ∈ finSeqs A :=
              let ⟨n, hn, hf⟩ := mem_finSeqs.mp hsFY
              mem_finSeqs.mpr ⟨n, hn, ⟨fun p hp ↦
                let ⟨j, hj, v, hv, e⟩ := ZFSet.mem_prod.mp (hf.1 hp)
                e ▸ ZFSet.pair_mem_prod.mpr ⟨hj, hYA hv⟩, hf.2⟩⟩
            have hyZ : ySub.val ∈ Z := ZFSet.mem_sep.mpr ⟨ySub.property, c, hcC, s, hsFA,
              fun p hp ↦ let ⟨_, _, hf⟩ := mem_finSeqs.mp hsFY
                let ⟨j, _, v, hv, e⟩ := ZFSet.mem_prod.mp (hf.1 hp); ⟨j, v, e, hv⟩, hyWit, hyMin⟩
            refine ⟨ySub.val, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hcs, hyZ⟩,
              c, hcC, s, hsFY, ySub.val, hyZ, rfl, .inl ⟨hyWit, hyMin⟩⟩, fun y' hy' ↦ ?_⟩
            obtain ⟨_, _, _, _, _, _, hy'Z, hp, ⟨hy'Wit, hy'Min⟩ | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hy'
            · obtain ⟨e, rfl⟩ := ZFSet.pair_inj.mp hp; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
              rcases hWO.2.2.2.1 y' (ZFSet.mem_sep.mp hy'Z).1 ySub.val ySub.property with h | h | h
              · obtain ⟨s', hs', hc, hs⟩ := hy'Wit
                exact (hyMin _ (ZFSet.mem_sep.mp hy'Z).1 h _ hs' hc hs).elim
              · exact h
              · obtain ⟨s', hs', hc, hs⟩ := hyWit
                exact (hy'Min _ ySub.property h _ hs' hc hs).elim
            · obtain ⟨e, _⟩ := ZFSet.pair_inj.mp hp; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
              obtain ⟨s', hs', hc, hs⟩ := hyWit; exact (hNo _ ySub.property _ hs' hc hs).elim
          · push Not at hex
            refine ⟨x₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hcs, hx₀Z⟩,
              c, hcC, s, hsFY, x₀, hx₀Z, rfl, .inr ⟨hex, rfl⟩⟩, fun y' hy' ↦ ?_⟩
            obtain ⟨_, _, _, _, _, _, hy'Z, hp, ⟨⟨s', hs', hc, hs⟩, _⟩ | ⟨_, rfl⟩⟩ :=
              ZFSet.mem_sep.mp hy'
            · obtain ⟨e, rfl⟩ := ZFSet.pair_inj.mp hp; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
              exact (hex _ (ZFSet.mem_sep.mp hy'Z).1 _ hs' hc hs).elim
            · exact (ZFSet.pair_inj.mp hp).2
        · obtain ⟨_, c, hcC, s, hsFA, hRng, hWit, hMin⟩ := ZFSet.mem_sep.mp hxZ
          have hsFY : s ∈ finSeqs Y :=
            let ⟨n, hn, hf⟩ := mem_finSeqs.mp hsFA
            mem_finSeqs.mpr ⟨n, hn, ⟨fun p hp ↦ by
              obtain ⟨j, hj, v, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
              obtain ⟨_, _, e, hvY⟩ := hRng _ hp; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp e
              exact ZFSet.pair_mem_prod.mpr ⟨hj, hvY⟩, hf.2⟩⟩
          exact ⟨ZFSet.pair c s, ZFSet.pair_mem_prod.mpr ⟨hcC, hsFY⟩,
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨hcC, hsFY⟩, hxZ⟩,
              c, hcC, s, hsFY, x, hxZ, rfl, .inl ⟨hWit, hMin⟩⟩⟩
      exact hasInjectionIn_trans hZM hDM ha₁ (hasInjectionIn_of_hasSurjectionIn hZM hDM hSurj) hDsz
  exact hasInjectionIn_union_aleph1 hYM hZM hYsz hZsz

private theorem d0_skolemRecStep :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 7) ∨
      (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ Y ∈ ran (ρ 2), ZFSet.pair m Y ∈ ρ 2 ∧
        (ρ 0 ∈ Y ∨ SkolemWit (ρ 3) (ρ 4) (ρ 5) (ρ 6) Y (ρ 8) (ρ 9) (ρ 0))) := by
  have hB : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 7) ∨
      (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ pr ∈ ρ 2, ∃ m' Y, pr = ZFSet.pair m' Y ∧ m' = m ∧
        (ρ 0 ∈ Y ∨ SkolemWit (ρ 3) (ρ 4) (ρ 5) (ρ 6) Y (ρ 8) (ρ 9) (ρ 0))) := by
    unfold SkolemWit
    pure_delta0 [pureDelta0_isConsFinSeq]
  exact hB.of_iff fun ρ ↦ or_congr_right (exists_congr fun m ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦
      ⟨fun ⟨_, hpr, _, Y, e1, e2, h⟩ ↦ ⟨Y, mem_ran.mpr ⟨m, e2 ▸ e1 ▸ hpr⟩, e2 ▸ e1 ▸ hpr, h⟩,
       fun ⟨Y, _, hpr, h⟩ ↦ ⟨_, hpr, m, Y, rfl, rfl, h⟩⟩)

/-- `skolemHull A R X` has size at most `ℵ₁^V` whenever `X ⊆ A` has size at most `ℵ₁^V`. -/
theorem size_aleph1_skolemHull {V : Set ZFSet.{u}} [TransitiveModel V]
    {A R X : ZFSet.{u}} (hAM : A ∈ V) (hRM : R ∈ V) (hXM : X ∈ V) (hXA : X ⊆ A)
    (hWO : IsStrictWellOrder A R) (hXsz : HasInjectionIn V X (aleph1In V)) :
    HasInjectionIn V (skolemHull A R X) (aleph1In V) := by
  let l := [A, R, finSeqs A, satRel A, X, codedFormulas.{u}, ZFSet.omega.{u}]
  have hl : ∀ z ∈ l, z ∈ V := by
    simp [l, hAM, hRM, finSeqs_mem_of_mem hAM, satRel_mem hAM, hXM,
      codedFormulas_mem (M := V), omega_mem (M := V)]
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def d0_skolemRecStep hAM l hl
  let Gr := wfRecGraph (skolemRecStep A R (finSeqs A) (satRel A) X) ZFSet.omega.{u}
  have hGrM : Gr ∈ V := wfRecGraph_mem hGM hGDef omega_mem
  have hFn := isFunction_wfRecGraph (skolemRecStep A R (finSeqs A) (satRel A) X) ZFSet.omega.{u}
  have hDom : dom Gr = ZFSet.omega.{u} := by
    ext k; rw [mem_dom]; exact ⟨fun ⟨_, h⟩ ↦ by
      obtain ⟨_, hk, e⟩ := mem_wfRecGraph.mp h; exact (ZFSet.pair_inj.mp e).1 ▸ hk,
      fun hk ↦ ⟨_, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩⟩⟩
  have hStageMem (n : ℕ) := trans (ran_mem hGrM) (mem_ran.mpr
    ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩)
  have hStageSub (n : ℕ) : wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat n) ⊆ A :=
    fun _ hx ↦ by rw [wfRec_eq] at hx; exact (ZFSet.mem_sep.mp hx).1
  have hStageSz (n : ℕ) :
      HasInjectionIn V (wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat n))
        (aleph1In V) := by
    induction n with
    | zero => rw [skolemRecStep_wfRec_zero hXA]; exact hXsz
    | succ n ih =>
      rw [skolemRecStep_wfRec_succ]
      exact size_aleph1_skolemStep hAM hRM (hStageMem n) (hStageSub n) hWO ih
  exact hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In
    omega_subset_aleph1In omega_mem (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
    hGrM hFn hDom fun k hk ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      rw [apply_eq_of_mem hFn (mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩)]
      exact hStageSz n

private def IsSkolemChain (A R F S C w X G : ZFSet.{u}) : Prop :=
  IsFunction G ∧
  (∀ p ∈ G, ∃ k y, p = ZFSet.pair k y ∧ k ∈ w) ∧
  (∀ k ∈ w, ∃ p ∈ G, ∃ k' y, p = ZFSet.pair k' y ∧ k' = k) ∧
  (∀ p ∈ G, ∃ k y, p = ZFSet.pair k y ∧
    ((k = ∅ ∧ ∀ x ∈ A, x ∈ y ↔ x ∈ X) ∧ (∀ x ∈ y, x ∈ A) ∨
     (∃ m ∈ k, k = insert m m ∧ ∃ pm ∈ G, ∃ m' Y, pm = ZFSet.pair m' Y ∧ m' = m ∧
       (∀ x ∈ y, x ∈ A) ∧ (∀ x ∈ A, x ∈ y ↔ x ∈ Y ∨ SkolemWit A R F S Y C w x))))

/-- `y = skolemHull A R X` is `Definable2 V` in any `[TransitiveModel V]`. -/
theorem definable2_skolemHull {V : Set ZFSet.{u}} [TransitiveModel V]
    {A R : ZFSet.{u}} (hAM : A ∈ V) (hRM : R ∈ V) :
    Definable2 V (fun X y ↦ y = skolemHull A R X) := by
  let F := finSeqs A; let S := satRel A; let C := codedFormulas.{u}; let w := ZFSet.omega.{u}
  have hFM : F ∈ V := finSeqs_mem_of_mem hAM; have hSM : S ∈ V := satRel_mem hAM
  have hCM : C ∈ V := codedFormulas_mem; have hwM : w ∈ V := omega_mem
  have hD : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      IsSkolemChain (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 1) (ρ 0) := by
    unfold IsSkolemChain SkolemWit
    pure_delta0 [pureDelta0_isFunction, pureDelta0_isConsFinSeq]
  have hChainIff {X G : ZFSet.{u}} (hXA : X ⊆ A) :
      IsSkolemChain A R F S C w X G ↔ G = wfRecGraph (skolemRecStep A R F S X) w := by
    constructor
    · rintro ⟨hFn, hdomSub, hdomSup, hstep⟩
      have hEqAt (n : ℕ) :
          ZFSet.pair (zfNat n) (wfRec (skolemRecStep A R F S X) (zfNat n)) ∈ G := by
        induction n with
        | zero =>
          obtain ⟨p, hpG, k', y, rfl, rfl⟩ := hdomSup ∅ (zfNat_mem_omega 0)
          obtain ⟨k, y', e, hcase⟩ := hstep _ hpG; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
          rcases hcase with ⟨⟨-, hiff⟩, hyA⟩ | ⟨m, hm, _⟩
          · have hyeq : y = X := by
              ext x; exact ⟨fun hx ↦ (hiff x (hyA x hx)).mp hx,
                fun hx ↦ (hiff x (hXA hx)).mpr hx⟩
            rw [hyeq] at hpG; rw [skolemRecStep_wfRec_zero hXA]; exact hpG
          · exact (ZFSet.notMem_empty _ hm).elim
        | succ n ih =>
          obtain ⟨p, hpG, k', y, rfl, rfl⟩ := hdomSup (zfNat (n + 1)) (zfNat_mem_omega (n + 1))
          obtain ⟨k, y', e, hcase⟩ := hstep _ hpG; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
          rcases hcase with ⟨⟨h0, -⟩, -⟩ | ⟨m, hm, heq, pm, hpmG, m', Y, ep, rfl, hyA, hiff⟩
          · exact (ZFSet.notMem_empty (zfNat n) (h0 ▸ ZFSet.mem_insert _ _)).elim
          · have hmn : m' = zfNat n := by
              have h1 : (insert (zfNat n) (zfNat n)).sUnion = zfNat n :=
                sUnion_insert_self (isOrdinal_zfNat n)
              have h2 : (insert m' m').sUnion = m' :=
                sUnion_insert_self (isOrdinal_omega.mem (isOrdinal_omega.mem_trans hm
                  (zfNat_mem_omega (n + 1))))
              have heq' : insert (zfNat n) (zfNat n) = insert m' m' := heq
              exact h2.symm.trans ((congrArg ZFSet.sUnion heq'.symm).trans h1)
            subst hmn; subst ep
            have hYeq : Y = wfRec (skolemRecStep A R F S X) (zfNat n) := hFn.2 _ _ _ hpmG ih
            subst hYeq
            have hyeq : y = skolemStep A R F S (wfRec (skolemRecStep A R F S X) (zfNat n)) := by
              ext x; simp only [skolemStep, ZFSet.mem_union, ZFSet.mem_sep]
              exact ⟨fun hx ↦ ((hiff x (hyA x hx)).mp hx).imp_right fun hw ↦ ⟨hyA x hx, hw⟩,
                fun h ↦ h.elim
                (fun hx ↦ (hiff x ((ZFSet.mem_sep.mp
                  (wfRec_eq (skolemRecStep A R F S X) (zfNat n) ▸ hx)).1)).mpr (.inl hx))
                (fun ⟨hxA, hw⟩ ↦ (hiff x hxA).mpr (.inr hw))⟩
            rw [skolemRecStep_wfRec_succ, ← hyeq]; exact hpG
      ext p; constructor
      · intro hp; obtain ⟨k, y, rfl, hk⟩ := hdomSub p hp
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
        rw [hFn.2 _ _ _ hp (hEqAt n)]; exact mem_wfRecGraph.mpr ⟨zfNat n, hk, rfl⟩
      · intro hp; obtain ⟨k, hk, rfl⟩ := mem_wfRecGraph.mp hp
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk; exact hEqAt n
    · rintro rfl
      refine ⟨isFunction_wfRecGraph _ _, fun p hp ↦
        let ⟨k, hk, e⟩ := mem_wfRecGraph.mp hp; ⟨k, _, e, hk⟩,
        fun k hk ↦ ⟨_, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩, k, _, rfl, rfl⟩,
        fun p hp ↦ ?_⟩
      obtain ⟨k, hk, rfl⟩ := mem_wfRecGraph.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      refine ⟨zfNat n, _, rfl, ?_⟩
      cases n with
      | zero => rw [skolemRecStep_wfRec_zero hXA]; exact .inl ⟨⟨rfl, fun _ _ ↦ Iff.rfl⟩, hXA⟩
      | succ n =>
        rw [skolemRecStep_wfRec_succ]
        refine .inr ⟨zfNat n, ZFSet.mem_insert _ _, rfl, _,
          mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩,
          zfNat n, _, rfl, rfl, fun x hx ↦ (ZFSet.mem_union.mp hx).elim
            (fun h ↦ (ZFSet.mem_sep.mp (wfRec_eq (skolemRecStep A R F S X) (zfNat n) ▸ h)).1)
            (fun h ↦ (ZFSet.mem_sep.mp h).1),
          fun x hxA ↦ by
            simp only [skolemStep, ZFSet.mem_union, ZFSet.mem_sep, and_iff_right hxA]; rfl⟩
  have hEx : DefinablePred V fun ρ ↦
      ∃ G ∈ V, IsSkolemChain A R F S C w (ρ 0) G ∧
        ∀ x ∈ V, x ∈ ρ 1 ↔ ∃ Y ∈ ran G, x ∈ Y := by
    have hCh : DefinablePred V fun ρ ↦ IsSkolemChain A R F S C w (ρ 1) (ρ 0) :=
      (pureDelta0_toDefParams 2 hD [A, R, F, S, C, w]
        (by simp [hAM, hRM, hFM, hSM, hCM, hwM])).of_iff fun _ _ ↦ by simp
    have hB : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ρ 0 ∈ ρ 3 ↔ ∃ p ∈ ρ 1, ∃ k Y, p = ZFSet.pair k Y ∧ ρ 0 ∈ Y := by
      pure_delta0
    have hU : DefinablePred V fun ρ ↦
        ∀ x ∈ V, x ∈ ρ 2 ↔ ∃ p ∈ ρ 0, ∃ k Y, p = ZFSet.pair k Y ∧ x ∈ Y :=
      DefinablePred.all (pureDelta0_toDef hB)
    exact DefinablePred.ex (hCh.and (hU.of_iff
      (Q := fun ρ ↦ ∀ x ∈ V, x ∈ ρ 2 ↔ ∃ Y ∈ ran (ρ 0), x ∈ Y) fun ρ _ ↦
      forall_congr' fun x ↦ imp_congr_right fun _ ↦ iff_congr Iff.rfl
        ⟨fun ⟨_, hp, k, Y, e, hxY⟩ ↦ ⟨Y, mem_ran.mpr ⟨k, e ▸ hp⟩, hxY⟩,
         fun ⟨Y, hY, hxY⟩ ↦ let ⟨k, hk⟩ := mem_ran.mp hY; ⟨_, hk, k, Y, rfl, hxY⟩⟩))
  have hskEq (X : ZFSet.{u}) : skolemHull A R X = skolemHull A R (X ∩ A) := by
    have hstep (k r : ZFSet.{u}) :
        skolemRecStep A R F S X k r = skolemRecStep A R F S (X ∩ A) k r := by
      ext x; simp only [skolemRecStep, ZFSet.mem_sep, ZFSet.mem_inter]
      exact and_congr_right fun hxA ↦ or_congr_left (and_congr_right fun _ ↦ by simp [hxA])
    have hw (x : ZFSet.{u}) :
        wfRec (skolemRecStep A R F S X) x = wfRec (skolemRecStep A R F S (X ∩ A)) x := by
      induction x using ZFSet.inductionOn with
      | h x ih =>
        rw [wfRec_eq, wfRec_eq, hstep]; congr 1; ext p; simp only [mem_wfRecGraph]
        exact exists_congr fun y ↦ and_congr_right fun hyx ↦ by rw [ih y hyx]
    unfold skolemHull; congr 2; ext p; simp only [mem_wfRecGraph]
    exact exists_congr fun k ↦ and_congr_right fun _ ↦ by rw [hw k]
  have hInt : DefinablePred V fun ρ ↦ ∀ x ∈ V, x ∈ ρ 0 ↔ x ∈ ρ 1 ∧ x ∈ A := by
    have hB : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ρ 0 ∈ ρ 1 ↔ ρ 0 ∈ ρ 2 ∧ ρ 0 ∈ ρ 3 := by pure_delta0
    exact (DefinablePred.all (pureDelta0_toDefParams 3 hB [A] (by simp [hAM]))).of_iff
      fun _ _ ↦ by simp
  have hExA : Definable2 V fun X y ↦
      ∃ X' ∈ V, (∀ x ∈ V, x ∈ X' ↔ x ∈ X ∧ x ∈ A) ∧
        ∃ G ∈ V, IsSkolemChain A R F S C w X' G ∧
          ∀ x ∈ V, x ∈ y ↔ ∃ Y ∈ ran G, x ∈ Y :=
    DefinablePred.ex (hInt.and (hEx.reindex fun | 0 => 0 | _ => 2))
  refine hExA.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 1 = skolemHull A R (ρ 0)
  constructor
  · rintro ⟨X', hX'M, hX'iff, G, hGM, hGch, hYiff⟩
    have hX'eq : X' = ρ 0 ∩ A := by
      ext x; by_cases hx : x ∈ V
      · rw [hX'iff x hx, ZFSet.mem_inter]
      · exact ⟨fun h ↦ (hx (trans hX'M h)).elim, fun h ↦ (hx (trans (inter_mem (hρ 0) hAM) h)).elim⟩
    subst hX'eq
    have hGeq := (hChainIff (fun _ h ↦ (ZFSet.mem_inter.mp h).2)).mp hGch
    rw [hskEq (ρ 0)]; unfold skolemHull; rw [← hGeq]; ext x
    by_cases hx : x ∈ V
    · rw [hYiff x hx, ZFSet.mem_sUnion]
    · exact ⟨fun h ↦ (hx (trans (hρ 1) h)).elim,
        fun h ↦ (hx (trans (sUnion_mem (ran_mem hGM)) h)).elim⟩
  · intro heq
    have hX'M := inter_mem (hρ 0) hAM
    let l := [A, R, F, S, ρ 0 ∩ A, C, w]
    have hl : ∀ z ∈ l, z ∈ V := by simp [l, hAM, hRM, hFM, hSM, hX'M, hCM, hwM]
    obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def d0_skolemRecStep hAM l hl
    refine ⟨ρ 0 ∩ A, hX'M, fun _ _ ↦ ZFSet.mem_inter,
      wfRecGraph (skolemRecStep A R F S (ρ 0 ∩ A)) w, wfRecGraph_mem hGM hGDef hwM,
      (hChainIff fun _ h ↦ (ZFSet.mem_inter.mp h).2).mpr rfl, fun x _ ↦ ?_⟩
    rw [heq, hskEq (ρ 0)]; unfold skolemHull; exact ZFSet.mem_sUnion

end TopologyByExample.Forcing.Elementary
