/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStageBorelDecide
public import TopologyByExample.Forcing.CaptureBorelStep.PrincipalTable
public import TopologyByExample.Forcing.Layer008

/-!
# Maximal Borel filters, `borel_mono`, and `borel_compat_meet`

Completes the Case 2 Borel-cone (`C_l ↾ B`) successor toolkit for `PairStageData`:

1. `exists_borelUltra_extending`: in any transitive model `V` where
   `positives V X l` injects into `aleph1In V`, every `BorelFilter V X l B F₀`
   extends to a maximal `IsBorelUltra V X l B F` (`F ∈ V`, `F₀ ⊆ F`) via
   internal transfinite recursion (`exists_recursion_of_definable`) over
   `aleph1In V`.
2. `PairStageData.borel_mono`: forward monotonicity of `pairBorelTest` along
   `S.emb n k` whenever table evaluations agree along preimage generics.
3. `PairStageData.borel_compat_meet`: inter-guide compatibility absoluteness
   for two positive Borel subsets `A₁, A₂ ∈ positives M[G_n] X l` sharing a
   positive subset `A_w ∈ positives M[G_{n+k}] X l` (using downward
   absoluteness of positivity from `M[G_{n+k}]` to `M[G_n]`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureBorelStep CaptureTheta CaptureWide

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X l B F₀ : ZFSet.{u}}

/-! ### 1. Compact helpers for finite intersections and `filterOfFIP` -/

/-- Helper: `B \ A ∈ borel V X l` whenever `B ∈ positives V X l` and `A ∈ borel V X l`. -/
private theorem borel_diff_mem {hx : X ∈ V} {hl : l ∈ V} {hB : B ∈ positives V X l}
    {A : ZFSet.{u}} (hAb : A ∈ borel V X l) :
    B \ A ∈ borel V X l := by
  have hcl := borel_closed hx hl
  have hEq : B \ A = B ∩ (tuples V X l \ A) := ZFSet.ext fun z ↦ by
    simp only [ZFSet.mem_sdiff, ZFSet.mem_inter]
    exact ⟨fun ⟨hzB, hzn⟩ ↦ ⟨hzB, borel_sub hx hl (mem_positives.mp hB).1 hzB, hzn⟩,
      fun ⟨hzB, _, hzn⟩ ↦ ⟨hzB, hzn⟩⟩
  rw [hEq]
  exact borel_inter hx hl (mem_positives.mp hB).1 (hcl.compl A hAb)

/-- Helper: if `A₁ ∪ A₂` is positive, then `A₁` or `A₂` is positive. -/
private theorem positive_union_imp (hx : X ∈ V) (hl : l ∈ V)
    {A₁ A₂ : ZFSet.{u}} (h₁m : A₁ ∈ V) (h₂m : A₂ ∈ V)
    (h₁s : A₁ ⊆ tuples V X l) (h₂s : A₂ ⊆ tuples V X l)
    (hp : Positive V X l (A₁ ∪ A₂)) :
    Positive V X l A₁ ∨ Positive V X l A₂ := by
  have h𝒜m : ({A₁, A₂} : ZFSet.{u}) ∈ V := upair_mem h₁m h₂m
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦ zero_ne_one (zfNat_injective h)
  have h𝒜cnt : IsCountableIn V ({A₁, A₂} : ZFSet.{u}) := by
    by_cases he : A₁ = A₂
    · subst he
      refine ⟨{ZFSet.pair A₁ (zfNat 0)}, singleton_mem (pair_mem h₁m h0m),
        ⟨fun z hz ↦ by
            rw [ZFSet.mem_singleton.mp hz]
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (.inl rfl), zfNat_mem_omega 0⟩,
          fun a ha ↦ by
            have : a = A₁ := by simpa [ZFSet.mem_pair] using ha
            subst this
            exact ⟨zfNat 0, ZFSet.mem_singleton.mpr rfl, fun y hy ↦
              (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩,
        fun a₁ _ a₂ _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).1.trans
          (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).1.symm⟩
    · refine ⟨{ZFSet.pair A₁ (zfNat 0), ZFSet.pair A₂ (zfNat 1)},
        upair_mem (pair_mem h₁m h0m) (pair_mem h₂m h1m),
        ⟨fun z hz ↦ by
            rcases ZFSet.mem_pair.mp hz with rfl | rfl
            · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (.inl rfl), zfNat_mem_omega 0⟩
            · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (.inr rfl), zfNat_mem_omega 1⟩,
          fun a ha ↦ by
            rcases ZFSet.mem_pair.mp ha with rfl | rfl
            · exact ⟨zfNat 0, ZFSet.mem_pair.mpr (.inl rfl), fun y hy ↦ by
                rcases ZFSet.mem_pair.mp hy with h | h
                · exact (ZFSet.pair_inj.mp h).2
                · exact (he (ZFSet.pair_inj.mp h).1).elim⟩
            · exact ⟨zfNat 1, ZFSet.mem_pair.mpr (.inr rfl), fun y hy ↦ by
                rcases ZFSet.mem_pair.mp hy with h | h
                · exact (he (ZFSet.pair_inj.mp h).1.symm).elim
                · exact (ZFSet.pair_inj.mp h).2⟩⟩,
        fun a₁ _ a₂ _ y _ h1 h2 ↦ by
          rcases ZFSet.mem_pair.mp h1 with h1' | h1' <;> rcases ZFSet.mem_pair.mp h2 with h2' | h2'
          · exact (ZFSet.pair_inj.mp h1').1.trans (ZFSet.pair_inj.mp h2').1.symm
          · exact (h01 ((ZFSet.pair_inj.mp h1').2.symm.trans (ZFSet.pair_inj.mp h2').2)).elim
          · exact (h01 ((ZFSet.pair_inj.mp h2').2.symm.trans (ZFSet.pair_inj.mp h1').2)).elim
          · exact (ZFSet.pair_inj.mp h1').1.trans (ZFSet.pair_inj.mp h2').1.symm⟩
  have hEq : A₁ ∪ A₂ ⊆ ZFSet.sUnion ({A₁, A₂} : ZFSet.{u}) := fun z hz ↦ by
    rcases ZFSet.mem_union.mp hz with h | h
    · exact ZFSet.mem_sUnion.mpr ⟨A₁, ZFSet.mem_pair.mpr (.inl rfl), h⟩
    · exact ZFSet.mem_sUnion.mpr ⟨A₂, ZFSet.mem_pair.mpr (.inr rfl), h⟩
  have hsub : (A₁ ∪ A₂) ⊆ tuples V X l := fun z hz ↦
    (ZFSet.mem_union.mp hz).elim (h₁s ·) (h₂s ·)
  obtain ⟨A, hA, hCA⟩ := exists_positive_inter_of_countable_cover hx hl h𝒜m h𝒜cnt
    (union_mem h₁m h₂m) hsub hp hEq
  rcases ZFSet.mem_pair.mp hA with rfl | rfl
  · exact .inl (positive_mono hCA fun _ hz ↦ (ZFSet.mem_inter.mp hz).2)
  · exact .inr (positive_mono hCA fun _ hz ↦ (ZFSet.mem_inter.mp hz).2)

/-- Helper: every finite intersection of members of a `BorelFilter` stays inside it. -/
private theorem finsetInterBelow_mem_filter {F : ZFSet.{u}}
    (hF : BorelFilter V X l B F) (s : Finset ZFSet.{u})
    (hs : ∀ A ∈ s, A ∈ F) :
    finsetInterBelow B s ∈ F := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    have : finsetInterBelow B (∅ : Finset ZFSet.{u}) = B :=
      ZFSet.ext fun z ↦ by simp [mem_finsetInterBelow]
    rw [this]; exact hF.top_mem
  | @insert a t _ ih =>
    have hEq : finsetInterBelow B (insert a t) = a ∩ finsetInterBelow B t := by
      ext z; simp only [mem_finsetInterBelow, ZFSet.mem_inter, Finset.mem_insert]
      exact ⟨fun ⟨hzB, hall⟩ ↦ ⟨hall a (.inl rfl), hzB, fun A hA ↦ hall A (.inr hA)⟩,
        fun ⟨hza, hzB, hall⟩ ↦ ⟨hzB, fun A hA ↦ hA.elim (· ▸ hza) (hall A)⟩⟩
    rw [hEq]
    exact hF.inter_mem a (hs a (Finset.mem_insert_self a t)) _
      (ih fun A hA ↦ hs A (Finset.mem_insert_of_mem hA))

/-- Helper: `filterOfFIP V X l B Gen.toSet` belongs to `V` whenever `Gen ∈ V`. -/
private theorem filterOfFIP_mem (hx : X ∈ V) (hl : l ∈ V) (hB : B ∈ positives V X l)
    {Gen : ZFSet.{u}} (hGm : Gen ∈ V) :
    filterOfFIP V X l B Gen.toSet ∈ V := by
  let R := (restrictBelow hx hl hB).P
  have hRm : R ∈ V := (restrictBelow hx hl hB).P_mem
  have hBm : B ∈ V := (restrictBelow hx hl hB).one_mem
  have hEq : filterOfFIP V X l B Gen.toSet =
      ZFSet.sep (fun D ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ f ∈ V,
        ZFSet.IsFunc n Gen f ∧ ∀ z ∈ B, (∀ k ∈ n, z ∈ apply f k) → z ∈ D) R := by
    ext D; rw [mem_filterOfFIP, ZFSet.mem_sep]
    constructor
    · rintro ⟨hDp, hDB, s, hs, hsub⟩
      have hlist : ∃ (k : ℕ) (f : ZFSet.{u}), f ∈ V ∧ ZFSet.IsFunc (zfNat k) Gen f ∧
          (∀ m ∈ zfNat.{u} k, apply f m ∈ s) ∧ ∀ A ∈ s, ∃ m ∈ zfNat.{u} k, apply f m = A := by
        clear hsub
        classical
        induction s using Finset.induction_on with
        | empty =>
          exact ⟨0, ∅, empty_mem V,
            ⟨ZFSet.empty_subset _, fun m hm ↦ (ZFSet.notMem_empty m (by simp [zfNat] at hm)).elim⟩,
            fun m hm ↦ (ZFSet.notMem_empty m (by simp [zfNat] at hm)).elim,
            fun A hA ↦ (Finset.notMem_empty A hA).elim⟩
        | @insert a t hat ih =>
          obtain ⟨k, f, hfm, hff, hin, hsurj⟩ := ih fun A hA ↦ hs A (Finset.mem_insert_of_mem hA)
          have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
          have hkV : zfNat.{u} k ∈ V := TransitiveModel.trans omega_mem hkw
          have haG : a ∈ Gen := hs a (Finset.mem_insert_self a t)
          have ham : a ∈ V := TransitiveModel.trans hGm haG
          let f' := insert (ZFSet.pair (zfNat k) a) f
          have hf'm : f' ∈ V := insert_mem (pair_mem hkV ham) hfm
          have hsucc : zfNat.{u} (k + 1) = insert (zfNat k) (zfNat k) := rfl
          have hf'f : ZFSet.IsFunc (zfNat (k + 1)) Gen f' := by
            refine ⟨fun z hz ↦ ?_, fun m hm ↦ ?_⟩
            · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
              · exact ZFSet.pair_mem_prod.mpr ⟨by rw [hsucc]; exact ZFSet.mem_insert _ _, haG⟩
              · obtain ⟨m, hm', y, hy', rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz')
                exact ZFSet.pair_mem_prod.mpr
                  ⟨by rw [hsucc]; exact ZFSet.mem_insert_of_mem _ hm', hy'⟩
            · rw [hsucc] at hm
              rcases ZFSet.mem_insert_iff.mp hm with rfl | hmk
              · refine ⟨a, ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
                rcases ZFSet.mem_insert_iff.mp hy with h | h
                · exact (ZFSet.pair_inj.mp h).2
                · exact (ZFSet.mem_irrefl (zfNat k)
                    (ZFSet.pair_mem_prod.mp (hff.1 h)).1).elim
              · obtain ⟨y, hy, huniq⟩ := hff.2 m hmk
                refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun y' hy' ↦ ?_⟩
                rcases ZFSet.mem_insert_iff.mp hy' with h | h
                · exact (ZFSet.mem_irrefl (zfNat k)
                    (((ZFSet.pair_inj.mp h).1) ▸ hmk)).elim
                · exact huniq y' h
          have hf'_fn := isFunction_of_isFunc hf'f
          refine ⟨k + 1, f', hf'm, hf'f, fun m hm ↦ ?_, fun A hA ↦ ?_⟩
          · rw [hsucc] at hm
            rcases ZFSet.mem_insert_iff.mp hm with rfl | hmk
            · rw [apply_eq_of_mem hf'_fn (ZFSet.mem_insert _ _)]
              exact Finset.mem_insert_self a t
            · rw [apply_eq_of_mem hf'_fn (ZFSet.mem_insert_of_mem _
                (CaptureVertices.graph hff hmk))]
              exact Finset.mem_insert_of_mem (hin m hmk)
          · rcases Finset.mem_insert.mp hA with rfl | hAt
            · exact ⟨zfNat k, by rw [hsucc]; exact ZFSet.mem_insert _ _,
                apply_eq_of_mem hf'_fn (ZFSet.mem_insert _ _)⟩
            · obtain ⟨m, hmk, hmA⟩ := hsurj A hAt
              exact ⟨m, by rw [hsucc]; exact ZFSet.mem_insert_of_mem _ hmk,
                by rw [apply_eq_of_mem hf'_fn (ZFSet.mem_insert_of_mem _
                  (CaptureVertices.graph hff hmk)), hmA]⟩
      obtain ⟨k, f, hfm, hff, _, hsurj⟩ := hlist
      refine ⟨mem_restrictBelow.mpr ⟨hDp, hDB⟩, zfNat k, zfNat_mem_omega k, f, hfm, hff,
        fun z hzB hall ↦ hsub (mem_finsetInterBelow.mpr ⟨hzB, fun A hA ↦ ?_⟩)⟩
      obtain ⟨m, hm, rfl⟩ := hsurj A hA
      exact hall m hm
    · rintro ⟨hDR, n, hn, f, hfm, hff, hsub⟩
      obtain ⟨hDp, hDB⟩ := mem_restrictBelow.mp hDR
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      have hfin : (zfNat.{u} k : Set ZFSet.{u}).Finite := by
        clear hn hff hsub
        induction k with
        | zero => simp [zfNat]
        | succ k ih =>
          have : ((zfNat.{u} (k + 1) : Set ZFSet.{u})) =
              insert (zfNat k) (zfNat.{u} k : Set ZFSet.{u}) := by
            ext x; simp [zfNat]
          rw [this]; exact ih.insert (zfNat k)
      classical
      let s := hfin.toFinset.image (apply f)
      refine ⟨hDp, hDB, s, fun A hA ↦ ?_, fun z hz ↦ ?_⟩
      · obtain ⟨m, hm, rfl⟩ := Finset.mem_image.mp hA
        exact apply_mem_codomain hff (hfin.mem_toFinset.mp hm)
      · exact hsub z (mem_finsetInterBelow.mp hz).1 fun m hm ↦
          (mem_finsetInterBelow.mp hz).2 (apply f m)
            (Finset.mem_image.mpr ⟨m, hfin.mem_toFinset.mpr hm, rfl⟩)
  rw [hEq]
  exact sep_mem_of_definable (by zfdef [def_app, app_mem]) hRm

/-- Helper: positive FIP preserved when adding a single set `A₀` compatible
with every finite intersection. -/
private theorem has_fip_union_mem {𝒮 : Set ZFSet.{u}}
    (h1 : ∀ s : Finset ZFSet.{u}, (∀ A ∈ s, A ∈ 𝒮) → Positive V X l (finsetInterBelow B s))
    {A₀ : ZFSet.{u}}
    (hcompat : ∀ s : Finset ZFSet.{u}, (∀ A ∈ s, A ∈ 𝒮) →
      Positive V X l (finsetInterBelow B s ∩ A₀)) :
    ∀ s : Finset ZFSet.{u}, (∀ A ∈ s, A ∈ insert A₀ 𝒮) →
      Positive V X l (finsetInterBelow B s) := by
  classical
  intro s hs
  by_cases hmem : A₀ ∈ s
  · let s' := s.erase A₀
    have hs' : ∀ A ∈ s', A ∈ 𝒮 := fun A hA ↦
      (Set.mem_insert_iff.mp (hs A (Finset.mem_of_mem_erase hA))).resolve_left
        (Finset.ne_of_mem_erase hA)
    have hEq : finsetInterBelow B s = finsetInterBelow B s' ∩ A₀ := by
      ext z
      simp only [mem_finsetInterBelow, ZFSet.mem_inter, s', Finset.mem_erase]
      constructor
      · rintro ⟨hzB, hall⟩
        exact ⟨⟨hzB, fun A hA ↦ hall A hA.2⟩, hall A₀ hmem⟩
      · rintro ⟨⟨hzB, hall⟩, hz0⟩
        refine ⟨hzB, fun A hA ↦ ?_⟩
        by_cases he : A = A₀
        · exact he ▸ hz0
        · exact hall A ⟨he, hA⟩
    rw [hEq]; exact hcompat s' hs'
  · exact h1 s fun A hA ↦ (Set.mem_insert_iff.mp (hs A hA)).resolve_left
      fun he ↦ hmem (he ▸ hA)

/-! ### 2. Extending any `BorelFilter` to an `IsBorelUltra` inside `V` -/

set_option linter.longDeclaration false in
/-- In any transitive model `V` where `positives V X l` injects into `aleph1In V`,
every `BorelFilter V X l B F₀` extends to a maximal `IsBorelUltra V X l B F`
with `F ∈ V` and `F₀ ⊆ F`. -/
theorem exists_borelUltra_extending
    (hx : X ∈ V) (hl : l ∈ V) (hB : B ∈ positives V X l)
    (hinj : HasInjectionIn V (positives V X l) (aleph1In V))
    (hF₀m : F₀ ∈ V) (hF₀ : BorelFilter V X l B F₀) :
    ∃ F ∈ V, F₀ ⊆ F ∧ IsBorelUltra V X l B F := by
  let R := (restrictBelow hx hl hB).P
  have hRm : R ∈ V := (restrictBelow hx hl hB).P_mem
  have hBm : B ∈ V := (restrictBelow hx hl hB).one_mem
  have h1m : aleph1In V ∈ V := aleph1In_mem
  have hωm : ZFSet.omega.{u} ∈ V := omega_mem
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans hωm (zfNat_mem_omega 2)
  have h1'm : zfNat.{u} 1 ∈ V := TransitiveModel.trans hωm (zfNat_mem_omega 1)
  obtain ⟨e, hem, hef, honto⟩ := exists_borel_enumeration hx hl hB hinj
  let Q (α r : ZFSet.{u}) : Prop :=
    ∃ Ψ ∈ powersetIn V R,
      (∀ A ∈ Ψ, A ∈ positives V X l ∧ A ⊆ B) ∧
      B ∈ Ψ ∧
      (∀ A₁ ∈ Ψ, ∀ A₂ ∈ Ψ, A₁ ∩ A₂ ∈ Ψ) ∧
      (∀ A₁ ∈ Ψ, ∀ A₂ ∈ R, A₁ ⊆ A₂ → A₂ ∈ Ψ) ∧
      F₀ ⊆ Ψ ∧ apply e α ∈ Ψ ∧
      ∀ β ∈ α, ZFSet.pair β (zfNat 1) ∈ r → apply e β ∈ Ψ
  have hQ_def : Definable2 V Q := by
    have _ := hRm; have _ := hBm; have _ := hF₀m; have _ := hem; have _ := h1'm
    have _ : positives V X l ∈ V := positives_mem hx hl
    have hPRm : powersetIn V R ∈ V := powersetIn_mem hRm
    have hinter_m : ∀ a ∈ V, ∀ b ∈ V, a ∩ b ∈ V := fun _ ha _ hb ↦ inter_mem ha hb
    have hdef_inter : Definable3 V fun c a b ↦ c = a ∩ b := by
      have h : Definable3 V fun c a b ↦ ∀ z ∈ V, z ∈ c ↔ z ∈ a ∧ z ∈ b := by zfdef
      exact h.of_iff fun ρ hρ ↦ by
        change _ ↔ ρ 0 = ρ 1 ∩ ρ 2
        rw [internal_ext (hρ 0) (inter_mem (hρ 1) (hρ 2))]
        exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_inter.symm
    unfold Q
    zfdef [def_app, app_mem, hdef_inter, hinter_m]
  obtain ⟨T, hTm, hTf, hTs⟩ := exists_recursion_of_definable (B := zfNat 2)
    (R := fun α r b ↦ (b = zfNat 1 ∧ Q α r) ∨ (b = ∅ ∧ ¬ Q α r))
    h1m isOrdinal_aleph1In h2m (zfNat_mem_iff.mpr zero_lt_two) (by
      have _ := h1'm; have _ : (∅ : ZFSet.{u}) ∈ V := empty_mem V
      zfdef [hQ_def])
  have hTf_fn := isFunction_of_isFunc hTf
  have hkey : ∀ α ∈ aleph1In V,
      (apply T α = zfNat 1 ∧ Q α (restrict T α)) ∨
      (apply T α = ∅ ∧ ¬ Q α (restrict T α)) := fun α hα ↦
    hTs α hα (by
      by_cases h : Q α (restrict T α)
      · exact ⟨zfNat 1, zfNat_mem_iff.mpr one_lt_two, .inl ⟨rfl, h⟩⟩
      · exact ⟨∅, zfNat_mem_iff.mpr zero_lt_two, .inr ⟨rfl, h⟩⟩)
  have hT1 : ∀ {β : ZFSet.{u}}, β ∈ aleph1In V →
      (ZFSet.pair β (zfNat 1) ∈ T ↔ apply T β = zfNat 1) := fun hβ ↦
    ⟨apply_eq_of_mem hTf_fn, fun h ↦ h ▸ pair_apply_mem hTf_fn ((dom_eq_of_isFunc hTf).symm ▸ hβ)⟩
  let Gen : ZFSet.{u} :=
    ZFSet.sep (fun A ↦ A ∈ F₀ ∨ ∃ β ∈ aleph1In V, ZFSet.pair β (zfNat 1) ∈ T ∧ A = apply e β) R
  have hGen_m : Gen ∈ V := by
    have _ := hF₀m; have _ := h1m; have _ := h1'm; have _ := hTm; have _ := hem
    exact sep_mem_of_definable (by zfdef [def_app, app_mem]) hRm
  have hGen_sub : ∀ A ∈ Gen.toSet, A ∈ positives V X l ∧ A ⊆ B := fun A hA ↦
    mem_restrictBelow.mp (ZFSet.mem_sep.mp hA).1
  have hres_eq : ∀ {α β : ZFSet.{u}}, β ∈ α →
      (ZFSet.pair β (zfNat 1) ∈ restrict T α ↔ ZFSet.pair β (zfNat 1) ∈ T) := fun hβα ↦
    ⟨fun h ↦ (mem_restrict.mp h).1, fun h ↦ pair_mem_restrict.mpr ⟨h, hβα⟩⟩
  have hGen_fip : ∀ s : Finset ZFSet.{u}, (∀ A ∈ s, A ∈ Gen.toSet) →
      Positive V X l (finsetInterBelow B s) := by
    classical
    intro s hs
    by_cases hex : ∃ A ∈ s, A ∉ F₀
    · have hidx_mem : ∀ A ∈ s, A ∉ F₀ →
          ∃ β ∈ aleph1In V, ZFSet.pair β (zfNat 1) ∈ T ∧ A = apply e β := fun A hA hn ↦
        (ZFSet.mem_sep.mp (hs A hA)).2.resolve_left hn
      have hne_set : (s.filter (· ∉ F₀)).Nonempty :=
        let ⟨A, hA, hn⟩ := hex; ⟨A, Finset.mem_filter.mpr ⟨hA, hn⟩⟩
      let pick (A : ZFSet.{u}) : ZFSet.{u} :=
        if h : A ∈ s ∧ A ∉ F₀ then (hidx_mem A h.1 h.2).choose else ∅
      let S_ord := (s.filter (· ∉ F₀)).image pick
      obtain ⟨α, hαS, hαmax⟩ : ∃ α ∈ S_ord, ∀ β ∈ S_ord, β ⊆ α := by
        have hord_S : ∀ γ ∈ S_ord, ZFSet.IsOrdinal γ := by
          intro γ hγ
          obtain ⟨A, hAf, rfl⟩ := Finset.mem_image.mp hγ
          obtain ⟨hAs, hAn⟩ := Finset.mem_filter.mp hAf
          have hmem := (hidx_mem A hAs hAn).choose_spec.1
          change ZFSet.IsOrdinal (pick A)
          simp only [pick]
          rw [dite_eq_left ⟨hAs, hAn⟩]
          exact isOrdinal_aleph1In.mem hmem
        have hfin : ∀ (t : Finset ZFSet.{u}), t.Nonempty →
            (∀ γ ∈ t, ZFSet.IsOrdinal γ) → ∃ α ∈ t, ∀ β ∈ t, β ⊆ α := by
          intro t
          induction t using Finset.induction_on with
          | empty => intro h; exact (Finset.not_nonempty_empty h).elim
          | @insert a t _ ih =>
            intro _ ho
            by_cases ht : t.Nonempty
            · obtain ⟨b, hb, hbm⟩ := ih ht fun γ hγ ↦ ho γ (Finset.mem_insert_of_mem hγ)
              rcases ZFSet.IsOrdinal.mem_or_subset (ho a (Finset.mem_insert_self a t))
                  (ho b (Finset.mem_insert_of_mem hb)) with hab | hba
              · exact ⟨b, Finset.mem_insert_of_mem hb, fun γ hγ ↦
                  (Finset.mem_insert.mp hγ).elim
                    (fun h ↦ h ▸ (ho b (Finset.mem_insert_of_mem hb)).isTransitive a hab)
                    (hbm γ)⟩
              · exact ⟨a, Finset.mem_insert_self a t, fun γ hγ ↦
                  (Finset.mem_insert.mp hγ).elim (fun h ↦ h ▸ fun _ hx ↦ hx)
                    (fun hγ' x hx ↦ hba (hbm γ hγ' hx))⟩
            · rw [Finset.not_nonempty_iff_eq_empty.mp ht]
              exact ⟨a, Finset.mem_insert_self a ∅, fun γ hγ ↦
                by rw [Finset.mem_singleton.mp hγ]⟩
        exact hfin S_ord (hne_set.image pick) hord_S
      obtain ⟨A_m, hAmf, rfl⟩ := Finset.mem_image.mp hαS
      obtain ⟨hAms, hAmn⟩ := Finset.mem_filter.mp hAmf
      have hα_spec := (hidx_mem A_m hAms hAmn).choose_spec
      have hα_eq : pick A_m = (hidx_mem A_m hAms hAmn).choose := by simp [pick, hAms, hAmn]
      have hα_mem : pick A_m ∈ aleph1In V := hα_eq ▸ hα_spec.1
      have hα_T1 : apply T (pick A_m) = zfNat 1 := (hT1 hα_mem).mp (hα_eq ▸ hα_spec.2.1)
      have hQα : Q (pick A_m) (restrict T (pick A_m)) := by
        rcases hkey (pick A_m) hα_mem with ⟨_, hq⟩ | ⟨h0, _⟩
        · exact hq
        · exfalso; rw [hα_T1] at h0
          exact one_ne_zero (zfNat_injective (h0 : zfNat 1 = zfNat 0))
      obtain ⟨Ψ, _, hΨsub, hΨB, hΨinter, hΨup, hΨF0, hΨα, hΨlt⟩ := hQα
      have hΨfil : BorelFilter V X l B Ψ :=
        ⟨hΨsub, hΨB, hΨinter, fun A₁ h₁ A₂ h₂p h₂B h12 ↦
          hΨup A₁ h₁ A₂ (mem_restrictBelow.mpr ⟨h₂p, h₂B⟩) h12⟩
      have hsin : ∀ A ∈ s, A ∈ Ψ := by
        intro A hA
        by_cases hAF0 : A ∈ F₀
        · exact hΨF0 hAF0
        · have hβS : pick A ∈ S_ord :=
            Finset.mem_image.mpr ⟨A, Finset.mem_filter.mpr ⟨hA, hAF0⟩, rfl⟩
          have hβ_spec := (hidx_mem A hA hAF0).choose_spec
          have hβ_eq : pick A = (hidx_mem A hA hAF0).choose := by simp [pick, hA, hAF0]
          have hβ_sub : pick A ⊆ pick A_m := hαmax (pick A) hβS
          have hβ_ord : ZFSet.IsOrdinal (pick A) := isOrdinal_aleph1In.mem (hβ_eq ▸ hβ_spec.1)
          have hα_ord : ZFSet.IsOrdinal (pick A_m) := isOrdinal_aleph1In.mem hα_mem
          rw [show A = apply e (pick A) from hβ_eq ▸ hβ_spec.2.2]
          rcases ZFSet.IsOrdinal.mem_or_subset hβ_ord hα_ord with hlt | hge
          · exact hΨlt (pick A) hlt ((hres_eq hlt).mpr (hβ_eq ▸ hβ_spec.2.1))
          · have heq : pick A = pick A_m := ZFSet.ext fun x ↦ ⟨fun h ↦ hβ_sub h, fun h ↦ hge h⟩
            rw [heq]; exact hΨα
      exact (mem_positives.mp (hΨfil.sub _ (finsetInterBelow_mem_filter hΨfil s hsin)).1).2
    · push Not at hex
      exact (mem_positives.mp (hF₀.sub _ (finsetInterBelow_mem_filter hF₀ s hex)).1).2
  let F := filterOfFIP V X l B Gen.toSet
  have hF_fil : BorelFilter V X l B F := filterOfFIP_isBorelFilter hx hl hB hGen_fip
  have hF_m : F ∈ V := filterOfFIP_mem hx hl hB hGen_m
  have hF0_sub : F₀ ⊆ F := fun A hA ↦
    subset_filterOfFIP hGen_sub (ZFSet.mem_sep.mpr ⟨mem_restrictBelow.mpr (hF₀.sub A hA), .inl hA⟩)
  have hGen_in_F : ∀ A ∈ Gen.toSet, A ∈ F := fun A hA ↦ subset_filterOfFIP hGen_sub hA
  have hcant_extend : ∀ {A : ZFSet.{u}}, A ∈ positives V X l → A ⊆ B → A ∉ F →
      ∃ D ∈ F, ¬ Positive V X l (D ∩ A) := by
    intro A hAp hAB hnotA
    have hAR : A ∈ R := mem_restrictBelow.mpr ⟨hAp, hAB⟩
    obtain ⟨α, hα, hαA⟩ := honto A hAR
    have hnotQ : ¬ Q α (restrict T α) := by
      rcases hkey α hα with ⟨h1, _⟩ | ⟨_, hnq⟩
      · exact (hnotA (hαA ▸ hGen_in_F (apply e α)
          (ZFSet.mem_sep.mpr ⟨hαA.symm ▸ hAR, .inr ⟨α, hα, (hT1 hα).mpr h1, rfl⟩⟩))).elim
      · exact hnq
    by_contra halla; push Not at halla
    have hD_fip := has_fip_union_mem
      (fun s hs ↦ (mem_positives.mp (hF_fil.sub _ (finsetInterBelow_mem_filter hF_fil s hs)).1).2)
      (fun s hs ↦ halla _ (finsetInterBelow_mem_filter hF_fil s hs))
    let Ψ := filterOfFIP V X l B (insert A F.toSet)
    have hΨ_fil : BorelFilter V X l B Ψ := filterOfFIP_isBorelFilter hx hl hB hD_fip
    have hΨ_eq : Ψ = filterOfFIP V X l B (insert A F).toSet := by
      have hs : insert A F.toSet = (insert A F).toSet := by
        ext z; exact ZFSet.mem_insert_iff.symm
      change filterOfFIP V X l B (insert A F.toSet) = _; rw [hs]
    have hΨ_m : Ψ ∈ V := by
      rw [hΨ_eq]
      exact filterOfFIP_mem hx hl hB (insert_mem (TransitiveModel.trans hRm hAR) hF_m)
    have hsub_AF : ∀ C ∈ insert A F.toSet, C ∈ positives V X l ∧ C ⊆ B := fun C hC ↦
      hC.elim (fun h ↦ h ▸ ⟨hAp, hAB⟩) (hF_fil.sub C)
    exact hnotQ ⟨Ψ, (mem_powersetIn hRm).mpr
        ⟨hΨ_m, fun C hC ↦ mem_restrictBelow.mpr (hΨ_fil.sub C hC)⟩,
      hΨ_fil.sub, hΨ_fil.top_mem, hΨ_fil.inter_mem,
      fun A₁ h₁ A₂ h₂ h12 ↦ hΨ_fil.upward A₁ h₁ A₂
        (mem_restrictBelow.mp h₂).1 (mem_restrictBelow.mp h₂).2 h12,
      fun C hC ↦ subset_filterOfFIP hsub_AF (.inr (hF0_sub hC)),
      hαA.symm ▸ subset_filterOfFIP hsub_AF (.inl rfl),
      fun β hβα hβT ↦ subset_filterOfFIP hsub_AF (.inr (hGen_in_F (apply e β)
        (ZFSet.mem_sep.mpr ⟨apply_mem_codomain hef (isOrdinal_aleph1In.isTransitive α hα hβα),
          .inr ⟨β, isOrdinal_aleph1In.isTransitive α hα hβα, (hres_eq hβα).mp hβT, rfl⟩⟩)))⟩
  refine ⟨F, hF_m, hF0_sub, hF_fil, fun A hAp hAB ↦ ?_⟩
  by_contra hneither; push Not at hneither
  obtain ⟨hnotA, hnotC⟩ := hneither
  obtain ⟨D, hDF, hDnp⟩ := hcant_extend hAp hAB hnotA
  have hAR : A ∈ R := mem_restrictBelow.mpr ⟨hAp, hAB⟩
  have hDb := (mem_positives.mp (hF_fil.sub D hDF).1).1
  have hDB := (hF_fil.sub D hDF).2
  have hBA_b := borel_diff_mem (hx := hx) (hl := hl) (hB := hB) (mem_positives.mp hAp).1
  have hD_eq : D ⊆ (D ∩ A) ∪ (D ∩ (B \ A)) := fun z hz ↦ by
    by_cases hza : z ∈ A
    · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_inter.mpr ⟨hz, hza⟩))
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_inter.mpr ⟨hz, ZFSet.mem_sdiff.mpr ⟨hDB hz, hza⟩⟩))
  have hDBA_p : Positive V X l (D ∩ (B \ A)) := by
    rcases positive_union_imp hx hl
        (inter_mem (TransitiveModel.trans hRm (mem_restrictBelow.mpr (hF_fil.sub D hDF)))
          (TransitiveModel.trans hRm hAR))
        (inter_mem (TransitiveModel.trans hRm (mem_restrictBelow.mpr (hF_fil.sub D hDF)))
          (sdiff_mem hBm (TransitiveModel.trans hRm hAR)))
        (fun _ hz ↦ borel_sub hx hl hDb (ZFSet.mem_inter.mp hz).1)
        (fun _ hz ↦ borel_sub hx hl hDb (ZFSet.mem_inter.mp hz).1)
        (positive_mono (mem_positives.mp (hF_fil.sub D hDF).1).2 hD_eq) with h | h
    · exact (hDnp h).elim
    · exact h
  have hBA_pos : B \ A ∈ positives V X l :=
    mem_positives.mpr ⟨hBA_b, positive_mono hDBA_p fun _ hz ↦ (ZFSet.mem_inter.mp hz).2⟩
  obtain ⟨D', hD'F, hD'np⟩ := hcant_extend hBA_pos (fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1) hnotC
  let D₂ := D ∩ D'
  have hD₂F : D₂ ∈ F := hF_fil.inter_mem D hDF D' hD'F
  have hD₂p : Positive V X l D₂ := (mem_positives.mp (hF_fil.sub D₂ hD₂F).1).2
  have hD₂B := (hF_fil.sub D₂ hD₂F).2
  have hD₂_eq : D₂ ⊆ (D ∩ A) ∪ (D' ∩ (B \ A)) := fun z hz ↦ by
    obtain ⟨hzD, hzD'⟩ := ZFSet.mem_inter.mp hz
    by_cases hza : z ∈ A
    · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_inter.mpr ⟨hzD, hza⟩))
    · exact ZFSet.mem_union.mpr
        (.inr (ZFSet.mem_inter.mpr ⟨hzD', ZFSet.mem_sdiff.mpr ⟨hD₂B hz, hza⟩⟩))
  rcases positive_union_imp hx hl
      (inter_mem (TransitiveModel.trans hRm (mem_restrictBelow.mpr (hF_fil.sub D hDF)))
        (TransitiveModel.trans hRm hAR))
      (inter_mem (TransitiveModel.trans hRm (mem_restrictBelow.mpr (hF_fil.sub D' hD'F)))
        (sdiff_mem hBm (TransitiveModel.trans hRm hAR)))
      (fun _ hz ↦ borel_sub hx hl hDb (ZFSet.mem_inter.mp hz).1)
      (fun _ hz ↦ borel_sub hx hl (mem_positives.mp (hF_fil.sub D' hD'F).1).1
        (ZFSet.mem_inter.mp hz).1)
      (positive_mono hD₂p hD₂_eq) with h | h
  · exact hDnp h
  · exact hD'np h

/-! ### 3. Concrete `borel_mono` and `borel_compat_meet` on `PairStageData` -/

variable {s : WideSource.{u}} {c : Construction s.ground.carrier} {δ : ZFSet.{u}}

/-- Helper: `apply (S.emb n k).fn (pair a u) = pair (apply (padRightEmbedLift n k).fn a) u`. -/
private theorem apply_emb_pair_bc (S : PairStageData s c δ) (n k : ℕ)
    {a u : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ) :
    apply (S.emb n k).fn (ZFSet.pair a u) =
      ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) u :=
  PairIter.apply_padGraph (S.iters n) (S.iters (n + k)) (padRightEmbedLift s c n k) ha hu

set_option linter.longDeclaration false in
/-- Concrete forward monotonicity of `BorelTable` comparison rows along `S.emb n k`. -/
theorem PairStageData.borel_mono (S : PairStageData s c δ) (X_v l B_c : ZFSet.{u})
    (T_tab : ℕ → ZFSet.{u})
    (tbl : ∀ n, BorelTable (normPoset (S.iters n).poset) X_v l B_c (T_tab n))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + k)).poset G) (apply (T_tab (n + k)) e) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G)) (apply (T_tab n) e))
    (n k : ℕ) :
    ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (T_tab n) true →
      ZFSet.pair (normElem (S.iters (n + k)).poset.one
          (ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) u)) (ZFSet.pair e e') ∈
        row s.middle.carrier (normPoset (S.iters (n + k)).poset).P
          (normPoset (S.iters (n + k)).poset).le (T_tab (n + k)) true := by
  intro a ha u hu e he e' he' hr
  have hp : ZFSet.pair a u ∈ (S.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
  have hpa := apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha
  have hpp : ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) u ∈ (S.iters (n + k)).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨hpa, hu⟩
  have hnp := mem_normDom.mpr ⟨ZFSet.pair a u, hp, rfl⟩
  have hnpp := mem_normDom.mpr ⟨_, hpp, rfl⟩
  refine ((tbl (n + k)).row_iff hnpp he he').mpr fun G' hG' hmem ↦ ?_
  let G := unnormFilter (S.iters (n + k)).poset G'
  have hG : IsGeneric (S.iters (n + k)).poset G := unnormFilter_generic hG'
  have hG'_eq : normFilter (S.iters (n + k)).poset G = G' := normFilter_unnormFilter hG'
  have hemb_in : apply (S.emb n k).fn (ZFSet.pair a u) ∈ G := by
    rw [apply_emb_pair_bc S n k ha hu]; exact ⟨hpp, hmem⟩
  have hG₀ := (S.emb n k).preimage_isGeneric hG
  have hG₀' := normFilter_generic hG₀
  have hsub := ((tbl n).row_iff hnp he he').mp hr _ hG₀' ⟨ZFSet.pair a u, ⟨hp, hemb_in⟩, rfl⟩
  rw [← hG'_eq, hval n k G hG e he, hval n k G hG e' he']
  exact hsub

set_option linter.longDeclaration false in
/-- Concrete inter-guide compatibility absoluteness for `BorelTable`:
if two positive Borel subsets `A₁, A₂` in `M[G_n]` share a positive Borel
subset `A_w` in `M[G_{n+k}]`, then `A₁ ∩ A₂` is positive in `M[G_n]`
(by downward absoluteness of positivity!) and hence tagged by some
`e₃ ∈ entries` in `M[G_n]`. -/
theorem PairStageData.borel_compat_meet (S : PairStageData s c δ) (X_v l B_c : ZFSet.{u})
    (T_tab : ℕ → ZFSet.{u})
    (tbl : ∀ n, BorelTable (normPoset (S.iters n).poset) X_v l B_c (T_tab n))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + k)).poset G) (apply (T_tab (n + k)) e) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G)) (apply (T_tab n) e))
    (hW₀W₁ : ∀ n k, ∀ G, ∀ hG : IsGeneric (S.iters (n + k)).poset G,
      (s.middle.extend (normPoset (S.iters n).poset)
        (normFilter_generic ((S.emb n k).preimage_isGeneric hG))).carrier ⊆
      (s.middle.extend (normPoset (S.iters (n + k)).poset) (normFilter_generic hG)).carrier)
    (n k : ℕ) :
    ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
      ∀ e₁ ∈ entries s.middle.carrier true, ∀ e₂ ∈ entries s.middle.carrier true,
      ∀ c₁ ∈ (extraZeroLift s c (n + k)).P, ∀ w₁ ∈ s.base.pool δ, ∀ e_w,
        (S.iters (n + k)).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) u) →
        (S.iters (n + k)).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n k).fn b) v) →
        ZFSet.pair (normElem (S.iters (n + k)).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e_w e₁) ∈
          row s.middle.carrier (normPoset (S.iters (n + k)).poset).P
            (normPoset (S.iters (n + k)).poset).le (T_tab (n + k)) true →
        ZFSet.pair (normElem (S.iters (n + k)).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e_w e₂) ∈
          row s.middle.carrier (normPoset (S.iters (n + k)).poset).P
            (normPoset (S.iters (n + k)).poset).le (T_tab (n + k)) true →
        ∃ c₀ ∈ (extraZeroLift s c n).P, ∃ w₀ ∈ s.base.pool δ,
          ∃ e₃ ∈ entries s.middle.carrier true,
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a u) ∧
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair b v) ∧
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀))
            (ZFSet.pair e₃ e₁) ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le (T_tab n) true ∧
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀))
            (ZFSet.pair e₃ e₂) ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le (T_tab n) true := by
  intro a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ e_w hle1 hle2 hr1 hr2
  have hp_a : ZFSet.pair a u ∈ (S.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
  have hp_b : ZFSet.pair b v ∈ (S.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨hb, hv⟩
  have hp_c : ZFSet.pair c₁ w₁ ∈ (S.iters (n + k)).poset.P := ZFSet.pair_mem_prod.mpr ⟨hc₁, hw₁⟩
  have hew : e_w ∈ entries s.middle.carrier true :=
    (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hr1)).2).1
  obtain ⟨G₁, hG₁, hc₁G⟩ := exists_generic s.middle (S.iters (n + k)).poset hp_c
  let G₁' := normFilter (S.iters (n + k)).poset G₁
  have hG₁' := normFilter_generic hG₁
  let G₀ := (S.emb n k).preimage G₁
  have hG₀ : IsGeneric (S.iters n).poset G₀ := (S.emb n k).preimage_isGeneric hG₁
  let G₀' := normFilter (S.iters n).poset G₀
  have hG₀' := normFilter_generic hG₀
  have ha_G₀ : ZFSet.pair a u ∈ G₀ := ⟨hp_a, by
    rw [apply_emb_pair_bc S n k ha hu]; exact hG₁.upward hc₁G hle1.mem_right hle1⟩
  have hb_G₀ : ZFSet.pair b v ∈ G₀ := ⟨hp_b, by
    rw [apply_emb_pair_bc S n k hb hv]; exact hG₁.upward hc₁G hle2.mem_right hle2⟩
  have hnc := mem_normDom.mpr ⟨ZFSet.pair c₁ w₁, hp_c, rfl⟩
  have hsub₁ := ((tbl (n + k)).row_iff hnc hew he₁).mp hr1 _ hG₁' ⟨_, hc₁G, rfl⟩
  have hsub₂ := ((tbl (n + k)).row_iff hnc hew he₂).mp hr2 _ hG₁' ⟨_, hc₁G, rfl⟩
  have hA₁_m := mem_restrictBelow.mp ((tbl n).cond G₀' hG₀' he₁)
  have hA₂_m := mem_restrictBelow.mp ((tbl n).cond G₀' hG₀' he₂)
  have hAw_m := mem_restrictBelow.mp ((tbl (n + k)).cond G₁' hG₁' hew)
  let W₀ := (s.middle.extend (normPoset (S.iters n).poset) hG₀').carrier
  let W₁ := (s.middle.extend (normPoset (S.iters (n + k)).poset) hG₁').carrier
  have hx₀ : X_v ∈ W₀ := subset_genericExtension _ hG₀'.one_mem (tbl n).cone.hx
  have hl₀ : l ∈ W₀ :=
    subset_genericExtension _ hG₀'.one_mem (TransitiveModel.trans omega_mem (tbl n).cone.hl)
  have hInter_b : val G₀' (apply (T_tab n) e₁) ∩ val G₀' (apply (T_tab n) e₂) ∈ borel W₀ X_v l :=
    borel_inter hx₀ hl₀ (mem_positives.mp hA₁_m.1).1 (mem_positives.mp hA₂_m.1).1
  have hInter_p : Positive W₀ X_v l
      (val G₀' (apply (T_tab n) e₁) ∩ val G₀' (apply (T_tab n) e₂)) := by
    intro D hDm hDX hDc
    have hD_W₁ := hW₀W₁ n k G₁ hG₁ hDm
    have hDc_W₁ : IsCountableIn W₁ D := by
      obtain ⟨g, hgm, hgi⟩ := hDc; exact ⟨g, hW₀W₁ n k G₁ hG₁ hgm, hgi⟩
    obtain ⟨z, _, hzd, hza, hzw⟩ := (mem_positives.mp hAw_m.1).2 D hD_W₁ hDX hDc_W₁
    have hz1 : z ∈ val G₀' (apply (T_tab n) e₁) := by
      rw [← hval n k G₁ hG₁ e₁ he₁]; exact hsub₁ hzw
    have hz2 : z ∈ val G₀' (apply (T_tab n) e₂) := by
      rw [← hval n k G₁ hG₁ e₂ he₂]; exact hsub₂ hzw
    have hzt₀ : z ∈ tuples W₀ X_v l := borel_sub hx₀ hl₀ (mem_positives.mp hA₁_m.1).1 hz1
    exact ⟨z, hzt₀, hzd, hza, ZFSet.mem_inter.mpr ⟨hz1, hz2⟩⟩
  have hInter_P : val G₀' (apply (T_tab n) e₁) ∩ val G₀' (apply (T_tab n) e₂) ∈
      ((tbl n).cone.poset hG₀').P :=
    mem_restrictBelow.mpr ⟨mem_positives.mpr ⟨hInter_b, hInter_p⟩,
      fun _ hz ↦ hA₁_m.2 (ZFSet.mem_inter.mp hz).1⟩
  obtain ⟨e₃, he₃, he₃_eq⟩ := (tbl n).entry G₀' hG₀' _ hInter_P
  obtain ⟨x₁, hx₁G, hxr₁⟩ := ((tbl n).row_truth hG₀' he₃ he₁).mp
    (by rw [he₃_eq]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).1)
  obtain ⟨x₂, hx₂G, hxr₂⟩ := ((tbl n).row_truth hG₀' he₃ he₂).mp
    (by rw [he₃_eq]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).2)
  obtain ⟨p₁, hp₁, rfl⟩ := hx₁G
  obtain ⟨p₂, hp₂, rfl⟩ := hx₂G
  obtain ⟨q₁, hq₁G, hq₁a, hq₁b⟩ := hG₀.directed ha_G₀ hb_G₀
  obtain ⟨q₂, hq₂G, hq₂1, hq₂2⟩ := hG₀.directed hp₁ hp₂
  obtain ⟨q₀, hq₀G, hq₀a, hq₀b⟩ := hG₀.directed hq₁G hq₂G
  obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp (hG₀.subset hq₀G)
  have hq₀_norm := mem_normDom.mpr ⟨ZFSet.pair c₀ w₀, hG₀.subset hq₀G, rfl⟩
  have hmono_row : ∀ {p e_a e_b}, p ∈ (S.iters n).poset.P →
      (S.iters n).poset.Le (ZFSet.pair c₀ w₀) p →
      e_a ∈ entries s.middle.carrier true → e_b ∈ entries s.middle.carrier true →
      ZFSet.pair (normElem (S.iters n).poset.one p) (ZFSet.pair e_a e_b) ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (T_tab n) true →
      ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀)) (ZFSet.pair e_a e_b) ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (T_tab n) true := by
    intro p e_a e_b hp hle hea heb hrow
    have hnp := mem_normDom.mpr ⟨p, hp, rfl⟩
    refine ((tbl n).row_iff hq₀_norm hea heb).mpr fun G' hG' hm ↦
      ((tbl n).row_iff hnp hea heb).mp hrow G' hG'
        (hG'.upward hm hnp ((normPoset_le (hG₀.subset hq₀G) hp).mpr hle))
  exact ⟨c₀, hc₀, w₀, hw₀, e₃, he₃,
    hq₀a.trans hq₁a, hq₀a.trans hq₁b,
    hmono_row (hG₀.subset hp₁) (hq₀b.trans hq₂1) he₃ he₁ hxr₁,
    hmono_row (hG₀.subset hp₂) (hq₀b.trans hq₂2) he₃ he₂ hxr₂⟩

end TopologyByExample.Forcing.CaptureWideModels
