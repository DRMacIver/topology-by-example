/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.TupleStep
public import TopologyByExample.Forcing.CaptureTheta.CodeReading

/-!
# Case 1 Souslin tree step on `TupleTower`

We prove `TupleTower.tree_step`: forcing with a Souslin tree `S` that stays
`Tall` in every `T.order n`-generic extension preserves the entire
`TupleTower M X`:

1. `hasEval_of_fixedCounts`: when `FixedCounts W V` holds, every deterministic
   Borel code `C ∈ V` with `HasEval V X (zfNat k) C B` descends to `W`
   (`C ∈ W`, `HasEval W X (zfNat k) C B`, and `HasEval` on `cantorRealsIn`).
2. `treeProdFstGraph`, `hasProjection_treeProdFst`,
   `projImage_treeProdFst_eq_treeFst`: the left-factor forcing projection
   `treeProdPoset P P₀ g₀ π_name → P`.
3. `TupleTower.tree_step`: pulls `T.z_name n` back along `treeProdFstGraph`
   via `PullName.pullName` and discharges `code_nonpos_false` and
   `code_pos_mem_quotient` via `hasEval_of_fixedCounts` + `evalCodeOn_abs`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureBorelStep CaptureIteration CaptureGuides CaptureBranch

variable {M : CTM.{u}} {G H : Set ZFSet.{u}} {X π_name : ZFSet.{u}} {n k : ℕ}

/-! ### Descending deterministic Borel code evaluations across `FixedCounts` -/

/-- Under `FixedCounts W V`, every countable subset of a set in `W` descends
to `W` (including functions into `finSeqs ω`). -/
@[nolint unusedArguments]
theorem mem_of_fixedCounts_sub {W V : Set ZFSet.{u}} [TransitiveModel W] [TransitiveModel V]
    (hfix : FixedCounts W V) {A Y : ZFSet.{u}} (hY : Y ∈ W) (hA : A ∈ V)
    (hAY : A ⊆ Y) (hAc : IsCountableIn V A) : A ∈ W :=
  hfix.old Y hY A hA hAY hAc

/-- Every `s ∈ finSeqs ω` belongs to every transitive model `W`. -/
private theorem isCountableIn_finSeqs_prod {W : Set ZFSet.{u}} [TransitiveModel W] :
    IsCountableIn W (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})) := by
  have hfm : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
  have hfc : IsCountableIn W (finSeqs ZFSet.omega.{u}) := isCountableIn_finSeqs_omega
  exact CapturePatterns.size_product 0 hfm hfm hfc hfc |> fun h ↦ by
    obtain ⟨f, hfm', hf, hi⟩ := h
    exact ⟨f, hfm', hf, hi⟩

set_option linter.longDeclaration false in
/-- Helper: build `IsCodeEval` from a well-founded rank function `r ∈ W` on
`D ∈ W` by transfinite recursion along `α` inside `W`. -/
theorem exists_eval_of_rank {W : Set ZFSet.{u}} [TransitiveModel W]
    {Y l C D α r : ZFSet.{u}} (hY : Y ∈ W) (hl : l ∈ ZFSet.omega.{u})
    (hCm : C ∈ W) (hDm : D ∈ W) (hαm : α ∈ W) (hrm : r ∈ W)
    (hord : α.IsOrdinal) (hrFun : IsFunction r) (hdomr : dom r = D)
    (hr_mem : ∀ s ∈ D, apply r s ∈ α)
    (hnode : ∀ s ∈ D,
      (∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∨
      (ZFSet.pair s (zfNat 0) ∈ C ∧ snocSeq s (zfNat 0) ∈ D ∧
        apply r (snocSeq s (zfNat 0)) ∈ apply r s) ∨
      (ZFSet.pair s (zfNat 1) ∈ C ∧ ∀ m ∈ ZFSet.omega.{u},
        snocSeq s m ∈ D ∧ apply r (snocSeq s m) ∈ apply r s))
    (hdet : IsDetCode C) :
    ∃ E ∈ W, IsCodeEval W Y l C E α r ∧ dom E = D := by
  have hlm : l ∈ W := TransitiveModel.trans omega_mem hl
  have hTm : tuples W Y l ∈ W := tuples_mem _ hY _ hlm
  have hω : ZFSet.omega.{u} ∈ W := omega_mem
  have h0m : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have htag01 : zfNat.{u} 0 ≠ zfNat 1 := fun h ↦ by have := zfNat_injective h; omega
  have htag02 {z : ZFSet.{u}} : zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) z := fun h ↦ by
    have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 := h ▸ by
      unfold ZFSet.pair; exact ZFSet.mem_insert _ _
    simp [zfNat] at hm
  have htag12 {z : ZFSet.{u}} : zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) z := fun h ↦ by
    have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 := h ▸ by
      unfold ZFSet.pair; exact ZFSet.mem_insert _ _
    have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
    exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)
  -- Define a partial evaluation table `F` on `{ s ∈ D | apply r s ∈ β }`.
  let localEval (F s A : ZFSet.{u}) : Prop :=
    (∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
      A = cylSet W Y l i j b) ∨
    (ZFSet.pair s (zfNat 0) ∈ C ∧
      snocSeq s (zfNat 0) ∈ dom F ∧
      A = CaptureTraces.neg (tuples W Y l) (apply F (snocSeq s (zfNat 0)))) ∨
    (ZFSet.pair s (zfNat 1) ∈ C ∧
      (∀ m ∈ ZFSet.omega.{u}, snocSeq s m ∈ dom F) ∧
      A = ZFSet.sep (fun t ↦ ∃ m ∈ ZFSet.omega.{u}, t ∈ apply F (snocSeq s m)) (tuples W Y l))
  let IsPartial (β F : ZFSet.{u}) : Prop :=
    IsFunction F ∧
    (∀ s ∈ W, s ∈ dom F ↔ s ∈ D ∧ apply r s ∈ β) ∧
    ∀ s ∈ dom F, localEval F s (apply F s)
  have hsnoc_def : Definable3 W fun t s m ↦ t = snocSeq s m := by
    have h1 : Definable3 W fun t s m ↦
        ∀ z ∈ W, z ∈ t ↔ z ∈ s ∨ z = ZFSet.pair (dom s) m := by
      have hdd : Definable2 W fun a b ↦ a = dom b := by
        have h' : Definable2 W fun a b ↦
            ∀ x ∈ W, x ∈ a ↔ ∃ w ∈ b, ∃ u ∈ w, ∃ y ∈ u, ZFSet.pair x y ∈ b := by zfdef
        exact h'.of_iff fun ρ hρ ↦ by
          constructor
          · intro hall; ext x; constructor
            · intro hx
              obtain ⟨_, _, _, _, y, _, hxy⟩ := (hall x (TransitiveModel.trans (hρ 0) hx)).mp hx
              exact mem_dom.mpr ⟨y, hxy⟩
            · intro hx
              obtain ⟨y, hy⟩ := mem_dom.mp hx
              have hu : ({x, y} : ZFSet.{u}) ∈ ZFSet.pair x y := by
                unfold ZFSet.pair
                exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
              have hxm : x ∈ W :=
                TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans (hρ 1) hy) hu)
                  (ZFSet.mem_pair.mpr (.inl rfl))
              exact (hall x hxm).mpr ⟨ZFSet.pair x y, hy, ({x, y} : ZFSet.{u}), hu, y,
                ZFSet.mem_pair.mpr (.inr rfl), hy⟩
          · rintro he x _; rw [he, mem_dom]
            refine ⟨fun ⟨y, hy⟩ ↦ ⟨ZFSet.pair x y, hy, ({x, y} : ZFSet.{u}), by
                unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
              y, ZFSet.mem_pair.mpr (.inr rfl), hy⟩,
              fun ⟨_, _, _, _, y, _, hxy⟩ ↦ ⟨y, hxy⟩⟩
      have hdm : ∀ x ∈ W, dom x ∈ W := fun _ hx ↦ dom_mem hx
      zfdef [hdd, hdm]
    exact h1.of_iff fun ρ hρ ↦ by
      have hsm : snocSeq (ρ 1) (ρ 2) ∈ W :=
        insert_mem (pair_mem (dom_mem (hρ 1)) (hρ 2)) (hρ 1)
      constructor
      · intro hall; ext z; constructor
        · intro hz
          exact (or_comm.mp ((hall z (TransitiveModel.trans (hρ 0) hz)).mp hz)) |>
            ZFSet.mem_insert_iff.mpr
        · intro hz
          exact (hall z (TransitiveModel.trans hsm hz)).mpr
            (or_comm.mp (ZFSet.mem_insert_iff.mp hz))
      · rintro he z _; rw [he]
        exact ZFSet.mem_insert_iff.trans or_comm
  have hsnoc_m : ∀ s ∈ W, ∀ m ∈ W, snocSeq s m ∈ W := fun _ hs _ hm ↦
    insert_mem (pair_mem (dom_mem hs) hm) hs
  have hlocal_def : Definable3 W localEval := by
    unfold localEval
    have hdd : Definable2 W fun a b ↦ a = dom b := by
      have h' : Definable2 W fun a b ↦
          ∀ x ∈ W, x ∈ a ↔ ∃ w ∈ b, ∃ u ∈ w, ∃ y ∈ u, ZFSet.pair x y ∈ b := by zfdef
      exact h'.of_iff fun ρ hρ ↦ by
        constructor
        · intro hall; ext x; constructor
          · intro hx
            obtain ⟨_, _, _, _, y, _, hxy⟩ := (hall x (TransitiveModel.trans (hρ 0) hx)).mp hx
            exact mem_dom.mpr ⟨y, hxy⟩
          · intro hx
            obtain ⟨y, hy⟩ := mem_dom.mp hx
            have hu : ({x, y} : ZFSet.{u}) ∈ ZFSet.pair x y := by
              unfold ZFSet.pair
              exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
            have hxm : x ∈ W :=
              TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans (hρ 1) hy) hu)
                (ZFSet.mem_pair.mpr (.inl rfl))
            exact (hall x hxm).mpr ⟨ZFSet.pair x y, hy, ({x, y} : ZFSet.{u}), hu, y,
              ZFSet.mem_pair.mpr (.inr rfl), hy⟩
        · rintro he x _; rw [he, mem_dom]
          refine ⟨fun ⟨y, hy⟩ ↦ ⟨ZFSet.pair x y, hy, ({x, y} : ZFSet.{u}), by
              unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
            y, ZFSet.mem_pair.mpr (.inr rfl), hy⟩,
            fun ⟨_, _, _, _, y, _, hxy⟩ ↦ ⟨y, hxy⟩⟩
    have hdm : ∀ x ∈ W, dom x ∈ W := fun _ hx ↦ dom_mem hx
    have hc1 : Definable3 W fun _ s A ↦
        ∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
          ∀ t ∈ W, t ∈ A ↔ t ∈ tuples W Y l ∧ apply (apply t i) j = b := by
      zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]
    have hc1' : Definable3 W fun _ s A ↦
        ∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
          A = cylSet W Y l i j b :=
      hc1.of_iff fun ρ hρ ↦
        exists_congr fun i ↦ and_congr_right fun hi ↦
        exists_congr fun j ↦ and_congr_right fun hj ↦
        exists_congr fun b ↦ and_congr_right fun hb ↦
        and_congr_right fun _ ↦ by
          have him : i ∈ W := TransitiveModel.trans hlm hi
          have hjm : j ∈ W := TransitiveModel.trans hω hj
          have hbm : b ∈ W := TransitiveModel.trans hω hb
          have hcm : cylSet W Y l i j b ∈ W :=
            sep_mem_of_definable (by zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]) hTm
          constructor
          · intro hall; ext t; constructor
            · intro ht; exact ZFSet.mem_sep.mpr ((hall t (TransitiveModel.trans (hρ 2) ht)).mp ht)
            · intro ht; exact (hall t (TransitiveModel.trans hcm ht)).mpr (ZFSet.mem_sep.mp ht)
          · rintro he t _; rw [he]; exact ZFSet.mem_sep
    have hc2 : Definable3 W fun F s A ↦
        ZFSet.pair s (zfNat 0) ∈ C ∧
          snocSeq s (zfNat 0) ∈ dom F ∧
          ∀ t ∈ W, t ∈ A ↔ t ∈ tuples W Y l ∧ t ∉ apply F (snocSeq s (zfNat 0)) := by
      zfdef [hsnoc_def, hsnoc_m, hdd, hdm, CaptureVertices.def_app, CaptureVertices.app_mem]
    have hc3 : Definable3 W fun F s A ↦
        ZFSet.pair s (zfNat 1) ∈ C ∧
          (∀ m ∈ ZFSet.omega.{u}, snocSeq s m ∈ dom F) ∧
          ∀ t ∈ W, t ∈ A ↔ t ∈ tuples W Y l ∧
            ∃ m ∈ ZFSet.omega.{u}, t ∈ apply F (snocSeq s m) := by
      zfdef [hsnoc_def, hsnoc_m, hdd, hdm, CaptureVertices.def_app, CaptureVertices.app_mem]
    refine (hc1'.or (hc2.or hc3)).of_iff fun ρ hρ ↦ or_congr_right (or_congr ?_ ?_)
    · exact and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
        have hnm : CaptureTraces.neg (tuples W Y l) (apply (ρ 0) (snocSeq (ρ 1) (zfNat 0))) ∈ W :=
          sdiff_mem hTm (app_mem (ρ 0) (hρ 0) _ (hsnoc_m (ρ 1) (hρ 1) _ h0m))
        constructor
        · intro hall; ext t; constructor
          · intro ht; exact mem_neg.mpr ((hall t (TransitiveModel.trans (hρ 2) ht)).mp ht)
          · intro ht; exact (hall t (TransitiveModel.trans hnm ht)).mpr (mem_neg.mp ht)
        · rintro he t _; rw [he]; exact mem_neg
    · exact and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
        have hsm : ZFSet.sep (fun t ↦ ∃ m ∈ ZFSet.omega.{u},
            t ∈ apply (ρ 0) (snocSeq (ρ 1) m)) (tuples W Y l) ∈ W :=
          sep_mem_of_definable (by
            have h0 := hρ 0; have h1 := hρ 1
            zfdef [hsnoc_def, hsnoc_m, CaptureVertices.def_app, CaptureVertices.app_mem]) hTm
        constructor
        · intro hall; ext t; constructor
          · intro ht; exact ZFSet.mem_sep.mpr ((hall t (TransitiveModel.trans (hρ 2) ht)).mp ht)
          · intro ht; exact (hall t (TransitiveModel.trans hsm ht)).mpr (ZFSet.mem_sep.mp ht)
        · rintro he t _; rw [he]; exact ZFSet.mem_sep
  -- Helper: any element in `dom F` belongs to `W` when `F ∈ W`.
  have dom_mem_W {F s : ZFSet.{u}} (hFm : F ∈ W) (hs : s ∈ dom F) : s ∈ W := by
    obtain ⟨y, hy⟩ := mem_dom.mp hs
    have hpm : ZFSet.pair s y ∈ W := TransitiveModel.trans hFm hy
    have hu : ({s} : ZFSet.{u}) ∈ ZFSet.pair s y := by
      unfold ZFSet.pair; exact ZFSet.mem_insert _ _
    exact TransitiveModel.trans (TransitiveModel.trans hpm hu) (ZFSet.mem_singleton.mpr rfl)
  -- Uniqueness of `IsPartial` tables on common domains.
  have huniq : ∀ β₁ β₂ F₁ F₂, F₁ ∈ W → IsPartial β₁ F₁ → IsPartial β₂ F₂ →
      ∀ γ, ∀ s ∈ dom F₁, s ∈ dom F₂ → apply r s = γ → apply F₁ s = apply F₂ s := by
    intro β₁ β₂ F₁ F₂ hF₁m hp₁ hp₂ γ
    induction γ using ZFSet.inductionOn with
    | h γ ih =>
      intro s hs₁ hs₂ hγ
      rcases hp₁.2.2 s hs₁ with ⟨i, _, j, _, b, _, hC₁, hA₁⟩ | ⟨hC₁, hsn₁, hA₁⟩ |
          ⟨hC₁, hsn₁, hA₁⟩
      · rcases hp₂.2.2 s hs₂ with ⟨i', _, j', _, b', _, hC₂, hA₂⟩ | ⟨hC₂, _, _⟩ |
            ⟨hC₂, _, _⟩
        · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet s _ _ hC₁ hC₂)
          obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rw [hA₁, hA₂]
        · exact (htag02 (hdet s _ _ hC₂ hC₁)).elim
        · exact (htag12 (hdet s _ _ hC₂ hC₁)).elim
      · rcases hp₂.2.2 s hs₂ with ⟨_, _, _, _, _, _, hC₂, _⟩ | ⟨_, hsn₂, hA₂⟩ | ⟨hC₂, _, _⟩
        · exact (htag02 (hdet s _ _ hC₁ hC₂)).elim
        · rw [hA₁, hA₂]
          have hsD : s ∈ D := ((hp₁.2.1 s (dom_mem_W hF₁m hs₁)).mp hs₁).1
          have hsr : apply r (snocSeq s (zfNat 0)) ∈ γ := by
            rcases hnode s hsD with ⟨_, _, _, _, _, _, hC₀⟩ | ⟨_, _, hlt⟩ | ⟨hC₀, _⟩
            · exact (htag02 (hdet s _ _ hC₁ hC₀)).elim
            · exact hγ ▸ hlt
            · exact (htag01 (hdet s _ _ hC₁ hC₀)).elim
          rw [ih _ hsr _ hsn₁ hsn₂ rfl]
        · exact (htag01 (hdet s _ _ hC₁ hC₂)).elim
      · rcases hp₂.2.2 s hs₂ with ⟨_, _, _, _, _, _, hC₂, _⟩ | ⟨hC₂, _, _⟩ | ⟨_, hsn₂, hA₂⟩
        · exact (htag12 (hdet s _ _ hC₁ hC₂)).elim
        · exact (htag01 (hdet s _ _ hC₂ hC₁)).elim
        · rw [hA₁, hA₂]
          ext t; simp only [ZFSet.mem_sep]
          refine and_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦ ?_
          have hsD : s ∈ D := ((hp₁.2.1 s (dom_mem_W hF₁m hs₁)).mp hs₁).1
          have hsr : apply r (snocSeq s m) ∈ γ := by
            rcases hnode s hsD with ⟨_, _, _, _, _, _, hC₀⟩ | ⟨hC₀, _, _⟩ | ⟨_, hall⟩
            · exact (htag12 (hdet s _ _ hC₁ hC₀)).elim
            · exact (htag01 (hdet s _ _ hC₀ hC₁)).elim
            · exact hγ ▸ (hall m hm).2
          rw [ih _ hsr _ (hsn₁ m hm) (hsn₂ m hm) rfl]
  -- Existence of `IsPartial β F` for all ordinals `β ⊆ α` by transfinite induction.
  have hPdef : Definable2 W fun γ F ↦ IsPartial γ F := by
    have hdd : Definable2 W fun a b ↦ a = dom b := by
      have h' : Definable2 W fun a b ↦
          ∀ x ∈ W, x ∈ a ↔ ∃ w ∈ b, ∃ u ∈ w, ∃ y ∈ u, ZFSet.pair x y ∈ b := by zfdef
      exact h'.of_iff fun ρ hρ ↦ by
        constructor
        · intro hall; ext x; constructor
          · intro hx
            obtain ⟨_, _, _, _, y, _, hxy⟩ := (hall x (TransitiveModel.trans (hρ 0) hx)).mp hx
            exact mem_dom.mpr ⟨y, hxy⟩
          · intro hx
            obtain ⟨y, hy⟩ := mem_dom.mp hx
            have hu : ({x, y} : ZFSet.{u}) ∈ ZFSet.pair x y := by
              unfold ZFSet.pair
              exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
            have hxm : x ∈ W :=
              TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans (hρ 1) hy) hu)
                (ZFSet.mem_pair.mpr (.inl rfl))
            exact (hall x hxm).mpr ⟨ZFSet.pair x y, hy, ({x, y} : ZFSet.{u}), hu, y,
              ZFSet.mem_pair.mpr (.inr rfl), hy⟩
        · rintro he x _; rw [he, mem_dom]
          refine ⟨fun ⟨y, hy⟩ ↦ ⟨ZFSet.pair x y, hy, ({x, y} : ZFSet.{u}), by
              unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
            y, ZFSet.mem_pair.mpr (.inr rfl), hy⟩,
            fun ⟨_, _, _, _, y, _, hxy⟩ ↦ ⟨y, hxy⟩⟩
    have hdm : ∀ x ∈ W, dom x ∈ W := fun _ hx ↦ dom_mem hx
    have hfn : Definable1 W IsFunction :=
      (Delta0Pred.isFunction (TransitiveModel.trans (M := W))
        (TransitiveModel.nonempty (M := W)) 0).toDefinable
    unfold IsPartial
    zfdef [hfn, hdd, hdm, hlocal_def, CaptureVertices.def_app, CaptureVertices.app_mem]
  have hex : ∀ β, β.IsOrdinal → β ⊆ α → ∃ F ∈ W, IsPartial β F := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβo hβα
      have hβm : β ∈ W := by
        rcases hβo.eq_or_mem_of_subset hord hβα with rfl | hlt
        · exact hαm
        · exact TransitiveModel.trans hαm hlt
      -- First union all strictly smaller partial tables into `F₀` covering `{ s ∈ D | r(s) ∈ β }`.
      let U_sub := ZFSet.sep (fun pr ↦ ∃ s ∈ D, ∃ A ∈ W, pr = ZFSet.pair s A ∧
          ∃ γ ∈ β, ∃ F ∈ W, IsPartial γ F ∧ ZFSet.pair s A ∈ F)
        (ZFSet.prod D (powersetIn W (tuples W Y l)))
      have hU_m : U_sub ∈ W :=
        sep_mem_of_definable
          (by zfdef [hPdef])
          (prod_mem hDm (powersetIn_mem hTm))
      have hU_fn : IsFunction U_sub := by
        refine ⟨fun z hz ↦ by
          obtain ⟨_, s, -, A, -, rfl, -⟩ := ZFSet.mem_sep.mp hz
          exact ⟨s, A, rfl⟩,
          fun s A₁ A₂ h1 h2 ↦ ?_⟩
        obtain ⟨-, _, _, _, _, e1, γ₁, _, F₁, hF₁m, hp₁, h1'⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
        obtain ⟨-, _, _, _, _, e2, γ₂, _, F₂, _, hp₂, h2'⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
        rw [← apply_eq_of_mem hp₁.1 h1', ← apply_eq_of_mem hp₂.1 h2']
        exact huniq γ₁ γ₂ F₁ F₂ hF₁m hp₁ hp₂ (apply r s) s
          (mem_dom.mpr ⟨_, h1'⟩) (mem_dom.mpr ⟨_, h2'⟩) rfl
      have hU_sub_dom : ∀ s ∈ W, s ∈ dom U_sub → s ∈ D ∧ apply r s ∈ β := by
        intro s _ hsd
        obtain ⟨A, hA⟩ := mem_dom.mp hsd
        obtain ⟨hpr, s', -, A', -, he, γ, hγβ, F, _, hp, hmemF⟩ := ZFSet.mem_sep.mp hA
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        have hsD := (ZFSet.pair_mem_prod.mp hpr).1
        have hsr : apply r s ∈ γ := ((hp.2.1 s (TransitiveModel.trans hDm hsD)).mp
          (mem_dom.mpr ⟨A, hmemF⟩)).2
        exact ⟨hsD, hβo.isTransitive γ hγβ hsr⟩
      have hU_app_mem : ∀ s ∈ dom U_sub, ∀ γ ∈ β, ∀ F ∈ W, IsPartial γ F →
          s ∈ dom F → apply U_sub s = apply F s := by
        intro s hsd γ _ F _ hp hsF
        obtain ⟨A, hA⟩ := mem_dom.mp hsd
        obtain ⟨-, s', -, A', -, he, γ₁, _, F₁, hF₁m, hp₁, hmem₁⟩ := ZFSet.mem_sep.mp hA
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rw [apply_eq_of_mem hU_fn hA, ← apply_eq_of_mem hp₁.1 hmem₁]
        exact huniq γ₁ γ F₁ F hF₁m hp₁ hp (apply r s) s
          (mem_dom.mpr ⟨A, hmem₁⟩) hsF rfl
      -- Helper: every `localEval` set lies in `powersetIn W (tuples W Y l)`.
      have hlocal_sub {F s A : ZFSet.{u}} (hFm : F ∈ W) (hsm' : s ∈ W) (hl : localEval F s A) :
          A ∈ powersetIn W (tuples W Y l) := by
        rcases hl with ⟨i, hi, j, hj, b, hb, -, rfl⟩ | ⟨-, hsn, rfl⟩ | ⟨-, -, rfl⟩
        · have hcm : cylSet W Y l i j b ∈ W :=
            sep_mem_of_definable
              (by
                have him : i ∈ W := TransitiveModel.trans hlm hi
                have hjm : j ∈ W := TransitiveModel.trans hω hj
                have hbm : b ∈ W := TransitiveModel.trans hω hb
                zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]) hTm
          exact (mem_powersetIn hTm).mpr ⟨hcm, ZFSet.sep_subset⟩
        · have hnm : CaptureTraces.neg (tuples W Y l) (apply F (snocSeq s (zfNat 0))) ∈ W :=
            sdiff_mem hTm (app_mem F hFm _ (dom_mem_W hFm hsn))
          exact (mem_powersetIn hTm).mpr ⟨hnm, fun _ h ↦ (mem_neg.mp h).1⟩
        · have hsm : ZFSet.sep (fun t ↦ ∃ m ∈ ZFSet.omega.{u},
              t ∈ apply F (snocSeq s m)) (tuples W Y l) ∈ W :=
            sep_mem_of_definable (by
              zfdef [hsnoc_def, hsnoc_m, CaptureVertices.def_app, CaptureVertices.app_mem]) hTm
          exact (mem_powersetIn hTm).mpr ⟨hsm, ZFSet.sep_subset⟩
      -- Check whether `β` is a limit ordinal or a successor ordinal `γ₀ + 1`.
      by_cases hsucc : ∃ γ₀ ∈ β, ∀ γ ∈ β, γ ∈ insert γ₀ γ₀
      · obtain ⟨γ₀, hγ₀β, hmax⟩ := hsucc
        have hγ₀o : γ₀.IsOrdinal := hβo.mem hγ₀β
        have hγ₀sub : γ₀ ⊆ α := fun x hx ↦ hβα (hβo.isTransitive γ₀ hγ₀β hx)
        obtain ⟨F₀, hF₀m, hF₀p⟩ := ih γ₀ hγ₀β hγ₀o hγ₀sub
        -- Extend `F₀` to `{ s ∈ D | r(s) = γ₀ }` using `localEval F₀ s A`.
        let E_new := ZFSet.sep (fun pr ↦ ∃ s ∈ D, ∃ A ∈ W, pr = ZFSet.pair s A ∧
            apply r s = γ₀ ∧ localEval F₀ s A)
          (ZFSet.prod D (powersetIn W (tuples W Y l)))
        have hE_new_m : E_new ∈ W :=
          sep_mem_of_definable (by
            have hγ₀m : γ₀ ∈ W := TransitiveModel.trans hβm hγ₀β
            zfdef [hlocal_def, CaptureVertices.def_app, CaptureVertices.app_mem])
            (prod_mem hDm (powersetIn_mem hTm))
        let F := F₀ ∪ E_new
        have hFm : F ∈ W := union_mem hF₀m hE_new_m
        have hlocal_uniq {s A₁ A₂ : ZFSet.{u}} (hl₁ : localEval F₀ s A₁)
            (hl₂ : localEval F₀ s A₂) : A₁ = A₂ := by
          rcases hl₁ with ⟨i, _, j, _, b, _, hC₁, rfl⟩ | ⟨hC₁, _, rfl⟩ | ⟨hC₁, _, rfl⟩
          · rcases hl₂ with ⟨i', _, j', _, b', _, hC₂, rfl⟩ | ⟨hC₂, _, _⟩ | ⟨hC₂, _, _⟩
            · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet s _ _ hC₁ hC₂)
              obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
              rfl
            · exact (htag02 (hdet s _ _ hC₂ hC₁)).elim
            · exact (htag12 (hdet s _ _ hC₂ hC₁)).elim
          · rcases hl₂ with ⟨_, _, _, _, _, _, hC₂, _⟩ | ⟨_, _, rfl⟩ | ⟨hC₂, _, _⟩
            · exact (htag02 (hdet s _ _ hC₁ hC₂)).elim
            · rfl
            · exact (htag01 (hdet s _ _ hC₁ hC₂)).elim
          · rcases hl₂ with ⟨_, _, _, _, _, _, hC₂, _⟩ | ⟨hC₂, _, _⟩ | ⟨_, _, rfl⟩
            · exact (htag12 (hdet s _ _ hC₁ hC₂)).elim
            · exact (htag01 (hdet s _ _ hC₂ hC₁)).elim
            · rfl
        have hF_fn : IsFunction F := by
          refine ⟨fun z hz ↦ by
            rcases ZFSet.mem_union.mp hz with h0 | h1
            · exact hF₀p.1.1 z h0
            · obtain ⟨_, s, -, A, -, rfl, -⟩ := ZFSet.mem_sep.mp h1; exact ⟨s, A, rfl⟩,
            fun s A₁ A₂ h1 h2 ↦ ?_⟩
          rcases ZFSet.mem_union.mp h1 with h10 | h11 <;>
            rcases ZFSet.mem_union.mp h2 with h20 | h21
          · exact hF₀p.1.2 s A₁ A₂ h10 h20
          · exfalso
            obtain ⟨-, s', -, A', -, he, hreq, -⟩ := ZFSet.mem_sep.mp h21
            obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
            have hsr := ((hF₀p.2.1 s (dom_mem_W hF₀m (mem_dom.mpr ⟨A₁, h10⟩))).mp
              (mem_dom.mpr ⟨A₁, h10⟩)).2
            rw [hreq] at hsr
            exact ZFSet.mem_irrefl γ₀ hsr
          · exfalso
            obtain ⟨-, s', -, A', -, he, hreq, -⟩ := ZFSet.mem_sep.mp h11
            obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
            have hsr := ((hF₀p.2.1 s (dom_mem_W hF₀m (mem_dom.mpr ⟨A₂, h20⟩))).mp
              (mem_dom.mpr ⟨A₂, h20⟩)).2
            rw [hreq] at hsr
            exact ZFSet.mem_irrefl γ₀ hsr
          · obtain ⟨-, _, _, _, _, e1, -, hl₁⟩ := ZFSet.mem_sep.mp h11
            obtain ⟨-, _, _, _, _, e2, -, hl₂⟩ := ZFSet.mem_sep.mp h21
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
            exact hlocal_uniq hl₁ hl₂
        have hF_app0 {s : ZFSet.{u}} (hs : s ∈ dom F₀) : apply F s = apply F₀ s :=
          apply_eq_of_mem hF_fn (ZFSet.mem_union.mpr (.inl (pair_apply_mem hF₀p.1 hs)))
        have hF_dom : ∀ s ∈ W, s ∈ dom F ↔ s ∈ D ∧ apply r s ∈ β := by
          intro s hs
          constructor
          · intro hsd
            obtain ⟨A, hA⟩ := mem_dom.mp hsd
            rcases ZFSet.mem_union.mp hA with h0 | h1
            · obtain ⟨hsD, hlt⟩ := (hF₀p.2.1 s hs).mp (mem_dom.mpr ⟨A, h0⟩)
              exact ⟨hsD, hβo.isTransitive γ₀ hγ₀β hlt⟩
            · obtain ⟨hpr, s', -, A', -, he, hreq, -⟩ := ZFSet.mem_sep.mp h1
              obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
              exact ⟨(ZFSet.pair_mem_prod.mp hpr).1, hreq ▸ hγ₀β⟩
          · rintro ⟨hsD, hlt⟩
            rcases ZFSet.mem_insert_iff.mp (hmax (apply r s) hlt) with heq | hlt0
            · have hloc_ex : ∃ A, localEval F₀ s A := by
                rcases hnode s hsD with ⟨i, hi, j, hj, b, hb, hC⟩ |
                    ⟨hC, hsD', hsr⟩ | ⟨hC, hall⟩
                · exact ⟨cylSet W Y l i j b, .inl ⟨i, hi, j, hj, b, hb, hC, rfl⟩⟩
                · have hsnF : snocSeq s (zfNat 0) ∈ dom F₀ :=
                    (hF₀p.2.1 _ (TransitiveModel.trans hDm hsD')).mpr ⟨hsD', heq ▸ hsr⟩
                  exact ⟨_, .inr (.inl ⟨hC, hsnF, rfl⟩)⟩
                · have hsnF : ∀ m ∈ ZFSet.omega.{u}, snocSeq s m ∈ dom F₀ := fun m hm ↦
                    (hF₀p.2.1 _ (TransitiveModel.trans hDm (hall m hm).1)).mpr
                      ⟨(hall m hm).1, heq ▸ (hall m hm).2⟩
                  exact ⟨_, .inr (.inr ⟨hC, hsnF, rfl⟩)⟩
              obtain ⟨A, hlA⟩ := hloc_ex
              have hAP := hlocal_sub hF₀m hs hlA
              have hAm := (mem_powersetIn hTm).mp hAP |>.1
              exact mem_dom.mpr ⟨A, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨hsD, hAP⟩, s, hsD, A, hAm, rfl, heq, hlA⟩))⟩
            · obtain ⟨A, hA⟩ := mem_dom.mp ((hF₀p.2.1 s hs).mpr ⟨hsD, hlt0⟩)
              exact mem_dom.mpr ⟨A, ZFSet.mem_union.mpr (.inl hA)⟩
        have hF_loc : ∀ s ∈ dom F, localEval F s (apply F s) := by
          intro s hsd
          obtain ⟨A, hA⟩ := mem_dom.mp hsd
          rcases ZFSet.mem_union.mp hA with h0 | h1
          · have hs0 : s ∈ dom F₀ := mem_dom.mpr ⟨A, h0⟩
            rw [hF_app0 hs0]
            rcases hF₀p.2.2 s hs0 with hcy | ⟨hC, hsn, hEq⟩ | ⟨hC, hsn, hEq⟩
            · exact .inl hcy
            · exact .inr (.inl ⟨hC, by
                obtain ⟨y, hy⟩ := mem_dom.mp hsn
                exact mem_dom.mpr ⟨y, ZFSet.mem_union.mpr (.inl hy)⟩,
                by rwa [hF_app0 hsn]⟩)
            · exact .inr (.inr ⟨hC, fun m hm ↦ by
                obtain ⟨y, hy⟩ := mem_dom.mp (hsn m hm)
                exact mem_dom.mpr ⟨y, ZFSet.mem_union.mpr (.inl hy)⟩,
                by
                  rw [hEq]
                  ext t; simp only [ZFSet.mem_sep]
                  exact and_congr_right fun _ ↦ exists_congr fun m ↦
                    and_congr_right fun hm ↦ by rw [hF_app0 (hsn m hm)]⟩)
          · obtain ⟨-, s', -, A', -, he, -, hl⟩ := ZFSet.mem_sep.mp h1
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
            rw [apply_eq_of_mem hF_fn hA]
            rcases hl with hcy | ⟨hC, hsn, hEq⟩ | ⟨hC, hsn, hEq⟩
            · exact .inl hcy
            · exact .inr (.inl ⟨hC, by
                obtain ⟨y, hy⟩ := mem_dom.mp hsn
                exact mem_dom.mpr ⟨y, ZFSet.mem_union.mpr (.inl hy)⟩,
                by rwa [hF_app0 hsn]⟩)
            · exact .inr (.inr ⟨hC, fun m hm ↦ by
                obtain ⟨y, hy⟩ := mem_dom.mp (hsn m hm)
                exact mem_dom.mpr ⟨y, ZFSet.mem_union.mpr (.inl hy)⟩,
                by
                  rw [hEq]
                  ext t; simp only [ZFSet.mem_sep]
                  exact and_congr_right fun _ ↦ exists_congr fun m ↦
                    and_congr_right fun hm ↦ by rw [hF_app0 (hsn m hm)]⟩)
        exact ⟨F, hFm, hF_fn, hF_dom, hF_loc⟩
      · -- Limit ordinal `β`: `U_sub` already satisfies `IsPartial β U_sub`!
        push Not at hsucc
        have hU_dom : ∀ s ∈ W, s ∈ dom U_sub ↔ s ∈ D ∧ apply r s ∈ β := by
          intro s hs
          refine ⟨hU_sub_dom s hs, fun ⟨hsD, hlt⟩ ↦ ?_⟩
          obtain ⟨γ₁, hγ₁β, hnot⟩ := hsucc (apply r s) hlt
          have hγ₁o : γ₁.IsOrdinal := hβo.mem hγ₁β
          have hso : (apply r s).IsOrdinal := hβo.mem hlt
          have hsr_lt_γ₁ : apply r s ∈ γ₁ := by
            have hmem : ∀ a : ZFSet.{u}, a.IsOrdinal → ∀ b : ZFSet.{u}, b.IsOrdinal →
                a ∈ b ∨ a = b ∨ b ∈ a := by
              intro a
              induction a using ZFSet.inductionOn with
              | h a iha =>
                intro ha b
                induction b using ZFSet.inductionOn with
                | h b ihb =>
                  intro hb
                  by_cases hab : ∀ x ∈ a, x ∈ b
                  · rcases ha.eq_or_mem_of_subset hb hab with rfl | hlt
                    · exact .inr (.inl rfl)
                    · exact .inl hlt
                  · push Not at hab
                    obtain ⟨x, hxa, hxb⟩ := hab
                    have hx_o : x.IsOrdinal := ha.mem hxa
                    rcases iha x hxa hx_o b hb with h1 | h2 | h3
                    · exact (hxb h1).elim
                    · exact .inr (.inr (h2 ▸ hxa))
                    · exact .inr (.inr (ha.isTransitive x hxa h3))
            rcases hmem _ hso _ hγ₁o with h1 | h2 | h3
            · exact h1
            · exact (hnot (ZFSet.mem_insert_iff.mpr (.inl h2.symm))).elim
            · exact (hnot (ZFSet.mem_insert_iff.mpr (.inr h3))).elim
          obtain ⟨F₁, hF₁m, hF₁p⟩ := ih γ₁ hγ₁β hγ₁o
            (fun x hx ↦ hβα (hβo.isTransitive γ₁ hγ₁β hx))
          have hsF₁ : s ∈ dom F₁ := (hF₁p.2.1 s hs).mpr ⟨hsD, hsr_lt_γ₁⟩
          have hAP : apply F₁ s ∈ powersetIn W (tuples W Y l) :=
            hlocal_sub hF₁m hs (hF₁p.2.2 s hsF₁)
          exact mem_dom.mpr ⟨apply F₁ s, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hsD, hAP⟩, s, hsD, apply F₁ s,
              app_mem F₁ hF₁m s hs, rfl, γ₁, hγ₁β, F₁, hF₁m, hF₁p, pair_apply_mem hF₁p.1 hsF₁⟩⟩
        have hU_loc : ∀ s ∈ dom U_sub, localEval U_sub s (apply U_sub s) := by
          intro s hsd
          obtain ⟨A, hA⟩ := mem_dom.mp hsd
          obtain ⟨-, s', -, A', -, he, γ₁, hγ₁β, F₁, hF₁m, hF₁p, hmem₁⟩ := ZFSet.mem_sep.mp hA
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          have hsF₁ : s ∈ dom F₁ := mem_dom.mpr ⟨A, hmem₁⟩
          rw [apply_eq_of_mem hU_fn hA, ← apply_eq_of_mem hF₁p.1 hmem₁]
          rcases hF₁p.2.2 s hsF₁ with hcy | ⟨hC, hsn, hEq⟩ | ⟨hC, hsn, hEq⟩
          · exact .inl hcy
          · have hsnU : snocSeq s (zfNat 0) ∈ dom U_sub :=
              (hU_dom _ (dom_mem_W hF₁m hsn)).mpr
                ⟨((hF₁p.2.1 _ (dom_mem_W hF₁m hsn)).mp hsn).1,
                  hβo.isTransitive γ₁ hγ₁β ((hF₁p.2.1 _ (dom_mem_W hF₁m hsn)).mp hsn).2⟩
            exact .inr (.inl ⟨hC, hsnU, by rwa [hU_app_mem _ hsnU γ₁ hγ₁β F₁ hF₁m hF₁p hsn]⟩)
          · have hsnU : ∀ m ∈ ZFSet.omega.{u}, snocSeq s m ∈ dom U_sub := fun m hm ↦
              (hU_dom _ (dom_mem_W hF₁m (hsn m hm))).mpr
                ⟨((hF₁p.2.1 _ (dom_mem_W hF₁m (hsn m hm))).mp (hsn m hm)).1,
                  hβo.isTransitive γ₁ hγ₁β
                    ((hF₁p.2.1 _ (dom_mem_W hF₁m (hsn m hm))).mp (hsn m hm)).2⟩
            exact .inr (.inr ⟨hC, hsnU, by
              rw [hEq]; ext t; simp only [ZFSet.mem_sep]
              exact and_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦ by
                rw [hU_app_mem _ (hsnU m hm) γ₁ hγ₁β F₁ hF₁m hF₁p (hsn m hm)]⟩)
        exact ⟨U_sub, hU_m, hU_fn, hU_dom, hU_loc⟩
  obtain ⟨E, hEm, hEp⟩ := hex α hord (fun _ h ↦ h)
  have hdomE : dom E = D := ZFSet.ext fun s ↦ by
    constructor
    · intro hs
      have hsm : s ∈ W := by
        obtain ⟨y, hy⟩ := mem_dom.mp hs
        have hpm := TransitiveModel.trans hEm hy
        exact TransitiveModel.trans (TransitiveModel.trans hpm (by
          unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl)
      exact ((hEp.2.1 s hsm).mp hs).1
    · intro hsD
      exact (hEp.2.1 s (TransitiveModel.trans hDm hsD)).mpr ⟨hsD, hr_mem s hsD⟩
  refine ⟨E, hEm, ⟨hord, hEp.1, hrFun, hdomr.trans hdomE.symm,
      fun s hs ↦ hr_mem s (hdomE ▸ hs), fun s hs ↦ ?_⟩, hdomE⟩
  rcases hEp.2.2 s hs with ⟨i, hi, j, hj, b, hb, hC, hA⟩ | ⟨hC, hsn, hA⟩ | ⟨hC, hsn, hA⟩
  · exact .inl ⟨i, hi, j, hj, b, hb, hC, hA⟩
  · have hsr : apply r (snocSeq s (zfNat 0)) ∈ apply r s := by
      rcases hnode s (hdomE ▸ hs) with ⟨_, _, _, _, _, _, hC₀⟩ | ⟨_, _, hlt⟩ | ⟨hC₀, _⟩
      · exact (htag02 (hdet s _ _ hC hC₀)).elim
      · exact hlt
      · exact (htag01 (hdet s _ _ hC hC₀)).elim
    exact .inr (.inl ⟨hC, hsn, hsr, hA⟩)
  · exact .inr (.inr ⟨hC, fun m hm ↦ ⟨hsn m hm, by
      rcases hnode s (hdomE ▸ hs) with ⟨_, _, _, _, _, _, hC₀⟩ | ⟨hC₀, _, _⟩ | ⟨_, hall⟩
      · exact (htag12 (hdet s _ _ hC hC₀)).elim
      · exact (htag01 (hdet s _ _ hC₀ hC)).elim
      · exact (hall m hm).2⟩, hA⟩)

/-! ### Descending `HasEval` across `FixedCounts` -/

/-- The child relation of a deterministic Borel code `C` on `D`. -/
private def IsChild (C s' s : ZFSet.{u}) : Prop :=
  (ZFSet.pair s (zfNat 0) ∈ C ∧ s' = snocSeq s (zfNat 0)) ∨
  (ZFSet.pair s (zfNat 1) ∈ C ∧ ∃ m ∈ ZFSet.omega.{u}, s' = snocSeq s m)

set_option linter.longDeclaration false in
/-- Helper: `r ∈ W` assigns every node of a well-founded code `C` a countable
ordinal rank in `aleph1In W` strictly above its children. -/
theorem exists_aleph1_rank_of_fixedCounts
    {W V : Set ZFSet.{u}} [TransitiveModel W] [TransitiveModel V]
    (hfix : FixedCounts W V)
    {Y l C E α r : ZFSet.{u}} (_hl : l ∈ ZFSet.omega.{u})
    (hCm : C ∈ W) (hEm : E ∈ V) (_hrm : r ∈ V)
    (hev : IsCodeEval V Y l C E α r) (hdet : IsDetCode C)
    (hCsub : C ⊆ codeBase l) :
    ∃ D ∈ W, D = dom E ∧ ∃ r₀ ∈ W,
      IsFunction r₀ ∧ dom r₀ = D ∧
      (∀ s ∈ D, apply r₀ s ∈ aleph1In W) ∧
      (∀ s ∈ D,
        (∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∨
        (ZFSet.pair s (zfNat 0) ∈ C ∧ snocSeq s (zfNat 0) ∈ D ∧
          apply r₀ (snocSeq s (zfNat 0)) ∈ apply r₀ s) ∨
        (ZFSet.pair s (zfNat 1) ∈ C ∧ ∀ m ∈ ZFSet.omega.{u},
          snocSeq s m ∈ D ∧ apply r₀ (snocSeq s m) ∈ apply r₀ s)) := by
  let D := dom E
  have hfm : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
  have hDsub : D ⊆ finSeqs ZFSet.omega.{u} := by
    intro s hs
    rcases hev.node s hs with ⟨_, _, _, _, _, _, hC, _⟩ | ⟨hC, _, _, _⟩ | ⟨hC, _, _⟩
    · exact (ZFSet.pair_mem_prod.mp (hCsub hC)).1
    · exact (ZFSet.pair_mem_prod.mp (hCsub hC)).1
    · exact (ZFSet.pair_mem_prod.mp (hCsub hC)).1
  have hord_succ {a : ZFSet.{u}} (ha : a.IsOrdinal) : (insert a a).IsOrdinal := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun u hu v hv ↦ ZFSet.mem_insert_iff.mpr (.inr ?_), fun u hu ↦ ?_⟩ <;>
      rcases ZFSet.mem_insert_iff.mp hu with rfl | hu
    exacts [hv, ha.isTransitive.mem_trans hv hu, ha, ha.mem hu]
  have hDcV : IsCountableIn V D :=
    isCountableIn_of_subset (dom_mem hEm) (finSeqs_mem_of_mem omega_mem) hDsub
      isCountableIn_finSeqs_omega
  have hDm : D ∈ W := hfix.old _ hfm D (dom_mem hEm) hDsub hDcV
  have h0m : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have hω : ZFSet.omega.{u} ∈ W := omega_mem
  have hΩ : aleph1In W ∈ W := aleph1In_mem
  have hsnoc_def : Definable3 W fun t s m ↦ t = snocSeq s m := by
    have hdd : Definable2 W fun a b ↦ a = dom b := by
      have h' : Definable2 W fun a b ↦
          ∀ x ∈ W, x ∈ a ↔ ∃ w ∈ b, ∃ u ∈ w, ∃ y ∈ u, ZFSet.pair x y ∈ b := by zfdef
      exact h'.of_iff fun ρ hρ ↦ by
        constructor
        · intro hall; ext x; constructor
          · intro hx
            obtain ⟨_, _, _, _, y, _, hxy⟩ := (hall x (TransitiveModel.trans (hρ 0) hx)).mp hx
            exact mem_dom.mpr ⟨y, hxy⟩
          · intro hx
            obtain ⟨y, hy⟩ := mem_dom.mp hx
            have hu : ({x, y} : ZFSet.{u}) ∈ ZFSet.pair x y := by
              unfold ZFSet.pair
              exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
            have hxm : x ∈ W :=
              TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans (hρ 1) hy) hu)
                (ZFSet.mem_pair.mpr (.inl rfl))
            exact (hall x hxm).mpr ⟨ZFSet.pair x y, hy, ({x, y} : ZFSet.{u}), hu, y,
              ZFSet.mem_pair.mpr (.inr rfl), hy⟩
        · rintro he x _; rw [he, mem_dom]
          refine ⟨fun ⟨y, hy⟩ ↦ ⟨ZFSet.pair x y, hy, ({x, y} : ZFSet.{u}), by
              unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
            y, ZFSet.mem_pair.mpr (.inr rfl), hy⟩,
            fun ⟨_, _, _, _, y, _, hxy⟩ ↦ ⟨y, hxy⟩⟩
    have hdm : ∀ x ∈ W, dom x ∈ W := fun _ hx ↦ dom_mem hx
    have h1 : Definable3 W fun t s m ↦
        ∀ z ∈ W, z ∈ t ↔ z ∈ s ∨ z = ZFSet.pair (dom s) m := by zfdef [hdd, hdm]
    exact h1.of_iff fun ρ hρ ↦ by
      have hsm : snocSeq (ρ 1) (ρ 2) ∈ W :=
        insert_mem (pair_mem (dom_mem (hρ 1)) (hρ 2)) (hρ 1)
      constructor
      · intro hall; ext z; constructor
        · intro hz
          exact ZFSet.mem_insert_iff.mpr
            (or_comm.mp ((hall z (TransitiveModel.trans (hρ 0) hz)).mp hz))
        · intro hz
          exact (hall z (TransitiveModel.trans hsm hz)).mpr
            (or_comm.mp (ZFSet.mem_insert_iff.mp hz))
      · rintro he z _; rw [he]; exact ZFSet.mem_insert_iff.trans or_comm
  have hsnoc_m : ∀ s ∈ W, ∀ m ∈ W, snocSeq s m ∈ W := fun _ hs _ hm ↦
    insert_mem (pair_mem (dom_mem hs) hm) hs
  have hch_def : Definable2 W (IsChild C) := by
    unfold IsChild; zfdef [hsnoc_def, hsnoc_m]
  -- Define cumulative rank-table predicate in `W` over any ordinal `β ∈ aleph1In W`.
  let IsRkSeq (β R : ZFSet.{u}) : Prop :=
    IsFunction R ∧ dom R = β ∧
    (∀ γ ∈ β, apply R γ ⊆ D) ∧
    ∀ γ ∈ β, ∀ s ∈ D, s ∈ apply R γ ↔
      ∀ s' ∈ D, IsChild C s' s → ∃ δ ∈ γ, s' ∈ apply R δ
  have hIsRk_def : Definable2 W IsRkSeq := by
    have hdd : Definable2 W fun a b ↦ a = dom b := by
      have h' : Definable2 W fun a b ↦
          ∀ x ∈ W, x ∈ a ↔ ∃ w ∈ b, ∃ u ∈ w, ∃ y ∈ u, ZFSet.pair x y ∈ b := by zfdef
      exact h'.of_iff fun ρ hρ ↦ by
        constructor
        · intro hall; ext x; constructor
          · intro hx
            obtain ⟨_, _, _, _, y, _, hxy⟩ := (hall x (TransitiveModel.trans (hρ 0) hx)).mp hx
            exact mem_dom.mpr ⟨y, hxy⟩
          · intro hx
            obtain ⟨y, hy⟩ := mem_dom.mp hx
            have hu : ({x, y} : ZFSet.{u}) ∈ ZFSet.pair x y := by
              unfold ZFSet.pair
              exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
            have hxm : x ∈ W :=
              TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans (hρ 1) hy) hu)
                (ZFSet.mem_pair.mpr (.inl rfl))
            exact (hall x hxm).mpr ⟨ZFSet.pair x y, hy, ({x, y} : ZFSet.{u}), hu, y,
              ZFSet.mem_pair.mpr (.inr rfl), hy⟩
        · rintro he x _; rw [he, mem_dom]
          refine ⟨fun ⟨y, hy⟩ ↦ ⟨ZFSet.pair x y, hy, ({x, y} : ZFSet.{u}), by
              unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
            y, ZFSet.mem_pair.mpr (.inr rfl), hy⟩,
            fun ⟨_, _, _, _, y, _, hxy⟩ ↦ ⟨y, hxy⟩⟩
    have hdm : ∀ x ∈ W, dom x ∈ W := fun _ hx ↦ dom_mem hx
    have hfn : Definable1 W IsFunction :=
      (Delta0Pred.isFunction (TransitiveModel.trans (M := W))
        (TransitiveModel.nonempty (M := W)) 0).toDefinable
    unfold IsRkSeq
    zfdef [hfn, hdd, hdm, hch_def, CaptureVertices.def_app, CaptureVertices.app_mem]
  have hRk_uniq : ∀ β₁ β₂ R₁ R₂, β₁.IsOrdinal → β₂.IsOrdinal →
      IsRkSeq β₁ R₁ → IsRkSeq β₂ R₂ →
      ∀ γ, γ ∈ β₁ → γ ∈ β₂ → apply R₁ γ = apply R₂ γ := by
    intro β₁ β₂ R₁ R₂ h₁ h₂ hR₁ hR₂ γ
    induction γ using ZFSet.inductionOn with
    | h γ ih =>
      intro hγ₁ hγ₂
      ext s; constructor
      · intro hs
        have hsD : s ∈ D := hR₁.2.2.1 γ hγ₁ hs
        refine (hR₂.2.2.2 γ hγ₂ s hsD).mpr fun s' hs' hch ↦ ?_
        obtain ⟨δ, hδ, hs'δ⟩ := (hR₁.2.2.2 γ hγ₁ s hsD).mp hs s' hs' hch
        exact ⟨δ, hδ, (ih δ hδ (h₁.isTransitive γ hγ₁ hδ) (h₂.isTransitive γ hγ₂ hδ)) ▸ hs'δ⟩
      · intro hs
        have hsD : s ∈ D := hR₂.2.2.1 γ hγ₂ hs
        refine (hR₁.2.2.2 γ hγ₁ s hsD).mpr fun s' hs' hch ↦ ?_
        obtain ⟨δ, hδ, hs'δ⟩ := (hR₂.2.2.2 γ hγ₂ s hsD).mp hs s' hs' hch
        exact ⟨δ, hδ, (ih δ hδ (h₁.isTransitive γ hγ₁ hδ) (h₂.isTransitive γ hγ₂ hδ)).symm ▸ hs'δ⟩
  -- Build `R_all` on `aleph1In W` by transfinite recursion.
  have hRk_ex : ∀ β, β.IsOrdinal → β ⊆ aleph1In W → ∃ R ∈ W, IsRkSeq β R := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβo hβΩ
      have hβm : β ∈ W := by
        rcases hβo.eq_or_mem_of_subset isOrdinal_aleph1In hβΩ with rfl | hlt
        · exact hΩ
        · exact TransitiveModel.trans hΩ hlt
      let U := ZFSet.sep (fun pr ↦ ∃ γ ∈ β, ∃ A ∈ W, pr = ZFSet.pair γ A ∧
          ∃ R ∈ W, IsRkSeq (insert γ γ) R ∧ ZFSet.pair γ A ∈ R)
        (ZFSet.prod β (powersetIn W D))
      have hUm : U ∈ W :=
        sep_mem_of_definable (by
          have hins : Definable2 W fun a b ↦ a = insert b b := by
            have h1 : Definable2 W fun a b ↦ ∀ x ∈ W, x ∈ a ↔ x = b ∨ x ∈ b := by zfdef
            exact h1.of_iff fun ρ hρ ↦ by
              constructor
              · intro hall; ext x; constructor
                · intro hx
                  exact ZFSet.mem_insert_iff.mpr
                    ((hall x (TransitiveModel.trans (hρ 0) hx)).mp hx)
                · intro hx
                  exact (hall x (TransitiveModel.trans (insert_mem (hρ 1) (hρ 1)) hx)).mpr
                    (ZFSet.mem_insert_iff.mp hx)
              · rintro he x _; rw [he]; exact ZFSet.mem_insert_iff
          have him : ∀ b ∈ W, insert b b ∈ W := fun _ hb ↦ insert_mem hb hb
          zfdef [hIsRk_def, hins, him]) (prod_mem hβm (powersetIn_mem hDm))
      have hU_fn : IsFunction U := by
        refine ⟨fun z hz ↦ by
          obtain ⟨_, γ, -, A, -, rfl, -⟩ := ZFSet.mem_sep.mp hz; exact ⟨γ, A, rfl⟩,
          fun γ A₁ A₂ h1 h2 ↦ ?_⟩
        obtain ⟨-, _, _, _, _, e1, R₁, _, hR₁, h1'⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
        obtain ⟨-, _, _, _, _, e2, R₂, _, hR₂, h2'⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
        have hγo : γ.IsOrdinal := hβo.mem (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h1).1).1
        have hio : (insert γ γ).IsOrdinal := hord_succ hγo
        rw [← apply_eq_of_mem hR₁.1 h1', ← apply_eq_of_mem hR₂.1 h2']
        exact hRk_uniq _ _ R₁ R₂ hio hio hR₁ hR₂ γ (ZFSet.mem_insert _ _) (ZFSet.mem_insert _ _)
      have hU_dom : dom U = β := ZFSet.ext fun γ ↦ by
        constructor
        · intro hγd
          obtain ⟨A, hA⟩ := mem_dom.mp hγd
          exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hA).1).1
        · intro hγβ
          have hγo : γ.IsOrdinal := hβo.mem hγβ
          have hio : (insert γ γ).IsOrdinal := hord_succ hγo
          have hisub : insert γ γ ⊆ aleph1In W := fun x hx ↦ by
            rcases ZFSet.mem_insert_iff.mp hx with rfl | hx'
            · exact hβΩ hγβ
            · exact hβΩ (hβo.isTransitive γ hγβ hx')
          have hR_ex : ∃ R ∈ W, IsRkSeq (insert γ γ) R := by
            by_cases hlt : insert γ γ ∈ β
            · exact ih _ hlt hio hisub
            · -- `insert γ γ = β`: extend `R₀` on `γ` by `nextSet`.
              obtain ⟨R₀, hR₀m, hR₀⟩ := ih γ hγβ hγo (fun x hx ↦ hβΩ (hβo.isTransitive γ hγβ hx))
              let N := ZFSet.sep (fun s ↦ ∀ s' ∈ D, IsChild C s' s →
                ∃ δ ∈ γ, s' ∈ apply R₀ δ) D
              have hNm : N ∈ W := sep_mem_of_definable
                (by
                  have hγm : γ ∈ W := TransitiveModel.trans hβm hγβ
                  zfdef [hch_def, CaptureVertices.def_app, CaptureVertices.app_mem]) hDm
              let R := insert (ZFSet.pair γ N) R₀
              have hRm : R ∈ W := insert_mem (pair_mem (TransitiveModel.trans hβm hγβ) hNm) hR₀m
              have hRfn : IsFunction R := by
                refine ⟨fun z hz ↦ by
                  rcases ZFSet.mem_insert_iff.mp hz with rfl | h0
                  · exact ⟨γ, N, rfl⟩
                  · exact hR₀.1.1 z h0,
                  fun x y₁ y₂ h1 h2 ↦ ?_⟩
                rcases ZFSet.mem_insert_iff.mp h1 with e1 | h10 <;>
                  rcases ZFSet.mem_insert_iff.mp h2 with e2 | h20
                · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
                · exfalso
                  have := mem_dom.mpr ⟨y₂, (ZFSet.pair_inj.mp e1).1 ▸ h20⟩
                  rw [hR₀.2.1] at this; exact ZFSet.mem_irrefl γ this
                · exfalso
                  have := mem_dom.mpr ⟨y₁, (ZFSet.pair_inj.mp e2).1 ▸ h10⟩
                  rw [hR₀.2.1] at this; exact ZFSet.mem_irrefl γ this
                · exact hR₀.1.2 x y₁ y₂ h10 h20
              have hRapp0 {δ : ZFSet.{u}} (hδ : δ ∈ γ) : apply R δ = apply R₀ δ :=
                apply_eq_of_mem hRfn (ZFSet.mem_insert_of_mem _
                  (pair_apply_mem hR₀.1 (hR₀.2.1.symm ▸ hδ)))
              have hRappγ : apply R γ = N :=
                apply_eq_of_mem hRfn (ZFSet.mem_insert _ _)
              refine ⟨R, hRm, hRfn, ?_, ?_, ?_⟩
              · ext x; rw [mem_dom, ZFSet.mem_insert_iff]
                constructor
                · rintro ⟨y, hy⟩
                  rcases ZFSet.mem_insert_iff.mp hy with he | h0
                  · exact .inl (ZFSet.pair_inj.mp he).1
                  · exact .inr (hR₀.2.1 ▸ mem_dom.mpr ⟨y, h0⟩)
                · rintro (rfl | hx)
                  · exact ⟨N, ZFSet.mem_insert _ _⟩
                  · obtain ⟨y, hy⟩ := mem_dom.mp (hR₀.2.1.symm ▸ hx)
                    exact ⟨y, ZFSet.mem_insert_of_mem _ hy⟩
              · intro δ hδ
                rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδ0
                · rw [hRappγ]; exact ZFSet.sep_subset
                · rw [hRapp0 hδ0]; exact hR₀.2.2.1 δ hδ0
              · intro δ hδ s hsD
                rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδ0
                · rw [hRappγ, ZFSet.mem_sep]
                  exact ⟨fun h ↦ fun s' hs' hch ↦
                      let ⟨ε, hε, hm⟩ := h.2 s' hs' hch
                      ⟨ε, hε, (hRapp0 hε).symm ▸ hm⟩,
                    fun h ↦ ⟨hsD, fun s' hs' hch ↦
                      let ⟨ε, hε, hm⟩ := h s' hs' hch
                      ⟨ε, hε, hRapp0 hε ▸ hm⟩⟩⟩
                · rw [hRapp0 hδ0]
                  refine (hR₀.2.2.2 δ hδ0 s hsD).trans (forall₂_congr fun s' _ ↦
                    imp_congr_right fun _ ↦ exists_congr fun ε ↦ and_congr_right fun hε ↦ ?_)
                  rw [hRapp0 (hγo.isTransitive δ hδ0 hε)]
          obtain ⟨R, hRm, hR⟩ := hR_ex
          have hAsub : apply R γ ⊆ D := hR.2.2.1 γ (ZFSet.mem_insert _ _)
          have hAm : apply R γ ∈ W := app_mem R hRm γ (TransitiveModel.trans hβm hγβ)
          exact mem_dom.mpr ⟨apply R γ, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hγβ, (mem_powersetIn hDm).mpr ⟨hAm, hAsub⟩⟩,
              γ, hγβ, apply R γ, hAm, rfl, R, hRm, hR,
              pair_apply_mem hR.1 (hR.2.1.symm ▸ ZFSet.mem_insert _ _)⟩⟩
      have hU_app {γ : ZFSet.{u}} (hγ : γ ∈ β) {R : ZFSet.{u}} (hR : IsRkSeq (insert γ γ) R) :
          apply U γ = apply R γ := by
        obtain ⟨A, hA⟩ := mem_dom.mp (hU_dom.symm ▸ hγ)
        obtain ⟨-, _, _, _, _, he, R₁, _, hR₁, h1'⟩ := ZFSet.mem_sep.mp hA
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        have hio : (insert γ γ).IsOrdinal := hord_succ (hβo.mem hγ)
        rw [apply_eq_of_mem hU_fn hA, ← apply_eq_of_mem hR₁.1 h1']
        exact hRk_uniq _ _ R₁ R hio hio hR₁ hR γ (ZFSet.mem_insert _ _) (ZFSet.mem_insert _ _)
      refine ⟨U, hUm, hU_fn, hU_dom, fun γ hγ ↦ ?_, fun γ hγ s hsD ↦ ?_⟩
      · obtain ⟨A, hA⟩ := mem_dom.mp (hU_dom.symm ▸ hγ)
        have hAP := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hA).1).2
        rw [apply_eq_of_mem hU_fn hA]
        exact ((mem_powersetIn hDm).mp hAP).2
      · obtain ⟨A, hA⟩ := mem_dom.mp (hU_dom.symm ▸ hγ)
        obtain ⟨-, _, _, _, _, he, R₁, _, hR₁, h1'⟩ := ZFSet.mem_sep.mp hA
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rw [apply_eq_of_mem hU_fn hA, ← apply_eq_of_mem hR₁.1 h1']
        refine (hR₁.2.2.2 γ (ZFSet.mem_insert _ _) s hsD).trans
          (forall₂_congr fun s' _ ↦ imp_congr_right fun _ ↦
            exists_congr fun δ ↦ and_congr_right fun hδ ↦ ?_)
        have hδβ : δ ∈ β := hβo.isTransitive γ hγ hδ
        obtain ⟨A', hA'⟩ := mem_dom.mp (hU_dom.symm ▸ hδβ)
        obtain ⟨-, _, _, _, _, he', R₂, _, hR₂, h2'⟩ := ZFSet.mem_sep.mp hA'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
        have h1o : (insert γ γ).IsOrdinal := hord_succ (hβo.mem hγ)
        have h2o : (insert δ δ).IsOrdinal := hord_succ (hβo.mem hδβ)
        rw [apply_eq_of_mem hU_fn hA', ← apply_eq_of_mem hR₂.1 h2',
          hRk_uniq _ _ R₁ R₂ h1o h2o hR₁ hR₂ δ
            (ZFSet.mem_insert_of_mem _ hδ) (ZFSet.mem_insert _ _)]
  obtain ⟨R, hRm, hR⟩ := hRk_ex (aleph1In W) isOrdinal_aleph1In (fun _ h ↦ h)
  -- Every node `s ∈ D` enters `apply R γ` for some `γ ∈ aleph1In W` (by induction on `V`-rank).
  have hcover : ∀ β, ∀ s ∈ D, apply r s = β → ∃ γ ∈ aleph1In W, s ∈ apply R γ := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro s hsD hβ
      have hchild_cov : ∀ m ∈ ZFSet.omega.{u}, ∃ γ ∈ aleph1In W,
          IsChild C (snocSeq s m) s → ∃ δ ∈ γ, snocSeq s m ∈ apply R δ := by
        intro m hm
        by_cases hc : IsChild C (snocSeq s m) s
        · have hsn_info : snocSeq s m ∈ D ∧ apply r (snocSeq s m) ∈ β := by
            rcases hev.node s hsD with ⟨_, _, _, _, _, _, hC₀, _⟩ | ⟨hC₀, hsn, hlt, _⟩ |
                ⟨hC₀, hall, _⟩
            · rcases hc with ⟨h0, _⟩ | ⟨h1, _⟩
              · exfalso; have := hdet s _ _ h0 hC₀
                have hm' : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 := this ▸ by
                  unfold ZFSet.pair; exact ZFSet.mem_insert _ _
                simp [zfNat] at hm'
              · exfalso; have := hdet s _ _ h1 hC₀
                have hm' : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 := this ▸ by
                  unfold ZFSet.pair; exact ZFSet.mem_insert _ _
                have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm'
                exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)
            · rcases hc with ⟨_, heq⟩ | ⟨h1, _⟩
              · have heq' : m = zfNat 0 := by
                  have hm1 : ZFSet.pair (dom s) m ∈ snocSeq s (zfNat 0) :=
                    heq ▸ ZFSet.mem_insert (ZFSet.pair (dom s) m) s
                  rcases ZFSet.mem_insert_iff.mp hm1 with hp | hsin
                  · exact (ZFSet.pair_inj.mp hp).2
                  · exfalso; exact ZFSet.mem_irrefl (dom s) (mem_dom.mpr ⟨m, hsin⟩)
                subst heq'; exact ⟨hsn, hβ ▸ hlt⟩
              · exfalso; exact (by decide : (1 : ℕ) ≠ 0) (zfNat_injective (hdet s _ _ h1 hC₀))
            · exact ⟨(hall m hm).1, hβ ▸ (hall m hm).2⟩
          obtain ⟨δ, hδ, hmemδ⟩ := ih _ hsn_info.2 _ hsn_info.1 rfl
          exact ⟨insert δ δ, isLimitOrdinal_aleph1In.2.2 δ hδ, fun _ ↦
            ⟨δ, ZFSet.mem_insert _ _, hmemδ⟩⟩
        · exact ⟨∅, omega_subset_aleph1In (zfNat_mem_omega 0), fun h ↦ (hc h).elim⟩
      have hsel_def : Definable2 W fun m γ ↦
          γ ∈ aleph1In W ∧ (IsChild C (snocSeq s m) s → ∃ δ ∈ γ, snocSeq s m ∈ apply R δ) := by
        have hsm : s ∈ W := TransitiveModel.trans hDm hsD
        zfdef [hch_def, hsnoc_def, hsnoc_m, CaptureVertices.def_app, CaptureVertices.app_mem]
      obtain ⟨g, hgm, hgf, hg⟩ := exists_selector_of_definable hω hΩ hsel_def
        fun m hm ↦ let ⟨γ, hγ, hh⟩ := hchild_cov m hm; ⟨γ, hγ, hγ, hh⟩
      let γ := ZFSet.sUnion (ran g)
      have hγm : γ ∈ W := sUnion_mem (ran_mem hgm)
      have hγ_ord : γ.IsOrdinal := by
        rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
        refine ⟨fun u hu v hv ↦ ?_, fun u hu ↦ ?_⟩
        · obtain ⟨a, ha, hua⟩ := ZFSet.mem_sUnion.mp hu
          obtain ⟨m, hm⟩ := mem_ran.mp ha
          have haΩ : a ∈ aleph1In W :=
            (hg m (ZFSet.pair_mem_prod.mp (hgf.1 hm)).1).1 |> fun h' ↦ by
              rwa [apply_eq_of_mem (isFunction_of_isFunc hgf) hm] at h'
          exact ZFSet.mem_sUnion.mpr ⟨a, ha, (isOrdinal_aleph1In.mem haΩ).isTransitive u hua hv⟩
        · obtain ⟨a, ha, hua⟩ := ZFSet.mem_sUnion.mp hu
          obtain ⟨m, hm⟩ := mem_ran.mp ha
          have haΩ : a ∈ aleph1In W :=
            (hg m (ZFSet.pair_mem_prod.mp (hgf.1 hm)).1).1 |> fun h' ↦ by
              rwa [apply_eq_of_mem (isFunction_of_isFunc hgf) hm] at h'
          exact (isOrdinal_aleph1In.mem haΩ).mem hua
      have hγc : IsCountableIn W γ :=
        isCountableIn_sUnion_of_isCountableIn (ran_mem hgm)
          (countable_range hω isCountableIn_omega hgm hgf) fun a ha ↦ by
            obtain ⟨m, hm⟩ := mem_ran.mp ha
            have haΩ : a ∈ aleph1In W :=
              (hg m (ZFSet.pair_mem_prod.mp (hgf.1 hm)).1).1 |> fun h' ↦ by
                rwa [apply_eq_of_mem (isFunction_of_isFunc hgf) hm] at h'
            exact isCountableIn_of_mem_aleph1In haΩ
      have hγΩ : γ ∈ aleph1In W := by
        by_contra hnot
        have hsub : aleph1In W ⊆ γ := by
          rcases hγ_ord.mem_trichotomous (isOrdinal_aleph1In (M := W)) with h1 | h2 | h3
          · exact (hnot h1).elim
          · exact h2 ▸ fun _ h ↦ h
          · exact hγ_ord.isTransitive _ h3
        exact not_isCountableIn_aleph1In (M := W)
          (isCountableIn_of_subset aleph1In_mem hγm hsub hγc)
      refine ⟨γ, hγΩ, (hR.2.2.2 γ hγΩ s hsD).mpr fun s' hs' hch ↦ ?_⟩
      obtain ⟨m, hm, rfl⟩ : ∃ m ∈ ZFSet.omega.{u}, s' = snocSeq s m := by
        rcases hch with ⟨_, rfl⟩ | ⟨_, m, hm, rfl⟩
        · exact ⟨zfNat 0, zfNat_mem_omega 0, rfl⟩
        · exact ⟨m, hm, rfl⟩
      obtain ⟨δ, hδ, hmemδ⟩ := (hg m hm).2 hch
      refine ⟨δ, ZFSet.mem_sUnion.mpr ⟨apply g m, mem_ran.mpr ⟨m, graph hgf hm⟩, hδ⟩, hmemδ⟩
  -- Define `r₀(s) := least γ ∈ aleph1In W with s ∈ apply R γ`.
  let IsLeast (s γ : ZFSet.{u}) : Prop :=
    γ ∈ aleph1In W ∧ s ∈ apply R γ ∧ ∀ δ ∈ γ, s ∉ apply R δ
  have hLeast_def : Definable2 W IsLeast := by
    unfold IsLeast; zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]
  have hLeast_ex : ∀ s ∈ D, ∃ γ ∈ aleph1In W, IsLeast s γ := by
    intro s hsD
    obtain ⟨γ₀, hγ₀, hsγ₀⟩ := hcover (apply r s) s hsD rfl
    have haux : ∀ γ, γ ∈ aleph1In W → s ∈ apply R γ → ∃ μ ∈ aleph1In W, IsLeast s μ := by
      intro γ
      induction γ using ZFSet.inductionOn with
      | h γ ih =>
        intro hγ hsg
        by_cases hmin : ∀ δ ∈ γ, s ∉ apply R δ
        · exact ⟨γ, hγ, hγ, hsg, hmin⟩
        · push Not at hmin
          obtain ⟨δ, hδ, hsd⟩ := hmin
          exact ih δ hδ (isOrdinal_aleph1In.isTransitive γ hγ hδ) hsd
    exact haux γ₀ hγ₀ hsγ₀
  obtain ⟨r₀, hr₀m, hr₀f, hr₀⟩ := exists_selector_of_definable hDm hΩ hLeast_def hLeast_ex
  refine ⟨D, hDm, rfl, r₀, hr₀m, isFunction_of_isFunc hr₀f, dom_eq_of_isFunc hr₀f,
    fun s hsD ↦ (hr₀ s hsD).1, fun s hsD ↦ ?_⟩
  rcases hev.node s hsD with ⟨i, hi, j, hj, b, hb, hC, _⟩ | ⟨hC, hsn, _, _⟩ | ⟨hC, hall, _⟩
  · exact .inl ⟨i, hi, j, hj, b, hb, hC⟩
  · refine .inr (.inl ⟨hC, hsn, ?_⟩)
    obtain ⟨δ, hδ, hmemδ⟩ := (hR.2.2.2 _ (hr₀ s hsD).1 s hsD).mp (hr₀ s hsD).2.1
      _ hsn (.inl ⟨hC, rfl⟩)
    have hmin_le : apply r₀ (snocSeq s (zfNat 0)) ⊆ δ := by
      by_contra hns
      have ho1 := isOrdinal_aleph1In.mem (hr₀ _ hsn).1
      have ho2 := isOrdinal_aleph1In.mem (isOrdinal_aleph1In.isTransitive _ (hr₀ s hsD).1 hδ)
      have hlt : δ ∈ apply r₀ (snocSeq s (zfNat 0)) := by
        have htri : ∀ a : ZFSet.{u}, a.IsOrdinal → ∀ b : ZFSet.{u}, b.IsOrdinal →
            a ∈ b ∨ a = b ∨ b ∈ a := by
          intro a; induction a using ZFSet.inductionOn with
          | h a iha =>
            intro ha b; induction b using ZFSet.inductionOn with
            | h b _ =>
              intro hb
              by_cases hab : ∀ x ∈ a, x ∈ b
              · rcases ha.eq_or_mem_of_subset hb hab with rfl | hlt
                · exact .inr (.inl rfl)
                · exact .inl hlt
              · push Not at hab; obtain ⟨x, hxa, hxb⟩ := hab
                rcases iha x hxa (ha.mem hxa) b hb with h1 | h2 | h3
                · exact (hxb h1).elim
                · exact .inr (.inr (h2 ▸ hxa))
                · exact .inr (.inr (ha.isTransitive x hxa h3))
        rcases htri _ ho2 _ ho1 with h1 | h2 | h3
        · exact h1
        · exact (hns fun x hx ↦ h2 ▸ hx).elim
        · exact (hns fun x hx ↦ ho2.isTransitive _ h3 hx).elim
      exact (hr₀ _ hsn).2.2 δ hlt hmemδ
    exact (isOrdinal_aleph1In.mem (hr₀ s hsD).1).isTransitive δ hδ |> fun _ ↦
      (by
        rcases (isOrdinal_aleph1In.mem (hr₀ _ hsn).1).eq_or_mem_of_subset
          (isOrdinal_aleph1In.mem (isOrdinal_aleph1In.isTransitive _ (hr₀ s hsD).1 hδ))
          hmin_le with heq | hlt
        · exact heq ▸ hδ
        · exact (isOrdinal_aleph1In.mem (hr₀ s hsD).1).isTransitive δ hδ hlt)
  · refine .inr (.inr ⟨hC, fun m hm ↦ ⟨(hall m hm).1, ?_⟩⟩)
    obtain ⟨δ, hδ, hmemδ⟩ := (hR.2.2.2 _ (hr₀ s hsD).1 s hsD).mp (hr₀ s hsD).2.1
      _ (hall m hm).1 (.inr ⟨hC, m, hm, rfl⟩)
    have hmin_le : apply r₀ (snocSeq s m) ⊆ δ := by
      by_contra hns
      have ho1 := isOrdinal_aleph1In.mem (hr₀ _ (hall m hm).1).1
      have ho2 := isOrdinal_aleph1In.mem (isOrdinal_aleph1In.isTransitive _ (hr₀ s hsD).1 hδ)
      have htri : ∀ a : ZFSet.{u}, a.IsOrdinal → ∀ b : ZFSet.{u}, b.IsOrdinal →
          a ∈ b ∨ a = b ∨ b ∈ a := by
        intro a; induction a using ZFSet.inductionOn with
        | h a iha =>
          intro ha b; induction b using ZFSet.inductionOn with
          | h b _ =>
            intro hb
            by_cases hab : ∀ x ∈ a, x ∈ b
            · rcases ha.eq_or_mem_of_subset hb hab with rfl | hlt
              · exact .inr (.inl rfl)
              · exact .inl hlt
            · push Not at hab; obtain ⟨x, hxa, hxb⟩ := hab
              rcases iha x hxa (ha.mem hxa) b hb with h1 | h2 | h3
              · exact (hxb h1).elim
              · exact .inr (.inr (h2 ▸ hxa))
              · exact .inr (.inr (ha.isTransitive x hxa h3))
      rcases htri _ ho2 _ ho1 with h1 | h2 | h3
      · exact (hr₀ _ (hall m hm).1).2.2 δ h1 hmemδ
      · exact hns fun x hx ↦ h2 ▸ hx
      · exact hns fun x hx ↦ ho2.isTransitive _ h3 hx
    rcases (isOrdinal_aleph1In.mem (hr₀ _ (hall m hm).1).1).eq_or_mem_of_subset
      (isOrdinal_aleph1In.mem (isOrdinal_aleph1In.isTransitive _ (hr₀ s hsD).1 hδ))
      hmin_le with heq | hlt
    · exact heq ▸ hδ
    · exact (isOrdinal_aleph1In.mem (hr₀ s hsD).1).isTransitive δ hδ hlt

/-- Under `FixedCounts W V`, every deterministic Borel code evaluation
`HasEval V X (zfNat k) C B` with `C ∈ V` descends to `W`, giving `C ∈ W`,
`HasEval W X (zfNat k) C B`, and `HasEval W (cantorRealsIn W) (zfNat k) C A₀`. -/
theorem hasEval_of_fixedCounts
    {W V : Set ZFSet.{u}} [TransitiveModel W] [TransitiveModel V]
    (hfix : FixedCounts W V) {X B C : ZFSet.{u}} (hX : X ∈ W)
    (hk : zfNat.{u} k ∈ ZFSet.omega.{u}) (hCmemV : C ∈ V)
    (hev : HasEval V X (zfNat k) C B) :
    C ∈ W ∧ HasEval W X (zfNat k) C B ∧
      ∃ A₀ ∈ W, HasEval W (cantorRealsIn W) (zfNat k) C A₀ := by
  obtain ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, hB⟩ := hev
  have hCm : C ∈ W := by
    have hCBm : codeBase (zfNat.{u} k) ∈ W := codeBase_mem (TransitiveModel.trans omega_mem hk)
    have hCBc : IsCountableIn V (codeBase (zfNat.{u} k)) := codeBase_countable hk
    exact hfix.old _ hCBm C hCmemV hCsub (isCountableIn_of_subset hCmemV
      (codeBase_mem (hfix.sub (TransitiveModel.trans omega_mem hk))) hCsub hCBc)
  obtain ⟨D, hDm, hD, r₀, hr₀m, hr₀f, hdomr₀, hr₀ω, hnode⟩ :=
    exists_aleph1_rank_of_fixedCounts hfix hk hCm hEm hrm hce hdet hCsub
  obtain ⟨E₀, hE₀m, hce₀, hdomE₀⟩ := exists_eval_of_rank hX hk hCm hDm aleph1In_mem hr₀m
    isOrdinal_aleph1In hr₀f hdomr₀ hr₀ω hnode hdet
  obtain ⟨E₁, hE₁m, hce₁, hdomE₁⟩ := exists_eval_of_rank cantorRealsIn_mem hk hCm hDm
    aleph1In_mem hr₀m isOrdinal_aleph1In hr₀f hdomr₀ hr₀ω hnode hdet
  have h0D : (∅ : ZFSet.{u}) ∈ D := hD.symm ▸ hd0
  have hB₀_eq : apply E₀ ∅ = B := by
    ext t
    have ht_iff : ∀ u, u ∈ apply E₀ ∅ ↔ u ∈ tuples W X (zfNat k) ∧ u ∈ apply E₀ ∅ :=
      fun u ↦ ⟨fun h ↦ ⟨by
        rcases hce₀.node ∅ (hdomE₀ ▸ h0D) with ⟨_, _, _, _, _, _, _, hE⟩ |
            ⟨_, _, _, hE⟩ | ⟨_, _, hE⟩
        · rw [hE] at h; exact (ZFSet.mem_sep.mp h).1
        · rw [hE] at h; exact (mem_neg.mp h).1
        · rw [hE] at h; exact (ZFSet.mem_sep.mp h).1, h⟩, And.right⟩
    have hB_sub : ∀ u, u ∈ B → u ∈ tuples W X (zfNat k) := by
      intro u hu; rw [← hB] at hu
      have htW : tuples V X (zfNat k) = tuples W X (zfNat k) := by
        ext z; rw [mem_tuples (hfix.sub hX) hk, mem_tuples hX hk]
      rw [← htW]
      rcases hce.node ∅ hd0 with ⟨_, _, _, _, _, _, _, hE⟩ | ⟨_, _, _, hE⟩ | ⟨_, _, hE⟩
      · rw [hE] at hu; exact (ZFSet.mem_sep.mp hu).1
      · rw [hE] at hu; exact (mem_neg.mp hu).1
      · rw [hE] at hu; exact (ZFSet.mem_sep.mp hu).1
    have h1 : HasEval W X (zfNat k) C (apply E₀ ∅) :=
      ⟨hCsub, hdet, E₀, hE₀m, aleph1In W, aleph1In_mem, r₀, hr₀m, hce₀, hdomE₀ ▸ h0D, rfl⟩
    have h2 : HasEval V X (zfNat k) C B :=
      ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, hB⟩
    constructor
    · intro ht; exact (hasEval_mem_iff hfix.sub hX hk h1 h2 t (ht_iff t |>.mp ht).1).mp ht
    · intro ht; exact (hasEval_mem_iff hfix.sub hX hk h1 h2 t (hB_sub t ht)).mpr ht
  exact ⟨hCm,
    ⟨hCsub, hdet, E₀, hE₀m, aleph1In W, aleph1In_mem, r₀, hr₀m, hce₀, hdomE₀ ▸ h0D, hB₀_eq⟩,
    apply E₁ ∅, app_mem E₁ hE₁m ∅ (empty_mem W),
    ⟨hCsub, hdet, E₁, hE₁m, aleph1In W, aleph1In_mem, r₀, hr₀m, hce₁, hdomE₁ ▸ h0D, rfl⟩⟩

end TopologyByExample.Forcing.CaptureTheta
