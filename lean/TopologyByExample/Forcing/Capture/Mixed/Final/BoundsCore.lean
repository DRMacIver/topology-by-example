/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Final.CutEquiv
public import TopologyByExample.Forcing.TreePoset.Definable
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.KappaCCPreservation
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Ordinal, cardinality, and forcing-extension space bounds

Consolidates the foundational helpers for final Souslin-tree elimination:
- `exists_mem_min_ord`, `ord_ind`, `ext_in`, `definable2_dom`, `definable2_ran`,
  `definable1_isOrdinal`, `hasInjectionIn_cardIn_rev`, `mem_space_of_larger_space`,
- `val_rank_le`, `ord_mem_ground`, `powersetIn_inj_of_inj`, `powersetIn_inj_of_ext`,
  `powersetIn_ext_self`, `powersetIn_prod_self_inj`, `fits_of_cut`,
- `iterPowProd`, `iterPowProd_mem`, `iterPowProd_step_inj`, `iterPowProd_mono_inj`,
  `fits_of_tc_inj`, `powersets_of_binPairs_in_space`, `exists_generic_extending_cut`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel Elementary CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset FormulaMeta

variable {M : CTM.{u}}

/-- Every nonempty predicate on an ordinal has an `∈`-least witness. -/
theorem exists_mem_min_ord {κ : ZFSet.{u}} (hκ : κ.IsOrdinal)
    {P : ZFSet.{u} → Prop} (hne : ∃ α ∈ κ, P α) :
    ∃ α ∈ κ, P α ∧ ∀ β ∈ α, ¬ P β := by
  by_contra hno; push Not at hno
  have hall : ∀ α, α ∈ κ → ¬ P α := fun α ↦ by
    induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα hp; obtain ⟨β, hβα, hβp⟩ := hno α hα hp
      exact ih β hβα (hκ.mem_trans hβα hα) hβp
  obtain ⟨α, hα, hp⟩ := hne; exact hall α hα hp

/-- Ordinal induction principle for `ZFSet.IsOrdinal`. -/
theorem ord_ind {P : ZFSet.{u} → Prop}
    (ih : ∀ α, α.IsOrdinal → (∀ β ∈ α, P β) → P α) :
    ∀ α, α.IsOrdinal → P α := fun α hαO ↦ by
  let S : Set Ordinal.{u} := { o | ¬ P o.toZFSet }
  by_contra hnot
  have hne : S.Nonempty := ⟨α.rank, by simpa [S, hαO.toZFSet_rank_eq] using hnot⟩
  let o := WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hne
  refine (WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hne)
    (ih o.toZFSet (ZFSet.isOrdinal_toZFSet o) fun β hβ ↦ ?_)
  obtain ⟨b, hb, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hβ
  by_contra hn; exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S hn hb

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
  exact hd.of_iff fun _ _ ↦ ZFSet.isOrdinal_iff_forall_mem_isTransitive.symm

/-- Forcing evaluation never increases rank. -/
theorem val_rank_le (G : Set ZFSet.{u}) (τ : ZFSet.{u}) :
    (val G τ).rank ≤ τ.rank := by
  rw [ZFSet.rank_le_iff]; intro y hy
  obtain ⟨σ, p, hσp, -, rfl⟩ := mem_val.mp hy
  exact lt_of_le_of_lt (val_rank_le G σ) (rank_lt_of_pair_mem_left hσp)
termination_by τ.rank
decreasing_by exact rank_lt_of_pair_mem_left hσp

/-- Every ordinal in a generic extension already belongs to the ground model. -/
theorem ord_mem_ground (V : CTM.{u}) (P : ForcingPoset V.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {α : ZFSet.{u}}
    (hαW : α ∈ (V.extend P hG).carrier) (hαO : α.IsOrdinal) : α ∈ V.carrier := by
  let : TransitiveModel V.carrier := V.model
  obtain ⟨τ, hτV, -, rfl⟩ := hαW
  have hle := val_rank_le G τ
  have hrkV := rank_toZFSet_mem hτV
  have hsub : val G τ ⊆ τ.rank.toZFSet := fun x hx ↦ by
    rw [← (hαO.mem hx).toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
    exact ⟨x.rank, lt_of_lt_of_le (ZFSet.rank_lt_of_mem hx) hle, rfl⟩
  rcases (hαO.subset_iff_eq_or_mem (ZFSet.isOrdinal_toZFSet _)).mp hsub with heq | hlt
  · exact heq ▸ hrkV
  · exact TransitiveModel.trans hrkV hlt

/-- Transitivity of `tc`. -/
theorem tc_mem_trans {x y z : ZFSet.{u}} (hy : y ∈ tc x) (hz : z ∈ tc y) : z ∈ tc x := by
  induction x using ZFSet.inductionOn generalizing y z with
  | h x ih =>
    rcases mem_tc_iff.mp hy with hyx | ⟨w, hwx, hyw⟩
    · exact mem_tc_iff.mpr (.inr ⟨y, hyx, hz⟩)
    · exact mem_tc_iff.mpr (.inr ⟨w, hwx, ih w hwx hyw hz⟩)

/-- Any set `x ∈ V` admits an injection `cardIn V x ↪ x` in `V`. -/
theorem hasInjectionIn_cardIn_rev {V : Set ZFSet.{u}} [TransitiveModel V]
    {x : ZFSet.{u}} (hxV : x ∈ V) : HasInjectionIn V (cardIn V x) x := by
  let c := cardIn V x; have hcV := cardIn_mem hxV; have hcO := isOrdinal_cardIn hxV
  obtain ⟨ι, hιV, hιf, hιinj⟩ := hasInjectionIn_cardIn hxV
  let R := ran ι; have hRV := ran_mem hιV
  have hRsub : R ⊆ c := fun b hb ↦ by
    obtain ⟨a, ha⟩ := mem_ran.mp hb
    exact (ZFSet.pair_mem_prod.mp (hιf.1 ha)).2
  let step (β prev : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun y ↦ ∃ ξ ∈ R ∩ β, ZFSet.pair ξ y ∈ prev) (ran prev)
  have hstepM : ∀ β ∈ V, ∀ prev ∈ V, step β prev ∈ V := fun β hβ prev hp ↦ by
    have _ := hRV; have _ := hβ; have _ := hp
    have hd : Definable1 V fun y ↦ ∃ ξ ∈ R, ξ ∈ β ∧ ZFSet.pair ξ y ∈ prev := by zfdef
    have hEq : step β prev = ZFSet.sep (fun y ↦ ∃ ξ ∈ R, ξ ∈ β ∧ ZFSet.pair ξ y ∈ prev)
        (ran prev) := ZFSet.ext fun _ ↦ by
      simp only [step, ZFSet.mem_sep, ZFSet.mem_inter, and_assoc]
    exact hEq ▸ sep_mem_of_definable hd (ran_mem hp)
  have hstepD : Definable3 V fun β prev y ↦ y = step β prev := by
    have _ := hRV; have hr := definable2_ran (V := V)
    have hd : Definable3 V fun β prev y ↦ ∃ r ∈ V, r = ran prev ∧
        ∀ z ∈ V, z ∈ y ↔ z ∈ r ∧ ∃ ξ ∈ R, ξ ∈ β ∧ ZFSet.pair ξ z ∈ prev := by zfdef [hr]
    exact hd.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, rfl, h⟩ ↦ ext_in (hρ 2)
      (hstepM (ρ 0) (hρ 0) (ρ 1) (hρ 1)) fun z hz ↦ by
        rw [h z hz]; simp only [step, ZFSet.mem_sep, ZFSet.mem_inter, and_assoc],
      fun h ↦ ⟨ran (ρ 1), ran_mem (hρ 1), rfl, fun z _ ↦ by
        rw [h]; simp only [step, ZFSet.mem_sep, ZFSet.mem_inter, and_assoc]⟩⟩
  let g := wfRecGraph step c; have hgV := wfRecGraph_mem hstepM hstepD hcV
  have hgf : c.IsFunc (ran g) g :=
    ⟨fun z hz ↦ let ⟨a, ha, he⟩ := mem_wfRecGraph.mp hz
      he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, he ▸ hz⟩⟩,
     fun β hβ ↦ ⟨wfRec step β, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩, fun _ hy ↦
      let ⟨_, _, he⟩ := mem_wfRecGraph.mp hy
      (ZFSet.pair_inj.mp he).2.trans (congrArg (wfRec step) (ZFSet.pair_inj.mp he).1.symm)⟩⟩
  have hg_eq {β : ZFSet.{u}} (hβ : β ∈ c) :
      wfRec step β = ZFSet.sep (fun y ↦ ∃ ξ ∈ R ∩ β, y = wfRec step ξ) (ran g) := by
    rw [wfRec_eq]; ext y; simp only [step, ZFSet.mem_sep, mem_ran]
    exact ⟨fun ⟨_, ξ, hξ, hm⟩ ↦ by
        obtain ⟨a, ha, he'⟩ := mem_wfRecGraph.mp hm
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he'
        exact ⟨⟨ξ, mem_wfRecGraph.mpr ⟨ξ, hcO.isTransitive _ hβ (ZFSet.mem_inter.mp hξ).2,
          by rw [h2, h1]⟩⟩, ξ, hξ, h2.trans (congrArg (wfRec step) h1.symm)⟩,
      fun ⟨_, ξ, hξ, hy⟩ ↦
        ⟨⟨ξ, mem_wfRecGraph.mpr ⟨ξ, (ZFSet.mem_inter.mp hξ).2, by rw [hy]⟩⟩,
          ξ, hξ, mem_wfRecGraph.mpr ⟨ξ, (ZFSet.mem_inter.mp hξ).2, by rw [hy]⟩⟩⟩
  have hg_ord : ∀ β, β.IsOrdinal → β ∈ c → (wfRec step β).IsOrdinal ∧
      ∀ ξ ∈ R ∩ β, wfRec step ξ ∈ wfRec step β :=
    ord_ind fun α hαO ih hαc ↦ by
      have hm : ∀ y, y ∈ wfRec step α ↔ ∃ ξ ∈ R ∩ α, y = wfRec step ξ := fun y ↦ by
        rw [hg_eq hαc, ZFSet.mem_sep]
        exact ⟨fun h ↦ h.2, fun ⟨ξ, hξ, hy⟩ ↦
          ⟨mem_ran.mpr ⟨ξ, mem_wfRecGraph.mpr
            ⟨ξ, hcO.isTransitive _ hαc (ZFSet.mem_inter.mp hξ).2, by rw [hy]⟩⟩, ξ, hξ, hy⟩⟩
      refine ⟨ZFSet.isOrdinal_iff_forall_mem_isTransitive.mpr ⟨fun y hy z hz ↦ ?_, fun y hy ↦ ?_⟩,
        fun ξ hξ ↦ (hm _).mpr ⟨ξ, hξ, rfl⟩⟩
      · obtain ⟨ξ, hξ, rfl⟩ := (hm y).mp hy
        rw [hg_eq (hcO.isTransitive _ hαc (ZFSet.mem_inter.mp hξ).2), ZFSet.mem_sep] at hz
        obtain ⟨η, hη, rfl⟩ := hz.2
        exact (hm _).mpr ⟨η, ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp hη).1,
          hαO.mem_trans (ZFSet.mem_inter.mp hη).2 (ZFSet.mem_inter.mp hξ).2⟩, rfl⟩
      · obtain ⟨ξ, hξ, rfl⟩ := (hm y).mp hy
        exact (ih ξ (ZFSet.mem_inter.mp hξ).2
          (hcO.isTransitive _ hαc (ZFSet.mem_inter.mp hξ).2)).1.isTransitive
  let γ := ZFSet.sep (fun y ↦ ∃ ξ ∈ R, ZFSet.pair ξ y ∈ g) (ran g)
  have hγV : γ ∈ V := sep_mem_of_definable (by have _ := hRV; have _ := hgV; zfdef) (ran_mem hgV)
  have hγ_iff : ∀ y, y ∈ γ ↔ ∃ ξ ∈ R, y = wfRec step ξ := fun y ↦ by
    simp only [γ, g, ZFSet.mem_sep, mem_wfRecGraph]
    exact ⟨fun ⟨_, ξ, hξ, _, _, he⟩ ↦
        ⟨ξ, hξ, (ZFSet.pair_inj.mp he).2.trans
          (congrArg (wfRec step) (ZFSet.pair_inj.mp he).1.symm)⟩,
      fun ⟨ξ, hξ, hy⟩ ↦ ⟨mem_ran.mpr ⟨ξ, mem_wfRecGraph.mpr ⟨ξ, hRsub hξ, by rw [hy]⟩⟩,
        ξ, hξ, ξ, hRsub hξ, by rw [hy]⟩⟩
  have hγO : γ.IsOrdinal := ZFSet.isOrdinal_iff_forall_mem_isTransitive.mpr
    ⟨fun y hy z hz ↦ by
      obtain ⟨ξ, hξ, rfl⟩ := (hγ_iff y).mp hy
      rw [hg_eq (hRsub hξ), ZFSet.mem_sep] at hz; obtain ⟨η, hη, hzeq⟩ := hz.2
      exact (hγ_iff z).mpr ⟨η, (ZFSet.mem_inter.mp hη).1, hzeq⟩,
     fun y hy ↦ by
      obtain ⟨ξ, hξ, rfl⟩ := (hγ_iff y).mp hy
      exact (hg_ord ξ (hcO.mem (hRsub hξ)) (hRsub hξ)).1.isTransitive⟩
  have hg_inj {ξ₁ ξ₂ y : ZFSet.{u}} (h₁ : ξ₁ ∈ R) (h₂ : ξ₂ ∈ R)
      (hp₁ : ZFSet.pair ξ₁ y ∈ g) (hp₂ : ZFSet.pair ξ₂ y ∈ g) : ξ₁ = ξ₂ := by
    have he₁ := (hgf.2 ξ₁ (hRsub h₁)).unique hp₁ (mem_wfRecGraph.mpr ⟨ξ₁, hRsub h₁, rfl⟩)
    have he₂ := (hgf.2 ξ₂ (hRsub h₂)).unique hp₂ (mem_wfRecGraph.mpr ⟨ξ₂, hRsub h₂, rfl⟩)
    rcases ZFSet.IsOrdinal.mem_trichotomous (hcO.mem (hRsub h₁)) (hcO.mem (hRsub h₂))
      with hlt | rfl | hgt
    · have hm := (hg_ord ξ₂ (hcO.mem (hRsub h₂)) (hRsub h₂)).2 ξ₁ (ZFSet.mem_inter.mpr ⟨h₁, hlt⟩)
      rw [← he₁, ← he₂] at hm; exact (ZFSet.mem_irrefl _ hm).elim
    · rfl
    · have hm := (hg_ord ξ₁ (hcO.mem (hRsub h₁)) (hRsub h₁)).2 ξ₂ (ZFSet.mem_inter.mpr ⟨h₂, hgt⟩)
      rw [← he₁, ← he₂] at hm; exact (ZFSet.mem_irrefl _ hm).elim
  have hR_to_γ : HasInjectionIn V x γ := by
    refine ⟨ZFSet.pairSep (fun a y ↦ ∃ ξ ∈ R, ZFSet.pair a ξ ∈ ι ∧ ZFSet.pair ξ y ∈ g) x γ,
      pairSep_mem (by zfdef) hxV hγV, ⟨Filling.pairSep_subset, fun a ha ↦ ?_⟩,
      fun a₁ ha₁ a₂ ha₂ _ _ h1 h2 ↦ ?_⟩
    · obtain ⟨ξ, haξ, -⟩ := hιf.2 a ha; have hξR := mem_ran.mpr ⟨a, haξ⟩
      refine ⟨wfRec step ξ, Filling.pair_mem_pairSep.mpr
        ⟨ha, (hγ_iff _).mpr ⟨ξ, hξR, rfl⟩, ξ, hξR, haξ, mem_wfRecGraph.mpr ⟨ξ, hRsub hξR, rfl⟩⟩,
        fun y hy ↦ by
          obtain ⟨-, -, ξ', _, haξ', hξ'y⟩ := Filling.pair_mem_pairSep.mp hy
          rw [(hιf.2 a ha).unique haξ' haξ] at hξ'y
          exact (hgf.2 ξ (hRsub hξR)).unique hξ'y (mem_wfRecGraph.mpr ⟨ξ, hRsub hξR, rfl⟩)⟩
    · obtain ⟨-, -, ξ₁, hξ₁R, h1ι, h1g⟩ := Filling.pair_mem_pairSep.mp h1
      obtain ⟨-, -, ξ₂, hξ₂R, h2ι, h2g⟩ := Filling.pair_mem_pairSep.mp h2
      rw [hg_inj hξ₁R hξ₂R h1g h2g] at h1ι
      exact hιinj a₁ ha₁ a₂ ha₂ ξ₂ (hRsub hξ₂R) h1ι h2ι
  have hc_sub_γ := cardIn_le_of_hasInjectionIn hxV hγV hγO hR_to_γ
  refine ⟨ZFSet.pairSep (fun y a ↦ ∃ ξ ∈ R, ZFSet.pair a ξ ∈ ι ∧ ZFSet.pair ξ y ∈ g) c x,
    pairSep_mem (by zfdef) hcV hxV, ⟨Filling.pairSep_subset, fun y hy ↦ ?_⟩,
    fun _ _ _ _ a ha h1 h2 ↦ ?_⟩
  · obtain ⟨ξ, hξR, rfl⟩ := (hγ_iff y).mp (hc_sub_γ hy)
    obtain ⟨a, haξ⟩ := mem_ran.mp hξR
    have hax := (ZFSet.pair_mem_prod.mp (hιf.1 haξ)).1
    refine ⟨a, Filling.pair_mem_pairSep.mpr
      ⟨hy, hax, ξ, hξR, haξ, mem_wfRecGraph.mpr ⟨ξ, hRsub hξR, rfl⟩⟩, fun a' ha' ↦ ?_⟩
    obtain ⟨-, ha'x, ξ', hξ'R, ha'ξ', hξ'y⟩ := Filling.pair_mem_pairSep.mp ha'
    rw [hg_inj hξ'R hξR hξ'y (mem_wfRecGraph.mpr ⟨ξ, hRsub hξR, rfl⟩)] at ha'ξ'
    exact hιinj a' ha'x a hax ξ (hRsub hξR) ha'ξ' haξ
  · obtain ⟨-, -, ξ₁, _, haξ₁, h1g⟩ := Filling.pair_mem_pairSep.mp h1
    obtain ⟨-, -, ξ₂, _, haξ₂, h2g⟩ := Filling.pair_mem_pairSep.mp h2
    rw [(hιf.2 a ha).unique haξ₁ haξ₂] at h1g
    exact (hgf.2 ξ₂ (hRsub (mem_ran.mpr ⟨a, haξ₂⟩))).unique h1g h2g

/-- Downward absoluteness of `HThetaSpace · θ` between transitive models with `HThetaSize · θ`. -/
theorem mem_space_of_larger_space {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {θ x : ZFSet.{u}} (hVW : V ⊆ W) (hθV : HThetaSize V θ) (hθW : HThetaSize W θ)
    (hxV : x ∈ V) (hxW : x ∈ HThetaSpace W θ) : x ∈ HThetaSpace V θ := by
  have htcV := tc_mem hxV; have hcV := cardIn_mem htcV; have hcO := isOrdinal_cardIn htcV
  refine (mem_heredCardLtIn hθV.mem hθV.regular.1).mpr ⟨hxV, cardIn V (tc x), ?_,
    hasInjectionIn_cardIn htcV⟩
  by_contra hnot
  have hθ_sub : θ ⊆ cardIn V (tc x) := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hθV.regular.1.1 hcO with h | rfl | h
    · exact hcO.subset_of_mem h
    · exact subset_rfl
    · exact (hnot h).elim
  have hθ_inj_W := HasInjectionIn.in_larger_model
    (hasInjectionIn_trans hθV.mem hcV htcV (hasInjectionIn_of_subset hθV.mem hθ_sub)
      (hasInjectionIn_cardIn_rev htcV)) hVW
  obtain ⟨_, μ, hμθ, hμi⟩ := (mem_heredCardLtIn hθW.mem hθW.regular.1).mp hxW
  exact hθW.regular.1.2 μ hμθ
    (hasInjectionIn_trans hθW.mem (hVW htcV) (TransitiveModel.trans hθW.mem hμθ) hθ_inj_W hμi)

/-- Any injection `Y ↪ B` inside `V` induces `powersetIn V Y ↪ powersetIn V B`. -/
theorem powersetIn_inj_of_inj {V : Set ZFSet.{u}} [TransitiveModel V]
    {Y B : ZFSet.{u}} (hYV : Y ∈ V) (hBV : B ∈ V) (hinj : HasInjectionIn V Y B) :
    HasInjectionIn V (powersetIn V Y) (powersetIn V B) := by
  obtain ⟨ι, hιV, hιf, hιinj⟩ := hinj
  refine ⟨ZFSet.pairSep (fun S T ↦ ∀ b ∈ B, b ∈ T ↔ ∃ y ∈ S, ZFSet.pair y b ∈ ι)
      (powersetIn V Y) (powersetIn V B),
    pairSep_mem (by zfdef) (powersetIn_mem hYV) (powersetIn_mem hBV),
    ⟨Filling.pairSep_subset, fun S hS ↦ ?_⟩, fun S₁ hS₁ S₂ hS₂ T _ h1 h2 ↦ ?_⟩
  · have hSV := ((mem_powersetIn hYV).mp hS).1
    let T := ZFSet.sep (fun b ↦ ∃ y ∈ S, ZFSet.pair y b ∈ ι) B
    refine ⟨T, Filling.pair_mem_pairSep.mpr ⟨hS,
      (mem_powersetIn hBV).mpr ⟨sep_mem_of_definable (by zfdef) hBV, ZFSet.sep_subset⟩,
      fun _ hb ↦ by rw [ZFSet.mem_sep]; exact and_iff_right hb⟩, fun T' hT' ↦ ?_⟩
    obtain ⟨_, hT'B⟩ := (mem_powersetIn hBV).mp (Filling.pair_mem_pairSep.mp hT').2.1
    ext b; by_cases hb : b ∈ B
    · rw [(Filling.pair_mem_pairSep.mp hT').2.2 b hb, ZFSet.mem_sep]; exact (and_iff_right hb).symm
    · exact ⟨fun h ↦ (hb (hT'B h)).elim, fun h ↦ (hb (ZFSet.sep_subset h)).elim⟩
  · have hS₁Y := ((mem_powersetIn hYV).mp hS₁).2; have hS₂Y := ((mem_powersetIn hYV).mp hS₂).2
    ext y; constructor
    · intro hy; obtain ⟨b, hyb, -⟩ := hιf.2 y (hS₁Y hy)
      have hbB := (ZFSet.pair_mem_prod.mp (hιf.1 hyb)).2
      obtain ⟨y', hy', hy'b⟩ := ((Filling.pair_mem_pairSep.mp h2).2.2 b hbB).mp
        (((Filling.pair_mem_pairSep.mp h1).2.2 b hbB).mpr ⟨y, hy, hyb⟩)
      exact (hιinj y (hS₁Y hy) y' (hS₂Y hy') b hbB hyb hy'b) ▸ hy'
    · intro hy; obtain ⟨b, hyb, -⟩ := hιf.2 y (hS₂Y hy)
      have hbB := (ZFSet.pair_mem_prod.mp (hιf.1 hyb)).2
      obtain ⟨y', hy', hy'b⟩ := ((Filling.pair_mem_pairSep.mp h1).2.2 b hbB).mp
        (((Filling.pair_mem_pairSep.mp h2).2.2 b hbB).mpr ⟨y, hy, hyb⟩)
      exact (hιinj y (hS₂Y hy) y' (hS₁Y hy') b hbB hyb hy'b) ▸ hy'

/-- If `Y ↪ B` in `V[G]` and `P.P ↪ B` in `V`, then `powersetIn V[G] Y ↪ powersetIn V (B × B)`. -/
theorem powersetIn_inj_of_ext (V : CTM.{u}) (P : ForcingPoset V.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {B Y : ZFSet.{u}} (hBV : B ∈ V.carrier)
    (hP_inj : HasInjectionIn V.carrier P.P B)
    (hYW : Y ∈ (V.extend P hG).carrier)
    (hY_inj : HasInjectionIn (V.extend P hG).carrier Y B) :
    HasInjectionIn (V.extend P hG).carrier (powersetIn (V.extend P hG).carrier Y)
      (powersetIn V.carrier (ZFSet.prod B B)) := by
  let : TransitiveModel V.carrier := V.model
  let : TransitiveModel (V.extend P hG).carrier := (V.extend P hG).model
  let : TransitiveModel (genericExtension V.carrier P.P G) := (V.extend P hG).model
  have hsub := subset_genericExtension P hG.one_mem
  have h1 := powersetIn_inj_of_inj hYW (hsub hBV) hY_inj
  let pool := powersetIn V.carrier (ZFSet.prod B P.P)
  have hpoolV := powersetIn_mem (prod_mem hBV P.P_mem)
  let gW := genericSet P G
  have hgW := genericSet_mem_genericExtension P hG.toIsFilter
  have hsurj : HasSurjectionIn (V.extend P hG).carrier pool
      (powersetIn (V.extend P hG).carrier B) := by
    have hd_surj : ∀ {W : Set ZFSet.{u}} [TransitiveModel W] {B g : ZFSet.{u}},
        B ∈ W → g ∈ W → Definable2 W fun τ' T ↦ ∀ b ∈ B, b ∈ T ↔ ∃ p ∈ g, ZFSet.pair b p ∈ τ' :=
      fun hB hg ↦ by zfdef
    have hd_T : ∀ {W : Set ZFSet.{u}} [TransitiveModel W] {g τ' : ZFSet.{u}},
        g ∈ W → τ' ∈ W → Definable1 W fun b ↦ ∃ p ∈ g, ZFSet.pair b p ∈ τ' :=
      fun hg hτ' ↦ by zfdef
    refine ⟨ZFSet.pairSep (fun τ' T ↦ ∀ b ∈ B, b ∈ T ↔ ∃ p ∈ gW, ZFSet.pair b p ∈ τ')
        pool (powersetIn (V.extend P hG).carrier B),
      pairSep_mem (hd_surj (hsub hBV) hgW) (hsub hpoolV) (powersetIn_mem (hsub hBV)),
      ⟨Filling.pairSep_subset, fun τ' hτ' ↦ ?_⟩, fun T hT ↦ ?_⟩
    · have hτ'W := TransitiveModel.trans (hsub hpoolV) hτ'
      let T := ZFSet.sep (fun b ↦ ∃ p ∈ gW, ZFSet.pair b p ∈ τ') B
      refine ⟨T, Filling.pair_mem_pairSep.mpr ⟨hτ',
        (mem_powersetIn (hsub hBV)).mpr ⟨sep_mem_of_definable (hd_T hgW hτ'W) (hsub hBV),
          ZFSet.sep_subset⟩, fun _ hb ↦ by rw [ZFSet.mem_sep]; exact and_iff_right hb⟩,
        fun T' hT' ↦ by
          obtain ⟨_, hT'B⟩ := (mem_powersetIn (hsub hBV)).mp (Filling.pair_mem_pairSep.mp hT').2.1
          ext b; by_cases hb : b ∈ B
          · rw [(Filling.pair_mem_pairSep.mp hT').2.2 b hb, ZFSet.mem_sep]
            exact (and_iff_right hb).symm
          · exact ⟨fun h ↦ (hb (hT'B h)).elim, fun h ↦ (hb (ZFSet.sep_subset h)).elim⟩⟩
    · obtain ⟨σ, hσV, hσN, hσVal⟩ := ((mem_powersetIn (hsub hBV)).mp hT).1
      have hOneV := TransitiveModel.trans P.P_mem P.one_mem_P
      have hck := definable2_check hOneV; have hFM := definable3_forcesMem P
      let τ' := ZFSet.sep (fun pr ↦ ∃ b ∈ B, ∃ p ∈ P.P,
          pr = ZFSet.pair b p ∧ ForcesMem P p (check P.one b) σ) (ZFSet.prod B P.P)
      have hτ'V : τ' ∈ V.carrier := sep_mem_of_definable
        ((by have := hBV; have := P.P_mem; have := hσV; zfdef [hck, hFM] :
          Definable1 V.carrier fun pr ↦ ∃ b ∈ B, ∃ p ∈ P.P, pr = ZFSet.pair b p ∧
            ∃ c ∈ V.carrier, c = check P.one b ∧ ForcesMem P p c σ).of_iff fun _ _ ↦
          exists_congr fun b ↦ and_congr_right fun hb ↦ exists_congr fun _ ↦
            and_congr_right fun _ ↦ and_congr_right fun _ ↦
              ⟨fun ⟨_, _, he, hF⟩ ↦ he ▸ hF,
               fun hF ↦ ⟨_, check_mem hOneV (TransitiveModel.trans hBV hb), rfl, hF⟩⟩)
        (prod_mem hBV P.P_mem)
      have hτ'P : τ' ∈ pool := (mem_powersetIn (prod_mem hBV P.P_mem)).mpr ⟨hτ'V, ZFSet.sep_subset⟩
      refine ⟨τ', hτ'P, Filling.pair_mem_pairSep.mpr ⟨hτ'P, hT, fun b hb ↦ ?_⟩⟩
      have hiff := truth_lemma hG (.mem 0 1) (ρ := fun | 0 => check P.one b | _ => σ)
        (fun i ↦ by cases i <;> [exact check_mem hOneV (TransitiveModel.trans hBV hb); exact hσV])
        (fun i ↦ by cases i <;> [exact isName_check P.one_mem_P _; exact hσN])
      change val G (check P.one b) ∈ val G σ ↔ _ at hiff
      rw [val_check hG.one_mem, hσVal] at hiff; rw [hiff]
      exact ⟨fun ⟨p, hpG, hF⟩ ↦ ⟨p, (mem_genericSet hG.subset).mpr hpG,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hG.subset hpG⟩,
            b, hb, p, hG.subset hpG, rfl, hF⟩⟩,
        fun ⟨p, hpG, h⟩ ↦ by
          obtain ⟨_, _, _, _, _, he, hF⟩ := ZFSet.mem_sep.mp h
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact ⟨p, (mem_genericSet hG.subset).mp hpG, hF⟩⟩
  have h2 := hasInjectionIn_of_hasSurjectionIn (powersetIn_mem (hsub hBV)) (hsub hpoolV) hsurj
  obtain ⟨eP, hePV, heP⟩ := hP_inj
  have h3V : HasInjectionIn V.carrier pool (powersetIn V.carrier (ZFSet.prod B B)) :=
    powersetIn_inj_of_inj (prod_mem hBV P.P_mem) (prod_mem hBV hBV)
      ⟨ZFSet.pairSep (fun z w ↦ ∃ a ∈ B, ∃ p ∈ P.P, ∃ b ∈ B,
          z = ZFSet.pair a p ∧ w = ZFSet.pair a b ∧ ZFSet.pair p b ∈ eP)
        (ZFSet.prod B P.P) (ZFSet.prod B B),
        pairSep_mem (by have _ := hBV; have _ := P.P_mem; have _ := hePV; zfdef)
          (prod_mem hBV P.P_mem) (prod_mem hBV hBV),
        ⟨Filling.pairSep_subset, fun z hz ↦ by
          obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hz
          obtain ⟨b, hpb, hbu⟩ := heP.1.2 p hp
          have hbB := (ZFSet.pair_mem_prod.mp (heP.1.1 hpb)).2
          exact ⟨ZFSet.pair a b, Filling.pair_mem_pairSep.mpr
            ⟨hz, ZFSet.pair_mem_prod.mpr ⟨ha, hbB⟩, a, ha, p, hp, b, hbB, rfl, rfl, hpb⟩,
            fun _ hw' ↦ by
              obtain ⟨_, _, _, _, b', _, he1, rfl, hpb'⟩ := (Filling.pair_mem_pairSep.mp hw').2.2
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1; rw [hbu b' hpb']⟩⟩,
        fun _ _ _ _ _ _ h1' h2' ↦ by
          obtain ⟨a₁, _, p₁, hp₁, b₁, hb₁, rfl, rfl, hpb₁⟩ := (Filling.pair_mem_pairSep.mp h1').2.2
          obtain ⟨a₂, _, p₂, hp₂, b₂, _, rfl, hew, hpb₂⟩ := (Filling.pair_mem_pairSep.mp h2').2.2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hew
          exact congrArg (ZFSet.pair a₁) (heP.2 p₁ hp₁ p₂ hp₂ b₁ hb₁ hpb₁ hpb₂)⟩
  exact hasInjectionIn_trans (powersetIn_mem hYW) (powersetIn_mem (hsub hBV))
    (hsub (powersetIn_mem (prod_mem hBV hBV))) h1
    (hasInjectionIn_trans (powersetIn_mem (hsub hBV)) (hsub hpoolV)
      (hsub (powersetIn_mem (prod_mem hBV hBV))) h2 (h3V.in_larger_model hsub))

/-- A `Cut` subposet inherits `Fits` from its ambient poset. -/
theorem fits_of_cut {V : Set ZFSet.{u}} [TransitiveModel V] {θ : ZFSet.{u}}
    {P Q : ForcingPoset V} (c : Cut P Q) (hQ : Fits Q θ) : Fits P θ :=
  ⟨hQ.toHThetaSize, hQ.subset P.P_mem hQ.points (fun _ h ↦ c.sub h),
    hQ.subset P.le_mem (hQ.prod (hQ.subset P.P_mem hQ.points fun _ h ↦ c.sub h)
      (hQ.subset P.P_mem hQ.points fun _ h ↦ c.sub h)) P.le_subset,
    hQ.subset (powersetIn_mem P.P_mem) hQ.power fun _ hS ↦
      let ⟨hSV, hSP⟩ := (mem_powersetIn P.P_mem).mp hS
      (mem_powersetIn Q.P_mem).mpr ⟨hSV, fun _ hx ↦ c.sub (hSP hx)⟩⟩

/-- Extend a generic filter `G` on a complete suborder `c : Cut P Q` to a generic filter `H` on `Q`
with `part P H = G`. -/
theorem exists_generic_extending_cut (V : CTM.{u}) {P Q : ForcingPoset V.carrier}
    (c : Cut P Q) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    ∃ H, ∃ _ : IsGeneric Q H, part P H = G := by
  obtain ⟨H, hH, -⟩ := exists_generic (V.extend P hG) (quotient c hG) (quotient c hG).one_mem_P
  exact ⟨H, generic_of_quotient_generic c hG hH⟩

/-- Iterated `B ↦ powersetIn V (B × B)` inside a transitive model. -/
def iterPowProd (V : Set ZFSet.{u}) [TransitiveModel V] (B : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => B
  | n + 1 => powersetIn V (ZFSet.prod (iterPowProd V B n) (iterPowProd V B n))

/-- `iterPowProd V B n` belongs to `V`. -/
theorem iterPowProd_mem {V : Set ZFSet.{u}} [TransitiveModel V] {B : ZFSet.{u}}
    (hBV : B ∈ V) (n : ℕ) : iterPowProd V B n ∈ V := by
  induction n with
  | zero => exact hBV
  | succ _ ih => exact powersetIn_mem (prod_mem ih ih)

/-- Monotonicity embedding `B_n ↪ B_{n+1}` via `x ↦ {(x, x)}`. -/
theorem iterPowProd_step_inj {V : Set ZFSet.{u}} [TransitiveModel V] {B : ZFSet.{u}}
    (hBV : B ∈ V) (n : ℕ) :
    HasInjectionIn V (iterPowProd V B n) (iterPowProd V B (n + 1)) := by
  let A := iterPowProd V B n; have hAV := iterPowProd_mem hBV n
  have hAA := prod_mem hAV hAV
  refine ⟨ZFSet.pairSep (fun x S ↦ S = {ZFSet.pair x x}) A (powersetIn V (ZFSet.prod A A)),
    pairSep_mem ((by zfdef : Definable2 V fun x S ↦ (∃ z ∈ S, z = ZFSet.pair x x) ∧
      ∀ z ∈ S, z = ZFSet.pair x x).of_iff fun _ _ ↦
        ⟨fun ⟨⟨z, hz, he⟩, hall⟩ ↦ ZFSet.ext fun w ↦
            ⟨fun hw ↦ ZFSet.mem_singleton.mpr (hall w hw),
             fun hw ↦ (ZFSet.mem_singleton.mp hw) ▸ he ▸ hz⟩,
         fun he ↦ by rw [he]; exact ⟨⟨_, ZFSet.mem_singleton.mpr rfl, rfl⟩,
            fun _ h ↦ ZFSet.mem_singleton.mp h⟩⟩) hAV (powersetIn_mem hAA),
    ⟨Filling.pairSep_subset, fun x hx ↦
      ⟨{ZFSet.pair x x}, Filling.pair_mem_pairSep.mpr ⟨hx,
        (mem_powersetIn hAA).mpr ⟨singleton_mem (pair_mem (TransitiveModel.trans hAV hx)
          (TransitiveModel.trans hAV hx)),
          fun _ hz ↦ (ZFSet.mem_singleton.mp hz) ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩⟩, rfl⟩,
        fun _ hS' ↦ (Filling.pair_mem_pairSep.mp hS').2.2⟩⟩,
    fun _ _ _ _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp
      (((Filling.pair_mem_pairSep.mp h1).2.2.symm.trans (Filling.pair_mem_pairSep.mp h2).2.2) ▸
        ZFSet.mem_singleton.mpr rfl))).1⟩

/-- Transitive embedding `B_m ↪ B_n` for `m ≤ n`. -/
theorem iterPowProd_mono_inj {V : Set ZFSet.{u}} [TransitiveModel V] {B : ZFSet.{u}}
    (hBV : B ∈ V) {m n : ℕ} (hmn : m ≤ n) :
    HasInjectionIn V (iterPowProd V B m) (iterPowProd V B n) := by
  induction hmn with
  | refl => exact hasInjectionIn_refl (iterPowProd_mem hBV m)
  | @step k _ ih =>
    exact hasInjectionIn_trans (iterPowProd_mem hBV m) (iterPowProd_mem hBV k)
      (iterPowProd_mem hBV (k + 1)) ih (iterPowProd_step_inj hBV k)

/-- If `B` is closed under pairing, `P.P ↪ B`, and `P^V(B) ↪ C`, then in `V[G]` every `Y ↪ B`
satisfies `P^{V[G]}(Y) ↪ C`. -/
theorem powersetIn_ext_self (V : CTM.{u}) (P : ForcingPoset V.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {B C Y : ZFSet.{u}}
    (hBV : B ∈ V.carrier) (hCV : C ∈ V.carrier)
    (hBB : HasInjectionIn V.carrier (ZFSet.prod B B) B)
    (hP_inj : HasInjectionIn V.carrier P.P B)
    (hpow_B : HasInjectionIn V.carrier (powersetIn V.carrier B) C)
    (hYW : Y ∈ (V.extend P hG).carrier)
    (hY_inj : HasInjectionIn (V.extend P hG).carrier Y B) :
    HasInjectionIn (V.extend P hG).carrier (powersetIn (V.extend P hG).carrier Y) C := by
  let : TransitiveModel V.carrier := V.model
  let : TransitiveModel (V.extend P hG).carrier := (V.extend P hG).model
  have hsub := subset_genericExtension P hG.one_mem
  exact hasInjectionIn_trans (powersetIn_mem hYW) (hsub (powersetIn_mem (prod_mem hBV hBV)))
    (hsub hCV) (powersetIn_inj_of_ext V P hG hBV hP_inj hYW hY_inj)
    (HasInjectionIn.in_larger_model (hasInjectionIn_trans (powersetIn_mem (prod_mem hBV hBV))
      (powersetIn_mem hBV) hCV (powersetIn_inj_of_inj (prod_mem hBV hBV) hBV hBB) hpow_B) hsub)

/-- For `B` closed under pairing with two distinct elements, `P(B) × P(B) ↪ P(B)`. -/
theorem powersetIn_prod_self_inj {V : Set ZFSet.{u}} [TransitiveModel V] {B : ZFSet.{u}}
    (hBV : B ∈ V) (hBB : HasInjectionIn V (ZFSet.prod B B) B)
    (h2 : ∃ a b, a ∈ B ∧ b ∈ B ∧ a ≠ b) :
    HasInjectionIn V (ZFSet.prod (powersetIn V B) (powersetIn V B)) (powersetIn V B) := by
  obtain ⟨a₀, b₀, ha₀, hb₀, hne⟩ := h2
  have ha₀V := TransitiveModel.trans hBV ha₀; have hb₀V := TransitiveModel.trans hBV hb₀
  obtain ⟨ι, hιV, hιf, hιinj⟩ := hBB
  let P := powersetIn V B; have hPV := powersetIn_mem hBV
  let enc (S T : ZFSet.{u}) := ZFSet.sep (fun b ↦
    (∃ x ∈ S, ZFSet.pair (ZFSet.pair x a₀) b ∈ ι) ∨
    (∃ y ∈ T, ZFSet.pair (ZFSet.pair y b₀) b ∈ ι)) B
  have henc : Definable3 V fun S T E ↦ E = enc S T :=
    (by zfdef : Definable3 V fun S T E ↦ ∀ b ∈ V, b ∈ E ↔ b ∈ B ∧
      ((∃ x ∈ S, ZFSet.pair (ZFSet.pair x a₀) b ∈ ι) ∨
        (∃ y ∈ T, ZFSet.pair (ZFSet.pair y b₀) b ∈ ι))).of_iff fun ρ hρ ↦
      ⟨fun h ↦ ext_in (hρ 2) (sep_mem_of_definable (by have := hρ 0; have := hρ 1; zfdef) hBV)
          fun b hb ↦ by rw [h b hb, ZFSet.mem_sep],
       fun h b _ ↦ by rw [h, ZFSet.mem_sep]⟩
  have hcoord {S₁ S₂ T₁ T₂ : ZFSet.{u}} (hEq : enc S₁ T₁ = enc S₂ T₂)
      (hS₁ : S₁ ⊆ B) (hS₂ : S₂ ⊆ B) (hT₂ : T₂ ⊆ B) : S₁ ⊆ S₂ := fun x hx ↦ by
    obtain ⟨b, hb, -⟩ := hιf.2 (ZFSet.pair x a₀) (ZFSet.pair_mem_prod.mpr ⟨hS₁ hx, ha₀⟩)
    have hbB := (ZFSet.pair_mem_prod.mp (hιf.1 hb)).2
    have hm : b ∈ enc S₂ T₂ := hEq ▸ ZFSet.mem_sep.mpr ⟨hbB, .inl ⟨x, hx, hb⟩⟩
    rcases (ZFSet.mem_sep.mp hm).2 with ⟨x', hx', hbx'⟩ | ⟨y', hy', hby'⟩
    · exact (ZFSet.pair_inj.mp (hιinj _ (ZFSet.pair_mem_prod.mpr ⟨hS₁ hx, ha₀⟩)
        _ (ZFSet.pair_mem_prod.mpr ⟨hS₂ hx', ha₀⟩) b hbB hb hbx')).1 ▸ hx'
    · exact (hne (ZFSet.pair_inj.mp (hιinj _ (ZFSet.pair_mem_prod.mpr ⟨hS₁ hx, ha₀⟩)
        _ (ZFSet.pair_mem_prod.mpr ⟨hT₂ hy', hb₀⟩) b hbB hb hby')).2).elim
  have hcoordR {S₁ S₂ T₁ T₂ : ZFSet.{u}} (hEq : enc S₁ T₁ = enc S₂ T₂)
      (hT₁ : T₁ ⊆ B) (hS₂ : S₂ ⊆ B) (hT₂ : T₂ ⊆ B) : T₁ ⊆ T₂ := fun y hy ↦ by
    obtain ⟨b, hb, -⟩ := hιf.2 (ZFSet.pair y b₀) (ZFSet.pair_mem_prod.mpr ⟨hT₁ hy, hb₀⟩)
    have hbB := (ZFSet.pair_mem_prod.mp (hιf.1 hb)).2
    have hm : b ∈ enc S₂ T₂ := hEq ▸ ZFSet.mem_sep.mpr ⟨hbB, .inr ⟨y, hy, hb⟩⟩
    rcases (ZFSet.mem_sep.mp hm).2 with ⟨x', hx', hbx'⟩ | ⟨y', hy', hby'⟩
    · exact (hne (ZFSet.pair_inj.mp (hιinj _ (ZFSet.pair_mem_prod.mpr ⟨hT₁ hy, hb₀⟩)
        _ (ZFSet.pair_mem_prod.mpr ⟨hS₂ hx', ha₀⟩) b hbB hb hbx')).2.symm).elim
    · exact (ZFSet.pair_inj.mp (hιinj _ (ZFSet.pair_mem_prod.mpr ⟨hT₁ hy, hb₀⟩)
        _ (ZFSet.pair_mem_prod.mpr ⟨hT₂ hy', hb₀⟩) b hbB hb hby')).1 ▸ hy'
  refine ⟨ZFSet.pairSep (fun p E ↦ ∃ S ∈ P, ∃ T ∈ P, p = ZFSet.pair S T ∧ E = enc S T)
      (ZFSet.prod P P) P, pairSep_mem (by zfdef [henc]) (prod_mem hPV hPV) hPV,
    ⟨Filling.pairSep_subset, fun p hp ↦ by
      obtain ⟨S, hSP, T, hTP, rfl⟩ := ZFSet.mem_prod.mp hp
      have _ := ((mem_powersetIn hBV).mp hSP).1; have _ := ((mem_powersetIn hBV).mp hTP).1
      exact ⟨enc S T, Filling.pair_mem_pairSep.mpr ⟨hp,
        (mem_powersetIn hBV).mpr ⟨sep_mem_of_definable (by zfdef) hBV, ZFSet.sep_subset⟩,
        S, hSP, T, hTP, rfl, rfl⟩,
        fun _ hE' ↦ by
          obtain ⟨-, -, S', _, T', _, he, rfl⟩ := Filling.pair_mem_pairSep.mp hE'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl⟩⟩,
    fun _ _ _ _ _ _ h1 h2 ↦ by
      obtain ⟨-, -, S₁, hS₁P, T₁, hT₁P, rfl, hE1⟩ := Filling.pair_mem_pairSep.mp h1
      obtain ⟨-, -, S₂, hS₂P, T₂, hT₂P, rfl, hE2⟩ := Filling.pair_mem_pairSep.mp h2
      have hEq := hE1.symm.trans hE2
      have hS₁ := ((mem_powersetIn hBV).mp hS₁P).2; have hS₂ := ((mem_powersetIn hBV).mp hS₂P).2
      have hT₁ := ((mem_powersetIn hBV).mp hT₁P).2; have hT₂ := ((mem_powersetIn hBV).mp hT₂P).2
      rw [ZFSet.ext fun x ↦ ⟨fun h ↦ hcoord hEq hS₁ hS₂ hT₂ h,
            fun h ↦ hcoord hEq.symm hS₂ hS₁ hT₁ h⟩,
          ZFSet.ext fun y ↦ ⟨fun h ↦ hcoordR hEq hT₁ hS₂ hT₂ h,
            fun h ↦ hcoordR hEq.symm hT₂ hS₁ hT₁ h⟩]⟩

/-- Turn a `tc P.P ↪ B₀` bound and `iterPowProd M B₀ 6 ∈ HThetaSpace V θ` into `Fits P θ`. -/
theorem fits_of_tc_inj {V : Set ZFSet.{u}} [TransitiveModel V] {θ B₀ : ZFSet.{u}}
    {P : ForcingPoset V} (hMV : M.carrier ⊆ V) (hB₀M : B₀ ∈ M.carrier) (hθ : HThetaSize V θ)
    (hiter : iterPowProd M.carrier B₀ 6 ∈ HThetaSpace V θ)
    (htc_inj : HasInjectionIn V (tc P.P) B₀)
    (hpow_inj : HasInjectionIn V (powersetIn V P.P) (iterPowProd M.carrier B₀ 6)) :
    Fits P θ := by
  obtain ⟨μ, hμθ, hμInj⟩ := ((mem_heredCardLtIn hθ.mem hθ.regular.1).mp hiter).2
  have hμV := TransitiveModel.trans hθ.mem hμθ
  have h6V := hMV (iterPowProd_mem hB₀M 6)
  have h6μ := hasInjectionIn_trans h6V (tc_mem h6V) hμV
    (hasInjectionIn_of_subset h6V (subset_tc _)) hμInj
  have htc_μ := hasInjectionIn_trans (tc_mem P.P_mem) (hMV hB₀M) hμV htc_inj
    (hasInjectionIn_trans (hMV hB₀M) h6V hμV
      (HasInjectionIn.in_larger_model (iterPowProd_mono_inj hB₀M (Nat.zero_le 6)) hMV) h6μ)
  have hPH := mem_heredCardLtIn_of_subset hθ.mem hθ.regular hθ.omega P.P_mem
    (fun x hx ↦ (mem_heredCardLtIn hθ.mem hθ.regular.1).mpr
      ⟨TransitiveModel.trans P.P_mem hx, μ, hμθ,
        hasInjectionIn_trans (tc_mem (TransitiveModel.trans P.P_mem hx)) (tc_mem P.P_mem) hμV
          (hasInjectionIn_of_subset (tc_mem (TransitiveModel.trans P.P_mem hx))
            fun _ hz ↦ tc_mem_trans (subset_tc P.P hx) hz) htc_μ⟩)
    ⟨μ, hμθ, hasInjectionIn_trans P.P_mem (tc_mem P.P_mem) hμV
      (hasInjectionIn_of_subset P.P_mem (subset_tc P.P)) htc_μ⟩
  exact ⟨hθ, hPH, hθ.subset P.le_mem (hθ.prod hPH hPH) P.le_subset,
    mem_heredCardLtIn_of_subset hθ.mem hθ.regular hθ.omega (powersetIn_mem P.P_mem)
      (fun _ hS ↦ hθ.subset (TransitiveModel.trans (powersetIn_mem P.P_mem) hS) hPH
        ((mem_powersetIn P.P_mem).mp hS).2)
      ⟨μ, hμθ, hasInjectionIn_trans (powersetIn_mem P.P_mem) h6V hμV hpow_inj h6μ⟩⟩

/-- Product of two injections into `B` followed by a pairing injection `B × B ↪ B`. -/
private theorem prod_inj_into_self {V : Set ZFSet.{u}} [TransitiveModel V]
    {X Y B : ZFSet.{u}} (hXV : X ∈ V) (hYV : Y ∈ V) (hBV : B ∈ V)
    (hX : HasInjectionIn V X B) (hY : HasInjectionIn V Y B)
    (hBB : HasInjectionIn V (ZFSet.prod B B) B) :
    HasInjectionIn V (ZFSet.prod X Y) B := by
  obtain ⟨f, _, hff, hfinj⟩ := hX; obtain ⟨g, _, hgf, hginj⟩ := hY
  refine hasInjectionIn_trans (prod_mem hXV hYV) (prod_mem hBV hBV) hBV
    ⟨ZFSet.pairSep (fun p q ↦ ∃ x ∈ X, ∃ y ∈ Y, ∃ a ∈ B, ∃ b ∈ B,
        p = ZFSet.pair x y ∧ q = ZFSet.pair a b ∧ ZFSet.pair x a ∈ f ∧ ZFSet.pair y b ∈ g)
      (ZFSet.prod X Y) (ZFSet.prod B B),
      pairSep_mem (by zfdef) (prod_mem hXV hYV) (prod_mem hBV hBV),
      ⟨Filling.pairSep_subset, fun p hp ↦ by
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
        obtain ⟨a, hax, -⟩ := hff.2 x hx; obtain ⟨b, hby, -⟩ := hgf.2 y hy
        have ha := (ZFSet.pair_mem_prod.mp (hff.1 hax)).2
        have hb := (ZFSet.pair_mem_prod.mp (hgf.1 hby)).2
        exact ⟨ZFSet.pair a b, Filling.pair_mem_pairSep.mpr
          ⟨hp, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, x, hx, y, hy, a, ha, b, hb, rfl, rfl, hax, hby⟩,
          fun _ hq ↦ by
            obtain ⟨_, _, _, _, _, _, _, _, _, _, he, rfl, hf1, hg1⟩ :=
              Filling.pair_mem_pairSep.mp hq
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
            rw [(hff.2 x hx).unique hf1 hax, (hgf.2 y hy).unique hg1 hby]⟩⟩,
      fun _ _ _ _ _ _ h1 h2 ↦ by
        obtain ⟨_, _, x₁, hx₁, y₁, hy₁, a₁, ha₁, b₁, hb₁, rfl, hq1, hf1, hg1⟩ :=
          Filling.pair_mem_pairSep.mp h1
        obtain ⟨_, _, x₂, hx₂, y₂, hy₂, _, _, _, _, rfl, hq2, hf2, hg2⟩ :=
          Filling.pair_mem_pairSep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
        rw [hfinj x₁ hx₁ x₂ hx₂ a₁ ha₁ hf1 hf2, hginj y₁ hy₁ y₂ hy₂ b₁ hb₁ hg1 hg2]⟩ hBB

private theorem powersetIn_inj_prod_self {V : Set ZFSet.{u}} [TransitiveModel V] {B : ZFSet.{u}}
    (hBV : B ∈ V) {b₀ : ZFSet.{u}} (hb₀ : b₀ ∈ B) :
    HasInjectionIn V (powersetIn V B) (powersetIn V (ZFSet.prod B B)) := by
  have hb₀V := TransitiveModel.trans hBV hb₀; have hprodV := prod_mem hBV hBV
  let mk (S : ZFSet.{u}) := ZFSet.sep (fun p ↦ ∃ x ∈ S, p = ZFSet.pair x b₀) (ZFSet.prod B B)
  have hmkM {S : ZFSet.{u}} (hSV : S ∈ V) : mk S ∈ V :=
    sep_mem_of_definable (by have _ := hSV; have _ := hb₀V; zfdef) hprodV
  have hd : Definable2 V fun S T ↦ T = mk S := by
    have hd' : Definable2 V fun S T ↦ ∀ p ∈ V, p ∈ T ↔ p ∈ ZFSet.prod B B ∧
        ∃ x ∈ S, p = ZFSet.pair x b₀ := by have _ := hprodV; have _ := hb₀V; zfdef
    exact hd'.of_iff fun ρ hρ ↦
      ⟨fun h ↦ ext_in (hρ 1) (hmkM (hρ 0)) fun p hp ↦ by
          rw [h p hp]; simp only [mk, ZFSet.mem_sep],
       fun h p _ ↦ by rw [h]; exact ZFSet.mem_sep⟩
  refine ⟨ZFSet.pairSep (fun S T ↦ T = mk S) (powersetIn V B) (powersetIn V (ZFSet.prod B B)),
    pairSep_mem hd (powersetIn_mem hBV) (powersetIn_mem hprodV),
    ⟨Filling.pairSep_subset, fun S hS ↦
      ⟨mk S, Filling.pair_mem_pairSep.mpr ⟨hS,
        (mem_powersetIn hprodV).mpr ⟨hmkM ((mem_powersetIn hBV).mp hS).1, ZFSet.sep_subset⟩,
        rfl⟩, fun _ hT' ↦ (Filling.pair_mem_pairSep.mp hT').2.2⟩⟩,
    fun _ hS₁ _ hS₂ _ _ h1 h2 ↦ ?_⟩
  have hEq := (Filling.pair_mem_pairSep.mp h1).2.2.symm.trans (Filling.pair_mem_pairSep.mp h2).2.2
  have hSub {A C : ZFSet.{u}} (h : mk A = mk C) (hAB : A ⊆ B) : A ⊆ C := fun x hx ↦ by
    have hm : ZFSet.pair x b₀ ∈ mk A :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hAB hx, hb₀⟩, x, hx, rfl⟩
    rw [h] at hm; obtain ⟨_, _, hx', he⟩ := ZFSet.mem_sep.mp hm
    exact (ZFSet.pair_inj.mp he).1 ▸ hx'
  exact ZFSet.ext fun x ↦ ⟨fun h ↦ hSub hEq ((mem_powersetIn hBV).mp hS₁).2 h,
    fun h ↦ hSub hEq.symm ((mem_powersetIn hBV).mp hS₂).2 h⟩

private theorem prod_inj_of_inj {V : Set ZFSet.{u}} [TransitiveModel V] {X Y : ZFSet.{u}}
    (hXV : X ∈ V) (hYV : Y ∈ V) (h : HasInjectionIn V X Y) :
    HasInjectionIn V (ZFSet.prod X X) (ZFSet.prod Y Y) := by
  obtain ⟨f, hfV, hff, hfinj⟩ := h
  refine ⟨ZFSet.pairSep (fun p q ↦ ∃ x₁ ∈ X, ∃ x₂ ∈ X, ∃ y₁ ∈ Y, ∃ y₂ ∈ Y,
      p = ZFSet.pair x₁ x₂ ∧ q = ZFSet.pair y₁ y₂ ∧ ZFSet.pair x₁ y₁ ∈ f ∧ ZFSet.pair x₂ y₂ ∈ f)
    (ZFSet.prod X X) (ZFSet.prod Y Y),
    pairSep_mem (by have _ := hXV; have _ := hYV; have _ := hfV; zfdef)
      (prod_mem hXV hXV) (prod_mem hYV hYV),
    ⟨Filling.pairSep_subset, fun p hp ↦ by
      obtain ⟨x₁, hx₁, x₂, hx₂, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨y₁, hy₁f, -⟩ := hff.2 x₁ hx₁; obtain ⟨y₂, hy₂f, -⟩ := hff.2 x₂ hx₂
      have hy₁ := (ZFSet.pair_mem_prod.mp (hff.1 hy₁f)).2
      have hy₂ := (ZFSet.pair_mem_prod.mp (hff.1 hy₂f)).2
      exact ⟨ZFSet.pair y₁ y₂, Filling.pair_mem_pairSep.mpr
        ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hy₁, hy₂⟩, x₁, hx₁, x₂, hx₂, y₁, hy₁, y₂, hy₂,
          rfl, rfl, hy₁f, hy₂f⟩,
        fun _ hq ↦ by
          obtain ⟨_, _, _, _, _, _, _, _, _, _, he, rfl, hf1, hf2⟩ := Filling.pair_mem_pairSep.mp hq
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          rw [(hff.2 x₁ hx₁).unique hf1 hy₁f, (hff.2 x₂ hx₂).unique hf2 hy₂f]⟩⟩,
    fun _ _ _ _ _ _ h1 h2 ↦ by
      obtain ⟨_, _, x₁, hx₁, x₂, hx₂, y₁, hy₁, y₂, hy₂, rfl, hq1, hf1, hf2⟩ :=
        Filling.pair_mem_pairSep.mp h1
      obtain ⟨_, _, x₁', hx₁', x₂', hx₂', _, _, _, _, rfl, hq2, hf1', hf2'⟩ :=
        Filling.pair_mem_pairSep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
      rw [hfinj x₁ hx₁ x₁' hx₁' y₁ hy₁ hf1 hf1', hfinj x₂ hx₂ x₂' hx₂' y₂ hy₂ hf2 hf2']⟩

private theorem iterPow_fits_of_card {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
    {B₀ γ θ : ZFSet.{u}} {P : ForcingPoset V} (hMV : M.carrier ⊆ V)
    (hB₀M : B₀ ∈ M.carrier) (hγM : γ ∈ M.carrier) (hγO : γ.IsOrdinal)
    (hγB : HasInjectionIn M.carrier γ B₀) (hcard : cardIn V (tc P.P) ∈ γ)
    (hθV : HThetaSize V θ) (hiterV : iterPowProd M.carrier B₀ 6 ∈ HThetaSpace V θ)
    (hB0_1 : ∀ Y ∈ V, HasInjectionIn V Y B₀ →
      HasInjectionIn V (powersetIn V Y) (iterPowProd M.carrier B₀ 1)) :
    HasInjectionIn V P.P B₀ ∧ Fits P θ := by
  have htc_B := hasInjectionIn_trans (tc_mem P.P_mem) (cardIn_mem (tc_mem P.P_mem)) (hMV hB₀M)
    (hasInjectionIn_cardIn (tc_mem P.P_mem))
    (hasInjectionIn_trans (cardIn_mem (tc_mem P.P_mem)) (hMV hγM) (hMV hB₀M)
      (hasInjectionIn_of_subset (cardIn_mem (tc_mem P.P_mem))
        fun _ hx ↦ hγO.isTransitive _ hcard hx)
      (HasInjectionIn.in_larger_model hγB hMV))
  have hP_B := hasInjectionIn_trans P.P_mem (tc_mem P.P_mem) (hMV hB₀M)
    (hasInjectionIn_of_subset P.P_mem (subset_tc _)) htc_B
  exact ⟨hP_B, fits_of_tc_inj hMV hB₀M hθV hiterV htc_B
    (hasInjectionIn_trans (powersetIn_mem P.P_mem) (hMV (iterPowProd_mem hB₀M 1))
      (hMV (iterPowProd_mem hB₀M 6)) (hB0_1 _ P.P_mem hP_B)
      (HasInjectionIn.in_larger_model (iterPowProd_mono_inj hB₀M (m := 1) (n := 6) (by decide))
        hMV))⟩

/-- Clean 3-step `HThetaSize`, `Fits`, and `binPairs` power-set tower across `M → N → W → U`. -/
theorem iterPow_three_step_bounds {hP : PowerBase M} (sd : SourceData hP)
    {B₀ γ_hor γ_ord θ : ZFSet.{u}}
    (hB₀M : B₀ ∈ M.carrier) (hB₀Card : IsCardinalIn M.carrier B₀)
    (hB₀W : ZFSet.omega.{u} ⊆ B₀) (hB₀2 : aleph2In M.carrier ⊆ B₀)
    (hR_B : HasInjectionIn M.carrier (tc (symPrep M.carrier (aleph2In M.carrier)
      aleph2In_mem).P) B₀)
    (hγ_horM : γ_hor ∈ M.carrier) (hγ_ordM : γ_ord ∈ M.carrier)
    (hγ_hor_O : γ_hor.IsOrdinal) (hγ_ord_O : γ_ord.IsOrdinal)
    (hγ_hor_B : HasInjectionIn M.carrier γ_hor B₀) (hγ_ord_B : HasInjectionIn M.carrier γ_ord B₀)
    (hγ_hor : ∀ G (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G),
      cardIn (M.extend _ hg).carrier (tc ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P) ∈
        γ_hor)
    (hγ_ord : ∀ G (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G),
      ∀ H (hH : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H),
        cardIn ((sd.toSource.layout hg).world hH).carrier
          (tc ((sd.toSource.layout hg).order hH).P) ∈ γ_ord)
    (hθM : HThetaSize M.carrier θ) (hiter : iterPowProd M.carrier B₀ 6 ∈ HThetaSpace M.carrier θ) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    Fits R θ ∧ ∀ G (hg : IsGeneric R G),
      let N := M.extend R hg; let L := sd.toSource.layout hg; let hκδ := sd.toSource.last hg
      HThetaSize N.carrier θ ∧ Fits (L.hor hκδ) θ ∧ ∀ H (hH : IsGeneric (L.hor hκδ) H),
        let W := L.world hH
        HThetaSize W.carrier θ ∧ Fits (L.order hH) θ ∧ ∀ J (hJ : IsGeneric (L.order hH) J),
          let U := W.extend (L.order hH) hJ
          letI : TransitiveModel U.carrier := U.model
          HThetaSize U.carrier θ ∧
          powersetIn U.carrier (binPairs U.carrier) ∈ HThetaSpace U.carrier θ ∧
          powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈
            HThetaSpace U.carrier θ := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  have hBB := hasInjectionIn_card_prod_self hB₀M hB₀Card hB₀W
  have hB1M := iterPowProd_mem hB₀M 1; have hB2M := iterPowProd_mem hB₀M 2
  have hB6M := iterPowProd_mem hB₀M 6
  have hP0_1 := powersetIn_inj_prod_self hB₀M (hB₀W ZFSet.omega_zero)
  have hB1_0 : HasInjectionIn M.carrier (iterPowProd M.carrier B₀ 1) (powersetIn M.carrier B₀) :=
    powersetIn_inj_of_inj (prod_mem hB₀M hB₀M) hB₀M hBB
  have hB₀_2 : ∃ a b, a ∈ B₀ ∧ b ∈ B₀ ∧ a ≠ b :=
    ⟨∅, insert ∅ ∅, hB₀W ZFSet.omega_zero, hB₀W (ZFSet.omega_succ ZFSet.omega_zero), fun he ↦ by
      have hm : ∅ ∈ insert ∅ ∅ := ZFSet.mem_insert ∅ ∅
      rw [← he] at hm; exact ZFSet.notMem_empty ∅ hm⟩
  have hB1_prod : HasInjectionIn M.carrier
      (ZFSet.prod (iterPowProd M.carrier B₀ 1) (iterPowProd M.carrier B₀ 1))
      (iterPowProd M.carrier B₀ 1) :=
    hasInjectionIn_trans (prod_mem hB1M hB1M)
      (prod_mem (powersetIn_mem hB₀M) (powersetIn_mem hB₀M)) hB1M
      (prod_inj_of_inj hB1M (powersetIn_mem hB₀M) hB1_0)
      (hasInjectionIn_trans (prod_mem (powersetIn_mem hB₀M) (powersetIn_mem hB₀M))
        (powersetIn_mem hB₀M) hB1M (powersetIn_prod_self_inj hB₀M hBB hB₀_2) hP0_1)
  have hP1_2 := powersetIn_inj_prod_self hB1M ((mem_powersetIn (prod_mem hB₀M hB₀M)).mpr
    ⟨empty_mem _, ZFSet.empty_subset _⟩)
  have hiter_up {V : Set ZFSet.{u}} [TransitiveModel V] (hMV : M.carrier ⊆ V)
      (hθV : HThetaSize V θ) : iterPowProd M.carrier B₀ 6 ∈ HThetaSpace V θ := by
    obtain ⟨h6M, μ, hμθ, hμi⟩ := (mem_heredCardLtIn hθM.mem hθM.regular.1).mp hiter
    exact (mem_heredCardLtIn hθV.mem hθV.regular.1).mpr
      ⟨hMV h6M, μ, hμθ, HasInjectionIn.in_larger_model hμi hMV⟩
  have hR_P_B := hasInjectionIn_trans R.P_mem (tc_mem R.P_mem) hB₀M
    (hasInjectionIn_of_subset R.P_mem (subset_tc R.P)) hR_B
  have hR_fits := fits_of_tc_inj subset_rfl hB₀M hθM hiter hR_B
    (hasInjectionIn_trans (powersetIn_mem R.P_mem) hB1M hB6M
      (hasInjectionIn_trans (powersetIn_mem R.P_mem) (powersetIn_mem hB₀M) hB1M
        (powersetIn_inj_of_inj R.P_mem hB₀M hR_P_B) hP0_1)
      (iterPowProd_mono_inj hB₀M (m := 1) (n := 6) (by decide)))
  refine ⟨hR_fits, fun G hg ↦ ?_⟩
  let N := M.extend R hg; let L := sd.toSource.layout hg; let hκδ := sd.toSource.last hg
  have hsub_MN : M.carrier ⊆ N.carrier := subset_genericExtension R hg.one_mem
  have h1N := sd.toSource.first hg
  have hθN : HThetaSize N.carrier θ :=
    ⟨hsub_MN hθM.mem, isRegularCardinalIn_of_mem_heredCardLtIn M R hR_fits.mem hR_fits.regular
      hR_fits.omega hR_fits.points hg, h1N ▸ hθM.large⟩
  have hiterN := hiter_up (V := N.carrier) hsub_MN hθN
  have hB0_N_1 (Y : ZFSet.{u}) (hYN : Y ∈ N.carrier) (hYB : HasInjectionIn N.carrier Y B₀) :=
    powersetIn_ext_self M R hg hB₀M hB1M hBB hR_P_B hP0_1 hYN hYB
  have hB1_N_2 (Y : ZFSet.{u}) (hYN : Y ∈ N.carrier)
      (hYB : HasInjectionIn N.carrier Y (iterPowProd M.carrier B₀ 1)) :=
    powersetIn_ext_self M R hg hB1M hB2M hB1_prod
      (hasInjectionIn_trans R.P_mem hB₀M hB1M hR_P_B
        (iterPowProd_mono_inj hB₀M (m := 0) (n := 1) (by decide)))
      hP1_2 hYN hYB
  obtain ⟨hhor_P_B, hhor_fits⟩ := iterPow_fits_of_card hsub_MN hB₀M hγ_horM hγ_hor_O hγ_hor_B
    (hγ_hor G hg) hθN hiterN hB0_N_1
  refine ⟨hθN, hhor_fits, fun H hH ↦ ?_⟩
  let W := L.world hH
  have hsub_NW : N.carrier ⊆ W.carrier := subset_genericExtension _ hH.one_mem
  have hsub_MW : M.carrier ⊆ W.carrier := hsub_MN.trans hsub_NW
  have h1W := (ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hκδ) hH).trans h1N
  have hθW : HThetaSize W.carrier θ :=
    ⟨hsub_MW hθM.mem, isRegularCardinalIn_of_mem_heredCardLtIn N (L.hor hκδ) hθN.mem hθN.regular
      hθN.omega hhor_fits.points hH, h1W ▸ hθM.large⟩
  have hiterW := hiter_up (V := W.carrier) hsub_MW hθW
  have hB0_W_1 (Y : ZFSet.{u}) (hYW : Y ∈ W.carrier) (hYB : HasInjectionIn W.carrier Y B₀) :=
    powersetIn_ext_self N (L.hor hκδ) hH (hsub_MN hB₀M) (hsub_MN hB1M)
      (HasInjectionIn.in_larger_model hBB hsub_MN) hhor_P_B
      (hB0_N_1 B₀ (hsub_MN hB₀M) (hasInjectionIn_refl (hsub_MN hB₀M))) hYW hYB
  have hB1_W_2 (Y : ZFSet.{u}) (hYW : Y ∈ W.carrier)
      (hYB : HasInjectionIn W.carrier Y (iterPowProd M.carrier B₀ 1)) :=
    powersetIn_ext_self N (L.hor hκδ) hH (hsub_MN hB1M) (hsub_MN hB2M)
      (HasInjectionIn.in_larger_model hB1_prod hsub_MN)
      (hasInjectionIn_trans (L.hor hκδ).P_mem (hsub_MN hB₀M) (hsub_MN hB1M) hhor_P_B
        (HasInjectionIn.in_larger_model (iterPowProd_mono_inj hB₀M (m := 0) (n := 1) (by decide))
          hsub_MN))
      (hB1_N_2 _ (hsub_MN hB1M) (hasInjectionIn_refl (hsub_MN hB1M))) hYW hYB
  obtain ⟨hord_P_B, hord_fits⟩ := iterPow_fits_of_card hsub_MW hB₀M hγ_ordM hγ_ord_O hγ_ord_B
    (hγ_ord G hg H hH) hθW hiterW hB0_W_1
  refine ⟨hθW, hord_fits, fun J hJ ↦ ?_⟩
  let U := W.extend (L.order hH) hJ
  have hsub_WU : W.carrier ⊆ U.carrier := subset_genericExtension _ hJ.one_mem
  have hsub_MU : M.carrier ⊆ U.carrier := hsub_MW.trans hsub_WU
  obtain ⟨X₁, hX₁⟩ := sd.guided hg
  have h1U := (omegaCovers_of_noNew_aleph2CC _ _ (noNew_of_quiet ((hX₁.preserved hκδ).quiet hH))
    (layout_order_aleph2CC sd hg hX₁ hκδ (by rw [sd.toSource.second hg]) hH) hJ).aleph1.trans h1W
  have hregU : IsRegularCardinalIn U.carrier θ :=
    isRegularCardinalIn_of_mem_heredCardLtIn W (L.order hH) hθW.mem hθW.regular
      hθW.omega hord_fits.points hJ
  have hθU : HThetaSize U.carrier θ := ⟨hsub_MU hθM.mem, hregU, h1U ▸ hθM.large⟩
  have hiterU := hiter_up (V := U.carrier) hsub_MU hθU
  have hB0_U_1 (Y : ZFSet.{u}) (hYU : Y ∈ U.carrier) (hYB : HasInjectionIn U.carrier Y B₀) :=
    powersetIn_ext_self W (L.order hH) hJ (hsub_MW hB₀M) (hsub_MW hB1M)
      (HasInjectionIn.in_larger_model hBB hsub_MW) hord_P_B
      (hB0_W_1 B₀ (hsub_MW hB₀M) (hasInjectionIn_refl (hsub_MW hB₀M))) hYU hYB
  have hB1_U_2 (Y : ZFSet.{u}) (hYU : Y ∈ U.carrier)
      (hYB : HasInjectionIn U.carrier Y (iterPowProd M.carrier B₀ 1)) :=
    powersetIn_ext_self W (L.order hH) hJ (hsub_MW hB1M) (hsub_MW hB2M)
      (HasInjectionIn.in_larger_model hB1_prod hsub_MW)
      (hasInjectionIn_trans (L.order hH).P_mem (hsub_MW hB₀M) (hsub_MW hB1M) hord_P_B
        (HasInjectionIn.in_larger_model (iterPowProd_mono_inj hB₀M (m := 0) (n := 1) (by decide))
          hsub_MW))
      (hB1_W_2 _ (hsub_MW hB1M) (hasInjectionIn_refl (hsub_MW hB1M))) hYU hYB
  have h2U := TransitiveModel.trans (M := U.carrier) omega_mem (zfNat_mem_omega 2)
  have hBP_B1 := hasInjectionIn_trans binPairs_mem (powersetIn_mem (hsub_MU hB₀M)) (hsub_MU hB1M)
    (powersetIn_inj_of_inj (prod_mem aleph1In_mem h2U) (hsub_MU hB₀M)
      (hasInjectionIn_trans (prod_mem aleph1In_mem h2U)
        (prod_mem (hsub_MU hB₀M) (hsub_MU hB₀M)) (hsub_MU hB₀M)
        (hasInjectionIn_of_subset (prod_mem aleph1In_mem h2U) fun p hp ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp
          exact ZFSet.pair_mem_prod.mpr
            ⟨hB₀2 (isOrdinal_aleph2In.mem_trans (h1U ▸ ha) aleph1In_mem_aleph2In),
             hB₀W (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb)⟩)
        (HasInjectionIn.in_larger_model hBB hsub_MU)))
    (hB0_U_1 B₀ (hsub_MU hB₀M) (hasInjectionIn_refl (hsub_MU hB₀M)))
  have hBPω_B1 := prod_inj_into_self binPairs_mem omega_mem (hsub_MU hB1M) hBP_B1
    (hasInjectionIn_trans omega_mem (hsub_MU hB₀M) (hsub_MU hB1M)
      (hasInjectionIn_of_subset omega_mem hB₀W)
      (HasInjectionIn.in_larger_model (iterPowProd_mono_inj hB₀M (m := 0) (n := 1) (by decide))
        hsub_MU))
    (HasInjectionIn.in_larger_model hB1_prod hsub_MU)
  obtain ⟨μ, hμθ, hμInj⟩ := ((mem_heredCardLtIn hθU.mem hθU.regular.1).mp hiterU).2
  have hμU := TransitiveModel.trans hθU.mem hμθ
  have h6μ := hasInjectionIn_trans (hsub_MU hB6M) (tc_mem (hsub_MU hB6M)) hμU
    (hasInjectionIn_of_subset (hsub_MU hB6M) (subset_tc _)) hμInj
  have h1H := ordinal_mem_heredCardLtIn hθU.mem hθU.regular.1 (h1U ▸ hθM.large)
  have hωH := hθU.down h1H omega_mem_aleph1In
  have hBPH := mem_heredCardLtIn_of_subset hθU.mem hθU.regular hθU.omega binPairs_mem
    (fun s hs ↦ hθU.subset (TransitiveModel.trans binPairs_mem hs)
      (hθU.prod h1H (hθU.down hωH (zfNat_mem_omega 2)))
      ((mem_powersetIn (prod_mem aleph1In_mem h2U)).mp hs).2)
    ⟨μ, hμθ, hasInjectionIn_trans binPairs_mem (hsub_MU hB1M) hμU hBP_B1
      (hasInjectionIn_trans (hsub_MU hB1M) (hsub_MU hB6M) hμU
        (HasInjectionIn.in_larger_model (iterPowProd_mono_inj hB₀M (m := 1) (n := 6) (by decide))
          hsub_MU) h6μ)⟩
  refine ⟨hθU,
    mem_heredCardLtIn_of_subset hθU.mem hθU.regular hθU.omega (powersetIn_mem binPairs_mem)
      (fun _ hS ↦ hθU.subset (TransitiveModel.trans (powersetIn_mem binPairs_mem) hS) hBPH
        ((mem_powersetIn binPairs_mem).mp hS).2)
      ⟨μ, hμθ, hasInjectionIn_trans (powersetIn_mem binPairs_mem) (hsub_MU hB2M) hμU
        (hB1_U_2 _ binPairs_mem hBP_B1)
        (hasInjectionIn_trans (hsub_MU hB2M) (hsub_MU hB6M) hμU
          (HasInjectionIn.in_larger_model (iterPowProd_mono_inj hB₀M (m := 2) (n := 6) (by decide))
            hsub_MU) h6μ)⟩,
    mem_heredCardLtIn_of_subset hθU.mem hθU.regular hθU.omega
      (powersetIn_mem (prod_mem binPairs_mem omega_mem))
      (fun _ hS ↦ hθU.subset
        (TransitiveModel.trans (powersetIn_mem (prod_mem binPairs_mem omega_mem)) hS)
        (hθU.prod hBPH hωH) ((mem_powersetIn (prod_mem binPairs_mem omega_mem)).mp hS).2)
      ⟨μ, hμθ, hasInjectionIn_trans (powersetIn_mem (prod_mem binPairs_mem omega_mem))
        (hsub_MU hB2M) hμU (hB1_U_2 _ (prod_mem binPairs_mem omega_mem) hBPω_B1)
        (hasInjectionIn_trans (hsub_MU hB2M) (hsub_MU hB6M) hμU
          (HasInjectionIn.in_larger_model (iterPowProd_mono_inj hB₀M (m := 2) (n := 6) (by decide))
            hsub_MU) h6μ)⟩⟩

end TopologyByExample.Forcing.CaptureFinal
