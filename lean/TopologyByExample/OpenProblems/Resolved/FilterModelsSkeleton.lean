/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsStates

/-!
# The skeleton theorem for pairs with promises

The skeleton construction is carried out in a transitive model for good pairs with promises. The
promise grows when an extension is chosen. The resulting pair has a promise containing those of all
chosen extensions, and it is again good.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p q d : Pre} {𝒜 ℬ : ZFSet.{u}}
  {o s t : Finset ℕ}

omit [TransitiveModel V] in
/-- A good pair stays good for other sets of nodes in the model. -/
theorem Good.nodes (h : Good V p 𝒜) {S : Set (Finset ℕ)} (hS : Real V S) : Good V ⟨p.Z, S⟩ 𝒜 :=
  ⟨⟨h.real.Z, hS⟩, h.rows, h.wide, h.nonempty⟩

/-- The part of a good pair above a node is good. -/
theorem Good.above (h : Good V p 𝒜) (s : Finset ℕ) : Good V (above s p) 𝒜 :=
  ⟨h.real.above s, h.rows, h.wide.above s, fun z hz ↦ h.nonempty z hz.1⟩

omit [TransitiveModel V] in
/-- A good pair is good for smaller promises. -/
theorem Good.anti (h : Good V p 𝒜) (hB : Rows V ℬ) (hs : ℬ ⊆ 𝒜) : Good V p ℬ :=
  ⟨h.real, hB, h.wide.anti (fam_mono hs), h.nonempty⟩

/-- One step of the construction at the node `t`, with promises. -/
def PStep (V : Set ZFSet.{u}) (o : Finset ℕ) (R D : ℕ → Pre → ZFSet.{u} → Prop) (t : Finset ℕ)
    (p : Pre) (𝒜 : ZFSet.{u}) (p' : Pre) (𝒜' : ZFSet.{u}) : Prop :=
  ((t ∉ p.S ∨ t = o) ∧ p' = p ∧ 𝒜' = 𝒜) ∨
  (t ∈ p.S ∧ t ≠ o ∧ ((∃ d, RealP V d ∧ Good V d 𝒜' ∧ R (rank p.S t) d 𝒜' ∧ 𝒜 ⊆ 𝒜' ∧ Cond d t ∧
      Below' d (above t p) ∧ p' = ⟨d.Z, {s ∈ p.S | ¬ Ext t s} ∪ d.S⟩) ∨
    ((∀ d, RealP V d → ∀ ℬ ∈ V, Good V d ℬ → D (rank p.S t) d ℬ → 𝒜 ⊆ ℬ → Cond d t →
      ¬ Below' d (above t p)) ∧ p' = ⟨p.Z, p.S \ {t}⟩ ∧ 𝒜' = 𝒜)))

private theorem definable_pstep {R D : ℕ → Pre → ZFSet.{u} → Prop}
    (hR : DefinablePred V fun ρ ↦ R (de ℕ (ρ 0)) (dp (ρ 1)) (ρ 2))
    (hD : DefinablePred V fun ρ ↦ D (de ℕ (ρ 0)) (dp (ρ 1)) (ρ 2)) :
    DefinablePred V fun ρ ↦
      PStep V o R D (fs (de ℕ (ρ 0))) (dp (ρ 1)) (ρ 2) (dp (ρ 3)) (ρ 4) := by
  have he {a b : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ha : DefTerm V a) (hb : DefTerm V b) :
      DefinablePred V fun ρ ↦ a ρ = b ρ := .eq' ha hb
  unfold PStep
  adef [app_nat_pre hR, app_nat_pre hD, app_pre definable_good, he]

/-- **Skeletons with promises.** The pairs of the construction stay in the class `𝒳`, and the
extensions are chosen by `R` whenever `D` allows. -/
theorem exists_skeleton {𝒳 : Pre → ZFSet.{u} → Prop}
    (h𝒳 : DefinablePred V fun ρ ↦ 𝒳 (dp (ρ 0)) (ρ 1)) {R D : ℕ → Pre → ZFSet.{u} → Prop}
    (hR : DefinablePred V fun ρ ↦ R (de ℕ (ρ 0)) (dp (ρ 1)) (ρ 2))
    (hD : DefinablePred V fun ρ ↦ D (de ℕ (ρ 0)) (dp (ρ 1)) (ρ 2))
    (hX1 : ∀ p 𝒜 t, Good V p 𝒜 → 𝒳 p 𝒜 → 𝒳 ⟨p.Z, p.S \ {t}⟩ 𝒜)
    (hX2 : ∀ p d 𝒜 ℬ j t, Good V p 𝒜 → 𝒳 p 𝒜 → Good V d ℬ → R j d ℬ → 𝒜 ⊆ ℬ →
      𝒳 ⟨d.Z, {s ∈ p.S | ¬ Ext t s} ∪ d.S⟩ ℬ)
    (hRD : ∀ p 𝒜 t j, Good V p 𝒜 → 𝒳 p 𝒜 →
      (∃ d ℬ, Good V d ℬ ∧ D j d ℬ ∧ 𝒜 ⊆ ℬ ∧ Cond d t ∧ Below' d (above t p)) →
      ∃ d ℬ, Good V d ℬ ∧ R j d ℬ ∧ 𝒜 ⊆ ℬ ∧ Cond d t ∧ Below' d (above t p))
    (hcut : ∀ j d ℬ t, Good V d ℬ → D j d ℬ → Cond d t → D j (above t d) ℬ)
    (hp : Good V p 𝒜) (hpX : 𝒳 p 𝒜) (hpo : Cond p o)
    (hdense : ∀ q ℬ s j, Good V q ℬ → 𝒜 ⊆ ℬ → Cond q s → Below' q p →
      ∃ d 𝒞 t, Good V d 𝒞 ∧ D j d 𝒞 ∧ ℬ ⊆ 𝒞 ∧ Cond d t ∧ Below' d q) :
    ∃ q ℬ, Good V q ℬ ∧ Cond q o ∧ Below' q p ∧ 𝒜 ⊆ ℬ ∧ ∀ s ∈ q.S, s ≠ o →
      ∃ d 𝒞, Good V d 𝒞 ∧ R (rank q.S s) d 𝒞 ∧ 𝒞 ⊆ ℬ ∧ Cond d s ∧ Below' (above s q) d := by
  obtain ⟨P, B, h0, hB0, hPB, hstep, hPt, hBt⟩ := exists_states
    (𝒳 := fun p 𝒜 ↦ Good V p 𝒜 ∧ 𝒳 p 𝒜) (R := fun n ↦ PStep V o R D (fs n))
    (definable_good.and h𝒳) (fun _ _ h ↦ h.1)
    (definable_pstep (o := o) hR hD) ⟨hp, hpX⟩ fun n p 𝒜 ⟨hp, hpX⟩ ↦ by
    by_cases ht : fs n ∉ p.S ∨ fs n = o
    · exact ⟨p, 𝒜, ⟨hp, hpX⟩, .inl ⟨ht, rfl, rfl⟩⟩
    push Not at ht
    by_cases hd : ∃ d ℬ, Good V d ℬ ∧ D (rank p.S (fs n)) d ℬ ∧ 𝒜 ⊆ ℬ ∧ Cond d (fs n) ∧
        Below' d (FilterMiller.above (fs n) p)
    · obtain ⟨d, ℬ, hd, hRd, hs, hdt, hle⟩ := hRD p 𝒜 _ _ hp hpX hd
      refine ⟨_, ℬ, ⟨hd.nodes (S := {s ∈ p.S | ¬ Ext (fs n) s} ∪ d.S) ?_,
        hX2 p d 𝒜 ℬ _ (fs n) hp hpX hd hRd hs⟩, .inr ⟨ht.1, ht.2, .inl
          ⟨d, hd.real, hd, hRd, hs, hdt, hle, rfl⟩⟩⟩
      have := hp.real.S
      have := hd.real.S
      refine STerm.real ?_
      pdef
    · push Not at hd
      exact ⟨_, 𝒜, ⟨hp.nodes (STerm.real (.sdiffSingleton (.const hp.real.S) (.const _))),
        hX1 p 𝒜 (fs n) hp hpX⟩, .inr ⟨ht.1, ht.2, .inr
          ⟨fun d _ ℬ _ hd' hD' hs hdt ↦ hd d ℬ hd' hD' hs hdt, rfl, rfl⟩⟩⟩
  obtain ⟨𝒜', h𝒜', hmem⟩ := exists_union hBt fun n ↦ (hPB n).1.rows
  have hsub (n : ℕ) : B n ⊆ 𝒜' := fun a ha ↦ (hmem a).mpr ⟨n, ha⟩
  have hmono : Monotone fun n ↦ fam (B n) := monotone_nat_of_le_succ fun n ↦ fam_mono <| by
    rcases hstep n with ⟨-, -, he⟩ | ⟨-, -, ⟨d, -, -, -, hs, -⟩ | ⟨-, -, he⟩⟩
    · rw [he]
    · exact hs
    · rw [he]
  have hfam : fam 𝒜' = ⋃ n, fam (B n) := Set.ext fun A ↦ by
    rw [mem_fam, hmem, Set.mem_iUnion]
    exact Iff.rfl
  let R' (j : ℕ) (d : Pre) : Prop := ∃ 𝒞, Good V d 𝒞 ∧ R j d 𝒞 ∧ 𝒞 ⊆ 𝒜'
  let D' (j : ℕ) (d : Pre) : Prop := ∃ 𝒞, Good V d 𝒞 ∧ D j d 𝒞 ∧ 𝒜' ⊆ 𝒞
  have hr : Run o R' D' P := ⟨h0 ▸ hpo, fun n ↦ by
    rcases hstep n with ⟨h, he, -⟩ | ⟨h1, h2, ⟨d, -, hd, hRd, -, h3, h4, he⟩ | ⟨h3, he, -⟩⟩
    · exact .inl ⟨h, he⟩
    · exact .inr ⟨h1, h2, .inl ⟨d, ⟨_, hd, hRd, hsub _⟩, h3, h4, he⟩⟩
    · exact .inr ⟨h1, h2, .inr ⟨fun d ⟨𝒞, hd, hDd, hs⟩ hdt ↦ h3 d hd.real 𝒞 hd.rows.mem hd hDd
        (fun a ha ↦ hs (hsub n ha)) hdt, he⟩⟩⟩
  have hw : Wide (fam 𝒜') (Run.result P).Z := by
    have hreal : Real V (Run.result P).Z := by
      refine STerm.real ?_
      unfold Run.result Run.pool Run.nodes
      simp only [Set.mem_ofPred_eq]
      pdef [hPt.at]
    refine wide_result (𝒯 := {A | Real V A}) hr
      (fun j d t ⟨𝒞, hd, hDd, hs⟩ hdt ↦ ⟨𝒞, hd.above t, hcut j d 𝒞 t hd hDd hdt, hs⟩)
      (hfam ▸ wide_iUnion hmono (fun n ↦ (hPB n).1.wide) hr.refine_succ
        fun n ↦ (hPB n).1.nonempty) (fun n ↦ (hPB n).1.nonempty)
      (fun F hF hf ↦ real_compl_sUnion hf fun A hA ↦ h𝒜'.real (hF hA))
      (fun A hA B hB a ↦ ?_) (fun s hs A hA hc hW j ↦ ?_) fun B hB ↦ big_of_classes ?_
    · have hA : Real V A := hA
      have hB : Real V B := hB
      refine STerm.real ?_
      rdef
    · have hA : Real V A := hA
      have hq : Good V (Run.part P s A) 𝒜' := by
        refine ⟨PTerm.real (P := fun _ ↦ _) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _, h𝒜', hW,
          fun z hz ↦ hz.1.1⟩
        unfold Run.part Run.pool
        simp only [Set.mem_ofPred_eq]
        pdef [hPt.at]
      have hle : Below' (Run.part P s A) p := by
        refine ⟨fun z hz ↦ ?_, fun u hu ↦ ?_⟩
        · obtain ⟨y, hy, hyz⟩ := hz.1.2 0 (by simp [fs, below_empty])
          obtain ⟨x, hx, hxy⟩ := hr.refine_succ 0 y hy
          exact ⟨x, h0 ▸ hx, hxy.trans hyz⟩
        · exact h0 ▸ hr.sub_le (Nat.zero_le _) hu.1
      obtain ⟨t, ht, b, hb, -, hbs⟩ := hc.exists_longer 0
      obtain ⟨d, 𝒞, u, hd, hDd, hs, hdu, hdle⟩ := hdense _ 𝒜' t j (hq.above t) (hB0 ▸ hsub 0)
        (hc.above ht) ((above_le _ _).trans hle)
      refine ⟨d, u, ⟨𝒞, hd, hDd, hs⟩, hdu, fun he ↦ hbs ?_, hdle.trans (above_le _ _)⟩
      exact he ▸ (hdle.sub hdu.stem).2.1 hb
    · have hB : Real V B := hB
      refine STerm.real ?_
      unfold inside
      rdef
  have hQ : Good V (Run.result P) 𝒜' := by
    refine ⟨PTerm.real (P := fun _ ↦ _) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _, h𝒜', hw,
      fun z hz ↦ hz.1.1⟩
    unfold Run.result Run.pool Run.nodes
    simp only [Set.mem_ofPred_eq]
    pdef [hPt.at]
  refine ⟨_, 𝒜', hQ, result_cond hr hw, h0 ▸ hr.result_le, hB0 ▸ hsub 0, fun s hs hso ↦ ?_⟩
  obtain ⟨d, ⟨𝒞, hd, hRd, h𝒞⟩, h1, h2⟩ := hr.result_above hs hso
  exact ⟨d, 𝒞, hd, hRd, h𝒞, h1, h2⟩

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
