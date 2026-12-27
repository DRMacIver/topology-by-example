/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.Generic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Names at the late stages of a finite support iteration

Let the length of the iteration be long: no set of size at most `κ` is cofinal in it. A subset of a
set of size at most `κ` in the final model then has a name which is a name at all late stages.

* `FSFrame.Long`: no set of size at most `κ` is cofinal in the length.
* `FSFrame.exists_support_bound`: the conditions in a nice name belong to one stage.
* `FSFrame.exists_nice_name`, `FSFrame.exists_name_of_subset`: nice names for the sets and relations
  in the extension by a stage.
* `FSFrame.exists_late_name`: a set in the final model with a first-order property has a name whose
  values have the property in all generic extensions by the late stages.
* `FSFrame.exists_stage_mem`: small sets of the final model belong to the extensions by late stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

namespace FSFrame

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : FSFrame M)

/-- The nice names for subsets of `Y`. -/
abbrev setNames (Y : ZFSet.{u}) : ZFSet.{u} :=
  funsIn M Y (cntSubsetsIn M (I.conds I.L))

/-- No set of size at most `κ` is cofinal in the length. -/
def Long (κ : ZFSet.{u}) : Prop :=
  ∀ K ∈ M, HasInjectionIn M K κ → K ⊆ I.L → ∃ γ ∈ I.L, K ⊆ γ

variable {κ Y : ZFSet.{u}}

/-- The conditions occurring in a nice name for a subset of a set of size at most `κ` belong to one
stage. -/
theorem exists_support_bound (hκ : κ ∈ M) (hωκ : ZFSet.omega ⊆ κ) (hL : I.Long κ)
    (hY : Y ∈ M) (hYκ : HasInjectionIn M Y κ) {F : ZFSet.{u}}
    (hF : F ∈ I.setNames Y) : ∃ γ ∈ I.L, ∀ y ∈ Y, ∀ t ∈ apply F y, t ∈ I.conds γ := by
  have hP := I.conds_mem I.L_mem
  have hLt := I.L_ord
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hY (cntSubsetsIn_mem hP)).mp hF
  have hωi {S : ZFSet.{u}} (hS : S ∈ M) (h : IsCountableIn M S) :
      HasInjectionIn M S κ :=
    hasInjectionIn_trans hS omega_mem hκ h (hasInjectionIn_of_subset omega_mem hωκ)
  have h1 (y : ZFSet.{u}) (hy : y ∈ Y) : ∃ γ ∈ I.L, ∀ t ∈ apply F y, dom t ⊆ γ := by
    obtain ⟨hS, hSs, hSc⟩ := (mem_cntSubsetsIn hP).mp (apply_mem_codomain hFf hy)
    obtain ⟨δ, hδ, h⟩ := exists_bound_of_definable I.L_mem hκ hL hS (hωi hS hSc)
      (R := fun t γ ↦ dom t ⊆ γ) (by zfdef) fun t ht ↦ by
        obtain ⟨htM, hts, -, htf⟩ := (I.mem_conds I.L_mem).mp (hSs ht)
        exact hL _ (dom_mem htM) (hωi (dom_mem htM) (isCountableIn_of_isFiniteIn (dom_mem htM) htf))
          ((I.mem_conds_iff I.L_mem I.L_mem subset_rfl).mp (hSs ht)).2
    refine ⟨δ, hδ, fun t ht x hx ↦ ?_⟩
    obtain ⟨γ, hγ, h⟩ := h t ht
    exact (hLt.mem hδ).isTransitive _ hγ (h hx)
  obtain ⟨δ, hδ, h⟩ := exists_bound_of_definable I.L_mem hκ hL hY hYκ
    (R := fun y γ ↦ ∀ t ∈ apply F y, dom t ⊆ γ) (by zfdef) h1
  refine ⟨δ, hδ, fun y hy t ht ↦ ?_⟩
  obtain ⟨γ, hγ, h⟩ := h y hy
  have hts := ((mem_cntSubsetsIn hP).mp (apply_mem_codomain hFf hy)).2.1 ht
  exact (I.mem_conds_iff (trans I.L_mem hδ) I.L_mem (hLt.isTransitive _ hδ)).mpr
    ⟨hts, fun x hx ↦ (hLt.mem hδ).isTransitive _ hγ (h t ht hx)⟩

end

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

variable {κ Y : ZFSet.{u}}

omit hb hbf in
/-- Two elements of the length have a common bound. -/
theorem exists_max {α β : ZFSet.{u}} (hα : α ∈ I.L) (hβ : β ∈ I.L) :
    ∃ γ ∈ I.L, α ⊆ γ ∧ β ⊆ γ := by
  have hLo := I.L_ord
  rcases (hLo.mem hα).mem_trichotomous (hLo.mem hβ) with h | rfl | h
  · exact ⟨β, hβ, (hLo.mem hβ).isTransitive _ h, subset_rfl⟩
  · exact ⟨α, hα, subset_rfl, subset_rfl⟩
  · exact ⟨α, hα, subset_rfl, (hLo.mem hα).isTransitive _ h⟩

/-- A name by antichains of a stage is a nice name. -/
theorem mem_setNames {α F : ZFSet.{u}} (hα : α ∈ insert I.L I.L)
    (hc : HasCCC M.carrier (I.poset book hb hbf α hα)) (hY : Y ∈ M.carrier)
    (hF : F ∈ funsIn M.carrier Y (antichainsIn M.carrier (I.poset book hb hbf α hα))) :
    F ∈ I.setNames Y := by
  have hP := I.conds_mem I.L_mem
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hY (antichainsIn_mem _)).mp hF
  refine (mem_funsIn hY (cntSubsetsIn_mem hP)).mpr ⟨hFM, fun z hz ↦ ?_, hFf.2⟩
  obtain ⟨y, hy, S, hS, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
  obtain ⟨hSM, hSa⟩ := (mem_antichainsIn _).mp hS
  exact ZFSet.pair_mem_prod.mpr ⟨hy, (mem_cntSubsetsIn hP).mpr ⟨hSM, fun t ht ↦
    I.conds_mono (I.stage_mem hα) I.L_mem (I.stage_subset hα) (hSa.1 ht), hc S hSM hSa⟩⟩

/-- A name for a subset of `Y` in the extension by a stage can be replaced by a nice name. -/
theorem exists_nice_name {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L)
    (hc : HasCCC M.carrier (I.poset book hb hbf α hα)) {Y τ : ZFSet.{u}} (hY : Y ∈ M.carrier)
    (hτ : τ ∈ M.carrier) (hτn : IsName (I.conds α) τ) :
    ∃ F ∈ I.setNames Y, (∀ y ∈ Y, apply F y ⊆ I.conds α) ∧
      ∀ G, IsGeneric (I.poset book hb hbf α hα) G → val G τ ⊆ Y →
        nameValue Y F (genericSet (I.poset book hb hbf α hα) G) = val G τ := by
  obtain ⟨F, hF, -, h⟩ := ccc_nice_antichain_map M (I.poset book hb hbf α hα) hY hτ hτn
  have hFf := ((mem_funsIn hY (antichainsIn_mem _)).mp hF).2
  refine ⟨F, I.mem_setNames hb hbf hα hc hY hF, fun y hy ↦ ((mem_antichainsIn _).mp
    (apply_mem_codomain hFf hy)).2.1, fun G hG hs ↦ ZFSet.ext fun y ↦ ?_⟩
  rw [mem_nameValue_genericSet hG]
  exact ⟨fun ⟨hy, ht⟩ ↦ (h y hy G hG).mpr ht, fun hy ↦ ⟨hs hy, (h y (hs hy) G hG).mp hy⟩⟩

/-- A relation on `W` in the extension by a stage has a nice name by conditions of the stage. -/
theorem exists_name_of_subset {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L)
    (hc : HasCCC M.carrier (I.poset book hb hbf α hα)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf α hα) G) {R : ZFSet.{u}}
    (hR : R ∈ (M.extend (I.poset book hb hbf α hα) hG).carrier) (hRs : R ⊆ ZFSet.prod I.W I.W) :
    ∃ F ∈ I.names, (∀ z ∈ ZFSet.prod I.W I.W, apply F z ⊆ I.conds α) ∧
      I.eval F (genericSet (I.poset book hb hbf α hα) G) = R := by
  obtain ⟨τ, hτ, hτn, rfl⟩ := hR
  obtain ⟨F, hF, h1, h2⟩ := I.exists_nice_name hb hbf hα hc (prod_mem I.W_mem I.W_mem) hτ hτn
  exact ⟨F, hF, h1, h2 G hG hRs⟩

/-- Let `Ψ` be a first-order property of a subset of `Y₁`, the witness, and a subset of `Y`, with
parameters from `M`. Suppose that it passes from an extension to the extensions by earlier stages,
and that `X₀` has witnesses in the extensions by all stages. Each subset of `Y` in the final model
with a witness has a name whose value has a witness in every generic extension by a late stage. -/
theorem exists_late_name {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ)
    {σ : ℕ → ZFSet.{u}} (hσ : ∀ i, σ i ∈ M.carrier) (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ)
    (hL : I.Long κ) (hY : Y ∈ M.carrier) (hYκ : HasInjectionIn M.carrier Y κ)
    {Y₁ : ZFSet.{u}} (hY₁ : Y₁ ∈ M.carrier) (hY₁κ : HasInjectionIn M.carrier Y₁ κ)
    {X₀ : ZFSet.{u}} (hX₀ : X₀ ∈ M.carrier) (hX₀Y : X₀ ⊆ Y)
    (hdown : ∀ N N' : CTM.{u}, N.carrier ⊆ N'.carrier → ∀ X ∈ N.carrier, ∀ Z ∈ N.carrier,
      Ψ N'.carrier (envCons Z (envCons X σ)) → Ψ N.carrier (envCons Z (envCons X σ)))
    (h₀ : ∀ (α : ZFSet.{u}) (hα : α ∈ I.L) (K : Set ZFSet.{u})
      (hK : IsGeneric (I.before hb hbf hα) K),
        ∃ Z ∈ (M.extend _ hK).carrier, Ψ (M.extend _ hK).carrier (envCons Z (envCons X₀ σ)))
    (hc : HasCCC M.carrier (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)))
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    {X Z : ZFSet.{u}} (hX : X ∈ (M.extend _ hG).carrier) (hXY : X ⊆ Y)
    (hZ : Z ∈ (M.extend _ hG).carrier) (hZY : Z ⊆ Y₁)
    (hXΨ : Ψ (M.extend _ hG).carrier (envCons Z (envCons X σ))) :
    ∃ F ∈ I.setNames Y, ∃ α₀ ∈ I.L, ∀ (α : ZFSet.{u}) (hα : α ∈ I.L), α₀ ∈ α →
      (∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
        ∃ Z ∈ (M.extend _ hK).carrier, Ψ (M.extend _ hK).carrier (envCons Z (envCons
          (nameValue Y F (genericSet (I.before hb hbf hα) K)) σ))) ∧
      nameValue Y F (genericSet (I.before hb hbf hα) (I.res G α)) = X := by
  let P := I.poset book hb hbf I.L (ZFSet.mem_insert _ _)
  have hLo := I.L_ord
  obtain ⟨τ, hτ, hτn, rfl⟩ := hX
  obtain ⟨υ, hυ, hυn, rfl⟩ := hZ
  -- some condition forces the property of the name
  obtain ⟨φ, hφ⟩ := ((PureDelta0.subset 1 2).and (PureDelta0.subset 0 3)).toPureFormula.and
    (hΨ.reindex (fun | 0 => 0 | 1 => 1 | i + 2 => i + 4))
  let ν : ℕ → ZFSet.{u} := envCons υ (envCons τ (envCons (check P.one Y)
    (envCons (check P.one Y₁) fun i ↦ check P.one (σ i))))
  have hν : ∀ i, ν i ∈ M.carrier
    | 0 => hυ
    | 1 => hτ
    | 2 => check_mem P.one_mem hY
    | 3 => check_mem P.one_mem hY₁
    | i + 4 => check_mem P.one_mem (hσ i)
  have hνn : ∀ i, IsName P.P (ν i)
    | 0 => hυn
    | 1 => hτn
    | 2 => isName_check P.one_mem_P _
    | 3 => isName_check P.one_mem_P _
    | i + 4 => isName_check P.one_mem_P _
  have htruth (H : Set ZFSet.{u}) (hH : IsGeneric P H) : ((val H τ ⊆ Y ∧
      val H υ ⊆ Y₁) ∧ Ψ (M.extend P hH).carrier (envCons (val H υ) (envCons (val H τ) σ))) ↔
        ∃ p ∈ H, Forces P φ p ν := by
    rw [← truth_lemma hH φ hν hνn]
    have hmem (i : ℕ) : (val H ∘ ν) i ∈ (M.extend P hH).carrier := ⟨ν i, hν i, hνn i, rfl⟩
    refine Iff.trans ?_ (hφ (M.extend P hH).carrier (trans (M := (M.extend P hH).carrier))
      _ hmem).symm
    have h1 : (val H ∘ ν) 2 = Y := val_check hH.one_mem _
    have h2 : (val H ∘ ν) 3 = Y₁ := val_check hH.one_mem _
    have h3 : (val H ∘ ν) ∘ (fun | 0 => 0 | 1 => 1 | i + 2 => i + 4 : ℕ → ℕ) =
        envCons (val H υ) (envCons (val H τ) σ) := by
      funext i
      match i with
      | 0 => rfl
      | 1 => rfl
      | i + 2 => exact val_check hH.one_mem _
    rw [h3, h1, h2]
    exact Iff.rfl
  obtain ⟨p, hpG, hp⟩ := (htruth G hG).mp ⟨⟨hXY, hZY⟩, hXΨ⟩
  have hpP := hG.subset hpG
  have hpM := trans P.P_mem hpP
  -- a stage which contains the condition and the conditions in a nice name
  obtain ⟨F₀, hF₀, -, hFτ⟩ := ccc_nice_antichain_map M P hY hτ hτn
  have hF₀M := trans (funsIn_mem hY (antichainsIn_mem P)) hF₀
  obtain ⟨F₁, hF₁, -, hFυ⟩ := ccc_nice_antichain_map M P hY₁ hυ hυn
  have hF₁M := trans (funsIn_mem hY₁ (antichainsIn_mem P)) hF₁
  obtain ⟨ε, hε, hFε⟩ := I.exists_support_bound hκ hωκ hL hY₁ hY₁κ
    (I.mem_setNames hb hbf (ZFSet.mem_insert _ _) hc hY₁ hF₁)
  obtain ⟨γ, hγ, hFγ⟩ := I.exists_support_bound hκ hωκ hL hY hYκ
    (I.mem_setNames hb hbf (ZFSet.mem_insert _ _) hc hY hF₀)
  obtain ⟨δ, hδ, hpδ⟩ := hL _ (dom_mem hpM) (hasInjectionIn_trans (dom_mem hpM) omega_mem hκ
    (isCountableIn_of_isFiniteIn (dom_mem hpM) ((I.mem_conds I.L_mem).mp hpP).2.2.2)
    (hasInjectionIn_of_subset omega_mem hωκ))
    ((I.mem_conds_iff I.L_mem I.L_mem subset_rfl).mp hpP).2
  obtain ⟨β, hβ, hγβ, hδβ⟩ := I.exists_max hγ hδ
  obtain ⟨α₀, hα₀, hβα, hεα⟩ := I.exists_max hβ hε
  have hγα := hγβ.trans hβα
  have hδα := hδβ.trans hβα
  have hα₀M := trans I.L_mem hα₀
  have hα₀i := ZFSet.mem_insert_of_mem I.L hα₀
  have hpα₀ : p ∈ I.conds α₀ := (I.mem_conds_iff hα₀M I.L_mem (hLo.isTransitive _ hα₀)).mpr
    ⟨hpP, fun _ h ↦ hδα (hpδ h)⟩
  have hF₀α {y t : ZFSet.{u}} (hy : y ∈ Y) (ht : t ∈ apply F₀ y) : t ∈ I.conds α₀ :=
    I.conds_mono (trans I.L_mem hγ) hα₀M hγα (hFγ y hy t ht)
  -- the name with value `X₀` below the conditions incompatible with `p`
  let P₀ := I.before hb hbf hα₀
  obtain ⟨F, hF, hFv⟩ := exists_antichain_name P₀ hY
    (U := fun y r ↦ (P₀.Le r p ∧ y ∈ ZFSet.sep (fun y ↦ ∃ t ∈ apply F₀ y, P₀.Le r t) Y) ∨
      (y ∈ X₀ ∧ ∀ q ∈ P₀.P, ¬ (P₀.Le q r ∧ P₀.Le q p))) (by
      have h1 := definable_le P₀
      have h2 := P₀.P_mem
      zfdef [h1])
  have hc₀ : HasCCC M.carrier P₀ := fun A hA hanti ↦ hc A hA ⟨fun a ha ↦
    I.conds_mono hα₀M I.L_mem (hLo.isTransitive _ hα₀) (hanti.1 ha), fun a ha b hb' hne ⟨r, hr, h1,
      h2⟩ ↦ hanti.2 a ha b hb' hne ⟨restrict r α₀, I.restrict_mem_conds I.L_mem hα₀M
        (hLo.isTransitive _ hα₀) hr, by
          have := I.iter_le_restrict (ZFSet.mem_insert _ _) hα₀i (hLo.isTransitive _ hα₀) h1
          rwa [I.restrict_eq_self hα₀M (hanti.1 ha)] at this, by
          have := I.iter_le_restrict (ZFSet.mem_insert _ _) hα₀i (hLo.isTransitive _ hα₀) h2
          rwa [I.restrict_eq_self hα₀M (hanti.1 hb')] at this⟩⟩
  have hFf := ((mem_funsIn hY (antichainsIn_mem P₀)).mp hF).2
  refine ⟨F, I.mem_setNames hb hbf hα₀i hc₀ hY hF, α₀, hα₀, fun α hα h0α ↦ ?_⟩
  have hs := (hLo.mem hα).isTransitive _ h0α
  have hαs := hLo.isTransitive _ hα
  have hαi := ZFSet.mem_insert_of_mem I.L hα
  have hαM := trans I.L_mem hα
  have hpα := I.conds_mono hα₀M hαM hs hpα₀
  -- the value of the name
  have hval (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K) :
      nameValue Y F (genericSet (I.before hb hbf hα) K) =
        ZFSet.sep (fun y ↦ (p ∈ K ∧ ∃ t ∈ apply F₀ y, t ∈ K) ∨ (p ∉ K ∧ y ∈ X₀)) Y := by
    have hK₀ : IsGeneric P₀ {q | q ∈ K ∧ q ∈ I.conds α₀} :=
      I.iter_generic_restrict hb hbf hαi hα₀i hs hK
    have h1 : nameValue Y F (genericSet (I.before hb hbf hα) K) =
        nameValue Y F (genericSet P₀ {q | q ∈ K ∧ q ∈ I.conds α₀}) := by
      ext y
      rw [mem_nameValue_genericSet hK, mem_nameValue_genericSet hK₀]
      refine and_congr_right fun hy ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
        (and_iff_left ?_).symm
      exact ((mem_antichainsIn P₀).mp (apply_mem_codomain hFf hy)).2.1 ht
    rw [h1, hFv _ hK₀]
    ext y
    simp only [ZFSet.mem_sep]
    refine and_congr_right fun hy ↦ ⟨?_, ?_⟩
    · rintro ⟨r, hr, ⟨hrp, -, t, ht, hrt⟩ | ⟨hyX, hno⟩⟩
      · exact .inl ⟨(hK₀.upward hr hpα₀ hrp).1, t, ht, (hK₀.upward hr (hF₀α hy ht) hrt).1⟩
      · refine .inr ⟨fun hpK ↦ ?_, hyX⟩
        obtain ⟨q, hq, h⟩ := hK₀.directed hr ⟨hpK, hpα₀⟩
        exact hno q (hK₀.subset hq) h
    · rintro (⟨hpK, t, ht, htK⟩ | ⟨hpK, hyX⟩)
      · obtain ⟨r, hr, hrp, hrt⟩ := hK₀.directed ⟨hpK, hpα₀⟩ ⟨htK, hF₀α hy ht⟩
        exact ⟨r, hr, .inl ⟨hrp, hy, t, ht, hrt⟩⟩
      · have h1 := definable_le P₀
        have h2 := P₀.P_mem
        have hpM₀ := trans h2 hpα₀
        obtain ⟨r, hr, hr' | hr', -⟩ := hK₀.meets_definable_denseBelow hK₀.one_mem
          (Q := fun r ↦ P₀.Le r p ∨ ∀ q ∈ P₀.P, ¬ (P₀.Le q r ∧ P₀.Le q p)) (by zfdef [h1])
          fun q hq _ ↦ by
            by_cases h : ∃ s ∈ P₀.P, P₀.Le s q ∧ P₀.Le s p
            · obtain ⟨s, hs, hsq, hsp⟩ := h
              exact ⟨s, hs, hsq, .inl hsp⟩
            · exact ⟨q, hq, P₀.le_refl q hq, .inr fun s hs h' ↦ h ⟨s, hs, h'⟩⟩
        · exact (hpK (hK₀.upward hr hpα₀ hr').1).elim
        · exact ⟨r, hr, .inr ⟨hyX, hr'⟩⟩
  have hin (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K) (hpK : p ∈ K)
      (H : Set ZFSet.{u}) (hH : IsGeneric P H) (hHK : {q | q ∈ H ∧ q ∈ I.conds α} = K)
      (hHY : val H τ ⊆ Y) : nameValue Y F (genericSet (I.before hb hbf hα) K) = val H τ := by
    rw [hval K hK]
    ext y
    simp only [ZFSet.mem_sep, hpK, true_and, not_true_eq_false, false_and, or_false]
    constructor
    · rintro ⟨hy, t, ht, htK⟩
      exact (hFτ y hy H hH).mpr ⟨t, ht, (hHK.symm ▸ htK : t ∈ {q | q ∈ H ∧ q ∈ I.conds α}).1⟩
    · intro hy
      obtain ⟨t, ht, htH⟩ := (hFτ y (hHY hy) H hH).mp hy
      exact ⟨hHY hy, t, ht, hHK ▸ ⟨htH, I.conds_mono hα₀M hαM hs (hF₀α (hHY hy) ht)⟩⟩
  refine ⟨fun K hK ↦ ?_, hin _ (I.iter_generic_restrict hb hbf (ZFSet.mem_insert _ _) hαi hαs hG)
    ⟨hpG, hpα⟩ G hG rfl hXY⟩
  by_cases hpK : p ∈ K
  · obtain ⟨H, hH, hpH, hHK⟩ := iter_generic_extend M I hb hbf (ZFSet.mem_insert _ _) hαi hαs hK hpP
      (by rwa [I.restrict_eq_self hαM hpα])
    obtain ⟨⟨hHs, hHs₁⟩, hHΨ⟩ := (htruth H hH).mpr ⟨p, hpH, hp⟩
    have he := hin K hK hpK H hH hHK hHs
    have he₁ : nameValue Y₁ F₁ (genericSet (I.before hb hbf hα) K) = val H υ := by
      ext y
      rw [mem_nameValue_genericSet hK]
      constructor
      · rintro ⟨hy, t, ht, htK⟩
        exact (hFυ y hy H hH).mpr ⟨t, ht, (hHK.symm ▸ htK : t ∈ {q | q ∈ H ∧ q ∈ I.conds α}).1⟩
      · intro hy
        obtain ⟨t, ht, htH⟩ := (hFυ y (hHs₁ hy) H hH).mp hy
        exact ⟨hHs₁ hy, t, ht, hHK ▸ ⟨htH, I.conds_mono (trans I.L_mem hε) hαM (hεα.trans hs)
          (hFε y (hHs₁ hy) t ht)⟩⟩
    rw [← he, ← he₁] at hHΨ
    subst hHK
    have hgK := genericSet_mem_genericExtension (M := M.carrier) _ hK.toIsFilter
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hZK := nameValue_mem (N := (M.extend _ hK).carrier) (hMK hY₁) (hMK hF₁M) hgK
    exact ⟨_, hZK, hdown (M.extend _ hK) (M.extend P hH) (I.extension_res_subset hb hbf
      (ZFSet.mem_insert _ _) hαi hH hK) _ (nameValue_mem (N := (M.extend _ hK).carrier) (hMK hY)
        (hMK (trans (funsIn_mem hY (antichainsIn_mem P₀)) hF)) hgK) _ hZK hHΨ⟩
  · have : nameValue Y F (genericSet (I.before hb hbf hα) K) = X₀ := by
      rw [hval K hK]
      ext y
      simp only [ZFSet.mem_sep, hpK, false_and, not_false_eq_true, true_and, false_or]
      exact and_iff_right_of_imp fun h ↦ hX₀Y h
    rw [this]
    exact h₀ α hα K hK

variable {hb hbf}

/-- A subset in the final model of a set of size at most `κ` belongs to the extensions by all late
stages. -/
theorem exists_stage_mem (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ)
    (hL : I.Long κ) (hY : Y ∈ M.carrier) (hYκ : HasInjectionIn M.carrier Y κ)
    (hc : HasCCC M.carrier (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)))
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    {X : ZFSet.{u}} (hX : X ∈ (M.extend _ hG).carrier) (hXY : X ⊆ Y) :
    ∃ α₀ ∈ I.L, ∀ (α : ZFSet.{u}) (hα : α ∈ I.L), α₀ ∈ α →
      ∀ hK : IsGeneric (I.before hb hbf hα) (I.res G α), X ∈ (M.extend _ hK).carrier := by
  obtain ⟨F, hF, α₀, hα₀, h⟩ := I.exists_late_name hb hbf (Ψ := fun _ _ ↦ True)
    (((PureDelta0.eq 0 0).toPureFormula).of_iff fun _ _ _ _ ↦ iff_true_intro rfl)
    (σ := fun _ ↦ ∅) (fun _ ↦ empty_mem _) hκ hωκ hL hY hYκ hY hYκ (empty_mem _)
    (ZFSet.empty_subset _) (fun _ _ _ _ _ _ _ _ ↦ trivial)
    (fun _ _ _ hK ↦ ⟨∅, empty_mem (M.extend _ hK).carrier, trivial⟩) hc hG hX hXY hX hXY trivial
  refine ⟨α₀, hα₀, fun α hα h0 hK ↦ ?_⟩
  rw [← (h α hα h0).2]
  exact nameValue_mem (N := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem hY)
    (subset_genericExtension _ hK.one_mem (trans (funsIn_mem hY
      (cntSubsetsIn_mem (I.conds_mem I.L_mem))) hF))
    (genericSet_mem_genericExtension _ hK.toIsFilter)

end FSFrame

end TopologyByExample.Forcing
