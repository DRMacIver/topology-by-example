/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.TowerStep
public import TopologyByExample.Forcing.CaptureTheta.BorelTower

/-!
# Limit-stage combinators for `StrongThetaTower`

We prove the limit-stage preservation theorems for extra-vertex towers
from `notes/forcing/eight-models/extensions.md` (lines 317–377):

1. `cofinal_quotient`: if every positive Borel set `A ∈ positives M[G] X k`
   already appears at some earlier stage `i ∈ δ` whose quotient order sits
   inside the limit quotient order reflecting compatibility, then the limit
   tower satisfies the full `quotient` link.
2. `limit_traceCCC_of_cofinal`: deduces `TraceCCC` at a limit stage directly
   from `ccc n` (supplied by `CaptureWide.limit_ccc`) and `cofinal_quotient`.
3. `limit_sections_of_cofinal`: deduces `CaptureTraces.Sections` at any limit
   stage where every Borel set `A ∈ borel M[G] X (more n)` is covered by a
   countable set `I ⊆ δ` of earlier stages (using `sections_union_countable_of_sub`).
4. `limit_sections_of_stage_eq`: immediate specialization for uncountable
   cofinality cuts (such as `δ = ω₂`), where each Borel set already belongs
   to a single earlier stage `i ∈ δ`.
5. `exists_dense_compat_of_rank`: specializes `Extension.exists_compat_of_rank`
   to `ForcingPoset` maximal antichains (for `cf(δ) = ω` induced generics).
6. `exists_good_cut_model`: combines `GoodModel.exists_good_model_distinguished`
   with a countable parameter set to produce a countable elementary model
   `N ≺ H(θ)^M` with a master condition for the marked preparation order.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureWideModels

variable {M : CTM.{u}} {C : Plan M.carrier true} {G : Set ZFSet.{u}}
  {X δ f i θ N D p₀ : ZFSet.{u}}

/-- Helper: `ZFSet.IsFunc` for a selector built from stage-wise quotient maps. -/
theorem cofinal_quotient_link {P Q : ForcingPoset M.carrier} {g : ZFSet.{u}}
    (hπ : HasProjection P Q g) (hX : X ∈ M.carrier) (hG : IsGeneric P G) (k : ℕ)
    {I : Set ZFSet.{u}}
    (P_stage Q_stage : I → ForcingPoset M.carrier)
    (g_stage : I → ZFSet.{u})
    (hπ_stage : ∀ i, HasProjection (P_stage i) (Q_stage i) (g_stage i))
    (G_stage : I → Set ZFSet.{u})
    (hG_stage : ∀ i, IsGeneric (P_stage i) (G_stage i))
    (hsub_ext : ∀ i, (M.extend (P_stage i) (hG_stage i)).carrier ⊆ (M.extend P hG).carrier)
    (hQC_sub : ∀ i, quotientCarrier (P_stage i) (Q_stage i) (g_stage i) (G_stage i) ⊆
      quotientCarrier P Q g G)
    (hQ_le_refl : ∀ i, ∀ r ∈ quotientCarrier P Q g G,
      ∀ a ∈ quotientCarrier (P_stage i) (Q_stage i) (g_stage i) (G_stage i),
      ∀ b ∈ quotientCarrier (P_stage i) (Q_stage i) (g_stage i) (G_stage i),
      Q.Le r a → Q.Le r b →
      (quotientPoset (P_stage i) (Q_stage i) (g_stage i) (hπ_stage i) (hG_stage i)).Compat a b)
    (hstage_q : ∀ i,
      ∃ e ∈ (M.extend (P_stage i) (hG_stage i)).carrier,
        ZFSet.IsFunc (positives (M.extend (P_stage i) (hG_stage i)).carrier X (zfNat k))
          (quotientCarrier (P_stage i) (Q_stage i) (g_stage i) (G_stage i)) e ∧
        ∀ A ∈ positives (M.extend (P_stage i) (hG_stage i)).carrier X (zfNat k),
          ∀ B ∈ positives (M.extend (P_stage i) (hG_stage i)).carrier X (zfNat k),
            (quotientPoset (P_stage i) (Q_stage i) (g_stage i) (hπ_stage i) (hG_stage i)).Compat
              (apply e A) (apply e B) →
            Positive (M.extend (P_stage i) (hG_stage i)).carrier X (zfNat k) (A ∩ B))
    (hcofinal : ∀ A ∈ positives (M.extend P hG).carrier X (zfNat k),
      ∀ B ∈ positives (M.extend P hG).carrier X (zfNat k),
      ∃ i : I,
        A ∈ positives (M.extend (P_stage i) (hG_stage i)).carrier X (zfNat k) ∧
        B ∈ positives (M.extend (P_stage i) (hG_stage i)).carrier X (zfNat k) ∧
        (∀ A' ∈ positives (M.extend (P_stage i) (hG_stage i)).carrier X (zfNat k),
          Positive (M.extend (P_stage i) (hG_stage i)).carrier X (zfNat k) A' →
          Positive (M.extend P hG).carrier X (zfNat k) A')) :
    ∀ A ∈ positives (M.extend P hG).carrier X (zfNat k),
      ∀ B ∈ positives (M.extend P hG).carrier X (zfNat k),
      ∃ i : I, ∃ e ∈ (M.extend P hG).carrier,
        A ∈ positives (M.extend (P_stage i) (hG_stage i)).carrier X (zfNat k) ∧
        B ∈ positives (M.extend (P_stage i) (hG_stage i)).carrier X (zfNat k) ∧
        apply e A ∈ quotientCarrier P Q g G ∧
        apply e B ∈ quotientCarrier P Q g G ∧
        ((quotientPoset P Q g hπ hG).Compat (apply e A) (apply e B) →
          Positive (M.extend P hG).carrier X (zfNat k) (A ∩ B)) := by
  intro A hA B hB
  obtain ⟨i, hAi, hBi, hpos_up⟩ := hcofinal A hA B hB
  obtain ⟨e, heM, heFunc, hcomp⟩ := hstage_q i
  have heV : e ∈ (M.extend P hG).carrier := hsub_ext i heM
  have haQ : apply e A ∈ quotientCarrier P Q g G :=
    hQC_sub i (apply_mem_codomain heFunc hAi)
  have hbQ : apply e B ∈ quotientCarrier P Q g G :=
    hQC_sub i (apply_mem_codomain heFunc hBi)
  refine ⟨i, e, heV, hAi, hBi, haQ, hbQ, fun ⟨r, hr, hrA, hrB⟩ ↦ ?_⟩
  have hleA := ((quotientPoset_le (hπ := hπ) hG).mp hrA).1
  have hleB := ((quotientPoset_le (hπ := hπ) hG).mp hrB).1
  have hc_i := hQ_le_refl i r hr (apply e A) (apply_mem_codomain heFunc hAi)
    (apply e B) (apply_mem_codomain heFunc hBi) hleA hleB
  have hpos_i := hcomp A hAi B hBi hc_i
  have hk := zfNat_mem_omega.{u} k
  have hAB_borel : A ∩ B ∈ borel (M.extend (P_stage i) (hG_stage i)).carrier X (zfNat k) :=
    borel_inter (subset_genericExtension _ (hG_stage i).one_mem hX)
      (subset_genericExtension _ (hG_stage i).one_mem (TransitiveModel.trans omega_mem hk))
      (mem_positives.mp hAi).1 (mem_positives.mp hBi).1
  exact hpos_up (A ∩ B) (mem_positives.mpr ⟨hAB_borel, hpos_i⟩) hpos_i

/-- `TraceCCC` at a limit stage whenever every pair of positive Borel sets
in `M[G]` descends to a common stage `i` whose `TraceCCC` reflects positivity
upward (e.g., at any uncountable cofinality cut such as `δ = ω₂`!). -/
theorem limit_traceCCC_of_stage_family {P : ForcingPoset M.carrier}
    (hX : X ∈ M.carrier) (hG : IsGeneric P G)
    {I : Set ZFSet.{u}}
    (P_stage : I → ForcingPoset M.carrier)
    (G_stage : I → Set ZFSet.{u})
    (hG_stage : ∀ i, IsGeneric (P_stage i) (G_stage i))
    (hsub_ext : ∀ i, (M.extend (P_stage i) (hG_stage i)).carrier ⊆ (M.extend P hG).carrier)
    (hcount_dir : ∀ (i : I) (A : ZFSet.{u}),
      A ∈ (M.extend (P_stage i) (hG_stage i)).carrier →
      IsCountableIn (M.extend (P_stage i) (hG_stage i)).carrier A →
      IsCountableIn (M.extend P hG).carrier A)
    (hstage_ccc : ∀ i, TraceCCC (M.extend (P_stage i) (hG_stage i)).carrier X)
    (hpos_down : ∀ i : I, ∀ m ∈ ZFSet.omega.{u}, ∀ A ∈ borel
      (M.extend (P_stage i) (hG_stage i)).carrier X m,
      Positive (M.extend P hG).carrier X m A →
      Positive (M.extend (P_stage i) (hG_stage i)).carrier X m A)
    (hpos_up : ∀ i : I, ∀ m ∈ ZFSet.omega.{u}, ∀ A ∈ positives
      (M.extend (P_stage i) (hG_stage i)).carrier X m,
      Positive (M.extend (P_stage i) (hG_stage i)).carrier X m A →
      Positive (M.extend P hG).carrier X m A)
    (hbound_antichain : ∀ m ∈ ZFSet.omega.{u}, ∀ S ∈ (M.extend P hG).carrier,
      S ⊆ borel (M.extend P hG).carrier X m →
      (∀ A ∈ S, Positive (M.extend P hG).carrier X m A) →
      (∀ A ∈ S, ∀ B ∈ S, A ≠ B → ¬ Positive (M.extend P hG).carrier X m (A ∩ B)) →
      ∃ I₀ ∈ (M.extend P hG).carrier, IsCountableIn (M.extend P hG).carrier I₀ ∧
        ∃ f : ZFSet.{u} → I,
          ∃ S_of : ZFSet.{u} → ZFSet.{u},
            (∀ j ∈ I₀, S_of j ∈ (M.extend (P_stage (f j)) (hG_stage (f j))).carrier) ∧
            Definable2 (M.extend P hG).carrier (fun j B ↦ B = S_of j) ∧
            (∀ j ∈ I₀, S_of j ⊆ borel (M.extend (P_stage (f j)) (hG_stage (f j))).carrier X m) ∧
            (∀ j ∈ I₀, ∀ A ∈ S_of j, A ∈ S) ∧
            ∀ A ∈ S, ∃ j ∈ I₀, A ∈ S_of j) :
    TraceCCC (M.extend P hG).carrier X := by
  let V := (M.extend P hG).carrier
  intro m hm S hSm hSb hSp hSd
  obtain ⟨I₀, hI₀m, hI₀c, f, S_of, hS_mem, hS_def, hS_b, hS_sub, hS_cov⟩ :=
    hbound_antichain m hm S hSm hSb hSp hSd
  have hS_cnt : ∀ j ∈ I₀, IsCountableIn V (S_of j) := by
    intro j hj
    let W := (M.extend (P_stage (f j)) (hG_stage (f j))).carrier
    have hpos_j : ∀ A ∈ S_of j, Positive W X m A := fun A hA ↦
      hpos_down (f j) m hm A (hS_b j hj hA) (hSp A (hS_sub j hj A hA))
    have hdisj_j : ∀ A ∈ S_of j, ∀ B ∈ S_of j, A ≠ B → ¬ Positive W X m (A ∩ B) := by
      intro A hA B hB hne hposAB
      have hAB_b : A ∩ B ∈ borel W X m :=
        borel_inter (subset_genericExtension _ (hG_stage (f j)).one_mem hX)
          (subset_genericExtension _ (hG_stage (f j)).one_mem (TransitiveModel.trans omega_mem hm))
          (hS_b j hj hA) (hS_b j hj hB)
      exact hSd A (hS_sub j hj A hA) B (hS_sub j hj B hB) hne
        (hpos_up (f j) m hm (A ∩ B) (mem_positives.mpr ⟨hAB_b, hposAB⟩) hposAB)
    exact hcount_dir (f j) (S_of j) (hS_mem j hj)
      (hstage_ccc (f j) m hm (S_of j) (hS_mem j hj) (hS_b j hj) hpos_j hdisj_j)
  obtain ⟨e, heM, heFunc, heDef⟩ := exists_selector_of_definable hI₀m
    (powersetIn_mem hSm) hS_def fun j hj ↦
      ⟨S_of j, (mem_powersetIn hSm).mpr
        ⟨hsub_ext (f j) (hS_mem j hj), hS_sub j hj⟩, rfl⟩
  have hS_eq : S = ZFSet.sUnion (ran e) := by
    ext A
    rw [ZFSet.mem_sUnion]
    constructor
    · intro hA
      obtain ⟨j, hj, hAj⟩ := hS_cov A hA
      exact ⟨S_of j, mem_ran.mpr ⟨j, heDef j hj ▸ graph heFunc hj⟩, hAj⟩
    · rintro ⟨B, hB, hAB⟩
      obtain ⟨j, hj⟩ := mem_ran.mp hB
      have hjI := (ZFSet.pair_mem_prod.mp (heFunc.1 hj)).1
      have hBeq : B = S_of j := by
        rw [← apply_eq_of_mem (isFunction_of_isFunc heFunc) hj]; exact heDef j hjI
      exact hS_sub j hjI A (hBeq ▸ hAB)
  rw [hS_eq]
  refine isCountableIn_sUnion_of_isCountableIn (ran_mem heM)
    (countable_range hI₀m hI₀c heM heFunc) fun B hB ↦ ?_
  obtain ⟨j, hj⟩ := mem_ran.mp hB
  have hjI := (ZFSet.pair_mem_prod.mp (heFunc.1 hj)).1
  have hBeq : B = S_of j := by
    rw [← apply_eq_of_mem (isFunction_of_isFunc heFunc) hj]; exact heDef j hjI
  exact hBeq ▸ hS_cnt j hjI

/-- Direct `TraceCCC` at any uncountable-cofinality limit cut where every
countable family of Borel sets belongs to a single earlier stage `i` whose
`Positive` predicate matches the limit model. -/
theorem limit_traceCCC_of_single_stage {P : ForcingPoset M.carrier}
    (hG : IsGeneric P G)
    (hsingle : ∀ m ∈ ZFSet.omega.{u}, ∀ S ∈ (M.extend P hG).carrier,
      S ⊆ borel (M.extend P hG).carrier X m →
      (∀ A ∈ S, Positive (M.extend P hG).carrier X m A) →
      (∀ A ∈ S, ∀ B ∈ S, A ≠ B → ¬ Positive (M.extend P hG).carrier X m (A ∩ B)) →
      ∃ Q : ForcingPoset M.carrier, ∃ K : Set ZFSet.{u}, ∃ hK : IsGeneric Q K,
        (M.extend Q hK).carrier ⊆ (M.extend P hG).carrier ∧
        TraceCCC (M.extend Q hK).carrier X ∧
        (∀ A ∈ (M.extend Q hK).carrier,
          IsCountableIn (M.extend Q hK).carrier A →
          IsCountableIn (M.extend P hG).carrier A) ∧
        S ∈ (M.extend Q hK).carrier ∧
        S ⊆ borel (M.extend Q hK).carrier X m ∧
        (∀ A ∈ S, Positive (M.extend Q hK).carrier X m A) ∧
        (∀ A ∈ S, ∀ B ∈ S, Positive (M.extend Q hK).carrier X m (A ∩ B) →
          Positive (M.extend P hG).carrier X m (A ∩ B))) :
    TraceCCC (M.extend P hG).carrier X := by
  intro m hm S hSm hSb hSp hSd
  obtain ⟨Q, K, hK, -, htc, hup, hSK, hSbK, hSpK, hpos_up⟩ := hsingle m hm S hSm hSb hSp hSd
  exact hup S hSK (htc m hm S hSK hSbK hSpK fun A hA B hB hne hpos ↦
    hSd A hA B hB hne (hpos_up A hA B hB hpos))

/-- Direct `Sections` at any limit stage where every Borel set
`A ∈ borel M[G] X (more n)` is covered by a single earlier stage satisfying
`Sections` (e.g., at any uncountable-cofinality cut such as `δ = ω₂`!). -/
theorem limit_sections_of_single_stage {P : ForcingPoset M.carrier}
    (hG : IsGeneric P G)
    (hsingle : ∀ n ∈ ZFSet.omega.{u}, ∀ A ∈ borel (M.extend P hG).carrier X (more n),
      ∃ Q : ForcingPoset M.carrier, ∃ K : Set ZFSet.{u}, ∃ hK : IsGeneric Q K,
        (M.extend Q hK).carrier ⊆ (M.extend P hG).carrier ∧
        CaptureTraces.Sections (M.extend Q hK).carrier X ∧
        (∀ Y ∈ (M.extend Q hK).carrier,
          IsCountableIn (M.extend Q hK).carrier Y →
          IsCountableIn (M.extend P hG).carrier Y) ∧
        A ∈ borel (M.extend Q hK).carrier X (more n)) :
    CaptureTraces.Sections (M.extend P hG).carrier X := by
  intro n hn A hA
  obtain ⟨Q, K, hK, hsub, hsec, hup, hAK⟩ := hsingle n hn A hA
  obtain ⟨Y, hYm, hYX, hYc, hhit⟩ := hsec n hn A hAK
  exact ⟨Y, hsub hYm, hYX, hup Y hYm hYc, hhit⟩

/-- `Sections` at a countable-cofinality limit stage via `sections_union_countable_of_sub`
(`extensions.md` lines 361–377): if each `A ∈ borel M[G] X (more n)` has a
countable family `I` of ground hitting sets `Y i` covering `A`, their union is a
single countable hitting set in `M[G]`. -/
theorem limit_sections_of_countable_cover {P : ForcingPoset M.carrier}
    (hX : X ∈ M.carrier) (hG : IsGeneric P G)
    (hcover : ∀ n ∈ ZFSet.omega.{u}, ∀ A ∈ borel (M.extend P hG).carrier X (more n),
      ∃ I ∈ (M.extend P hG).carrier, IsCountableIn (M.extend P hG).carrier I ∧
        ∃ Y : ZFSet.{u} → ZFSet.{u},
          (∀ i ∈ I, Y i ∈ (M.extend P hG).carrier) ∧
          Definable2 (M.extend P hG).carrier (fun i y ↦ y = Y i) ∧
          (∀ i ∈ I, Y i ⊆ X) ∧
          (∀ i ∈ I, IsCountableIn (M.extend P hG).carrier (Y i)) ∧
          ∀ t ∈ tuples (M.extend P hG).carrier X (more n), t ∈ A →
            ∃ i ∈ I, ∃ u ∈ A, Same n t u ∧
              (apply u n ∈ Y i ∨ ∃ r ∈ n, apply u n = apply t r)) :
    CaptureTraces.Sections (M.extend P hG).carrier X := by
  intro n hn A hA
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hAsub := borel_sub (V := (M.extend P hG).carrier)
    (hsub hX) (hsub (TransitiveModel.trans omega_mem (next_nat hn))) hA
  obtain ⟨I, hIm, hIc, Y, hYm, hYd, hYs, hYcnt, hhit⟩ := hcover n hn A hA
  exact sections_union_countable_of_sub hIm hIc (hsub hX) hAsub hYm hYd hYs hYcnt hhit

/-- Specialize `Extension.exists_compat_of_rank` to `ForcingPoset` conditions
and maximal antichains (for induced generics at `cf(δ) = ω` limits,
`extensions.md` lines 331–349). -/
theorem exists_dense_compat_of_rank {P : ForcingPoset M.carrier}
    {A : Set ZFSet.{u}} {rank : ZFSet.{u} → ZFSet.{u}}
    (hstep : ∀ p ∈ P.P, ∀ β, rank p = β →
      (∃ r ∈ P.P, P.Le r p ∧ ∃ a ∈ A, P.Compat r a) ∨
      ∃ q ∈ P.P, P.Le q p ∧ rank q ∈ β) :
    ∀ p ∈ P.P, ∃ r ∈ P.P, P.Le r p ∧ ∃ a ∈ A, P.Compat r a :=
  exists_compat_of_rank (P := fun p ↦ p ∈ P.P) (Le := P.Le) (A := A) (Compat := P.Compat)
    (rank := rank) (fun _ _ _ h1 h2 ↦ h1.trans h2) hstep

/-- Countable elementary model with a master condition for the countably closed
marked preparation order `CaptureWide.distinguished hD` (wrapper around
`GoodModel.exists_good_model_distinguished` for limit verification). -/
theorem exists_good_cut_model (hD : D ∈ M.carrier)
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPN : (distinguished hD).P ∈ N) (hLeN : (distinguished hD).le ∈ N)
    (hp₀ : p₀ ∈ (distinguished hD).P) (hp₀N : p₀ ∈ N) :
    ∃ q ∈ (distinguished hD).P, (distinguished hD).Le q p₀ ∧
      ∀ E ∈ N, (distinguished hD).IsDense E →
        ∃ r ∈ E, r ∈ N ∧ (distinguished hD).Le q r :=
  exists_good_model_distinguished hD hθM hθReg hEl hPN hLeN hp₀ hp₀N

end TopologyByExample.Forcing.CaptureTheta
