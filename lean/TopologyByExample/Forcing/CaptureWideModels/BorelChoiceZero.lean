/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceExt

/-!
# `borelConeAlg` and the `m = 0` Borel choice theorem

Continues `CaptureWideModels.BorelChoiceExt` (`notes/forcing/eight-models/guides.md`
lines 40–69):

1. `borel_lexLt_const_right` and `borel_lexLt_const_left`: comparisons against
   a fixed constant `d ∈ X` are Borel.
2. `borelConeAlg`: the `BorelChoiceAlg V X l` instance for positive Borel
   subsets of a cone `B ∈ positives V X (zfNat l)` (from
   `positive_fiber_borel_of_ext` and Statement 3's witness equivalence).
3. `BorelReqFam`, `reqMeet`, `reqMeet_borel`, and `borel_choice_zero`: the
   single-step `m = 0` Borel choice lemma with outer parameters
   `a ∈ tuples V X (zfNat r)` (`guides.md` lines 59–69).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta CaptureBorelStep

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V'' (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-! ### 1. Constant comparisons for `lexLt` -/

/-- `{ t ∈ tuples V X (zfNat m) | lexLt (apply t i) d }` is Borel for `d ∈ X`. -/
theorem borel_lexLt_const_right (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {m : ℕ} {i d : ZFSet.{u}} (hi : i ∈ zfNat m) (hd : d ∈ X) :
    ZFSet.sep (fun t ↦ lexLt (apply t i) d) (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := by
  have hi' : i ∈ zfNat (m + 1) := by
    obtain ⟨s, rfl⟩ := index_cases hi; exact index_mem ⟨s.val, by omega⟩
  have h1 := borel_lexLt_coords hx hreals (m := m + 1) hi' (index_mem ⟨m, Nat.lt_succ_self m⟩)
  have h2 := borel_snoc_const hx hd h1
  have hEq : ZFSet.sep (fun t ↦ lexLt (apply t i) d) (tuples V X (zfNat m)) =
      ZFSet.sep (fun x ↦ snocTuple m x d ∈
        ZFSet.sep (fun t ↦ lexLt (apply t i) (apply t (zfNat m)))
          (tuples V X (zfNat (m + 1)))) (tuples V X (zfNat m)) := by
    ext t; simp only [ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ?_
    rw [apply_snocTuple_lt hx ht hd hi, apply_snocTuple_last hx ht hd]
    exact ⟨fun h ↦ ⟨snocTuple_mem_tuples hx ht hd, h⟩, And.right⟩
  rw [hEq]; exact h2

/-- `{ t ∈ tuples V X (zfNat m) | lexLt d (apply t i) }` is Borel for `d ∈ X`. -/
theorem borel_lexLt_const_left (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {m : ℕ} {i d : ZFSet.{u}} (hi : i ∈ zfNat m) (hd : d ∈ X) :
    ZFSet.sep (fun t ↦ lexLt d (apply t i)) (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := by
  have hi' : i ∈ zfNat (m + 1) := by
    obtain ⟨s, rfl⟩ := index_cases hi; exact index_mem ⟨s.val, by omega⟩
  have h1 := borel_lexLt_coords hx hreals (m := m + 1) (index_mem ⟨m, Nat.lt_succ_self m⟩) hi'
  have h2 := borel_snoc_const hx hd h1
  have hEq : ZFSet.sep (fun t ↦ lexLt d (apply t i)) (tuples V X (zfNat m)) =
      ZFSet.sep (fun x ↦ snocTuple m x d ∈
        ZFSet.sep (fun t ↦ lexLt (apply t (zfNat m)) (apply t i))
          (tuples V X (zfNat (m + 1)))) (tuples V X (zfNat m)) := by
    ext t; simp only [ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ?_
    rw [apply_snocTuple_lt hx ht hd hi, apply_snocTuple_last hx ht hd]
    exact ⟨fun h ↦ ⟨snocTuple_mem_tuples hx ht hd, h⟩, And.right⟩
  rw [hEq]; exact h2

/-! ### 2. `borelConeAlg` instance from Statement 3 -/

/-- Helper: binary union of positive sets implies one side is positive. -/
private theorem positive_union_imp' (hx : X ∈ V) {l : ZFSet.{u}} (hl : l ∈ V)
    {A₁ A₂ : ZFSet.{u}} (h₁m : A₁ ∈ V) (h₂m : A₂ ∈ V)
    (h₁s : A₁ ⊆ tuples V X l) (h₂s : A₂ ⊆ tuples V X l)
    (hp : Positive V X l (A₁ ∪ A₂)) :
    Positive V X l A₁ ∨ Positive V X l A₂ := by
  by_contra h; push Not at h
  obtain ⟨h1, h2⟩ := h
  unfold Positive at h1 h2; push Not at h1 h2
  obtain ⟨D₁, hD₁m, hD₁X, hD₁c, hD₁a⟩ := h1
  obtain ⟨D₂, hD₂m, hD₂X, hD₂c, hD₂a⟩ := h2
  let D := D₁ ∪ D₂
  have hDm : D ∈ V := union_mem hD₁m hD₂m
  have hDX : D ⊆ X := fun x hx' ↦ (ZFSet.mem_union.mp hx').elim (hD₁X ·) (hD₂X ·)
  have hDc : IsCountableIn V D := isCountableIn_union hD₁m hD₂m hD₁c hD₂c
  obtain ⟨z, hzt, hzd, hza, hzU⟩ := hp D hDm hDX hDc
  let _ := hx; let _ := hl; let _ := h₁m; let _ := h₂m; let _ := h₁s; let _ := h₂s
  rcases ZFSet.mem_union.mp hzU with hz1 | hz2
  · exact hD₁a z hzt hzd (fun i hi hx' ↦ hza i hi (ZFSet.mem_union.mpr (.inl hx'))) hz1
  · exact hD₂a z hzt hzd (fun i hi hx' ↦ hza i hi (ZFSet.mem_union.mpr (.inr hx'))) hz2

/-- Helper: for fixed `x ∈ tuples V X (zfNat m)`, `{ z ∈ B | concatTuple m l x z ∈ R } ∈ V`. -/
private theorem sep_concatTuple_mem (hx : X ∈ V) {m l : ℕ} {B R x : ZFSet.{u}}
    (hBm : B ∈ V) (hBsub : B ⊆ tuples V X (zfNat l)) (hRm : R ∈ V)
    (hxt : x ∈ tuples V X (zfNat m)) :
    ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R) B ∈ V := by
  have hxm : x ∈ V := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V'' m)) hxt
  have hdef_ct : Definable2 V fun t z ↦ z ∈ B ∧ t = concatTuple m l x z := by
    have hpred : ∀ p : ℕ,
        Definable2 V fun t z ↦ z ∈ B ∧
          (∀ s : Fin m, ZFSet.pair (zfNat s.val) (apply x (zfNat s.val)) ∈ t) ∧
          (∀ s : Fin p, ZFSet.pair (zfNat (m + s.val)) (apply z (zfNat s.val)) ∈ t) := by
      intro p
      induction p with
      | zero =>
        have hbase : ∀ q : ℕ,
            Definable2 V fun t _ ↦
              ∀ s : Fin q, ZFSet.pair (zfNat s.val) (apply x (zfNat s.val)) ∈ t := by
          intro q; induction q with
          | zero => exact (show Definable2 V fun _ _ ↦ True by zfdef).of_iff fun _ _ ↦ by simp
          | succ q ih =>
            have _ := hxm; have _ : zfNat.{u} q ∈ V := zfNat_mem_V'' q
            have h1 : Definable2 V fun t _ ↦
                ZFSet.pair (zfNat q) (apply x (zfNat q)) ∈ t := by zfdef [def_app, app_mem]
            exact (ih.and h1).of_iff fun _ _ ↦ by
              constructor
              · rintro ⟨h0, hq⟩ s
                by_cases hlt : s.val < q
                · exact h0 ⟨s.val, hlt⟩
                · have : s = ⟨q, Nat.lt_succ_self q⟩ := Fin.ext (by dsimp; omega)
                  exact this ▸ hq
              · intro h; exact ⟨fun s ↦ h ⟨s.val, by omega⟩, h ⟨q, Nat.lt_succ_self q⟩⟩
        exact ((show Definable2 V fun _ z ↦ z ∈ B by zfdef).and (hbase m)).of_iff fun _ _ ↦
          and_congr_right fun _ ↦ ⟨fun h ↦ ⟨h, fun s ↦ s.elim0⟩, And.left⟩
      | succ p ih =>
        have _ : zfNat.{u} p ∈ V := zfNat_mem_V'' p
        have _ : zfNat.{u} (m + p) ∈ V := zfNat_mem_V'' (m + p)
        have h1 : Definable2 V fun t z ↦
            ZFSet.pair (zfNat (m + p)) (apply z (zfNat p)) ∈ t := by zfdef [def_app, app_mem]
        exact (ih.and h1).of_iff fun _ _ ↦ by
          constructor
          · rintro ⟨⟨hb, h1', h2'⟩, hlast⟩
            refine ⟨hb, h1', fun s ↦ ?_⟩
            by_cases hlt : s.val < p
            · exact h2' ⟨s.val, hlt⟩
            · have : s = ⟨p, Nat.lt_succ_self p⟩ := Fin.ext (by dsimp; omega)
              exact this ▸ hlast
          · rintro ⟨hb, h1', h2'⟩
            exact ⟨⟨hb, h1', fun s ↦ h2' ⟨s.val, by omega⟩⟩, h2' ⟨p, Nat.lt_succ_self p⟩⟩
    have hT := tuples_mem _ hx _ (zfNat_mem_V'' (m + l))
    have h : Definable2 V fun t z ↦
        t ∈ tuples V X (zfNat (m + l)) ∧
        (z ∈ B ∧
          (∀ s : Fin m, ZFSet.pair (zfNat s.val) (apply x (zfNat s.val)) ∈ t) ∧
          (∀ s : Fin l, ZFSet.pair (zfNat (m + s.val)) (apply z (zfNat s.val)) ∈ t)) :=
      (show Definable2 V fun t _ ↦ t ∈ tuples V X (zfNat (m + l)) by zfdef).and (hpred l)
    exact h.of_iff fun ρ _ ↦ by
      constructor
      · rintro ⟨htT, hzB, h1, h2⟩
        refine ⟨hzB, ?_⟩
        have htf := (mem_tuples hx (zfNat_mem_omega (m + l))).mp htT
        have hcf := (mem_tuples hx (zfNat_mem_omega (m + l))).mp
          (concatTuple_mem_tuples hx hxt (hBsub hzB))
        refine func_ext htf hcf fun i hi ↦ ?_
        obtain ⟨s, rfl⟩ := index_cases hi
        change _ = apply (zfFinSeq (m + l) fun t : Fin (m + l) ↦
          if t.val < m then apply x (zfNat t.val) else apply (ρ 1) (zfNat (t.val - m)))
          (zfNat s.val)
        rw [tuple_apply (i := s)]
        split_ifs with hlt
        · exact apply_eq_of_mem (isFunction_of_isFunc htf) (h1 ⟨s.val, hlt⟩)
        · have heq := h2 ⟨s.val - m, by omega⟩
          have hs' : m + (s.val - m) = s.val := by omega
          rw [hs'] at heq
          exact apply_eq_of_mem (isFunction_of_isFunc htf) heq
      · rintro ⟨hzB, heq⟩
        rw [heq]
        have hct := concatTuple_mem_tuples hx hxt (hBsub hzB)
        have hcf := (mem_tuples hx (zfNat_mem_omega (m + l))).mp hct
        refine ⟨hct, hzB, fun s ↦ ?_, fun s ↦ ?_⟩
        · have heq : apply (concatTuple m l x (ρ 1)) (zfNat s.val) = apply x (zfNat s.val) := by
            change apply (zfFinSeq (m + l) fun t : Fin (m + l) ↦
              if t.val < m then apply x (zfNat t.val) else apply (ρ 1) (zfNat (t.val - m)))
              (zfNat s.val) = _
            rw [tuple_apply (i := ⟨s.val, by omega⟩)]; simp [s.isLt]
          rw [← heq]
          exact pair_apply_mem (isFunction_of_isFunc hcf)
            ((dom_eq_of_isFunc hcf).symm ▸ index_mem ⟨s.val, by omega⟩)
        · have heq : apply (concatTuple m l x (ρ 1)) (zfNat (m + s.val)) =
              apply (ρ 1) (zfNat s.val) := by
            change apply (zfFinSeq (m + l) fun t : Fin (m + l) ↦
              if t.val < m then apply x (zfNat t.val) else apply (ρ 1) (zfNat (t.val - m)))
              (zfNat (m + s.val)) = _
            rw [tuple_apply (i := ⟨m + s.val, by omega⟩)]
            simp [show ¬ (m + s.val < m) by omega]
          rw [← heq]
          exact pair_apply_mem (isFunction_of_isFunc hcf)
            ((dom_eq_of_isFunc hcf).symm ▸ index_mem ⟨m + s.val, by omega⟩)
  have hT := tuples_mem _ hx _ (zfNat_mem_V'' (m + l))
  have _ := hRm; have _ := hT
  have hd : Definable1 V fun z ↦
      ∃ t ∈ tuples V X (zfNat (m + l)), (z ∈ B ∧ t = concatTuple m l x z) ∧ t ∈ R := by
    zfdef [hdef_ct]
  have hEq : ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R) B =
      ZFSet.sep (fun z ↦ ∃ t ∈ tuples V X (zfNat (m + l)),
        (z ∈ B ∧ t = concatTuple m l x z) ∧ t ∈ R) B :=
    ZFSet.ext fun z ↦ by
      simp only [ZFSet.mem_sep]
      refine and_congr_right fun hzB ↦
        ⟨fun hm ↦ ⟨concatTuple m l x z, concatTuple_mem_tuples hx hxt (hBsub hzB),
          ⟨hzB, rfl⟩, hm⟩,
         fun ⟨_, _, ⟨_, he⟩, hm⟩ ↦ he ▸ hm⟩
  rw [hEq]; exact sep_mem_of_definable hd hBm

/-- Instance 2: positive Borel subsets of a cone `B ∈ positives V X (zfNat l)`
(`ext = l`), given Statement 3's Borel-positivity witness equivalence for all
finite parameter arities `m : ℕ`. -/
def borelConeAlg (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V) (hsec : Sections V X)
    {l : ℕ} {B : ZFSet.{u}} (hBm : B ∈ V) (hBsub : B ⊆ tuples V X (zfNat l))
    (hpos_ext : ∀ (m : ℕ) (R : ZFSet.{u}), R ∈ borel V X (zfNat (m + l)) →
      ∃ D₀ ∈ V, D₀ ⊆ X ∧ IsCountableIn V D₀ ∧
        ∀ x ∈ tuples V X (zfNat m),
          Positive V X (zfNat l) (ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R) B) ↔
            ∃ y ∈ B, Distinct (zfNat l) y ∧
              CaptureVertices.Avoids (zfNat l) y D₀ ∧
              (∀ i ∈ zfNat m, ∀ j ∈ zfNat l, apply x i ≠ apply y j) ∧
              concatTuple m l x y ∈ R)
    (hBb : B ∈ borel V X (zfNat l) := by assumption) :
    BorelChoiceAlg V X l where
  pos m R x := Positive V X (zfNat l) (ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R) B)
  pos_mono _ _ _ _ hs hp := positive_mono hp fun z hz ↦
    ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hz).1, hs (ZFSet.mem_sep.mp hz).2⟩
  pos_union m R₁ R₂ x hR₁ hR₂ hxm hp := by
    by_cases hxt : x ∈ tuples V X (zfNat m)
    · have h1m : ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R₁) B ∈ V :=
        sep_concatTuple_mem hx hBm hBsub hR₁ hxt
      have h2m : ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R₂) B ∈ V :=
        sep_concatTuple_mem hx hBm hBsub hR₂ hxt
      have hEq : ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R₁ ∪ R₂) B =
          ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R₁) B ∪
          ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R₂) B := by
        ext z; simp only [ZFSet.mem_sep, ZFSet.mem_union]; tauto
      rw [hEq] at hp
      exact positive_union_imp' hx (zfNat_mem_V'' l) h1m h2m
        (fun _ hz ↦ hBsub (ZFSet.mem_sep.mp hz).1)
        (fun _ hz ↦ hBsub (ZFSet.mem_sep.mp hz).1) hp
    · -- Off `tuples V X (zfNat m)`, note we only use `pos_union` on `x ∈ tuples V X (zfNat m)`
      have hEq : ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R₁ ∪ R₂) B =
          ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R₁) B ∪
          ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R₂) B := by
        ext z; simp only [ZFSet.mem_sep, ZFSet.mem_union]; tauto
      by_contra h; push Not at h
      obtain ⟨h1, h2⟩ := h
      unfold Positive at h1 h2; push Not at h1 h2
      obtain ⟨D₁, hD₁m, hD₁X, hD₁c, hD₁a⟩ := h1
      obtain ⟨D₂, hD₂m, hD₂X, hD₂c, hD₂a⟩ := h2
      obtain ⟨z, hzt, hzd, hza, hzU⟩ :=
        hp (D₁ ∪ D₂) (union_mem hD₁m hD₂m)
          (fun w hw ↦ (ZFSet.mem_union.mp hw).elim (hD₁X ·) (hD₂X ·))
          (isCountableIn_union hD₁m hD₂m hD₁c hD₂c)
      rw [hEq] at hzU
      rcases ZFSet.mem_union.mp hzU with hz1 | hz2
      · exact hD₁a z hzt hzd (fun i hi hx' ↦ hza i hi (ZFSet.mem_union.mpr (.inl hx'))) hz1
      · exact hD₂a z hzt hzd (fun i hi hx' ↦ hza i hi (ZFSet.mem_union.mpr (.inr hx'))) hz2
  pos_empty _ _ hp := by
    obtain ⟨z, _, _, _, hz⟩ := hp ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
    exact ZFSet.notMem_empty _ (ZFSet.mem_sep.mp hz).2
  pos_congr := fun m R₁ R₂ x _ hiff ↦ by
    have hEq : ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R₁) B =
        ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R₂) B :=
      ZFSet.ext fun z ↦ by
        simp only [ZFSet.mem_sep]
        exact and_congr_right fun hzB ↦ hiff z (hBsub hzB)
    rw [hEq]
  pos_borel m R hR := by
    let tailMap : Fin l → Fin (m + l) := fun q ↦ ⟨m + q.val, by omega⟩
    let R_B := R ∩ ZFSet.sep (fun t ↦ reindexTuple (m + l) l tailMap t ∈ B)
      (tuples V X (zfNat (m + l)))
    have hRB_b : R_B ∈ borel V X (zfNat (m + l)) :=
      borel_inter hx (zfNat_mem_V'' (m + l)) hR (borel_reindex hx tailMap hBb)
    obtain ⟨D₀, hD₀m, hD₀X, hD₀c, hext⟩ := hpos_ext m R hR
    have hRB_eq : ∀ x ∈ tuples V X (zfNat m),
        ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R) B =
        ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R_B) (tuples V X (zfNat l)) := fun x hxt ↦ by
      ext z; simp only [R_B, ZFSet.mem_sep, ZFSet.mem_inter]
      constructor
      · rintro ⟨hzB, hzR⟩
        have hzt := hBsub hzB
        have hct := concatTuple_mem_tuples hx hxt hzt
        have htail : reindexTuple (m + l) l tailMap (concatTuple m l x z) = z :=
          func_ext ((mem_tuples hx (zfNat_mem_omega l)).mp (reindexTuple_mem_tuples hx tailMap hct))
            ((mem_tuples hx (zfNat_mem_omega l)).mp hzt) fun idx hidx ↦ by
              obtain ⟨q, rfl⟩ := index_cases hidx
              rw [apply_reindexTuple tailMap _ q]
              change apply (zfFinSeq (m + l) fun t : Fin (m + l) ↦
                if t.val < m then apply x (zfNat t.val) else apply z (zfNat (t.val - m)))
                (zfNat (m + q.val)) = _
              rw [tuple_apply (i := ⟨m + q.val, by omega⟩)]
              simp
        exact ⟨hzt, hzR, hct, htail.symm ▸ hzB⟩
      · rintro ⟨hzt, hzR, hct, htailB⟩
        have htail : reindexTuple (m + l) l tailMap (concatTuple m l x z) = z :=
          func_ext ((mem_tuples hx (zfNat_mem_omega l)).mp (reindexTuple_mem_tuples hx tailMap hct))
            ((mem_tuples hx (zfNat_mem_omega l)).mp hzt) fun idx hidx ↦ by
              obtain ⟨q, rfl⟩ := index_cases hidx
              rw [apply_reindexTuple tailMap _ q]
              change apply (zfFinSeq (m + l) fun t : Fin (m + l) ↦
                if t.val < m then apply x (zfNat t.val) else apply z (zfNat (t.val - m)))
                (zfNat (m + q.val)) = _
              rw [tuple_apply (i := ⟨m + q.val, by omega⟩)]
              simp
        exact ⟨htail ▸ htailB, hzR⟩
    have hEq_set : ZFSet.sep (fun x ↦
          Positive V X (zfNat l) (ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R) B))
          (tuples V X (zfNat m)) =
        ZFSet.sep (fun x ↦
          Positive V X (zfNat l)
            (ZFSet.sep (fun z ↦ concatTuple m l x z ∈ R_B) (tuples V X (zfNat l))))
          (tuples V X (zfNat m)) :=
      ZFSet.ext fun x ↦ by
        simp only [ZFSet.mem_sep]
        exact and_congr_right fun hxt ↦ by rw [hRB_eq x hxt]
    rw [hEq_set]
    refine positive_fiber_borel_of_ext hx hreals hsec hD₀m hD₀X hD₀c hRB_b fun x hxt ↦ ?_
    rw [← hRB_eq x hxt, hext x hxt]
    constructor
    · rintro ⟨y, hyB, hyd, hya, hdisj, hRxy⟩
      have hyt := hBsub hyB
      have hct := concatTuple_mem_tuples hx hxt hyt
      have htail : reindexTuple (m + l) l tailMap (concatTuple m l x y) = y :=
        func_ext ((mem_tuples hx (zfNat_mem_omega l)).mp (reindexTuple_mem_tuples hx tailMap hct))
          ((mem_tuples hx (zfNat_mem_omega l)).mp hyt) fun idx hidx ↦ by
            obtain ⟨q, rfl⟩ := index_cases hidx
            rw [apply_reindexTuple tailMap _ q]
            change apply (zfFinSeq (m + l) fun t : Fin (m + l) ↦
              if t.val < m then apply x (zfNat t.val) else apply y (zfNat (t.val - m)))
              (zfNat (m + q.val)) = _
            rw [tuple_apply (i := ⟨m + q.val, by omega⟩)]
            simp
      exact ⟨y, hyt, hyd, hya, hdisj,
        ZFSet.mem_inter.mpr ⟨hRxy, ZFSet.mem_sep.mpr ⟨hct, htail.symm ▸ hyB⟩⟩⟩
    · rintro ⟨y, hyt, hyd, hya, hdisj, hRBxy⟩
      obtain ⟨hRxy, hsep⟩ := ZFSet.mem_inter.mp hRBxy
      obtain ⟨hct, htailB⟩ := ZFSet.mem_sep.mp hsep
      have htail : reindexTuple (m + l) l tailMap (concatTuple m l x y) = y :=
        func_ext ((mem_tuples hx (zfNat_mem_omega l)).mp (reindexTuple_mem_tuples hx tailMap hct))
          ((mem_tuples hx (zfNat_mem_omega l)).mp hyt) fun idx hidx ↦ by
            obtain ⟨q, rfl⟩ := index_cases hidx
            rw [apply_reindexTuple tailMap _ q]
            change apply (zfFinSeq (m + l) fun t : Fin (m + l) ↦
              if t.val < m then apply x (zfNat t.val) else apply y (zfNat (t.val - m)))
              (zfNat (m + q.val)) = _
            rw [tuple_apply (i := ⟨m + q.val, by omega⟩)]
            simp
      exact ⟨y, htail ▸ htailB, hyd, hya, hdisj, hRxy⟩
  pos_reindex := fun {m n} σ R x hxt ↦ by
    let σ' : Fin (m + l) → Fin (n + l) := fun i ↦
      if h : i.val < m then ⟨(σ ⟨i.val, h⟩).val, by omega⟩ else ⟨n + (i.val - m), by omega⟩
    have hEq : ZFSet.sep (fun z ↦ concatTuple m l (reindexTuple n m σ x) z ∈ R) B =
        ZFSet.sep (fun z ↦ concatTuple n l x z ∈
          ZFSet.sep (fun t ↦ reindexTuple (n + l) (m + l) σ' t ∈ R)
            (tuples V X (zfNat (n + l)))) B := by
      ext z; simp only [ZFSet.mem_sep]
      refine and_congr_right fun hzB ↦ ?_
      have hzt : z ∈ tuples V X (zfNat l) := hBsub hzB
      have hct := concatTuple_mem_tuples hx hxt hzt
      have hEq_t : reindexTuple (n + l) (m + l) σ' (concatTuple n l x z) =
          concatTuple m l (reindexTuple n m σ x) z := by
        have hf1 := (mem_tuples hx (zfNat_mem_omega (m + l))).mp
          (reindexTuple_mem_tuples hx σ' hct)
        have hf2 := (mem_tuples hx (zfNat_mem_omega (m + l))).mp
          (concatTuple_mem_tuples hx (reindexTuple_mem_tuples hx σ hxt) hzt)
        refine func_ext hf1 hf2 fun i hi ↦ ?_
        obtain ⟨s, rfl⟩ := index_cases hi
        rw [apply_reindexTuple σ' _ s]
        change apply (concatTuple n l x z) (zfNat (σ' s).val) =
          apply (zfFinSeq (m + l) fun t : Fin (m + l) ↦
            if t.val < m then apply (reindexTuple n m σ x) (zfNat t.val)
            else apply z (zfNat (t.val - m))) (zfNat s.val)
        rw [tuple_apply (i := s)]
        by_cases hlt : s.val < m
        · have hv : (σ' s).val = (σ ⟨s.val, hlt⟩).val := by dsimp only [σ']; rw [dite_eq_left hlt]
          rw [hv, ite_eq_left hlt, apply_reindexTuple σ x ⟨s.val, hlt⟩]
          change apply (zfFinSeq (n + l) fun t : Fin (n + l) ↦
            if t.val < n then apply x (zfNat t.val) else apply z (zfNat (t.val - n)))
            (zfNat (σ ⟨s.val, hlt⟩).val) = _
          rw [tuple_apply (i := ⟨(σ ⟨s.val, hlt⟩).val, by have := (σ ⟨s.val, hlt⟩).isLt; omega⟩)]
          simp [(σ ⟨s.val, hlt⟩).isLt]
        · have hv : (σ' s).val = n + (s.val - m) := by dsimp only [σ']; rw [dite_eq_right hlt]
          rw [hv, ite_eq_right hlt]
          change apply (zfFinSeq (n + l) fun t : Fin (n + l) ↦
            if t.val < n then apply x (zfNat t.val) else apply z (zfNat (t.val - n)))
            (zfNat (n + (s.val - m))) = _
          rw [tuple_apply (i := ⟨n + (s.val - m), by omega⟩)]
          simp [show ¬ (n + (s.val - m) < n) by omega]
      rw [hEq_t]
      exact ⟨fun hm ↦ ⟨hct, hm⟩, And.right⟩
    rw [hEq]

end TopologyByExample.Forcing.CaptureWideModels
