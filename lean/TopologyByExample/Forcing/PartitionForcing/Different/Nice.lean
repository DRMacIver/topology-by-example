/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Hereditary
public import TopologyByExample.Forcing.ProperModels.Bounded
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.SequenceIterands
import TopologyByExample.Forcing.Miller.Proper
import TopologyByExample.Forcing.Miller.Spec
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Iterations with small conditions

The posets defined by bounded formulas can be iterated with countable support, and the names of
their conditions may be arbitrary names for subsets of a countable set. Here we use the nice names
instead, which are given by antichains. If the iteration satisfies the `ℵ₂`-chain condition, then
its conditions are hereditarily of size at most `ℵ₁`. So the iterand can be combined with others
which are chosen by bookkeeping.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.Different

open TransitiveModel ProperIteration TreePoset

section Names

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C P le τ : ZFSet.{u}}

/-- The nice names with elements from `C`: for each `c ∈ C` the conditions which are paired with
`c` form an antichain. -/
def niceN (V : Set ZFSet.{u}) [TransitiveModel V] (C P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun τ ↦ ∀ c ∈ C, ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair c p ∈ τ → ZFSet.pair c q ∈ τ → p ≠ q →
    ¬ ∃ r ∈ P, ZFSet.pair r p ∈ le ∧ ZFSet.pair r q ∈ le) (powN V P C)

/-- The set of nice names belongs to the model. -/
theorem niceN_mem (hC : C ∈ V) (hP : P ∈ V) (hl : le ∈ V) : niceN V C P le ∈ V :=
  sep_mem_of_definable (by zfdef) (powN_mem hP hC)

/-- The set of nice names is definable from the forcing. -/
theorem definable_niceN (hC : C ∈ V) :
    DefinablePred V fun ρ ↦ ρ 2 = niceN V C (ρ 0) (ρ 1) := by
  apply DefinablePred.eq_value_of_mem (fun hP hl ↦ niceN_mem hC hP hl)
  have h : DefinablePred V fun ρ ↦ (∀ z ∈ ρ 0, ∃ c ∈ C, ∃ p ∈ ρ 1, z = ZFSet.pair c p) ∧
      ∀ c ∈ C, ∀ p ∈ ρ 1, ∀ q ∈ ρ 1, ZFSet.pair c p ∈ ρ 0 → ZFSet.pair c q ∈ ρ 0 → p ≠ q →
        ¬ ∃ r ∈ ρ 1, ZFSet.pair r p ∈ ρ 2 ∧ ZFSet.pair r q ∈ ρ 2 := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  rw [niceN, ZFSet.mem_sep, mem_powN (hρ 1) hC]
  exact and_congr_left fun _ ↦ ⟨fun h ↦ ⟨hρ 0, fun z hz ↦ ZFSet.mem_prod.mpr (h z hz)⟩,
    fun h z hz ↦ ZFSet.mem_prod.mp (h.2 hz)⟩

/-- Nice names over a small poset with the `ℵ₂`-chain condition are small. -/
theorem niceN_small {P : ForcingPoset V} (hcc : HasAleph2CC V P) (hs : P.P ⊆ Small V)
    (hC : C ∈ V) (hCs : C ⊆ Small V) (hCc : IsCountableIn V C) :
    niceN V C P.P P.le ⊆ Small V := by
  intro τ hτ
  have hP := P.P_mem
  obtain ⟨hτ, hanti⟩ := ZFSet.mem_sep.mp hτ
  obtain ⟨hτV, hτs⟩ := (mem_powN hP hC).mp hτ
  have h1 := aleph1In_mem (M := V)
  have hpow := powersetIn_mem hP
  have hsub : ZFSet.omega ⊆ aleph1In V := omega_subset_alephNatIn 1
  have hC1 : HasInjectionIn V C (aleph1In V) :=
    hasInjectionIn_trans hC omega_mem h1 hCc (hasInjectionIn_of_subset omega_mem hsub)
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
    (P := fun c A ↦ ∀ q ∈ P.P, q ∈ A ↔ ZFSet.pair c q ∈ τ) hC hpow (by zfdef) (fun c hc ↦ by
      have hcV := trans hC hc
      exact ⟨ZFSet.sep (fun q ↦ ZFSet.pair c q ∈ τ) P.P, (mem_powersetIn hP).mpr
        ⟨sep_mem_of_definable (by zfdef) hP, ZFSet.sep_subset⟩,
        fun q hq ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hq, h⟩⟩⟩)
  have hU := sUnion_mem (ran_mem hF)
  have hU1 : HasInjectionIn V (ZFSet.sUnion (ran F)) (aleph1In V) :=
    hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In hsub hC hC1 hF
      (isFunction_of_isFunc hFf) (dom_eq_of_isFunc hFf) fun c hc ↦ by
        obtain ⟨hA, hAP⟩ := (mem_powersetIn hP).mp (apply_mem_codomain hFf hc)
        refine hcc _ hA ⟨hAP, fun p hp q hq hne ↦ ?_⟩
        exact hanti c hc p (hAP hp) q (hAP hq) ((hFs c hc p (hAP hp)).mp hp)
          ((hFs c hc q (hAP hq)).mp hq) hne
  have hprod := prod_mem hC hU
  refine small_of_subset hτV (fun z hz ↦ ?_) (hasInjectionIn_trans hτV hprod h1
    (hasInjectionIn_of_subset hτV fun z hz ↦ ?_) (hasInjectionIn_trans hprod (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map hC hU h1 h1 hC1 hU1)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)))
  · obtain ⟨c, hc, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hτs hz)
    exact small_pair (hCs hc) (hs hq)
  · obtain ⟨c, hc, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hτs hz)
    refine ZFSet.pair_mem_prod.mpr ⟨hc, ZFSet.mem_sUnion.mpr ⟨apply F c, mem_ran.mpr ⟨c,
      pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hc)⟩, ?_⟩⟩
    exact (hFs c hc q hq).mpr hz

/-- The canonical names of the elements of `base` form a countable set of small sets. -/
theorem checkN_base_small : checkN base.{u} ⊆ Small V ∧ IsCountableIn V (checkN base.{u}) := by
  have hbV := base_mem (V := V)
  have hω := omega_mem (M := V)
  have hs : base.{u} ⊆ Small V := fun x hx ↦ by
    rcases ZFSet.mem_union.mp hx with hx | hx
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
      exact small_pair (small_trans omega_small ha) (small_trans omega_small hb)
    · exact small_trans omega_small hx
  refine ⟨fun z hz ↦ ?_, ?_⟩
  · obtain ⟨x, hx, rfl⟩ := mem_checkN.mp hz
    exact small_check (hs hx)
  · have hck : Definable2 V fun y x ↦ y = check ∅ x :=
      ((definable2_check (M := V) (empty_mem V)).reindex (fun | 0 => 1 | _ => 0)).of_iff
        fun _ _ ↦ Iff.rfl
    have hc := checkN_mem hbV
    obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
      (P := fun z y ↦ z = check ∅ y) hc hbV hck fun z hz ↦ mem_checkN.mp hz
    refine hasInjectionIn_trans hc hbV hω ⟨F, hF, hFf, fun z hz z' hz' c _ h h' ↦ ?_⟩
      (isCountableIn_union (prod_mem hω hω) hω hasInjectionIn_omega_prod_omega
        (hasInjectionIn_of_subset hω fun _ h ↦ h))
    have hn := isFunction_of_isFunc hFf
    rw [hFs z hz, hFs z' hz', apply_eq_of_mem hn h, apply_eq_of_mem hn h']

end Names

/-- A name for a subset of `X` is equivalent to a nice name. -/
theorem exists_niceN (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    {X σ : ZFSet.{u}} (hX : X ∈ M.carrier) (hσ : σ ∈ M.carrier) (hn : IsName P.P σ) :
    ∃ τ ∈ niceN M.carrier (checkN X) P.P P.le, ∀ G, IsGeneric P G → val G σ ⊆ X →
      val G τ = val G σ := by
  obtain ⟨F, hF, -, hv⟩ := ccc_nice_antichain_map M P hX hσ hn
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hX (antichainsIn_mem P)).mp hF
  have hFn := isFunction_of_isFunc hFf
  have hP := P.P_mem
  have hC := checkN_mem hX
  have hr := ran_mem hFM
  have hck : Definable2 M.carrier fun y x ↦ y = check ∅ x :=
    ((definable2_check (M := M.carrier) (empty_mem _)).reindex (fun | 0 => 1 | _ => 0)).of_iff
      fun _ _ ↦ Iff.rfl
  let τ := ZFSet.pairSep (fun c q ↦ ∃ x ∈ X, c = check ∅ x ∧ ∃ A ∈ ran F, ZFSet.pair x A ∈ F ∧
    q ∈ A) (checkN X) P.P
  have hτ : τ ∈ M.carrier := pairSep_mem (by zfdef [hck]) hC hP
  have hτi {x q} (hx : x ∈ X) : ZFSet.pair (check ∅ x) q ∈ τ ↔ q ∈ P.P ∧ q ∈ apply F x := by
    constructor
    · intro h
      obtain ⟨_, -, _, hq, he, y, hy, hc, A, -, hA, hqA⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have : x = y := by
        have h := congrArg (val {(∅ : ZFSet.{u})}) hc
        rwa [val_check rfl, val_check rfl] at h
      subst this
      exact ⟨hq, (apply_eq_of_mem hFn hA).symm ▸ hqA⟩
    · rintro ⟨hq, h⟩
      have hp := pair_apply_mem hFn ((dom_eq_of_isFunc hFf).symm ▸ hx)
      exact ZFSet.mem_pairSep.mpr ⟨_, mem_checkN.mpr ⟨x, hx, rfl⟩, _, hq, rfl, x, hx, rfl, _,
        mem_ran.mpr ⟨x, hp⟩, hp, h⟩
  refine ⟨τ, ZFSet.mem_sep.mpr ⟨(mem_powN hP hC).mpr ⟨hτ, fun z hz ↦ ?_⟩,
    fun c hc p hp q hq h h' hne ↦ ?_⟩, fun G hG hs ↦ ZFSet.ext fun y ↦ ?_⟩
  · obtain ⟨c, hc, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hc, hq⟩
  · obtain ⟨x, hx, rfl⟩ := mem_checkN.mp hc
    exact ((mem_antichainsIn P).mp (apply_mem_codomain hFf hx)).2.2 p ((hτi hx).mp h).2 q
      ((hτi hx).mp h').2 hne
  · have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
    rw [mem_val]
    constructor
    · rintro ⟨c, q, hz, hq, rfl⟩
      obtain ⟨_, hc, _, -, he, -⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨x, hx, rfl⟩ := mem_checkN.mp hc
      rw [val_check h0]
      exact (hv x hx G hG).mpr ⟨q, ((hτi hx).mp hz).2, hq⟩
    · intro hy
      obtain ⟨q, hqF, hq⟩ := (hv y (hs hy) G hG).mp hy
      exact ⟨_, q, (hτi (hs hy)).mpr ⟨hG.subset hq, hqF⟩, hq, val_check h0 y⟩

section Spec

variable {M : CTM.{u}} (D : BoundedPoset M)

/-- The poset of the extension by `P`, with nice names for the conditions. -/
def niceForced (P : ForcingPoset M.carrier) (ho : P.one = ∅) : ForcedPosetData M P where
  B := niceN M.carrier (checkN base) P.P P.le
  qP := D.stageQP P.P P.le
  qLe := D.stageQle P.P P.le
  qOne := ∅
  B_mem := niceN_mem (checkN_mem base_mem) P.P_mem P.le_mem
  Q_P_mem := D.stageQP_mem P.P_mem P.le_mem
  Q_le_mem := D.stageQle_mem P.P_mem P.le_mem
  Q_one_mem := empty_mem _
  B_names := fun _ h ↦ BoundedPoset.isName_names P ho (ZFSet.mem_sep.mp h).1
  Q_P_name := D.isName_stageQP P ho
  Q_le_name := D.isName_stageQle P ho
  Q_one_name := BoundedPoset.isName_names P ho (BoundedPoset.empty_mem_names P.P_mem)
  Q_one_mem_B := ZFSet.mem_sep.mpr ⟨BoundedPoset.empty_mem_names P.P_mem,
    fun _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  evalPoset := (D.forced P ho).evalPoset
  B_full := by
    intro r hr σ hs hsn hf
    obtain ⟨τ, ht, hval⟩ := exists_niceN M P ho base_mem hs hsn
    have htn := (ZFSet.mem_sep.mp ht).1
    refine ⟨τ, ht, (forcesEq_iff_forall_generic M P hr (TransitiveModel.trans
      (BoundedPoset.names_mem P.P_mem) htn) hs (BoundedPoset.isName_names P ho htn) hsn).mpr
        fun G hG hg ↦ hval G hG ?_⟩
    have hm := (truth_mem hG hs (D.stageQP_mem P.P_mem P.le_mem) hsn
      (D.isName_stageQP P ho)).mpr ⟨r, hg, hf⟩
    rw [D.val_stageQP P ho hG (subset_genericExtension P hG.one_mem)] at hm
    exact ((BoundedPoset.mem_poset _).mp hm).2.1

/-- **The iteration of a definable poset with nice names.** It has the same iterands as
`BoundedPoset.spec`. -/
def niceSpec {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) : CSIterSpec M κ where
  __ := D.spec hκ ho
  stageB := fun _ P le ↦ niceN M.carrier (checkN base) P le
  stageB_mem := fun _ _ _ _ ↦ niceN_mem (checkN_mem base_mem)
  stageB_def := (definable_niceN (checkN_mem base_mem)).reindex (· + 1)
  stage_forced := fun _ _ P ho ↦ ⟨niceForced D P ho, rfl, rfl, rfl, rfl⟩

/-- A property of the poset in all models which contain `M` is supplied by the iterand. -/
theorem supplies_niceSpec {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier), Φ N (D.poset hN)) :
    Supplies (niceSpec D hκ ho) Φ :=
  fun β hβ P hP Q h₁ h₂ h₃ ↦ D.supplies hκ ho h β hβ P hP Q h₁ h₂ h₃

end Spec

/-- The conditions of an iteration are small if the names of the conditions of the iterands are
small. -/
theorem small_conditions_of_stage {M : CTM.{u}} (S : CSIterSpec M (aleph2In M.carrier))
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hB : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P → P.P ⊆ Small M.carrier →
      S.stageB γ P.P P.le ⊆ Small M.carrier) :
    ∀ α (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      (csIterPoset M S hα).P ⊆ Small M.carrier := by
  intro α
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hα p hp
    obtain ⟨hpM, hpf, hd, hc, hv⟩ := (mem_csIterP S hα).mp hp
    have h2 := aleph2In_mem (M := M.carrier)
    have h1 := aleph1In_mem (M := M.carrier)
    refine small_of_subset hpM (fun z hz ↦ ?_) (hasInjectionIn_trans hpM (dom_mem hpM) h1 ?_
      (hasInjectionIn_trans (dom_mem hpM) omega_mem h1 hc
        (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))))
    · obtain ⟨β, y, rfl⟩ := hpf.1 z hz
      have hβd := mem_dom.mpr ⟨y, hz⟩
      have hβα := hd hβd
      have hβ := csIter_subset_kappa S hα hβα
      have h := (hv β hβα hβd).1
      rw [apply_eq_of_mem hpf hz, csIterStageQ_B] at h
      exact small_pair (ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In hβ)
        (hB β (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ))
          (csIter_stage_hasAleph2CC S hcc _) (ih β hβα _) h)
    · obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
        (P := fun z β ↦ ∃ y ∈ M.carrier, z = ZFSet.pair β y) hpM (dom_mem hpM) (by zfdef)
        (fun z hz ↦ by
          obtain ⟨β, y, rfl⟩ := hpf.1 z hz
          exact ⟨β, mem_dom.mpr ⟨y, hz⟩, y, trans (ran_mem hpM) (mem_ran.mpr ⟨β, hz⟩), rfl⟩)
      refine ⟨F, hF, hFf, fun z hz z' hz' c hc h h' ↦ ?_⟩
      have hn := isFunction_of_isFunc hFf
      obtain ⟨y, -, hy⟩ := hFs z hz
      obtain ⟨y', -, hy'⟩ := hFs z' hz'
      rw [apply_eq_of_mem hn h] at hy
      rw [apply_eq_of_mem hn h'] at hy'
      subst hy hy'
      rw [hpf.2 _ _ _ hz hz']

end TopologyByExample.Forcing.PartitionForcing.Different
