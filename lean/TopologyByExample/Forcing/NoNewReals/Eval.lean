/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitMaster
import all TopologyByExample.Forcing.Iteration.CountableSupport
public import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.Layer029

/-!
# Names for valuation maps

Let `A` be a set of names. There is a name for the function which sends each member of `A` to its
value in the generic extension. It belongs to every elementary submodel which contains `A`. We also
show that submodels are closed under images by definable functions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit TreePoset

section Image

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N A x : ZFSet.{u}}

private theorem envOfList_property {R : ZFSet.{u} → Prop} {l : List ZFSet.{u}}
    (hl : ∀ x ∈ l, R x) (h0 : R ∅) (i : ℕ) : R (envOfList l i) := by
  unfold envOfList
  by_cases hi : i < l.length
  · simp only [List.getD, hi, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hi)]
  · simpa only [List.getD, List.getElem?_eq_none (Nat.le_of_not_lt hi), Option.getD_none] using h0

/-- **Images.** A submodel is closed under images by a function which is described by the same
formula in the model and in `H(θ)`. -/
theorem image_mem_model (h : Model V θ N) {F : ZFSet.{u} → ZFSet.{u}}
    {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ) {l : List ZFSet.{u}}
    (hl : ∀ x ∈ l, x ∈ N) (hV : ∀ x ∈ V, F x ∈ V)
    (hH : ∀ x ∈ heredCardLtIn V θ, F x ∈ heredCardLtIn V θ)
    (h₁ : ∀ x ∈ V, ∀ z ∈ V, Φ V (envCons z (envCons x (envOfList l))) ↔ z = F x)
    (h₂ : ∀ x ∈ heredCardLtIn V θ, ∀ z ∈ heredCardLtIn V θ,
      Φ {z | z ∈ heredCardLtIn V θ} (envCons z (envCons x (envOfList l))) ↔ z = F x)
    (hA : A ∈ N) : ∃ Y ∈ N, ∀ z, z ∈ Y ↔ ∃ x ∈ A, z = F x := by
  have hT := heredCardLtIn_isTransitive h.mem h.regular.1
  have hTH : IsTransitiveClass {z | z ∈ heredCardLtIn V θ} := fun _ _ hu hv ↦ hT _ hu hv
  have hAV := h.trans hA
  have hAH := h.hered hA
  have hlN (i) : envOfList l i ∈ N := envOfList_property hl
    (elemSubmodel_empty_mem h.mem h.regular h.omega h.elem.2.2 ⟨_, hA⟩) i
  have hd : Definable2 V fun x z ↦ z = F x := by
    obtain ⟨φ, hφ⟩ := hΦ
    refine ⟨φ.reindex fun | 0 => 2 | 1 => 0 | n + 2 => 2 * n + 1, envOfList l,
      fun i ↦ h.trans (hlN i), fun ρ hρ ↦ ?_⟩
    change ρ 1 = F (ρ 0) ↔ _
    rw [realize_reindex, hφ V TransitiveModel.trans _ fun i ↦ by
      rcases i with _ | _ | i
      · exact hρ 1
      · exact hρ 0
      · change interleave ρ (envOfList l) (2 * i + 1) ∈ V
        rw [interleave_odd]
        exact h.trans (hlN i), ← h₁ _ (hρ 0) _ (hρ 1)]
    refine iff_of_eq (congrArg (Φ V) ?_)
    funext i
    rcases i with _ | _ | i
    · rfl
    · rfl
    · change envOfList l i = interleave ρ (envOfList l) (2 * i + 1)
      rw [interleave_odd]
  obtain ⟨Y, hY, hYm⟩ := replacement_of_definable hd hAV fun x hx ↦
    ⟨F x, ⟨hV x (TransitiveModel.trans hAV hx), rfl⟩, fun _ h ↦ h.2⟩
  have hYm' (z) : z ∈ Y ↔ ∃ x ∈ A, z = F x := by
    rw [hYm]
    refine and_iff_right_of_imp ?_
    rintro ⟨x, hx, rfl⟩
    exact hV x (TransitiveModel.trans hAV hx)
  have hYH : Y ∈ heredCardLtIn V θ := by
    refine mem_heredCardLtIn_of_subset h.mem h.regular h.omega hY (fun z hz ↦ ?_) ?_
    · obtain ⟨x, hx, rfl⟩ := (hYm' z).mp hz
      exact hH x (hT _ hAH hx)
    obtain ⟨κ, hκ, f, hf, hfi⟩ := ((mem_heredCardLtIn h.mem h.regular.1).mp hAH).2
    have hκV := TransitiveModel.trans h.mem hκ
    refine ⟨κ, hκ, hasInjectionIn_of_uniqueCode hY hκV
      (R := fun z ξ ↦ ∃ x ∈ A, z = F x ∧ ZFSet.pair x ξ ∈ f) ?_ (fun z hz ↦ ?_) ?_⟩
    · exact (DefinablePred.bex_const TransitiveModel.trans hAV
        ((hd.reindex (fun | 0 => 0 | _ => 1)).and
          ((PureDelta0.pair_mem 1 3 0).toDefinablePred.spec hf))).of_iff
            fun _ _ ↦ Iff.rfl
    · obtain ⟨x, hx, rfl⟩ := (hYm' z).mp hz
      obtain ⟨ξ, h, -⟩ := hfi.1.2 x (subset_tc _ hx)
      exact ⟨ξ, (ZFSet.pair_mem_prod.mp (hfi.1.1 h)).2, x, hx, rfl, h⟩
    · rintro _ - _ - ξ hξ ⟨x, hx, rfl, h⟩ ⟨x', hx', rfl, h'⟩
      rw [hfi.2 x (subset_tc _ hx) x' (subset_tc _ hx') ξ hξ h h']
  refine ⟨Y, ?_, hYm'⟩
  obtain ⟨φ, hφ⟩ := (PureFormula.ball 0 (.bex 2 (hΦ.reindex
    (fun | 0 => 1 | 1 => 0 | n + 2 => n + 4)))).and (.ball 1 (.bex 1 (hΦ.reindex
      (fun | 0 => 0 | 1 => 1 | n + 2 => n + 4))))
  have hp (i) : envCons A (envOfList l) i ∈ N := by
    cases i with
    | zero => exact hA
    | succ i => exact hlN i
  refine elemSubmodel_mem_of_unique_def h.elem.2.2 (φ := φ) hp hYH fun y hy ↦ ?_
  rw [hφ _ hTH _ fun i ↦ by
    cases i with
    | zero => exact hy
    | succ i => exact h.hered (hp i)]
  have key {x z} (hx : x ∈ A) (hz : z ∈ heredCardLtIn V θ) := h₂ x (hT _ hAH hx) z hz
  have he₁ (x z) : (envCons x (envCons z (envCons y (envCons A (envOfList l)))) ∘
      fun | 0 => 1 | 1 => 0 | n + 2 => n + 4) = envCons z (envCons x (envOfList l)) := by
    funext i
    rcases i with _ | _ | i <;> rfl
  have he₂ (x z) : (envCons z (envCons x (envCons y (envCons A (envOfList l)))) ∘
      fun | 0 => 0 | 1 => 1 | n + 2 => n + 4) = envCons z (envCons x (envOfList l)) := by
    funext i
    rcases i with _ | _ | i <;> rfl
  simp only [he₁, he₂]
  change ((∀ z ∈ y, ∃ x ∈ A, _) ∧ ∀ x ∈ A, ∃ z ∈ y, _) ↔ y = Y
  constructor
  · rintro ⟨h₃, h₄⟩
    ext z
    rw [hYm']
    constructor
    · intro hz
      obtain ⟨x, hx, h⟩ := h₃ z hz
      exact ⟨x, hx, (key hx (hT _ hy hz)).mp h⟩
    · rintro ⟨x, hx, rfl⟩
      obtain ⟨z, hz, h⟩ := h₄ x hx
      rwa [(key hx (hT _ hy hz)).mp h] at hz
  · rintro rfl
    refine ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩
    · obtain ⟨x, hx, h⟩ := (hYm' z).mp hz
      exact ⟨x, hx, (key hx (hT _ hy hz)).mpr h⟩
    · have hz := (hYm' _).mpr ⟨x, hx, rfl⟩
      exact ⟨_, hz, (key hx (hT _ hy hz)).mpr rfl⟩

private theorem check_iff {T : Set ZFSet.{u}} {a s c : ZFSet.{u}}
    (hT : ∃ f ∈ T, IsCheckApprox a f ∧ s ∈ dom f ∧ ZFSet.pair s (check a s) ∈ f) :
    (∃ f ∈ T, IsCheckApprox a f ∧ s ∈ dom f ∧ ZFSet.pair s c ∈ f) ↔ c = check a s := by
  constructor
  · rintro ⟨f, _, hf, hpd, hpc⟩
    exact (apply_eq_of_mem hf.1 hpc).symm.trans (hf.apply_eq hpd)
  · rintro rfl
    exact hT

/-- The set of names for the pairs of a name in `A` and its value belongs to each submodel
containing `A`. -/
theorem exists_evalSet {o : ZFSet.{u}} (h : Model V θ N) (ho : o ∈ N) (hA : A ∈ N) :
    ∃ Y ∈ N, ∀ z, z ∈ Y ↔ ∃ x ∈ A, z = ZFSet.pair (opairName o (check o x) x) o := by
  have hT := heredCardLtIn_isTransitive h.mem h.regular.1
  have hoH := h.hered ho
  have hoV := h.trans ho
  have happ (x) (hx : x ∈ V) : ∃ f ∈ V, IsCheckApprox o f ∧ x ∈ dom f ∧
      ZFSet.pair x (check o x) ∈ f := by
    obtain ⟨θ', K, hK, hKl⟩ := exists_model_list (V := V) [o, x] (by simp [hoV, hx])
    obtain ⟨f, hf, h⟩ := exists_checkApprox_mem_heredCardLtIn hK.mem hK.regular hK.omega
      (hK.hered (hKl o (by simp))) (hK.hered (hKl x (by simp)))
    exact ⟨f, ((mem_heredCardLtIn hK.mem hK.regular.1).mp hf).1, h⟩
  have hsH {x} (hx : x ∈ heredCardLtIn V θ) :=
    singleton_mem_heredCardLtIn h.mem h.regular h.omega hx
  have hpH {x y} (hx : x ∈ heredCardLtIn V θ) (hy : y ∈ heredCardLtIn V θ) :=
    pair_mem_heredCardLtIn h.mem h.regular h.omega hx hy
  have huH {x y} (hx : x ∈ heredCardLtIn V θ) (hy : y ∈ heredCardLtIn V θ) :
      upairName o x y ∈ heredCardLtIn V θ :=
    insert_mem_heredCardLtIn h.mem h.regular h.omega (hpH hx hoH) (hsH (hpH hy hoH))
  -- the variables are the value, the argument and `o`
  have hΦ : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ ∃ c ∈ T,
      (∃ f ∈ T, IsCheckApprox (ρ 2) f ∧ ρ 1 ∈ dom f ∧ ZFSet.pair (ρ 1) c ∈ f) ∧
        ∃ p ∈ T, p = opairName (ρ 2) c (ρ 1) ∧ ρ 0 = ZFSet.pair p (ρ 2) :=
    .ex ((pureFormula_isCheck.reindex (fun | 0 => 3 | 1 => 2 | _ => 0)).and
      (.ex ((pureDelta0_isOpairName 4 1 3 0).and (PureDelta0.isPair 0 4 2)).toPureFormula))
  refine image_mem_model h hΦ (l := [o]) (by simpa using ho) (fun x hx ↦ ?_) (fun x hx ↦ ?_)
    (fun x hx z _ ↦ ?_) (fun x hx z _ ↦ ?_) hA
  · exact pair_mem (opairName_mem hoV (check_mem hoV hx) hx) hoV
  · have hc := check_mem_heredCardLtIn h.mem h.regular h.omega hoH hx
    exact hpH (huH (huH hc hc) (huH hc hx)) hoH
  · constructor
    · rintro ⟨c, -, hc, p, -, h, h'⟩
      rw [(check_iff (happ x hx)).mp hc] at h
      exact h'.trans (congrArg (ZFSet.pair · o) h)
    · intro h
      exact ⟨_, check_mem hoV hx, (check_iff (happ x hx)).mpr rfl, _,
        opairName_mem hoV (check_mem hoV hx) hx, rfl, h⟩
  · have hap := exists_checkApprox_mem_heredCardLtIn h.mem h.regular h.omega hoH hx
    have hc := check_mem_heredCardLtIn h.mem h.regular h.omega hoH hx
    constructor
    · rintro ⟨c, -, hc, p, -, h, h'⟩
      rw [(check_iff hap).mp hc] at h
      exact h'.trans (congrArg (ZFSet.pair · o) h)
    · intro h
      exact ⟨_, hc, (check_iff hap).mpr rfl, _, huH (huH hc hc) (huH hc hx), rfl, h⟩

/-- The canonical name of the generic filter belongs to each submodel with the parameters. -/
theorem gDot_mem_model {o : ZFSet.{u}} (h : Model V θ N) (ho : o ∈ N) (hA : A ∈ N) :
    gDot A o ∈ N := by
  have hoH := h.hered ho
  have hoV := h.trans ho
  have happ (x) (hx : x ∈ V) : ∃ f ∈ V, IsCheckApprox o f ∧ x ∈ dom f ∧
      ZFSet.pair x (check o x) ∈ f := by
    obtain ⟨θ', K, hK, hKl⟩ := exists_model_list (V := V) [o, x] (by simp [hoV, hx])
    obtain ⟨f, hf, h⟩ := exists_checkApprox_mem_heredCardLtIn hK.mem hK.regular hK.omega
      (hK.hered (hKl o (by simp))) (hK.hered (hKl x (by simp)))
    exact ⟨f, ((mem_heredCardLtIn hK.mem hK.regular.1).mp hf).1, h⟩
  have hΦ : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ ∃ c ∈ T,
      (∃ f ∈ T, IsCheckApprox (ρ 2) f ∧ ρ 1 ∈ dom f ∧ ZFSet.pair (ρ 1) c ∈ f) ∧
        ρ 0 = ZFSet.pair c (ρ 1) :=
    .ex ((pureFormula_isCheck.reindex (fun | 0 => 3 | 1 => 2 | _ => 0)).and
      (PureDelta0.isPair 0 2 1).toPureFormula)
  have h₁ (x) (hx : x ∈ V) (z) (_ : z ∈ V) : (∃ c ∈ V, (∃ f ∈ V, IsCheckApprox o f ∧ x ∈ dom f ∧
      ZFSet.pair x c ∈ f) ∧ z = ZFSet.pair c x) ↔ z = ZFSet.pair (check o x) x := by
    constructor
    · rintro ⟨c, -, hc, h⟩
      rwa [(check_iff (happ x hx)).mp hc] at h
    · exact fun h ↦ ⟨_, check_mem hoV hx, (check_iff (happ x hx)).mpr rfl, h⟩
  have h₂ (x) (hx : x ∈ heredCardLtIn V θ) (z) (_ : z ∈ heredCardLtIn V θ) :
      (∃ c ∈ {z | z ∈ heredCardLtIn V θ}, (∃ f ∈ {z | z ∈ heredCardLtIn V θ}, IsCheckApprox o f ∧
        x ∈ dom f ∧ ZFSet.pair x c ∈ f) ∧ z = ZFSet.pair c x) ↔ z = ZFSet.pair (check o x) x := by
    have hap := exists_checkApprox_mem_heredCardLtIn h.mem h.regular h.omega hoH hx
    constructor
    · rintro ⟨c, -, hc, h⟩
      rwa [(check_iff hap).mp hc] at h
    · exact fun h' ↦ ⟨_, check_mem_heredCardLtIn h.mem h.regular h.omega hoH hx,
        (check_iff hap).mpr rfl, h'⟩
  obtain ⟨Y, hY, hYm⟩ := image_mem_model h hΦ (l := [o]) (F := fun x ↦ ZFSet.pair (check o x) x)
    (by simpa using ho) (fun x hx ↦ pair_mem (check_mem hoV hx) hx)
    (fun x hx ↦ pair_mem_heredCardLtIn h.mem h.regular h.omega
      (check_mem_heredCardLtIn h.mem h.regular h.omega hoH hx) hx) h₁ h₂ hA
  convert hY using 1
  ext z
  rw [mem_gDot, hYm]

end Image

section Name

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {θ A N Y : ZFSet.{u}}

/-- **Valuation maps.** The function sending each name in `A` to its value belongs to the generic
extension of each submodel containing `A`. -/
theorem exists_evalName (h : Model M.carrier θ N) (ho : P.one ∈ N) (hA : A ∈ N)
    (hAn : ∀ x ∈ A, IsName P.P x) : ∃ Y ∈ N, IsName P.P Y ∧ ∀ G (_ : IsGeneric P G),
      ∀ z, z ∈ val G Y ↔ ∃ x ∈ A, z = ZFSet.pair x (val G x) := by
  obtain ⟨Y, hY, hYm⟩ := exists_evalSet h ho hA
  refine ⟨Y, hY, isName_iff.mpr fun z hz ↦ ?_, fun G hG z ↦ ?_⟩
  · obtain ⟨x, hx, rfl⟩ := (hYm z).mp hz
    exact ⟨_, _, rfl, P.one_mem_P, isName_opairName P.one_mem_P
      (isName_check P.one_mem_P _) (hAn x hx)⟩
  · rw [mem_val]
    constructor
    · rintro ⟨σ, p, hp, -, rfl⟩
      obtain ⟨x, hx, h⟩ := (hYm _).mp hp
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h
      exact ⟨x, hx, by rw [val_opairName hG.one_mem, val_check hG.one_mem]⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨_, _, (hYm _).mpr ⟨x, hx, rfl⟩, hG.one_mem, by
        rw [val_opairName hG.one_mem, val_check hG.one_mem]⟩

end Name

end TopologyByExample.Forcing.NoNewReals
