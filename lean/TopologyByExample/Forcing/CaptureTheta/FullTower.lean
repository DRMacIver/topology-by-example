/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.TwoStepProj

/-!
# Full extra-vertex towers and the Case 2 (`C_l ↾ B`) shift

We strengthen `ThetaTower` to `FullThetaTower`, requiring the quotient link
at **every** base arity `n : ℕ` (`order n → order (n + k)`), not just `n = 0`.
This immediately yields the complete, permutation-free Case 2 Borel-cone
tower shift:

1. `below_to_generic`: for any `P : ForcingPoset M.carrier` and `hB : B ∈ P.P`,
   a generic filter `G` for `belowPoset P hB` generates a generic filter
   `upwardBelow P G` for `P` containing `B`, with identical generic extension
   `(M.extend _ hG).carrier = (M.extend _ hG').carrier`.
2. `FullThetaTower M X`: extra-vertex ccc tower with `proj n k` and
   `quotient n` at every base arity `n : ℕ`.
3. `FullThetaTower.toThetaTower`, `traceCCC`, `aleph1_eq`: immediate
   projections down to `ThetaTower`.
4. `FullThetaTower.shift_borel`: given cone conditions `q n ∈ (T.order (l + n)).P`
   that only constrain the first `l` coordinates, the shifted tower
   `n ↦ belowPoset (T.order (l + n)) (q n)` is a complete `FullThetaTower M X`
   (Case 2 of `notes/forcing/eight-models/extensions.md` lines 213–217).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {X B : ZFSet.{u}}

/-- Upward closure of a `belowPoset P hB`-filter inside `P`. -/
def upwardBelow (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { x ∈ P.P | ∃ c ∈ G, P.Le c x }

/-- Every `belowPoset P hB`-generic filter generates a `P`-generic filter
containing `B` with the exact same generic extension. -/
theorem below_to_generic {P : ForcingPoset M.carrier} {hB : B ∈ P.P}
    (hG : IsGeneric (belowPoset P hB) G) :
    ∃ hG' : IsGeneric P (upwardBelow P G),
      B ∈ upwardBelow P G ∧
      (M.extend (belowPoset P hB) hG).carrier = (M.extend P hG').carrier := by
  let R := belowPoset P hB
  have hmemR {x : ZFSet.{u}} : x ∈ R.P ↔ x ∈ P.P ∧ P.Le x B := by
    change x ∈ ZFSet.sep (fun p ↦ P.Le p B) P.P ↔ _
    exact ZFSet.mem_sep
  have hsubR {x : ZFSet.{u}} (hx : x ∈ R.P) : x ∈ P.P := (hmemR.mp hx).1
  have hmemG' {c : ZFSet.{u}} (hc : c ∈ G) : c ∈ upwardBelow P G :=
    ⟨hsubR (hG.subset hc), c, hc, P.le_refl c (hsubR (hG.subset hc))⟩
  have hfilt : IsFilter P (upwardBelow P G) := by
    refine ⟨fun _ h ↦ h.1, ⟨P.one_mem_P, B, hG.one_mem, P.le_one B hB⟩, ?_, ?_⟩
    · intro a b ha hbP hab
      obtain ⟨_, c, hc, hca⟩ := ha
      exact ⟨hbP, c, hc, hca.trans hab⟩
    · intro a b ha hb
      obtain ⟨_, c₁, hc₁, h₁⟩ := ha
      obtain ⟨_, c₂, hc₂, h₂⟩ := hb
      obtain ⟨c, hc, hc₁', hc₂'⟩ := hG.directed hc₁ hc₂
      exact ⟨c, hmemG' hc, (belowPoset_le.mp hc₁').1.trans h₁,
        (belowPoset_le.mp hc₂').1.trans h₂⟩
  have hgen : IsGeneric P (upwardBelow P G) := by
    refine ⟨hfilt, fun D hDM hDD ↦ ?_⟩
    let D' := ZFSet.sep (fun a ↦ ∃ d ∈ D, d ∈ P.P ∧ P.Le a d) R.P
    have hPm := P.P_mem
    have hD'm : D' ∈ M.carrier := sep_mem_of_definable
      (by zfdef [CapturePatterns.le_def P]) R.P_mem
    have hD'd : R.IsDense D' := by
      intro a haR
      obtain ⟨haP, haB⟩ := hmemR.mp haR
      obtain ⟨d, hdD, hda⟩ := hDD a haP
      have hdP : d ∈ P.P := hda.mem_left
      have hdB : P.Le d B := hda.trans haB
      have hdR : d ∈ R.P := hmemR.mpr ⟨hdP, hdB⟩
      exact ⟨d, ZFSet.mem_sep.mpr ⟨hdR, d, hdD, hdP, P.le_refl d hdP⟩,
        belowPoset_le.mpr ⟨hda, hdB, haB⟩⟩
    obtain ⟨a, haG, haD'⟩ := hG.meets_dense D' hD'm hD'd
    obtain ⟨-, d, hdD, hdP, had⟩ := ZFSet.mem_sep.mp haD'
    exact ⟨d, ⟨hdP, a, haG, had⟩, hdD⟩
  refine ⟨hgen, hmemG' hG.one_mem, ?_⟩
  have h1 : (M.extend R hG).carrier ⊆ (M.extend P hgen).carrier := by
    refine genericExtension_subset_of_mem _ hG.subset
      (subset_genericExtension P hgen.one_mem) ?_
    have heq : genericSet R G =
        ZFSet.sep (fun a ↦ a ∈ R.P) (genericSet P (upwardBelow P G)) := by
      ext a
      rw [mem_genericSet hG.subset, ZFSet.mem_sep, mem_genericSet hgen.subset]
      constructor
      · intro ha; exact ⟨hmemG' ha, hG.subset ha⟩
      · rintro ⟨⟨_, c, hc, hca⟩, haR⟩
        exact hG.upward hc haR (belowPoset_le.mpr
          ⟨hca, (hmemR.mp (hG.subset hc)).2, (hmemR.mp haR).2⟩)
    rw [heq]
    have hRm := subset_genericExtension P hgen.one_mem R.P_mem
    have hGm := genericSet_mem_genericExtension P hgen.toIsFilter
    exact sep_mem_of_definable (M := (M.extend P hgen).carrier)
      ((Delta0Pred.mem_const hRm 0).toDefinable.of_iff fun _ _ ↦ Iff.rfl) hGm
  have h2 : (M.extend P hgen).carrier ⊆ (M.extend R hG).carrier := by
    refine genericExtension_subset_of_mem _ hgen.subset
      (subset_genericExtension R hG.one_mem) ?_
    have heq : genericSet P (upwardBelow P G) =
        ZFSet.sep (fun a ↦ ∃ c ∈ genericSet R G, P.Le c a) P.P := by
      ext a
      rw [mem_genericSet hgen.subset, ZFSet.mem_sep]
      constructor
      · rintro ⟨haP, c, hc, hca⟩
        exact ⟨haP, c, (mem_genericSet hG.subset).mpr hc, hca⟩
      · rintro ⟨haP, c, hc, hca⟩
        exact ⟨haP, c, (mem_genericSet hG.subset).mp hc, hca⟩
    rw [heq]
    have hPm : P.P ∈ (M.extend R hG).carrier :=
      subset_genericExtension R hG.one_mem P.P_mem
    have hlem : P.le ∈ (M.extend R hG).carrier :=
      subset_genericExtension R hG.one_mem P.le_mem
    have hGm : genericSet R G ∈ (M.extend R hG).carrier :=
      genericSet_mem_genericExtension R hG.toIsFilter
    have hT := TransitiveModel.trans (M := (M.extend R hG).carrier)
    have hN := TransitiveModel.nonempty (M := (M.extend R hG).carrier)
    have hdef : Definable1 (M.extend R hG).carrier fun a ↦
        ∃ c ∈ genericSet R G, P.Le c a :=
      (DefinablePred.bex_const hT hGm
        (Delta0Pred.pair_mem_const hT hN hlem 0 1).toDefinable).of_iff fun _ _ ↦ Iff.rfl
    exact sep_mem_of_definable (M := (M.extend R hG).carrier) hdef hPm
  exact Set.Subset.antisymm h1 h2

/-- A full tower of ccc extra-vertex forcing orders `Θ_{i, n}` (`n : ℕ`) over
a ground model `M` for a vertex set `X`, with the quotient link holding at
every base arity `n : ℕ` (so shifting by `l` across a Case 2 `C_l ↾ B` step
preserves the entire tower directly). -/
structure FullThetaTower (M : CTM.{u}) (X : ZFSet.{u}) where
  /-- The forcing order with `n` extra vertices (`order 0` is the base order `P_i`). -/
  order : ℕ → ForcingPoset M.carrier
  /-- Internal graph of the forcing projection forgetting the last `k` extra vertices. -/
  forget : ℕ → ℕ → ZFSet.{u}
  /-- Every `order n` satisfies the countable chain condition in `M`. -/
  ccc : ∀ n, HasCCC M.carrier (order n)
  /-- `forget n k` is a forcing projection from `order (n + k)` onto `order n`. -/
  proj : ∀ n k, HasProjection (order n) (order (n + k)) (forget n k)
  /-- Quotient link at every base arity `n : ℕ`. -/
  quotient : ∀ (n : ℕ) (G : Set ZFSet.{u}) (hG : IsGeneric (order n) G) (k : ℕ),
    ∃ e ∈ (M.extend (order n) hG).carrier,
      ZFSet.IsFunc (positives (M.extend (order n) hG).carrier X (zfNat k))
        (quotientCarrier (order n) (order (n + k)) (forget n k) G) e ∧
      ∀ A ∈ positives (M.extend (order n) hG).carrier X (zfNat k),
        ∀ B ∈ positives (M.extend (order n) hG).carrier X (zfNat k),
          (quotientPoset (order n) (order (n + k)) (forget n k) (proj n k) hG).Compat
            (apply e A) (apply e B) →
          Positive (M.extend (order n) hG).carrier X (zfNat k) (A ∩ B)

namespace FullThetaTower

/-- Project a `FullThetaTower` to `ThetaTower` (specializing `quotient` to `n = 0`). -/
def toThetaTower (T : FullThetaTower M X) : ThetaTower M X where
  order := T.order
  forget := T.forget
  ccc := T.ccc
  proj := T.proj
  quotient := T.quotient 0

/-- `ω₁` is preserved by every `T.order n`. -/
theorem aleph1_eq (T : FullThetaTower M X) {n : ℕ} (hG : IsGeneric (T.order n) G) :
    aleph1In (M.extend (T.order n) hG).carrier = aleph1In M.carrier :=
  ccc_aleph1In_eq M (T.order n) (T.ccc n) hG

/-- `TraceCCC` holds in every `T.order n`-generic extension. -/
theorem traceCCC (T : FullThetaTower M X) {n : ℕ} (hG : IsGeneric (T.order n) G) :
    TraceCCC (M.extend (T.order n) hG).carrier X := by
  refine traceCCC_of_quotient hG fun m hm ↦ ?_
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  exact ⟨T.order (n + k), T.forget n k, T.proj n k, T.ccc (n + k), T.quotient n G hG k⟩

/-- Helper: cast `HasProjection` along equalities of posets. -/
private theorem hasProjection_cast {P₁ P₂ Q₁ Q₂ : ForcingPoset M.carrier} {g : ZFSet.{u}}
    (hP : P₁ = P₂) (hQ : Q₁ = Q₂) (hπ : HasProjection P₁ Q₁ g) :
    HasProjection P₂ Q₂ g := by
  subst hP; subst hQ; exact hπ

/-- Helper: `belowPoset` respects equality of posets and conditions. -/
private theorem belowPoset_congr {P₁ P₂ : ForcingPoset M.carrier} {B₁ B₂ : ZFSet.{u}}
    {h₁ : B₁ ∈ P₁.P} {h₂ : B₂ ∈ P₂.P} (hP : P₁ = P₂) (hB : B₁ = B₂) :
    belowPoset P₁ h₁ = belowPoset P₂ h₂ := by
  subst hP; subst hB; rfl

/-- Projection for `shift_borel` without casts on `q`. -/
theorem shift_borel_proj (T : FullThetaTower M X) (l : ℕ)
    (q : ℕ → ZFSet.{u}) (hq : ∀ n, q n ∈ (T.order (l + n)).P)
    (hproj_q : ∀ n k, apply (T.forget (l + n) k) (q (n + k)) = q n)
    (honto : ∀ n k, ∀ p ∈ (T.order (l + n)).P, (T.order (l + n)).Le p (q n) →
      ∃ r ∈ (T.order ((l + n) + k)).P,
        (T.order ((l + n) + k)).Le r (q (n + k)) ∧
        apply (T.forget (l + n) k) r = p) (n k : ℕ) :
    HasProjection (belowPoset (T.order (l + n)) (hq n))
      (belowPoset (T.order (l + (n + k))) (hq (n + k)))
      (belowGraph (T.order (l + n)) (T.order ((l + n) + k)) (T.forget (l + n) k)
        (q₀ := q (n + k))
        (by rw [Nat.add_assoc]; exact hq (n + k)) (T.proj (l + n) k)) := by
  have hq' : q (n + k) ∈ (T.order ((l + n) + k)).P := by
    rw [Nat.add_assoc]; exact hq (n + k)
  have h := hasProjection_below (T.proj (l + n) k) hq' (by
    intro p hp hle
    rw [hproj_q n k] at hle
    exact honto n k p hp hle)
  have hPeq := belowPoset_congr (h₁ := apply_mem_codomain (T.proj (l + n) k).func hq')
    (h₂ := hq n) rfl (hproj_q n k)
  have hQeq := belowPoset_congr (h₁ := hq') (h₂ := hq (n + k))
    (congrArg T.order (Nat.add_assoc l n k)) rfl
  exact hasProjection_cast hPeq hQeq h

/-- Helper: quotient link for `shift_borel`. -/
theorem shift_borel_quotient (T : FullThetaTower M X) (hX : X ∈ M.carrier) (l : ℕ)
    (q : ℕ → ZFSet.{u}) (hq : ∀ n, q n ∈ (T.order (l + n)).P)
    (hproj_q : ∀ n k, apply (T.forget (l + n) k) (q (n + k)) = q n)
    (honto : ∀ n k, ∀ p ∈ (T.order (l + n)).P, (T.order (l + n)).Le p (q n) →
      ∃ r ∈ (T.order ((l + n) + k)).P,
        (T.order ((l + n) + k)).Le r (q (n + k)) ∧
        apply (T.forget (l + n) k) r = p)
    (hpull_cone : ∀ n k, ∀ b ∈ (T.order ((l + n) + k)).P,
      (T.order (l + n)).Le (apply (T.forget (l + n) k) b) (q n) →
      (T.order ((l + n) + k)).Le b (q (n + k)))
    (n : ℕ) (G' : Set ZFSet.{u})
    (hG' : IsGeneric (belowPoset (T.order (l + n)) (hq n)) G') (k : ℕ) :
    ∃ e ∈ (M.extend (belowPoset (T.order (l + n)) (hq n)) hG').carrier,
      ZFSet.IsFunc
        (positives (M.extend (belowPoset (T.order (l + n)) (hq n)) hG').carrier X (zfNat k))
        (quotientCarrier (belowPoset (T.order (l + n)) (hq n))
          (belowPoset (T.order (l + (n + k))) (hq (n + k)))
          (belowGraph (T.order (l + n)) (T.order ((l + n) + k)) (T.forget (l + n) k)
            (q₀ := q (n + k))
            (by rw [Nat.add_assoc]; exact hq (n + k)) (T.proj (l + n) k)) G') e ∧
      ∀ A ∈ positives (M.extend (belowPoset (T.order (l + n)) (hq n)) hG').carrier X (zfNat k),
        ∀ B ∈ positives (M.extend (belowPoset (T.order (l + n)) (hq n)) hG').carrier X (zfNat k),
          (quotientPoset (belowPoset (T.order (l + n)) (hq n))
            (belowPoset (T.order (l + (n + k))) (hq (n + k)))
            (belowGraph (T.order (l + n)) (T.order ((l + n) + k)) (T.forget (l + n) k)
              (q₀ := q (n + k))
              (by rw [Nat.add_assoc]; exact hq (n + k)) (T.proj (l + n) k))
            (shift_borel_proj T l q hq hproj_q honto n k) hG').Compat
            (apply e A) (apply e B) →
          Positive (M.extend (belowPoset (T.order (l + n)) (hq n)) hG').carrier X (zfNat k)
            (A ∩ B) := by
  let P := T.order (l + n)
  let Q := T.order ((l + n) + k)
  let g := T.forget (l + n) k
  have hq'P : q (n + k) ∈ Q.P := by
    change q (n + k) ∈ (T.order ((l + n) + k)).P
    rw [Nat.add_assoc]; exact hq (n + k)
  have hπ := T.proj (l + n) k
  let PB := belowPoset P (hq n)
  let QB := belowPoset Q hq'P
  let gB := belowGraph P Q g hq'P hπ
  let hπ' := shift_borel_proj T l q hq hproj_q honto n k
  have heqQ : QB = belowPoset (T.order (l + (n + k))) (hq (n + k)) :=
    belowPoset_congr (congrArg T.order (Nat.add_assoc l n k)) rfl
  obtain ⟨hG, -, hext⟩ := below_to_generic (hB := hq n) hG'
  obtain ⟨e₀, he₀m, he₀f, hcomp₀⟩ := T.quotient (l + n) (upwardBelow P G') hG k
  let V := (M.extend PB hG').carrier
  have hVeq : V = (M.extend P hG).carrier := hext
  have hEqM : M.extend PB hG' = M.extend P hG := model_eq hVeq
  have hsubM : M.carrier ⊆ V := subset_genericExtension PB hG'.one_mem
  have hmemQB {x : ZFSet.{u}} : x ∈ QB.P ↔ x ∈ Q.P ∧ Q.Le x (q (n + k)) := by
    change x ∈ ZFSet.sep (fun p ↦ Q.Le p (q (n + k))) Q.P ↔ _; exact ZFSet.mem_sep
  have hmemPB {x : ZFSet.{u}} : x ∈ PB.P ↔ x ∈ P.P ∧ P.Le x (q n) := by
    change x ∈ ZFSet.sep (fun p ↦ P.Le p (q n)) P.P ↔ _; exact ZFSet.mem_sep
  have happ_gB {x : ZFSet.{u}} (hx : x ∈ QB.P) : apply gB x = apply g x := by
    obtain ⟨hxQ, hxq'⟩ := hmemQB.mp hx
    let PImg := belowPoset P (apply_mem_codomain hπ.func hq'P)
    have hmemI {y : ZFSet.{u}} : y ∈ PImg.P ↔ y ∈ P.P ∧ P.Le y (apply g (q (n + k))) := by
      change y ∈ ZFSet.sep (fun p ↦ P.Le p (apply g (q (n + k)))) P.P ↔ _; exact ZFSet.mem_sep
    have hfunc : ZFSet.IsFunc QB.P PImg.P gB := by
      refine ⟨Filling.pairSep_subset, fun y hy ↦ ?_⟩
      obtain ⟨hyQ, hyq'⟩ := hmemQB.mp hy
      exact ⟨apply g y, Filling.pair_mem_pairSep.mpr ⟨hy,
        hmemI.mpr ⟨apply_mem_codomain hπ.func hyQ, hπ.mono y hyQ (q (n + k)) hq'P hyq'⟩, rfl⟩,
        fun _ hz ↦ (Filling.pair_mem_pairSep.mp hz).2.2⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hfunc)
      (Filling.pair_mem_pairSep.mpr ⟨hx,
        hmemI.mpr ⟨apply_mem_codomain hπ.func hxQ, hπ.mono x hxQ (q (n + k)) hq'P hxq'⟩, rfl⟩)
  have hπB : HasProjection PB QB gB := heqQ ▸ hπ'
  have hQC_sub : quotientCarrier PB QB gB G' ⊆
      quotientCarrier P Q g (upwardBelow P G') := by
    intro b hb
    obtain ⟨hbQB, hbg⟩ := (mem_quotientCarrier (hπ := hπB) hG').mp hb
    obtain ⟨hbQ, -⟩ := hmemQB.mp hbQB
    rw [happ_gB hbQB] at hbg
    exact (mem_quotientCarrier (hπ := hπ) hG).mpr
      ⟨hbQ, apply_mem_codomain hπ.func hbQ, apply g b, hbg,
        P.le_refl _ (apply_mem_codomain hπ.func hbQ)⟩
  have hlift_elem : ∀ a ∈ quotientCarrier P Q g (upwardBelow P G'),
      ∃ b ∈ quotientCarrier PB QB gB G', Q.Le b a := by
    intro a ha
    obtain ⟨haQ, haG⟩ := (mem_quotientCarrier (hπ := hπ) hG).mp ha
    let Da := ZFSet.sep (fun p ↦ (∃ b ∈ QB.P, Q.Le b a ∧ apply g b = p) ∨
      ¬ P.Compat p (apply g a)) PB.P
    have hTM := TransitiveModel.trans (M := M.carrier)
    have hgm := hπ.mem
    have ham : a ∈ M.carrier := TransitiveModel.trans Q.P_mem haQ
    have hga : apply g a ∈ M.carrier :=
      TransitiveModel.trans P.P_mem (apply_mem_codomain hπ.func haQ)
    have hDam : Da ∈ M.carrier := sep_mem_of_definable (by
      have hPm := P.P_mem; have hQm := Q.P_mem; have hQBm := QB.P_mem
      have hPlem := P.le_mem; have hQlem := Q.le_mem
      unfold ForcingPoset.Compat ForcingPoset.Le
      zfdef [def_app, app_mem]) PB.P_mem
    have hDad : PB.IsDense Da := by
      intro c hcPB
      obtain ⟨hcP, hcq⟩ := hmemPB.mp hcPB
      by_cases hcp : P.Compat c (apply g a)
      · obtain ⟨r, hrP, hrc, hra⟩ := hcp
        obtain ⟨b, hbQ, hba, hbr⟩ := hπ.lift a haQ r hrP hra
        have hbq_P : P.Le (apply g b) (q n) := hbr.trans (hrc.trans hcq)
        have hbq' : Q.Le b (q (n + k)) := hpull_cone n k b hbQ hbq_P
        have hbQB : b ∈ QB.P := hmemQB.mpr ⟨hbQ, hbq'⟩
        have hgbPB : apply g b ∈ PB.P := hmemPB.mpr ⟨apply_mem_codomain hπ.func hbQ, hbq_P⟩
        exact ⟨apply g b, ZFSet.mem_sep.mpr ⟨hgbPB, .inl ⟨b, hbQB, hba, rfl⟩⟩,
          belowPoset_le.mpr ⟨hbr.trans hrc, hbq_P, hcq⟩⟩
      · exact ⟨c, ZFSet.mem_sep.mpr ⟨hcPB, .inr hcp⟩, PB.le_refl c hcPB⟩
    obtain ⟨p, hpG', hpDa⟩ := hG'.meets_dense Da hDam hDad
    rcases (ZFSet.mem_sep.mp hpDa).2 with ⟨b, hbQB, hba, rfl⟩ | hinc
    · exact ⟨b, (mem_quotientCarrier (hπ := hπB) hG').mpr
        ⟨hbQB, (happ_gB hbQB).symm ▸ hpG'⟩, hba⟩
    · exfalso
      obtain ⟨_, c₁, hc₁G', hc₁a⟩ := haG
      obtain ⟨c, hcG', hcp, hcc₁⟩ := hG'.directed hpG' hc₁G'
      exact hinc ⟨c, (hmemPB.mp (hG'.subset hcG')).1,
        (belowPoset_le.mp hcp).1, (belowPoset_le.mp hcc₁).1.trans hc₁a⟩
  let Pos := positives V X (zfNat k)
  let QC := quotientCarrier PB QB gB G'
  have hPos_eq : Pos = positives (M.extend P hG).carrier X (zfNat k) := by
    have haux : ∀ (N₁ N₂ : CTM.{u}), N₁ = N₂ →
        positives N₁.carrier X (zfNat k) = positives N₂.carrier X (zfNat k) := by
      rintro _ _ rfl; rfl
    exact haux _ _ hEqM
  have hPos_m : Pos ∈ V :=
    positives_mem (hsubM hX) (hsubM (TransitiveModel.trans omega_mem (zfNat_mem_omega k)))
  have hQC_m : QC ∈ V := (quotientPoset PB QB gB hπB hG').P_mem
  have he₀mV : e₀ ∈ V := hVeq.symm ▸ he₀m
  have hrel_def : Definable2 V fun A b ↦ Q.Le b (apply e₀ A) := by
    have hlem := hsubM Q.le_mem
    have hQm := hsubM Q.P_mem
    unfold ForcingPoset.Le
    zfdef [def_app, app_mem]
  obtain ⟨e, hem, hef, heval⟩ := exists_selector_of_definable hPos_m hQC_m hrel_def
    fun A hA ↦ hlift_elem _ (apply_mem_codomain he₀f (hPos_eq ▸ hA))
  have he_cast : ZFSet.IsFunc Pos
      (quotientCarrier PB (belowPoset (T.order (l + (n + k))) (hq (n + k))) gB G') e := by
    rw [← heqQ]; exact hef
  refine ⟨e, hem, he_cast, fun A hA B hB hcompat ↦ ?_⟩
  have hA' : A ∈ positives (M.extend P hG).carrier X (zfNat k) := hPos_eq ▸ hA
  have hB' : B ∈ positives (M.extend P hG).carrier X (zfNat k) := hPos_eq ▸ hB
  have hcomp_base : (quotientPoset P Q g hπ hG).Compat (apply e₀ A) (apply e₀ B) := by
    obtain ⟨r, hr, hrA, hrB⟩ := hcompat
    have hr' : r ∈ QC := by
      change r ∈ quotientCarrier PB _ gB G' at hr
      rw [← heqQ] at hr; exact hr
    have hrA' : QB.Le r (apply e A) := by
      have h1 := ((quotientPoset_le (hπ := hπ') hG').mp hrA).1
      rw [← heqQ] at h1; exact h1
    have hrB' : QB.Le r (apply e B) := by
      have h1 := ((quotientPoset_le (hπ := hπ') hG').mp hrB).1
      rw [← heqQ] at h1; exact h1
    have hQle1 : Q.Le r (apply e₀ A) := (belowPoset_le.mp hrA').1.trans (heval A hA)
    have hQle2 : Q.Le r (apply e₀ B) := (belowPoset_le.mp hrB').1.trans (heval B hB)
    have hr0 : r ∈ quotientCarrier P Q g (upwardBelow P G') := hQC_sub hr'
    exact ⟨r, hr0,
      (quotientPoset_le (hπ := hπ) hG).mpr ⟨hQle1, hr0, apply_mem_codomain he₀f hA'⟩,
      (quotientPoset_le (hπ := hπ) hG).mpr ⟨hQle2, hr0, apply_mem_codomain he₀f hB'⟩⟩
  have hpos0 := hcomp₀ A hA' B hB' hcomp_base
  have haux : ∀ (N₁ N₂ : CTM.{u}), N₁ = N₂ →
      Positive N₂.carrier X (zfNat k) (A ∩ B) →
      Positive N₁.carrier X (zfNat k) (A ∩ B) := by
    rintro _ _ rfl h; exact h
  exact haux _ _ hEqM hpos0

/-- Shift a `FullThetaTower M X` across a Case 2 `C_l ↾ B` step by restricting
`T.order (l + n)` below compatible cone conditions `q n` that only constrain
the first `l` coordinates. Zero permutations needed. -/
@[nolint defsWithUnderscore]
def shift_borel (T : FullThetaTower M X) (hX : X ∈ M.carrier) (l : ℕ)
    (q : ℕ → ZFSet.{u})
    (hq : ∀ n, q n ∈ (T.order (l + n)).P)
    (hproj_q : ∀ n k, apply (T.forget (l + n) k) (q (n + k)) = q n)
    (honto : ∀ n k, ∀ p ∈ (T.order (l + n)).P, (T.order (l + n)).Le p (q n) →
      ∃ r ∈ (T.order ((l + n) + k)).P,
        (T.order ((l + n) + k)).Le r (q (n + k)) ∧
        apply (T.forget (l + n) k) r = p)
    (hpull_cone : ∀ n k, ∀ b ∈ (T.order ((l + n) + k)).P,
      (T.order (l + n)).Le (apply (T.forget (l + n) k) b) (q n) →
      (T.order ((l + n) + k)).Le b (q (n + k))) :
    FullThetaTower M X where
  order n := belowPoset (T.order (l + n)) (hq n)
  forget n k :=
    belowGraph (T.order (l + n)) (T.order ((l + n) + k)) (T.forget (l + n) k)
      (q₀ := q (n + k)) (by rw [Nat.add_assoc]; exact hq (n + k)) (T.proj (l + n) k)
  ccc n := belowPoset_ccc (hq n) (T.ccc (l + n))
  proj n k := shift_borel_proj T l q hq hproj_q honto n k
  quotient n G' hG' k :=
    shift_borel_quotient T hX l q hq hproj_q honto hpull_cone n G' hG' k

end FullThetaTower

end TopologyByExample.Forcing.CaptureTheta
