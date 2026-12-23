/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreePane

/-!
# Ordinal induction, `dom`/`ran` definability, and downward `space` reflection

Helper lemmas for `cut_fits_and_binPairs` and `quotient_extension_eq`:
- `ord_ind`: transfinite induction on `ZFSet.IsOrdinal`.
- `ext_in`: extensionality for sets inside a transitive model `V`.
- `definable2_dom`, `definable2_ran`, `definable1_isOrdinal`: definability helpers.
- `hasInjectionIn_cardIn_rev`: converse of `hasInjectionIn_cardIn` via ordinal collapse.
- `mem_space_of_larger_space`: downward absoluteness of `space · θ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureStages

/-- Ordinal induction principle for `ZFSet.IsOrdinal`. -/
theorem ord_ind {P : ZFSet.{u} → Prop}
    (ih : ∀ α, α.IsOrdinal → (∀ β ∈ α, P β) → P α) :
    ∀ α, α.IsOrdinal → P α := fun α hαO ↦ by
  let S : Set Ordinal.{u} := { o | ¬ P o.toZFSet }
  by_contra hnot
  have hne : S.Nonempty := ⟨α.rank, by simpa [S, hαO.toZFSet_rank_eq] using hnot⟩
  let o := WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hne
  have ho_mem : o ∈ S := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hne
  refine ho_mem (ih o.toZFSet (ZFSet.isOrdinal_toZFSet o) fun β hβ ↦ ?_)
  obtain ⟨b, hb, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hβ
  by_contra hn
  exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S hn hb

/-- Extensionality for sets belonging to a transitive model `V`. -/
theorem ext_in {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (ha : a ∈ V) (hb : b ∈ V) (h : ∀ x ∈ V, x ∈ a ↔ x ∈ b) : a = b :=
  ZFSet.ext fun x ↦ by
    by_cases hx : x ∈ V
    · exact h x hx
    · exact ⟨fun h' ↦ (hx (TransitiveModel.trans (M := V) ha h')).elim,
        fun h' ↦ (hx (TransitiveModel.trans (M := V) hb h')).elim⟩

/-- `d = dom a` is definable in any transitive model `V`. -/
theorem definable2_dom {V : Set ZFSet.{u}} [TransitiveModel V] :
    Definable2 V fun a d ↦ d = dom a := by
  have hd : Definable2 V fun a d ↦ ∀ b ∈ V, b ∈ d ↔ ∃ q ∈ V, ZFSet.pair b q ∈ a := by zfdef
  refine hd.of_iff fun ρ hρ ↦ ⟨fun h ↦ ext_in (hρ 1) (dom_mem (hρ 0)) fun b hb ↦ by
      rw [h b hb, mem_dom]
      exact ⟨fun ⟨q, _, hq⟩ ↦ ⟨q, hq⟩, fun ⟨q, hq⟩ ↦ ⟨q, TransitiveModel.trans (M := V)
        (TransitiveModel.trans (M := V) (TransitiveModel.trans (M := V) (hρ 0) hq)
          (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl)), hq⟩⟩,
    fun he b _ ↦ by
      rw [he, mem_dom]
      exact ⟨fun ⟨q, hq⟩ ↦ ⟨q, TransitiveModel.trans (M := V)
        (TransitiveModel.trans (M := V) (TransitiveModel.trans (M := V) (hρ 0) hq)
          (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl)), hq⟩,
        fun ⟨q, _, hq⟩ ↦ ⟨q, hq⟩⟩⟩

/-- `r = ran f` is definable in any transitive model `V`. -/
theorem definable2_ran {V : Set ZFSet.{u}} [TransitiveModel V] :
    Definable2 V fun f r ↦ r = ran f := by
  have hd : Definable2 V fun f r ↦ ∀ z ∈ V, z ∈ r ↔ ∃ b ∈ V, ZFSet.pair b z ∈ f := by zfdef
  refine hd.of_iff fun ρ hρ ↦ ⟨fun h ↦ ext_in (hρ 1) (ran_mem (hρ 0)) fun z hz ↦ by
      rw [h z hz, mem_ran]
      exact ⟨fun ⟨b, _, hb⟩ ↦ ⟨b, hb⟩, fun ⟨b, hb⟩ ↦ ⟨b, TransitiveModel.trans (M := V)
        (TransitiveModel.trans (M := V) (TransitiveModel.trans (M := V) (hρ 0) hb)
          (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl), hb⟩⟩,
    fun he z _ ↦ by
      rw [he, mem_ran]
      exact ⟨fun ⟨b, hb⟩ ↦ ⟨b, TransitiveModel.trans (M := V)
        (TransitiveModel.trans (M := V) (TransitiveModel.trans (M := V) (hρ 0) hb)
          (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl), hb⟩,
        fun ⟨b, _, hb⟩ ↦ ⟨b, hb⟩⟩⟩

/-- `α.IsOrdinal` is definable in any transitive model `V`. -/
theorem definable1_isOrdinal {V : Set ZFSet.{u}} [TransitiveModel V] :
    Definable1 V ZFSet.IsOrdinal := by
  have hd : Definable1 V fun α ↦
      (∀ x ∈ α, ∀ y ∈ x, y ∈ α) ∧ ∀ x ∈ α, ∀ y ∈ x, ∀ z ∈ y, z ∈ x := by zfdef
  exact hd.of_iff fun ρ _ ↦ ZFSet.isOrdinal_iff_forall_mem_isTransitive.symm

/-- Converse direction for `cardIn`: any set `x ∈ V` admits an injection `cardIn V x ↪ x` in `V`
by collapsing the range of `hasInjectionIn_cardIn` onto an ordinal via `wfRec`. -/
theorem hasInjectionIn_cardIn_rev {V : Set ZFSet.{u}} [TransitiveModel V]
    {x : ZFSet.{u}} (hxV : x ∈ V) :
    HasInjectionIn V (cardIn V x) x := by
  let c := cardIn V x
  have hcV : c ∈ V := cardIn_mem hxV
  have hcO : c.IsOrdinal := isOrdinal_cardIn hxV
  obtain ⟨ι, hιV, hιf, hιinj⟩ := hasInjectionIn_cardIn hxV
  let R := ran ι
  have hRV : R ∈ V := ran_mem hιV
  have hRsub : R ⊆ c := fun b hb ↦ by
    obtain ⟨a, ha⟩ := mem_ran.mp hb
    obtain ⟨_, _, b', hb', he⟩ := ZFSet.mem_prod.mp (hιf.1 ha)
    exact (ZFSet.pair_inj.mp he).2 ▸ hb'
  let step (β prev : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun y ↦ ∃ ξ ∈ R ∩ β, ZFSet.pair ξ y ∈ prev) (ran prev)
  have hstepM : ∀ β ∈ V, ∀ prev ∈ V, step β prev ∈ V := fun β hβ prev hp ↦ by
    have _ := hRV; have _ := hβ; have _ := hp
    have hd : Definable1 V fun y ↦ ∃ ξ ∈ R, ξ ∈ β ∧ ZFSet.pair ξ y ∈ prev := by zfdef
    have hEq : step β prev = ZFSet.sep (fun y ↦ ∃ ξ ∈ R, ξ ∈ β ∧ ZFSet.pair ξ y ∈ prev)
        (ran prev) := ZFSet.ext fun y ↦ by
      simp only [step, ZFSet.mem_sep, ZFSet.mem_inter, and_assoc]
    rw [hEq]; exact sep_mem_of_definable hd (ran_mem hp)
  have hstepD : Definable3 V fun β prev y ↦ y = step β prev := by
    have _ := hRV; have hr := definable2_ran (V := V)
    have hd : Definable3 V fun β prev y ↦ ∃ r ∈ V, r = ran prev ∧
        ∀ z ∈ V, z ∈ y ↔ z ∈ r ∧ ∃ ξ ∈ R, ξ ∈ β ∧ ZFSet.pair ξ z ∈ prev := by zfdef [hr]
    refine hd.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, rfl, h⟩ ↦ ext_in (hρ 2)
      (hstepM (ρ 0) (hρ 0) (ρ 1) (hρ 1)) fun z hz ↦ by
        rw [h z hz]; simp only [step, ZFSet.mem_sep, ZFSet.mem_inter, and_assoc],
      fun h ↦ ⟨ran (ρ 1), ran_mem (hρ 1), rfl, fun z _ ↦ by
        rw [h]; simp only [step, ZFSet.mem_sep, ZFSet.mem_inter, and_assoc]⟩⟩
  let g := wfRecGraph step c
  have hgV : g ∈ V := wfRecGraph_mem hstepM hstepD hcV
  have hgf : c.IsFunc (ran g) g := by
    refine ⟨fun z hz ↦ ?_, fun β hβ ↦ ?_⟩
    · obtain ⟨a, ha, he⟩ := mem_wfRecGraph.mp hz
      exact he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, he ▸ hz⟩⟩
    · refine ⟨wfRec step β, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩, fun y hy ↦ ?_⟩
      obtain ⟨_, _, he⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl
  have hg_eq {β : ZFSet.{u}} (hβ : β ∈ c) :
      wfRec step β = ZFSet.sep (fun y ↦ ∃ ξ ∈ R ∩ β, y = wfRec step ξ) (ran g) := by
    rw [wfRec_eq]
    ext y; simp only [step, ZFSet.mem_sep, mem_ran, mem_wfRecGraph]; constructor
    · rintro ⟨⟨_, _, _, _⟩, ξ, hξ, _, _, he'⟩
      have hξc : ξ ∈ c := hcO.isTransitive _ hβ (ZFSet.mem_inter.mp hξ).2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨⟨ξ, mem_wfRecGraph.mpr ⟨ξ, hξc, rfl⟩⟩, ξ, hξ, rfl⟩
    · rintro ⟨_, ξ, hξ, rfl⟩
      have hξβ : ξ ∈ β := (ZFSet.mem_inter.mp hξ).2
      exact ⟨⟨ξ, ξ, hξβ, rfl⟩, ξ, hξ, ξ, hξβ, rfl⟩
  have hg_ord : ∀ β, β.IsOrdinal → β ∈ c → (wfRec step β).IsOrdinal ∧
      ∀ ξ ∈ R ∩ β, wfRec step ξ ∈ wfRec step β :=
    ord_ind fun α hαO ih hαc ↦ by
      have hmem_iff : ∀ y, y ∈ wfRec step α ↔ ∃ ξ ∈ R ∩ α, y = wfRec step ξ := fun y ↦ by
        rw [hg_eq hαc, ZFSet.mem_sep]; constructor
        · exact fun h ↦ h.2
        · rintro ⟨ξ, hξ, rfl⟩
          exact ⟨mem_ran.mpr ⟨ξ, mem_wfRecGraph.mpr
            ⟨ξ, hcO.isTransitive _ hαc (ZFSet.mem_inter.mp hξ).2, rfl⟩⟩, ξ, hξ, rfl⟩
      refine ⟨ZFSet.isOrdinal_iff_forall_mem_isTransitive.mpr ⟨fun y hy z hz ↦ ?_, fun y hy ↦ ?_⟩,
        fun ξ hξ ↦ (hmem_iff _).mpr ⟨ξ, hξ, rfl⟩⟩
      · obtain ⟨ξ, hξ, rfl⟩ := (hmem_iff y).mp hy
        have hξα : ξ ∈ α := (ZFSet.mem_inter.mp hξ).2
        rw [hg_eq (hcO.isTransitive _ hαc hξα), ZFSet.mem_sep] at hz
        obtain ⟨η, hη, rfl⟩ := hz.2
        exact (hmem_iff _).mpr ⟨η, ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp hη).1,
          hαO.mem_trans (ZFSet.mem_inter.mp hη).2 hξα⟩, rfl⟩
      · obtain ⟨ξ, hξ, rfl⟩ := (hmem_iff y).mp hy
        exact (ih ξ (ZFSet.mem_inter.mp hξ).2
          (hcO.isTransitive _ hαc (ZFSet.mem_inter.mp hξ).2)).1.isTransitive
  have hmem_γ_def : Definable1 V fun y ↦ ∃ ξ ∈ R, ZFSet.pair ξ y ∈ g := by
    have _ := hRV; have _ := hgV; zfdef
  let γ := ZFSet.sep (fun y ↦ ∃ ξ ∈ R, ZFSet.pair ξ y ∈ g) (ran g)
  have hγV : γ ∈ V := sep_mem_of_definable hmem_γ_def (ran_mem hgV)
  have hγ_iff : ∀ y, y ∈ γ ↔ ∃ ξ ∈ R, y = wfRec step ξ := fun y ↦ by
    simp only [γ, g, ZFSet.mem_sep, mem_wfRecGraph]; constructor
    · rintro ⟨_, ξ, hξ, _, _, he⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact ⟨ξ, hξ, rfl⟩
    · rintro ⟨ξ, hξ, rfl⟩
      exact ⟨mem_ran.mpr ⟨ξ, mem_wfRecGraph.mpr ⟨ξ, hRsub hξ, rfl⟩⟩, ξ, hξ, ξ, hRsub hξ, rfl⟩
  have hγO : γ.IsOrdinal :=
    ZFSet.isOrdinal_iff_forall_mem_isTransitive.mpr
      ⟨fun y hy z hz ↦ by
        obtain ⟨ξ, hξ, rfl⟩ := (hγ_iff y).mp hy
        rw [hg_eq (hRsub hξ), ZFSet.mem_sep] at hz
        obtain ⟨η, hη, rfl⟩ := hz.2
        exact (hγ_iff _).mpr ⟨η, (ZFSet.mem_inter.mp hη).1, rfl⟩,
       fun y hy ↦ by
        obtain ⟨ξ, hξ, rfl⟩ := (hγ_iff y).mp hy
        exact (hg_ord ξ (hcO.mem (hRsub hξ)) (hRsub hξ)).1.isTransitive⟩
  have hg_inj {ξ₁ ξ₂ y : ZFSet.{u}} (h₁ : ξ₁ ∈ R) (h₂ : ξ₂ ∈ R)
      (hp₁ : ZFSet.pair ξ₁ y ∈ g) (hp₂ : ZFSet.pair ξ₂ y ∈ g) : ξ₁ = ξ₂ := by
    have he₁ := (hgf.2 ξ₁ (hRsub h₁)).unique hp₁ (mem_wfRecGraph.mpr ⟨ξ₁, hRsub h₁, rfl⟩)
    have he₂ := (hgf.2 ξ₂ (hRsub h₂)).unique hp₂ (mem_wfRecGraph.mpr ⟨ξ₂, hRsub h₂, rfl⟩)
    rcases ZFSet.IsOrdinal.mem_trichotomous (hcO.mem (hRsub h₁)) (hcO.mem (hRsub h₂))
      with hlt | rfl | hgt
    · have hm := (hg_ord ξ₂ (hcO.mem (hRsub h₂)) (hRsub h₂)).2 ξ₁
        (ZFSet.mem_inter.mpr ⟨h₁, hlt⟩)
      rw [← he₁, ← he₂] at hm; exact (ZFSet.mem_irrefl _ hm).elim
    · rfl
    · have hm := (hg_ord ξ₁ (hcO.mem (hRsub h₁)) (hRsub h₁)).2 ξ₂
        (ZFSet.mem_inter.mpr ⟨h₂, hgt⟩)
      rw [← he₁, ← he₂] at hm; exact (ZFSet.mem_irrefl _ hm).elim
  have hR_to_γ : HasInjectionIn V x γ := by
    let h := ZFSet.pairSep (fun a y ↦ ∃ ξ ∈ R, ZFSet.pair a ξ ∈ ι ∧ ZFSet.pair ξ y ∈ g) x γ
    refine ⟨h, pairSep_mem (by zfdef) hxV hγV, ⟨Filling.pairSep_subset, fun a ha ↦ ?_⟩,
      fun a₁ ha₁ a₂ ha₂ _ _ h1 h2 ↦ ?_⟩
    · obtain ⟨ξ, haξ, -⟩ := hιf.2 a ha
      have hξR : ξ ∈ R := mem_ran.mpr ⟨a, haξ⟩
      refine ⟨wfRec step ξ, Filling.pair_mem_pairSep.mpr
        ⟨ha, (hγ_iff _).mpr ⟨ξ, hξR, rfl⟩, ξ, hξR, haξ,
          mem_wfRecGraph.mpr ⟨ξ, hRsub hξR, rfl⟩⟩, fun y hy ↦ ?_⟩
      obtain ⟨-, -, ξ', _, haξ', hξ'y⟩ := Filling.pair_mem_pairSep.mp hy
      have he : ξ' = ξ := (hιf.2 a ha).unique haξ' haξ
      rw [he] at hξ'y
      exact (hgf.2 ξ (hRsub hξR)).unique hξ'y (mem_wfRecGraph.mpr ⟨ξ, hRsub hξR, rfl⟩)
    · obtain ⟨-, -, ξ₁, hξ₁R, h1ι, h1g⟩ := Filling.pair_mem_pairSep.mp h1
      obtain ⟨-, -, ξ₂, hξ₂R, h2ι, h2g⟩ := Filling.pair_mem_pairSep.mp h2
      have hξeq := hg_inj hξ₁R hξ₂R h1g h2g; rw [hξeq] at h1ι
      exact hιinj a₁ ha₁ a₂ ha₂ ξ₂ (hRsub hξ₂R) h1ι h2ι
  have hc_sub_γ : c ⊆ γ := cardIn_le_of_hasInjectionIn hxV hγV hγO hR_to_γ
  let hrev := ZFSet.pairSep (fun y a ↦ ∃ ξ ∈ R, ZFSet.pair a ξ ∈ ι ∧ ZFSet.pair ξ y ∈ g) c x
  refine ⟨hrev, pairSep_mem (by zfdef) hcV hxV, ⟨Filling.pairSep_subset, fun y hy ↦ ?_⟩,
    fun _ _ _ _ a ha h1 h2 ↦ ?_⟩
  · obtain ⟨ξ, hξR, rfl⟩ := (hγ_iff y).mp (hc_sub_γ hy)
    obtain ⟨a, haξ⟩ := mem_ran.mp hξR
    have hax : a ∈ x := by
      obtain ⟨u, hu, _, _, he⟩ := ZFSet.mem_prod.mp (hιf.1 haξ)
      exact (ZFSet.pair_inj.mp he).1 ▸ hu
    refine ⟨a, Filling.pair_mem_pairSep.mpr
      ⟨hy, hax, ξ, hξR, haξ, mem_wfRecGraph.mpr ⟨ξ, hRsub hξR, rfl⟩⟩, fun a' ha' ↦ ?_⟩
    obtain ⟨-, ha'x, ξ', hξ'R, ha'ξ', hξ'y⟩ := Filling.pair_mem_pairSep.mp ha'
    have hξeq := hg_inj hξ'R hξR hξ'y (mem_wfRecGraph.mpr ⟨ξ, hRsub hξR, rfl⟩)
    rw [hξeq] at ha'ξ'
    exact hιinj a' ha'x a hax ξ (hRsub hξR) ha'ξ' haξ
  · obtain ⟨-, -, ξ₁, hξ₁R, haξ₁, h1g⟩ := Filling.pair_mem_pairSep.mp h1
    obtain ⟨-, -, ξ₂, hξ₂R, haξ₂, h2g⟩ := Filling.pair_mem_pairSep.mp h2
    have hξeq := (hιf.2 a ha).unique haξ₁ haξ₂; rw [hξeq] at h1g
    exact (hgf.2 ξ₂ (hRsub hξ₂R)).unique h1g h2g

/-- Downward absoluteness of `space · θ` between transitive models sharing `Size · θ`. -/
theorem mem_space_of_larger_space {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {θ x : ZFSet.{u}} (hVW : V ⊆ W) (hθV : Size V θ) (hθW : Size W θ)
    (hxV : x ∈ V) (hxW : x ∈ space W θ) : x ∈ space V θ := by
  have htcV : tc x ∈ V := tc_mem hxV
  have hcV : cardIn V (tc x) ∈ V := cardIn_mem htcV
  have hcO : (cardIn V (tc x)).IsOrdinal := isOrdinal_cardIn htcV
  refine (mem_heredCardLtIn hθV.mem hθV.regular.1).mpr
    ⟨hxV, cardIn V (tc x), ?_, hasInjectionIn_cardIn htcV⟩
  by_contra hnot
  have hθ_sub : θ ⊆ cardIn V (tc x) := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hθV.regular.1.1 hcO with h | rfl | h
    · exact hcO.subset_of_mem h
    · exact subset_rfl
    · exact (hnot h).elim
  have hθ_inj_V : HasInjectionIn V θ (tc x) :=
    hasInjectionIn_trans hθV.mem hcV htcV (hasInjectionIn_of_subset hθV.mem hθ_sub)
      (hasInjectionIn_cardIn_rev htcV)
  have hθ_inj_W : HasInjectionIn W θ (tc x) := HasInjectionIn.in_larger_model hθ_inj_V hVW
  obtain ⟨_, μ, hμθ, hμi⟩ := (mem_heredCardLtIn hθW.mem hθW.regular.1).mp hxW
  have hμW : μ ∈ W := TransitiveModel.trans hθW.mem hμθ
  exact hθW.regular.1.2 μ hμθ (hasInjectionIn_trans hθW.mem (hVW htcV) hμW hθ_inj_W hμi)

end TopologyByExample.Forcing.CaptureFinal
