/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.Ground
public import TopologyByExample.Forcing.CaptureWideModels.Limit
public import TopologyByExample.Forcing.CaptureWideModels.Traces
public import TopologyByExample.Forcing.CaptureTheta.LimitStep
public import TopologyByExample.Forcing.CaptureTheta.WideBorelRow

/-!
# Limit-stage preservation for wide `ReadTableTower` iterations

We assemble the verified limit-stage ingredients for `2 Q S` (and `6 Q S`)
over a `WideSource`:

1. `wide_limit_safe_and_ccc`: at any nonzero limit ordinal `δ ⊆ s.base.κ`,
   if every earlier stage `j ∈ δ` has `restrict f j ∈ M₀[G ↾ j]` and ccc
   prefix forcing, and `restrict f δ ∈ M₀[G ↾ δ]`, then the limit iteration
   `I : s.base.Iter f δ` satisfies both `HasCCC s.middle.carrier I.poset` and
   `CaptureWide.Safe I`.
2. `wide_limit_projects_all`: under the induction hypotheses below a limit
   cut `δ`, `limit_projects` projects every Borel test on `I.augmented` to
   every earlier cut `j ∈ δ`.
3. `wide_limit_traceCCC_from_tower`: given a limit `ThetaTower s.middle X`
   whose `ccc n` holds via `CaptureWide.limit_ccc`, `TraceCCC` holds in
   every `I.poset`-generic extension (`ThetaTower.traceCCC`).
4. `wide_limit_sections_cf_omega`: specializes
   `CaptureTheta.limit_sections_countable_cof` to a limit cut `δ` of
   `s.base.Iter f δ`.
5. `wide_limit_sections_omega2`: specializes
   `CaptureTheta.limit_sections_uncountable_cof` to `δ = aleph2In s.middle.carrier`
   using `iter_directSystem_generic_eq` and `DirectSystem.stage_ext_sub`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureTheta CaptureLocate CaptureRank

variable {s : WideSource.{u}} {δ f X m j : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- At any nonzero limit ordinal `δ ⊆ s.base.κ`, coherence of intermediate
books and earlier `HasCCC` imply both `HasCCC s.middle.carrier I.poset`
and `CaptureWide.Safe I`. -/
theorem wide_limit_safe_and_ccc (I : s.base.Iter f δ)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ k ∈ δ, insert k k ∈ δ)
    (hδ₀ : δ ∈ s.ground.carrier)
    (hsub_M₀ : ∀ k ∈ δ, k ∈ s.ground.carrier)
    (hbook_δ : restrict f δ ∈ (Division.cut aleph2In_mem hδ₀ I.sub |>.earlier s.generic).carrier)
    (hbooks : ∀ k (hk : k ∈ δ) (hk₀ : k ∈ s.ground.carrier),
      restrict f k ∈ (Division.cut aleph2In_mem hk₀
        (fun _ h ↦ I.sub (I.ord.isTransitive k hk h)) |>.earlier s.generic).carrier)
    (hcccs : ∀ k (hk : k ∈ δ), HasCCC s.middle.carrier (I.stage k hk).poset) :
    HasCCC s.middle.carrier I.poset ∧ CaptureWide.Safe I := by
  have hc := wide_limit_ccc_of_books s.generic isOrdinal_aleph2In I h0 hlim hbooks hsub_M₀ hcccs
  exact ⟨hc, safe_of_book_in_earlier s.generic isOrdinal_aleph2In (hi := hδ₀) I.sub I hbook_δ hc⟩

/-- Wide limit projection at every earlier cut `j ∈ δ` below a safe limit `I`. -/
theorem wide_limit_projects_all (I : s.base.Iter f δ)
    (hlim : ∀ k ∈ δ, insert k k ∈ δ)
    (hIccc : HasCCC s.middle.carrier I.poset)
    (hSafeI : CaptureWide.Safe I)
    (hSafe : ∀ k (hk : k ∈ δ), CaptureWide.Safe (I.stage k hk))
    (hsound : s.base.Sound f δ) (hmix : Mixing I)
    (hans : ∀ k (hk : k ∈ δ), Answers (I.stage k hk) I)
    (hans_seg : ∀ k (hk : k ∈ δ) l (hl : l ∈ δ), l ⊆ k →
      Answers (I.stage l hl) (I.stage k hk))
    (hx : X ∈ s.middle.carrier) (hm : m ∈ ZFSet.omega.{u})
    (htrace : ∀ k (hk : k ∈ δ) (H : Set ZFSet.{u}) (hH : IsGeneric (I.stage k hk).augmented H),
      TraceCCC (s.middle.extend _ hH).carrier X)
    (hproj : ∀ k (hk : k ∈ δ) l (hl : l ∈ δ), l ⊆ k →
      Projects (I.stage l hl) (I.stage k hk) X m)
    (hj : j ∈ δ) :
    Projects (I.stage j hj) I X m :=
  limit_projects I hlim hIccc hsound hmix hans hans_seg hx hm hSafeI hSafe htrace hproj hj

/-- `TraceCCC` in every `I.poset`-generic extension from a limit `ThetaTower`
based at `I.poset`. -/
theorem wide_limit_traceCCC_from_tower (I : s.base.Iter f δ)
    (T : ThetaTower s.middle X) (hbase : T.order 0 = I.poset)
    (hG : IsGeneric I.poset G) :
    TraceCCC (s.middle.extend I.poset hG).carrier X := by
  have hG' : IsGeneric (T.order 0) G := hbase.symm ▸ hG
  have htr := T.traceCCC hG'
  have hcast : ∀ {P Q : ForcingPoset s.middle.carrier} (h : P = Q)
      (h1 : IsGeneric P G) (h2 : IsGeneric Q G),
      (s.middle.extend P h1).carrier = (s.middle.extend Q h2).carrier := by
    intro P Q h _ _; subst h; rfl
  have hcast_tr : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → TraceCCC W₁ X → TraceCCC W₂ X := by
    intro _ _ _ _ h; subst h; exact id
  exact hcast_tr (hcast hbase hG' hG) htr

/-- `CaptureTraces.Sections` at a countable-cofinality limit cut `δ` of a
wide iteration, specializing `CaptureTheta.limit_sections_countable_cof`. -/
theorem wide_limit_sections_cf_omega (I : s.base.Iter f δ)
    (hx : X ∈ s.middle.carrier) (hG : IsGeneric I.poset G)
    {J : ZFSet.{u}} (hJ : J ∈ (s.middle.extend I.poset hG).carrier)
    (hJc : IsCountableIn (s.middle.extend I.poset hG).carrier J)
    (hcov : ∀ n ∈ ZFSet.omega.{u},
      ∀ A ∈ borel (s.middle.extend I.poset hG).carrier X (more n),
        ∃ Y : ZFSet.{u} → ZFSet.{u},
          (∀ k ∈ J, Y k ∈ (s.middle.extend I.poset hG).carrier) ∧
          Definable2 (s.middle.extend I.poset hG).carrier (fun k y ↦ y = Y k) ∧
          (∀ k ∈ J, Y k ⊆ X) ∧
          (∀ k ∈ J, IsCountableIn (s.middle.extend I.poset hG).carrier (Y k)) ∧
          ∀ t ∈ tuples (s.middle.extend I.poset hG).carrier X (more n), t ∈ A →
            ∃ k ∈ J, ∃ u ∈ A, Same n t u ∧
              (apply u n ∈ Y k ∨ ∃ r ∈ n, apply u n = apply t r)) :
    CaptureTraces.Sections (s.middle.extend I.poset hG).carrier X :=
  limit_sections_countable_cof hx hG hJ hJc hcov

/-- `CaptureTraces.Sections` at the final uncountable-cofinality limit
`δ = aleph2In s.middle.carrier` whenever every Borel set in `s.middle[G]`
descends to an earlier stage `γ ∈ δ` satisfying `Sections`. -/
theorem wide_limit_sections_omega2 (I : s.base.Iter f δ)
    (hδ : δ = aleph2In s.middle.carrier) (h0 : (∅ : ZFSet.{u}) ∈ δ)
    (hx : X ∈ s.middle.carrier) (hG : IsGeneric I.poset G)
    (hsec : ∀ k (hk : k ∈ δ) (H : Set ZFSet.{u}) (hH : IsGeneric (I.stage k hk).poset H),
      CaptureTraces.Sections (s.middle.extend _ hH).carrier X)
    (hstage : ∀ n ∈ ZFSet.omega.{u},
      ∀ A ∈ borel (s.middle.extend I.poset hG).carrier X (more n),
        ∃ k, ∃ hk : k ∈ δ,
          A ∈ borel (s.middle.extend (I.stage k hk).poset
            (I.project_generic (I.stage k hk) (I.ord.isTransitive k hk) hG)).carrier
            X (more n)) :
    CaptureTraces.Sections (s.middle.extend I.poset hG).carrier X := by
  let S := directSystemOfIter I h0
  obtain ⟨hG', hExt, hst⟩ := iter_directSystem_generic_eq I hδ h0 hG
  have hcast_borel : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
      {k A : ZFSet.{u}}, W₁ = W₂ → (A ∈ borel W₁ X k ↔ A ∈ borel W₂ X k) := by
    intro _ _ _ _ _ _ h; subst h; rfl
  have hcast_sec : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → CaptureTraces.Sections W₁ X → CaptureTraces.Sections W₂ X := by
    intro _ _ _ _ h; subst h; exact id
  have hsec_DS : CaptureTraces.Sections (s.middle.extend S.poset hG').carrier X := by
    refine limit_sections_uncountable_cof hx hG'
      (I := { k : ZFSet.{u} // k ∈ δ })
      (fun k ↦ S.stage k.val k.property)
      (fun k ↦ S.stageFilter k.val k.property (iterToDS I h0 G))
      (fun k ↦ S.stage_generic k.val k.property hG')
      (fun k ↦ S.stage_ext_sub k.val k.property hG')
      (fun k ↦ hsec k.val k.property _ (S.stage_generic k.val k.property hG'))
      (fun n hn A hA ↦ ?_)
    have hA' : A ∈ borel (s.middle.extend I.poset hG).carrier X (more n) :=
      (hcast_borel hExt).mp hA
    obtain ⟨k, hk, hAk⟩ := hstage n hn A hA'
    refine ⟨⟨k, hk⟩, ?_⟩
    have hfilt : S.stageFilter k hk (iterToDS I h0 G) = s.base.project k G := hst k hk
    have h_ext_eq : (s.middle.extend (S.stage k hk)
        (S.stage_generic k hk hG')).carrier =
        (s.middle.extend (I.stage k hk).poset
          (I.project_generic (I.stage k hk) (I.ord.isTransitive k hk) hG)).carrier := by
      have : ∀ {G₁ G₂ : Set ZFSet.{u}} (h : G₁ = G₂)
          (h1 : IsGeneric (I.stage k hk).poset G₁) (h2 : IsGeneric (I.stage k hk).poset G₂),
          (s.middle.extend (I.stage k hk).poset h1).carrier =
          (s.middle.extend (I.stage k hk).poset h2).carrier := by
        intro G₁ G₂ h _ _; subst h; rfl
      exact this hfilt _ _
    exact (hcast_borel h_ext_eq).mpr hAk
  exact hcast_sec hExt hsec_DS

end TopologyByExample.Forcing.CaptureWideModels
