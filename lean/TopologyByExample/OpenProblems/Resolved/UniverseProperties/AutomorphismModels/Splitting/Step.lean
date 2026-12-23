/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Codes
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Filtration
import TopologyByExample.Forcing.Layer020

/-!
# One step of the construction of the tower

Let `W` be filtered by models `N ε`, `ε < ω₁`, and let the function `F` in `W` lift an automorphism
of the subsets of `ω` modulo finite sets which reflects to all models `N ε`. Let `g` code a
countable tower such that `F` is induced on the complement of no member, and let `y` code a name. If
the complements split in the sense of `Splits`, then for all late `ε` the tower can be continued by
a set which is generic over `N ε` and defeats the name (`exists_step`). The relation between the
codes is definable in `W` (`stepOK_def`), so the step can be used in a recursion in `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller

/-- Some relation in `W` induces `Φ` on the subsets of `a` in `W`. -/
@[expose] def Ind (W : Set ZFSet.{u}) (Φ : Set ℕ → Set ℕ) (a : Set ℕ) : Prop :=
  ∃ h, FilterMiller.Real W h ∧ InducedOn W Φ a h

/-- Outside each countable tower which leaves out sets on which `Φ` is not induced, there are two
disjoint sets on which `Φ` is not induced. -/
@[expose] def Splits (W : Set ZFSet.{u}) (Φ : Set ℕ → Set ℕ) : Prop :=
  ∀ t : ℕ → Cond, TowerIn W t → (∀ k, ¬ Ind W Φ (t k).1ᶜ) → ∃ E C : Set ℕ,
    FilterMiller.Real W E ∧ FilterMiller.Real W C ∧ Disjoint E C ∧
      (∀ k, ((t k).1 ∩ E).Finite ∧ ((t k).1 ∩ C).Finite) ∧ ¬ Ind W Φ E ∧ ¬ Ind W Φ C

/-- The function `F` in `W` lifts an automorphism which reflects to all models of the
filtration. -/
structure Reflecting (W : Set ZFSet.{u}) [TransitiveModel W] (N : ZFSet.{u} → Set ZFSet.{u})
    [∀ ε, TransitiveModel (N ε)] (F : ZFSet.{u}) : Prop where
  /-- The function belongs to `W`. -/
  mem : F ∈ W
  /-- It is a function on the subsets of `ω`. -/
  func : ZFSet.IsFunc (powersetIn W ZFSet.omega) (powersetIn W ZFSet.omega) F
  /-- It lifts an automorphism. -/
  lifts : LiftsAut (powersetIn W ZFSet.omega) ZFSet.omega F
  /-- It reflects to the models of the filtration. -/
  reflects : ∀ ε ∈ aleph1In W, ReflectsTo (N ε) F
  /-- The induced parts are the same in these models. -/
  isLocal : ∀ ε ∈ aleph1In W, LocalTo (N ε) W (ofFun F)

/-- The code `g` gives a tower which leaves out sets on which `Φ` is not induced. -/
structure Regular (W : Set ZFSet.{u}) (Φ : Set ℕ → Set ℕ) (g : Set (ℕ × ℕ × ℕ)) : Prop where
  /-- The code gives a tower. -/
  tower : IsTower (range (stream g))
  /-- The automorphism is not induced on the complements of the members. -/
  large : ∀ k, ¬ Ind W Φ (stream g k).1ᶜ

/-- The set `part ℕ 1 u` and the domain `part ℕ 0 u` continue the tower with the code `g`,
generically over `N`, and defeat the name with the code `y`. -/
structure StepOK (W N : Set ZFSet.{u}) (Φ : Set ℕ → Set ℕ) (g : Set (ℕ × ℕ × ℕ))
    (y u : Set (ℕ × ℕ)) : Prop where
  /-- The new domain contains the earlier ones modulo finite sets. -/
  sub : ∀ k, ∀ᶠ n in atTop, n ∈ (stream g k).1 → n ∈ part ℕ 0 u
  /-- The new set codes the tower. -/
  codes : Codes (part ℕ 1 u) (range (stream g))
  /-- The new set is generic. -/
  generic : GenericFor N (stream g) (part ℕ 1 u)
  /-- The automorphism is not induced on the complement of the new domain. -/
  large : ¬ Ind W Φ (part ℕ 0 u)ᶜ
  /-- If `y` codes a name, then no finite change of the new set gives by this name the image of the
  new member of the tower. -/
  kills : Valid g y → ∀ ρ : Finset ℕ, ¬ Φ (part ℕ 1 u ∩ part ℕ 0 u) =*
    (nameOf y).val (towerPoset (range (stream g))) (symmDiff (part ℕ 1 u) ρ) ∩ Φ (part ℕ 0 u)

variable {W : Set ZFSet.{u}} [TransitiveModel W] {N : ZFSet.{u} → Set ZFSet.{u}}
  [∀ ε, TransitiveModel (N ε)] {F : ZFSet.{u}}

/-! ### Existence -/

private theorem dummy {N : Set ZFSet.{u}} [TransitiveModel N] {t : ℕ → Cond} :
    NameIn N t ⟨fun _ _ ↦ True, fun _ _ ↦ False⟩ :=
  ⟨STerm.real (.setOf (.prop' True)), STerm.real (.setOf (.prop' False))⟩

/-- **The step of the construction.** -/
theorem exists_step (hN : Filtration W N) (hF : Reflecting W N F) (hS : Splits W (ofFun F))
    {g : Set (ℕ × ℕ × ℕ)} {y : Set (ℕ × ℕ)} (hg : FilterMiller.Real W g)
    (hy : FilterMiller.Real W y) (hr : Regular W (ofFun F) g) :
    ∃ η ∈ aleph1In W, ∀ ε ∈ aleph1In W, η ⊆ ε →
      ∃ u, FilterMiller.Real W u ∧ StepOK W (N ε) (ofFun F) g y u := by
  obtain ⟨E, C, hE, hC, hEC, hf, hEi, hCi⟩ := hS _ (towerIn_stream hg hr.tower) hr.large
  obtain ⟨η₁, h1, hb1⟩ := hN.exists_bound_real hg
  obtain ⟨η₂, h2, hb2⟩ := hN.exists_bound_real hy
  obtain ⟨η₃, h3, hb3⟩ := hN.exists_bound_real hE
  refine ⟨η₁ ∪ (η₂ ∪ η₃), union_mem_aleph1In h1 (union_mem_aleph1In h2 h3), fun ε hε hs ↦ ?_⟩
  have hgN := hb1 ε hε fun x hx ↦ hs (ZFSet.mem_union.mpr (.inl hx))
  have hyN := hb2 ε hε fun x hx ↦ hs (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl hx))))
  have hEN := hb3 ε hε fun x hx ↦ hs (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr hx))))
  have hFf := isFunction_of_isFunc hF.func
  obtain ⟨hΦ, -, -⟩ := (ReflectsTo.self hF.mem hF.func hF.lifts).partialAut hFf
  obtain ⟨-, hm, hs⟩ := (hF.reflects ε hε).partialAut hFf
  have hsub := hN.sub ε hε
  have hn := (hF.isLocal ε hε).not_induced hsub hEN hEi
  obtain ⟨x, hxW, hx⟩ := hN.cohen ε hε
  have ht := towerIn_stream hgN hr.tower
  have key : ∃ X, FilterMiller.Real W X ∧ Codes X (range (stream g)) ∧
      GenericFor (N ε) (stream g) X ∧ (Valid g y → ∀ ρ : Set ℕ, ρ.Finite →
        ¬ ofFun F (X ∩ E) =* (nameOf y).val (towerPoset (range (stream g))) (symmDiff X ρ) ∩
          ofFun F E) := by
    by_cases hv : Valid g y
    · obtain ⟨X, h1, h2, h3, h4⟩ := ht.exists_generic_killing hEN (fun k ↦ (hf k).1) hsub hx hxW
        (nameIn_nameOf hgN hyN) hv.coherent hv.dense hΦ hm hs hn
      exact ⟨X, h1, h2, h3, fun _ ↦ h4⟩
    · obtain ⟨X, h1, h2, h3, -⟩ := ht.exists_generic_killing hEN (fun k ↦ (hf k).1) hsub hx hxW
        dummy ⟨fun _ _ _ _ _ _ h ↦ h, fun _ _ _ _ _ _ h ↦ h, fun _ _ _ _ h ↦ h⟩
        (fun _ p hp ↦ ⟨p, hp, .refl p, .inl trivial⟩) hΦ hm hs hn
      exact ⟨X, h1, h2, h3, fun h ↦ (hv h).elim⟩
  obtain ⟨X, hX, h4, h5, h6⟩ := key
  let u : Set (ℕ × ℕ) := {p | (p.1 = 0 ∧ p.2 ∉ C) ∨ (p.1 = 1 ∧ p.2 ∈ X)}
  have hu0 : part ℕ 0 u = Cᶜ := by
    ext n
    simp [part, u, Coded.enc]
  have hu1 : part ℕ 1 u = X := by
    ext n
    simp [part, u, Coded.enc]
  refine ⟨u, STerm.real (by adef []), fun k ↦ ?_, hu1.symm ▸ h4, hu1.symm ▸ h5, ?_,
    fun hv ρ h ↦ ?_⟩
  · have := (hf k).2.eventually_cofinite_notMem
    rw [Nat.cofinite_eq_atTop] at this
    filter_upwards [this] with n hn h1
    rw [hu0]
    exact fun h2 ↦ hn ⟨h1, h2⟩
  · rwa [hu0, compl_compl]
  · rw [hu0, hu1] at h
    have hCc : FilterMiller.Real W Cᶜ := STerm.real (.compl (.const hC))
    have hEsub : E ⊆ Cᶜ := hEC.subset_compl_right
    have h7 := hΦ.inter _ (real_inter hX hCc) _ hE
    have h8 := hΦ.inter _ hCc _ hE
    rw [inter_assoc, inter_eq_right.mpr hEsub] at h7
    rw [inter_eq_right.mpr hEsub] at h8
    refine h6 hv ρ ρ.finite_toSet ?_
    rw [almostEq_iff_eventually] at h h7 h8 ⊢
    filter_upwards [h, h7, h8] with n h h7 h8
    simp only [mem_inter_iff] at h h7 h8 ⊢
    rw [h7, h]
    tauto

/-! ### Definability -/

theorem genericFor_iff {N : Set ZFSet.{u}} {t : ℕ → Cond} {X : Set ℕ} :
    GenericFor N t X ↔ ∀ D : Set Idx, FilterMiller.Real N D →
      (∀ i : Idx, ∃ i' : Idx, i' ∈ D ∧ Extends (cond t i') (cond t i)) →
        ∀ ρ : Finset ℕ, ∃ i : Idx, i ∈ D ∧ Fits (cond t i) {n | ¬ (n ∈ X ↔ n ∈ ρ)} := by
  have he (X : Set ℕ) (ρ : Finset ℕ) : {n | ¬ (n ∈ X ↔ n ∈ ρ)} = symmDiff X ρ := by
    ext n
    simp only [mem_ofPred_eq, mem_symmDiff, Finset.mem_coe]
    tauto
  simp only [he]
  refine forall_congr' fun D ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦ ⟨fun h ρ ↦ ?_,
    fun h X' hX' ↦ ?_⟩
  · refine h _ ?_
    rw [symmDiff_symmDiff_cancel_left]
    exact ρ.finite_toSet
  · have := h hX'.toFinset
    rwa [hX'.coe_toFinset, symmDiff_symmDiff_cancel_left] at this

theorem ind_def (hF : F ∈ W)
    (hf : ZFSet.IsFunc (powersetIn W ZFSet.omega) (powersetIn W ZFSet.omega) F)
    {a : (ℕ → ZFSet.{u}) → Set ℕ} (ha : STerm W a) :
    DefinablePred W (fun ρ ↦ Ind W (ofFun F) (a ρ)) :=
  ex_real (InducedOn.definable hF hf ha.shift (.ofDef (.var 0)))

theorem regular_def (hF : F ∈ W)
    (hf : ZFSet.IsFunc (powersetIn W ZFSet.omega) (powersetIn W ZFSet.omega) F)
    {g : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ × ℕ)} (hg : STerm W g) :
    DefinablePred W (fun ρ ↦ Regular W (ofFun F) (g ρ)) := by
  have h1 : STerm W (fun ρ : ℕ → ZFSet.{u} ↦ (stream (g fun n ↦ ρ (n + 1)) (de ℕ (ρ 0))).1) :=
    stream_dom hg.shift.shift (.ofDef (.var 1)) (.ofDef (.var 0))
  have h : DefinablePred W (fun ρ ↦ IsTower (range (stream (g ρ))) ∧
      ∀ k, ¬ Ind W (ofFun F) (stream (g ρ) k).1ᶜ) :=
    .and (isTower_def hg) (all_coded (ind_def hF hf h1.compl).not)
  exact h.of_iff fun _ _ ↦ ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.tower, h.large⟩⟩

/-- The relation of one step is definable in `W`. -/
theorem stepOK_def (hN : Filtration W N) (hF : F ∈ W)
    (hf : ZFSet.IsFunc (powersetIn W ZFSet.omega) (powersetIn W ZFSet.omega) F)
    {e : (ℕ → ZFSet.{u}) → ZFSet.{u}} (he : DefTerm W e)
    {g : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ × ℕ)} (hg : STerm W g)
    {y u : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} (hy : STerm W y) (hu : STerm W u) :
    DefinablePred W (fun ρ ↦ e ρ ∈ aleph1In W ∧
      StepOK W (N (e ρ)) (ofFun F) (g ρ) (y ρ) (u ρ)) := by
  have hB := part_sterm (α := ℕ) hu 0
  have hX := part_sterm (α := ℕ) hu 1
  have hO := aleph1In_mem (M := W)
  have hch {S : (ℕ → ZFSet.{u}) → Set ℕ} (hS : STerm W S) : STerm W (fun ρ : ℕ → ZFSet.{u} ↦
      {n : ℕ | ¬ (n ∈ S (fun n ↦ ρ (n + 1)) ↔ n ∈ de (Finset ℕ) (ρ 0))}) :=
    .setOf (.not (.iff (Term.mem (.ofDef (.var 0)) hS.shift.shift)
      (Term.finMem (.ofDef (.var 0)) (.ofDef (.var 1)))))
  have h1 : DefinablePred W (fun ρ ↦ ∀ k : ℕ, ∃ m : ℕ, ∀ n : ℕ, m ≤ n →
      n ∈ (stream (g ρ) k).1 → n ∈ part ℕ 0 (u ρ)) :=
    all_coded (ex_coded (all_coded (.imp (Term.le (.ofDef (.var 1)) (.ofDef (.var 0)))
      (.imp (stream_dom hg.shift.shift.shift (.ofDef (.var 2)) (.ofDef (.var 0)))
        (Term.mem (.ofDef (.var 0)) hB.shift.shift.shift)))))
  have h3 : DefinablePred W (fun ρ ↦ ∀ D : Set Idx, FilterMiller.Real W D →
      (e ρ ∈ aleph1In W ∧ FilterMiller.Real (N (e ρ)) D) →
      (∀ i : Idx, ∃ i' : Idx, i' ∈ D ∧
        Extends (cond (stream (g ρ)) i') (cond (stream (g ρ)) i)) →
      ∀ σ : Finset ℕ, ∃ i : Idx, i ∈ D ∧
        Fits (cond (stream (g ρ)) i) {n | ¬ (n ∈ part ℕ 1 (u ρ) ↔ n ∈ σ)}) := by
    have hD : STerm W (fun ρ : ℕ → ZFSet.{u} ↦ rd Idx (ρ 0)) := .ofDef (.var 0)
    refine all_real (.imp (hN.real_def he.shift hD) (.imp ?_ ?_))
    · exact all_coded (ex_coded (.and (Term.mem (.ofDef (.var 0)) hD.shift.shift)
        (cond_extends hg.shift.shift.shift (.ofDef (.var 0)) hg.shift.shift.shift
          (.ofDef (.var 1)))))
    · exact all_coded (ex_coded (.and (Term.mem (.ofDef (.var 0)) hD.shift.shift)
        (cond_fits hg.shift.shift.shift (.ofDef (.var 0)) (hch hX.shift).shift)))
  have h5 : DefinablePred W (fun ρ ↦ Valid (g ρ) (y ρ) → ∀ σ : Finset ℕ,
      ¬ ofFun F (part ℕ 1 (u ρ) ∩ part ℕ 0 (u ρ)) =*
        (nameOf (y ρ)).val (towerPoset (range (stream (g ρ))))
          {n | ¬ (n ∈ part ℕ 1 (u ρ) ↔ n ∈ σ)} ∩ ofFun F (part ℕ 0 (u ρ))) :=
    .imp (valid_def hg hy) (all_coded (almostEq_def (ofFun_sterm hF hf (hX.inter hB).shift)
      (.inter (val_sterm hg.shift hy.shift (hch hX)) (ofFun_sterm hF hf hB.shift))).not)
  have h0 : DefinablePred W (fun ρ ↦ e ρ ∈ aleph1In W) := .mem' he (.const hO)
  refine (h0.and (h1.and ((codes_def hg hX).and (h3.and
    ((ind_def hF hf hB.compl).not.and h5))))).of_iff fun ρ _ ↦ and_congr_right fun hε ↦ ?_
  have he (X : Set ℕ) (ρ : Finset ℕ) : {n | ¬ (n ∈ X ↔ n ∈ ρ)} = symmDiff X ρ := by
    ext n
    simp only [mem_ofPred_eq, mem_symmDiff, Finset.mem_coe]
    tauto
  constructor
  · rintro ⟨h1, h2, h3, h4, h5⟩
    refine ⟨fun k ↦ eventually_atTop.mpr (h1 k), h2, genericFor_iff.mpr fun D hD ↦
      h3 D (hN.sub _ hε hD) ⟨hε, hD⟩, h4, ?_⟩
    simpa only [he] using h5
  · intro h
    refine ⟨fun k ↦ eventually_atTop.mp (h.sub k), h.codes, fun D _ hD ↦
      genericFor_iff.mp h.generic D hD.2, h.large, ?_⟩
    simpa only [he] using h.kills

end TopologyByExample.TrivialAutomorphisms
