/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Splice

/-!
# Conditions of a countable support iteration, seen from the last stage

The conditions of the stage `b` are the conditions of the whole iteration with domain contained in
`b`, with the same order. This file states the basic operations (restriction, replacement of an
initial segment, padding by top elements) for the poset of the last stage only.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter

variable {M : CTM.{u}} {κ : ZFSet.{u}}

/-- The poset of the last stage of the iteration. -/
abbrev full (S : CSIterSpec M κ) : ForcingPoset M.carrier :=
  csIterPoset M S (ZFSet.mem_insert κ κ)

variable (S : CSIterSpec M κ) {a b c o p q r s t v w x y ξ C : ZFSet.{u}}

include S in
/-- A stage is contained in the length of the iteration. -/
theorem stage_subset (hb : b ∈ insert κ κ) : b ⊆ κ := by
  rcases ZFSet.mem_insert_iff.mp hb with rfl | h
  exacts [fun _ h ↦ h, S.κ_ord.isTransitive _ h]

variable {S}

/-- The components of a condition. -/
theorem spec_of (hp : p ∈ (full S).P) : p ∈ M.carrier ∧ IsFunction p ∧ dom p ⊆ κ ∧
    IsCountableIn M.carrier (dom p) :=
  have h := (mem_csIterP S (ZFSet.mem_insert κ κ)).mp hp
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩

/-- The conditions of the stage `b` are the conditions with domain contained in `b`. -/
theorem mem_stage (hb : b ∈ insert κ κ) :
    x ∈ (csIterPoset M S hb).P ↔ x ∈ (full S).P ∧ dom x ⊆ b := by
  refine ⟨fun h ↦ ⟨csIterP_mono S (csIter_mem_M S hb) S.κ_mem (stage_subset S hb) h,
    ((mem_csIterP S hb).mp h).2.2.1⟩, fun ⟨h, hd⟩ ↦ ?_⟩
  have := csIterP_restrict_mem S (csIter_isOrdinal S hb) (csIter_mem_M S hb) S.κ_mem h
  rwa [restrict_self (spec_of h).2.1 hd] at this

/-- The order of the stage `b` is the restriction of the order of the last stage. -/
theorem le_stage (hb : b ∈ insert κ κ) (hx : dom x ⊆ b) (hy : dom y ⊆ b) :
    (csIterPoset M S hb).Le x y ↔ (full S).Le x y := by
  constructor <;> intro h
  · exact (csIter_le_iff_of_mem S hb (ZFSet.mem_insert κ κ) (stage_subset S hb)
      h.mem_left h.mem_right).mpr h
  · exact (csIter_le_iff_of_mem S hb (ZFSet.mem_insert κ κ) (stage_subset S hb)
      ((mem_stage hb).mpr ⟨h.mem_left, hx⟩) ((mem_stage hb).mpr ⟨h.mem_right, hy⟩)).mp h

/-- The domain of a restriction is contained in the stage. -/
theorem dom_restrict_subset : dom (restrict p b) ⊆ b := by
  rw [dom_restrict]
  exact fun _ h ↦ (ZFSet.mem_inter.mp h).2

/-- The domain of a restriction is contained in the domain of the function. -/
theorem dom_restrict_subset' : dom (restrict p b) ⊆ dom p := by
  rw [dom_restrict]
  exact fun _ h ↦ (ZFSet.mem_inter.mp h).1

/-- Restrictions of conditions are conditions. -/
theorem restrict_mem_P (hb : b ∈ insert κ κ) (hp : p ∈ (full S).P) :
    restrict p b ∈ (full S).P :=
  ((mem_stage hb).mp (csIterP_restrict_mem S (csIter_isOrdinal S hb) (csIter_mem_M S hb)
    S.κ_mem hp)).1

/-- A condition extends its restrictions. -/
theorem le_restrict (hb : b ∈ insert κ κ) (hp : p ∈ (full S).P) :
    (full S).Le p (restrict p b) :=
  csIter_le_restrict_self S hb (ZFSet.mem_insert κ κ) (stage_subset S hb) hp

/-- Restriction is monotone. -/
theorem restrict_le (hb : b ∈ insert κ κ) (h : (full S).Le p q) :
    (full S).Le (restrict p b) (restrict q b) :=
  (le_stage hb dom_restrict_subset dom_restrict_subset).mp
    (csIter_le_restrict S hb (ZFSet.mem_insert κ κ) h)

/-- An extension of a condition of stage `b` restricts to an extension. -/
theorem restrict_le_of_dom (hb : b ∈ insert κ κ) (h : (full S).Le p q) (hq : dom q ⊆ b) :
    (full S).Le (restrict p b) q := by
  have := restrict_le hb h
  rwa [restrict_self (spec_of h.mem_right).2.1 hq] at this

/-- The larger condition has the smaller domain. -/
theorem dom_subset_of_le (h : (full S).Le p q) : dom q ⊆ dom p :=
  ((csIterPoset_le_iff S _).mp h).2.2.1

/-- The coordinates of the condition `p` before `b` replaced by those of `t`. -/
abbrev splice (t b p : ZFSet.{u}) : ZFSet.{u} := csIterConcat t b p

/-- The properties of a splice. -/
theorem splice_spec (hb : b ∈ insert κ κ) (hp : p ∈ (full S).P) (ht : dom t ⊆ b)
    (h : (full S).Le t (restrict p b)) : splice t b p ∈ (full S).P ∧
      restrict (splice t b p) b = t ∧ (full S).Le (splice t b p) p ∧
      (full S).Le (splice t b p) t :=
  csIterConcat_props S hb (ZFSet.mem_insert κ κ) (stage_subset S hb)
    ((mem_stage hb).mpr ⟨h.mem_left, ht⟩) hp ((le_stage hb ht dom_restrict_subset).mpr h)

/-- The domain of a splice. -/
theorem mem_dom_splice : x ∈ dom (splice t b p) ↔ x ∈ dom t ∨ (x ∈ dom p ∧ x ∉ b) := by
  simp only [mem_dom, splice, csIterConcat, ZFSet.mem_union, ZFSet.mem_sep]
  constructor
  · rintro ⟨v, h | ⟨h, x', v', he, hn⟩⟩
    · exact .inl ⟨v, h⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact .inr ⟨⟨v, h⟩, hn⟩
  · rintro (⟨v, h⟩ | ⟨⟨v, h⟩, hn⟩)
    exacts [⟨v, .inl h⟩, ⟨v, .inr ⟨h, x, v, rfl, hn⟩⟩]

/-- A condition below `p` whose restriction is below `t` is below the splice. -/
theorem le_splice (hb : b ∈ insert κ κ) (h : (full S).Le t (restrict p b)) (ht : dom t ⊆ b)
    (hv : (full S).Le v p) (hvt : (full S).Le (restrict v b) t) :
    (full S).Le v (splice t b p) :=
  le_concat S hb (ZFSet.mem_insert κ κ) (stage_subset S hb)
    ((le_stage hb ht dom_restrict_subset).mpr h) hv
    ((le_stage hb dom_restrict_subset ht).mpr hvt)

/-- Fill unused coordinates of `C` outside `b` from the table `o` of names for top elements.
In particular the top element need not be represented by the same name at every stage. -/
def pad (o C b p : ZFSet.{u}) : ZFSet.{u} :=
  p ∪ ZFSet.sep (fun z ↦ ∃ ξ τ, z = ZFSet.pair ξ τ ∧ ξ ∉ b ∧ ξ ∉ dom p) (restrict o C)

/-- The elements of a padded function. -/
theorem pair_mem_pad : ZFSet.pair x y ∈ pad o C b p ↔
    ZFSet.pair x y ∈ p ∨ (x ∈ C ∧ x ∉ b ∧ x ∉ dom p ∧ ZFSet.pair x y ∈ o) := by
  rw [pad, ZFSet.mem_union, ZFSet.mem_sep, pair_mem_restrict]
  refine or_congr_right ⟨?_, fun ⟨h, h₁, h₂, h₃⟩ ↦ ⟨⟨h₃, h⟩, x, y, rfl, h₁, h₂⟩⟩
  rintro ⟨⟨h₃, h⟩, _, _, he, h₁, h₂⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨h, h₁, h₂, h₃⟩

/-- The domain of a padded function. -/
theorem mem_dom_pad : x ∈ dom (pad o C b p) ↔
    x ∈ dom p ∨ (x ∈ C ∧ x ∉ b ∧ x ∈ dom o) := by
  simp only [mem_dom, pair_mem_pad]
  constructor
  · rintro ⟨y, h | ⟨h, h', -, hy⟩⟩
    exacts [.inl ⟨y, h⟩, .inr ⟨h, h', y, hy⟩]
  · rintro (⟨y, h⟩ | ⟨h, h', y, hy⟩)
    · exact ⟨y, .inl h⟩
    · by_cases hp : ∃ y, ZFSet.pair x y ∈ p
      · exact hp.imp fun _ ↦ .inl
      · exact ⟨y, .inr ⟨h, h', hp, hy⟩⟩

/-- A ground-model table of names for the top elements of the iterands. -/
structure TopName (S : CSIterSpec M κ) (o : ZFSet.{u}) : Prop where
  mem : o ∈ M.carrier
  func : IsFunction o
  entry : ∀ ξ (hξ : ξ ∈ κ), ZFSet.pair ξ (csIterStageQ M S hξ).qOne ∈ o

theorem TopName.dom_subset (h : TopName S o) : κ ⊆ dom o :=
  fun _ hξ ↦ mem_dom.mpr ⟨_, h.entry _ hξ⟩

theorem TopName.eq (h : TopName S o) (ξ) (hξ : ξ ∈ κ) :
    (csIterStageQ M S hξ).qOne = apply o ξ :=
  (apply_eq_of_mem h.func (h.entry ξ hξ)).symm

/-- Constant tables cover iterations using a single representation of the top element. -/
theorem TopName.constant (ho : o ∈ M.carrier)
    (h : ∀ ξ (hξ : ξ ∈ κ), (csIterStageQ M S hξ).qOne = o) :
    TopName S (ZFSet.prod κ {o}) := by
  refine ⟨prod_mem S.κ_mem (singleton_mem ho), ⟨?_, ?_⟩, ?_⟩
  · intro z hz
    obtain ⟨x, -, y, -, he⟩ := ZFSet.mem_prod.mp hz
    exact ⟨x, y, he⟩
  · intro x y z hy hz
    exact (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2).trans
      (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hz).2).symm
  · exact fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mpr (h ξ hξ)⟩

/-- Conditions of an iterand are forced to be below the top element. -/
theorem forces_le_top (ho : TopName S o) (hξ : ξ ∈ κ) {σ : ZFSet.{u}}
    (hσ : σ ∈ (csIterStageQ M S hξ).B)
    (h : ForcesMem (csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)) x σ
      (csIterStageQ M S hξ).qP) :
    ForcesMem (csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)) x (opairName ∅ σ (apply o ξ))
      (csIterStageQ M S hξ).qLe := by
  set P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)
  set Q := csIterStageQ M S hξ
  have hoB : apply o ξ ∈ Q.B := ho.eq ξ hξ ▸ Q.Q_one_mem_B
  have hσM := M.model.trans Q.B_mem hσ
  refine (forcesMem_iff_forall_generic M P h.1 (opairName_mem P.one_mem hσM
    (M.model.trans Q.B_mem hoB)) Q.Q_le_mem
    (isName_opairName P.one_mem_P (Q.B_names _ hσ) (Q.B_names _ hoB)) Q.Q_le_name).mpr
    fun G hG hx ↦ ?_
  have hm := (forcesMem_iff_forall_generic M P h.1 hσM Q.Q_P_mem (Q.B_names _ hσ)
    Q.Q_P_name).mp h G hG hx
  rw [val_opairName hG.one_mem, ← ho.eq ξ hξ, ← Q.eval_one hG, ← Q.eval_le hG]
  exact (Q.eval hG).le_one _ (Q.eval_P hG ▸ hm)

/-- The top name is forced to be a condition. -/
theorem forces_top (ho : TopName S o) (hξ : ξ ∈ κ)
    (hx : x ∈ (csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)).P) :
    ForcesMem (csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)) x (apply o ξ)
      (csIterStageQ M S hξ).qP := by
  set P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)
  set Q := csIterStageQ M S hξ
  have hoB : apply o ξ ∈ Q.B := ho.eq ξ hξ ▸ Q.Q_one_mem_B
  refine (forcesMem_iff_forall_generic M P hx (M.model.trans Q.B_mem hoB) Q.Q_P_mem
     (Q.B_names _ hoB) Q.Q_P_name).mpr
    fun G hG _ ↦ ?_
  rw [← ho.eq ξ hξ, ← Q.eval_one hG, ← Q.eval_P hG]
  exact (Q.eval hG).one_mem_P

/-- The poset of the stage before the coordinate `ξ`. -/
abbrev before (S : CSIterSpec M κ) (hξ : ξ ∈ κ) : ForcingPoset M.carrier :=
  csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)

/-- The entry of a condition at a coordinate of its domain. -/
theorem entry (hp : p ∈ (full S).P) (hξ : ξ ∈ κ) (hd : ξ ∈ dom p) :
    apply p ξ ∈ (csIterStageQ M S hξ).B ∧
      ForcesMem (before S hξ) (restrict p ξ) (apply p ξ) (csIterStageQ M S hξ).qP :=
  ((mem_csIterP S (ZFSet.mem_insert κ κ)).mp hp).2.2.2.2 ξ hξ hd

/-- The order at a coordinate. -/
theorem entry_le (h : (full S).Le v p) (hξ : ξ ∈ κ) (hd : ξ ∈ dom p) :
    ForcesMem (before S hξ) (restrict v ξ) (opairName ∅ (apply v ξ) (apply p ξ))
      (csIterStageQ M S hξ).qLe :=
  ((csIterPoset_le_iff S (ZFSet.mem_insert κ κ)).mp h).2.2.2 ξ hξ hd

/-- A function is a condition if its entries are, assuming that its restrictions are conditions. -/
theorem mem_of_entries (hq : q ∈ M.carrier) (hf : IsFunction q) (hd : dom q ⊆ κ)
    (hc : IsCountableIn M.carrier (dom q))
    (h : ∀ ξ (hξ : ξ ∈ κ), ξ ∈ dom q → restrict q ξ ∈ (before S hξ).P →
      apply q ξ ∈ (csIterStageQ M S hξ).B ∧
        ForcesMem (before S hξ) (restrict q ξ) (apply q ξ) (csIterStageQ M S hξ).qP) :
    q ∈ (full S).P := by
  have hr (γ : ZFSet.{u}) (hγ : γ ∈ insert κ κ) : restrict q γ ∈ (csIterPoset M S hγ).P := by
    induction γ using ZFSet.inductionOn with
    | h γ ih =>
      have hM := restrict_mem hq (csIter_mem_M S hγ)
      refine (mem_csIterP S hγ).mpr ⟨hM, isFunction_restrict hf, dom_restrict_subset,
        isCountableIn_of_subset (dom_mem hM) (dom_mem hq) dom_restrict_subset' hc,
        fun ξ hξγ hx ↦ ?_⟩
      have hξ := csIter_subset_kappa S hγ hξγ
      rw [apply_restrict hf (dom_restrict_subset' hx) hξγ,
        restrict_restrict_of_subset ((csIter_isOrdinal S hγ).isTransitive _ hξγ)]
      exact h ξ hξ (dom_restrict_subset' hx) (ih ξ hξγ (ZFSet.mem_insert_of_mem _ hξ))
  simpa only [restrict_self hf hd] using hr κ (ZFSet.mem_insert κ κ)

/-- The order can be checked at the coordinates, assuming it for the restrictions. -/
theorem le_of_entries (hv : v ∈ (full S).P) (hp : p ∈ (full S).P) (hd : dom p ⊆ dom v)
    (h : ∀ ξ (hξ : ξ ∈ κ), ξ ∈ dom p → (before S hξ).Le (restrict v ξ) (restrict p ξ) →
      ForcesMem (before S hξ) (restrict v ξ) (opairName ∅ (apply v ξ) (apply p ξ))
        (csIterStageQ M S hξ).qLe) : (full S).Le v p := by
  have hvs := spec_of hv
  have hps := spec_of hp
  have hr (γ : ZFSet.{u}) (hγ : γ ∈ insert κ κ) :
      (csIterPoset M S hγ).Le (restrict v γ) (restrict p γ) := by
    induction γ using ZFSet.inductionOn with
    | h γ ih =>
      have hm {x} (hx : x ∈ (full S).P) : restrict x γ ∈ (csIterPoset M S hγ).P :=
        (mem_stage hγ).mpr ⟨restrict_mem_P hγ hx, dom_restrict_subset⟩
      refine (csIterPoset_le_iff S hγ).mpr ⟨hm hv, hm hp, fun x hx ↦ ?_, fun ξ hξγ hx ↦ ?_⟩
      · rw [dom_restrict] at hx ⊢
        obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hx
        exact ZFSet.mem_inter.mpr ⟨hd h₁, h₂⟩
      have hξ := csIter_subset_kappa S hγ hξγ
      have hxp := dom_restrict_subset' hx
      dsimp only
      rw [apply_restrict hvs.2.1 (hd hxp) hξγ, apply_restrict hps.2.1 hxp hξγ,
        restrict_restrict_of_subset ((csIter_isOrdinal S hγ).isTransitive _ hξγ)]
      exact h ξ hξ hxp (ih ξ hξγ (ZFSet.mem_insert_of_mem _ hξ))
  have := hr κ (ZFSet.mem_insert κ κ)
  rwa [restrict_self hvs.2.1 hvs.2.2.1, restrict_self hps.2.1 hps.2.2.1] at this

/-- Padding does not change the restriction. -/
theorem restrict_pad : restrict (pad o C b p) b = restrict p b := by
  ext z
  rw [mem_restrict, mem_restrict]
  constructor
  · rintro ⟨h, x, hx, y, rfl⟩
    rcases pair_mem_pad.mp h with h | ⟨-, h, -⟩
    exacts [⟨h, x, hx, y, rfl⟩, (h hx).elim]
  · rintro ⟨h, x, hx, y, rfl⟩
    exact ⟨pair_mem_pad.mpr (.inl h), x, hx, y, rfl⟩

section Pad

variable (ho : TopName S o) (hC : C ∈ M.carrier) (hCκ : C ⊆ κ) (hCc : IsCountableIn M.carrier C)

include ho hC hCκ hCc

/-- Padding a condition gives an extension. -/
theorem pad_le (hb : b ∈ insert κ κ) (hp : p ∈ (full S).P) : (full S).Le (pad o C b p) p := by
  obtain ⟨hpM, hpf, hpd, hpc⟩ := spec_of hp
  have hf : IsFunction (pad o C b p) := by
    refine ⟨fun z hz ↦ ?_, fun x y₁ y₂ h₁ h₂ ↦ ?_⟩
    · rcases ZFSet.mem_union.mp hz with h | h
      · exact hpf.1 z h
      · obtain ⟨-, x, y, rfl, -⟩ := ZFSet.mem_sep.mp h
        exact ⟨x, y, rfl⟩
    · rcases pair_mem_pad.mp h₁ with h₁ | ⟨-, -, h₁, he₁⟩ <;>
        rcases pair_mem_pad.mp h₂ with h₂ | ⟨-, -, h₂, he₂⟩
      exacts [hpf.2 _ _ _ h₁ h₂, (h₂ (mem_dom.mpr ⟨_, h₁⟩)).elim,
        (h₁ (mem_dom.mpr ⟨_, h₂⟩)).elim, ho.func.2 _ _ _ he₁ he₂]
  have hM : pad o C b p ∈ M.carrier := by
    have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ τ, ρ 0 = ZFSet.pair ξ τ ∧ ξ ∉ ρ 1 ∧
        ξ ∉ ρ 2) :=
      .bex_pair 0 ((PureDelta0.mem 1 3).not.and (PureDelta0.mem 1 4).not)
    exact union_mem hpM (sep_mem_of_definable ((hR.toDefinable1 (M := M.carrier) [b, dom p] (by
      simp [csIter_mem_M S hb, dom_mem hpM])).of_iff fun _ _ ↦ Iff.rfl)
        (restrict_mem ho.mem hC))
  have hsub : dom (pad o C b p) ⊆ dom p ∪ C := fun x hx ↦
    ZFSet.mem_union.mpr ((mem_dom_pad.mp hx).imp_right And.left)
  have happ {ξ} (hx : ξ ∈ dom p) : apply (pad o C b p) ξ = apply p ξ :=
    apply_eq_of_mem hf (pair_mem_pad.mpr (.inl (pair_apply_mem hpf hx)))
  have hdκ : dom (pad o C b p) ⊆ κ := fun x hx ↦ by
    rcases ZFSet.mem_union.mp (hsub hx) with h | h
    exacts [hpd h, hCκ h]
  have hdp : dom p ⊆ dom (pad o C b p) := fun x hx ↦ mem_dom_pad.mpr (.inl hx)
  -- the order at an entry of `p`, from the order of the restrictions
  have hr (γ : ZFSet.{u}) (hγ : γ ∈ insert κ κ) :
      (csIterPoset M S hγ).Le (restrict (pad o C b p) γ) (restrict p γ) := by
    induction γ using ZFSet.inductionOn with
    | h γ ih =>
      have hRM := restrict_mem hM (csIter_mem_M S hγ)
      refine (csIterPoset_le_iff S hγ).mpr ⟨(mem_csIterP S hγ).mpr ⟨hRM, isFunction_restrict hf,
        dom_restrict_subset, isCountableIn_of_subset (dom_mem hRM) (union_mem (dom_mem hpM) hC)
          (fun x hx ↦ hsub (dom_restrict_subset' hx))
          (isCountableIn_union (dom_mem hpM) hC hpc hCc), fun ξ hξγ hx ↦ ?_⟩,
        (mem_stage hγ).mpr ⟨restrict_mem_P hγ hp, dom_restrict_subset⟩, fun x hx ↦ ?_,
        fun ξ hξγ hx ↦ ?_⟩
      · have hξ := csIter_subset_kappa S hγ hξγ
        have hxd := dom_restrict_subset' hx
        have hle := ih ξ hξγ (ZFSet.mem_insert_of_mem _ hξ)
        dsimp only
        rw [apply_restrict hf hxd hξγ,
          restrict_restrict_of_subset ((csIter_isOrdinal S hγ).isTransitive _ hξγ)]
        by_cases hxp : ξ ∈ dom p
        · rw [happ hxp]
          exact ⟨(entry hp hξ hxp).1, (entry hp hξ hxp).2.mono hle⟩
        · obtain ⟨y, hy⟩ := mem_dom.mp hxd
          rcases pair_mem_pad.mp hy with h | ⟨-, -, -, htop⟩
          · exact (hxp (mem_dom.mpr ⟨_, h⟩)).elim
          rw [apply_eq_of_mem hf hy, ← apply_eq_of_mem ho.func htop]
          exact ⟨ho.eq ξ hξ ▸ (csIterStageQ M S hξ).Q_one_mem_B, forces_top ho hξ hle.mem_left⟩
      · rw [dom_restrict] at hx ⊢
        obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hx
        exact ZFSet.mem_inter.mpr ⟨hdp h₁, h₂⟩
      · have hξ := csIter_subset_kappa S hγ hξγ
        have hxp := dom_restrict_subset' hx
        dsimp only
        rw [apply_restrict hf (hdp hxp) hξγ, apply_restrict hpf hxp hξγ,
          restrict_restrict_of_subset ((csIter_isOrdinal S hγ).isTransitive _ hξγ), happ hxp]
        exact (entry_le (.refl hp) hξ hxp).mono (ih ξ hξγ (ZFSet.mem_insert_of_mem _ hξ))
  have := hr κ (ZFSet.mem_insert κ κ)
  rwa [restrict_self hf hdκ, restrict_self hpf hpd] at this

/-- A condition below `p` with a large domain is below the padded condition. -/
theorem le_pad (hb : b ∈ insert κ κ) (h : (full S).Le w p)
    (hd : ∀ x ∈ C, x ∉ b → x ∈ dom w) : (full S).Le w (pad o C b p) := by
  have hp := h.mem_right
  have hpad := (pad_le ho hC hCκ hCc hb hp).mem_left
  have hf := (spec_of hpad).2.1
  refine le_of_entries h.mem_left hpad (fun x hx ↦ ?_) fun ξ hξ hx _ ↦ ?_
  · exact (mem_dom_pad.mp hx).elim (fun h' ↦ dom_subset_of_le h h') fun h' ↦ hd x h'.1 h'.2.1
  · obtain ⟨y, hy⟩ := mem_dom.mp hx
    rcases pair_mem_pad.mp hy with hy' | ⟨h₁, h₂, -, htop⟩
    · have hxp := mem_dom.mpr ⟨_, hy'⟩
      rw [apply_eq_of_mem hf hy, ← apply_eq_of_mem (spec_of hp).2.1 hy']
      exact entry_le h hξ hxp
    · rw [apply_eq_of_mem hf hy, ← apply_eq_of_mem ho.func htop]
      obtain ⟨h₃, h₄⟩ := entry h.mem_left hξ (hd ξ h₁ h₂)
      exact forces_le_top ho hξ h₃ h₄

end Pad

/-! ### Bounded formulas -/

/-- Being below a restriction is bounded. -/
theorem pureDelta0_le_restrict (l t e b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ρ t) (restrict (ρ e) (ρ b)) ∈ ρ l) :=
  (PureDelta0.bex l (.bex_pair 0 ((PureDelta0.eq 1 (t + 3)).and
    (pureDelta0_isRestrict 0 (e + 3) (b + 3))))).of_iff fun ρ ↦
      ⟨fun ⟨_, hz, _, _, h, (h₁ : _ = _), (h₂ : _ = _)⟩ ↦ by
        simp only [envCons_zero, envCons_succ] at h h₁ h₂ hz
        rwa [← h₁, ← h₂, ← h], fun h ↦ ⟨_, h, _, _, rfl, rfl, rfl⟩⟩

/-- Having a restriction below a condition is bounded. -/
theorem pureDelta0_restrict_le (l w b t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (restrict (ρ w) (ρ b)) (ρ t) ∈ ρ l) :=
  (PureDelta0.bex l (.bex_pair 0 ((pureDelta0_isRestrict 1 (w + 3) (b + 3)).and
    (PureDelta0.eq 0 (t + 3))))).of_iff fun ρ ↦
      ⟨fun ⟨_, hz, _, _, h, (h₁ : _ = _), (h₂ : _ = _)⟩ ↦ by
        simp only [envCons_zero, envCons_succ] at h h₁ h₂ hz
        rwa [← h₁, ← h₂, ← h], fun h ↦ ⟨_, h, _, _, rfl, rfl, rfl⟩⟩

/-- The inclusion of a domain in a set is bounded. -/
theorem pureDelta0_dom_subset (x b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    dom (ρ x) ⊆ ρ b) :=
  (PureDelta0.ball_dom x (PureDelta0.mem 0 (b + 1))).of_iff fun _ ↦ Iff.rfl

/-- The inclusion of domains is bounded. -/
theorem pureDelta0_dom_subset_dom (x y : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    dom (ρ x) ⊆ dom (ρ y)) :=
  (PureDelta0.ball_dom x (PureDelta0.mem_dom 0 (y + 1))).of_iff fun _ ↦ Iff.rfl

end TopologyByExample.Forcing.NoNewReals
