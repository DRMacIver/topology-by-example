/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.ChainMaster
public import TopologyByExample.Forcing.NoNewReals.Extension
public import TopologyByExample.Forcing.NoNewReals.NameChain
public import TopologyByExample.Forcing.NoNewReals.TreeChain
public import TopologyByExample.Forcing.ProperModels.TreeIterand

/-!
# Extending conditions along a chain at a successor stage

Chain properness of the individual iterands suffices to extend conditions over a chain
of submodels. The iterand may change at every stage. The tree poset is one example.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit TreePoset

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {θ T N K X a b c d o p q r s t v w x y : ZFSet.{u}}

/-- Existence of generic extensions for chains. The order need only be a
preorder and may be used as a parameter in each model. -/
@[expose] def ChainMasters {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ {θ T p}, IsChain V θ T → (∃ N, N ∈ T) → (∀ N ∈ T, Q.P ∈ N) →
    (∀ N ∈ T, Q.le ∈ N) → p ∈ Q.P → (∀ N ∈ T, p ∈ N) →
      ∃ q, Q.Le q p ∧ ∀ N ∈ T, IsNGenericIn V Q N q

theorem ChainProper.masters {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    (h : ChainProper Q) : ChainMasters Q :=
  fun hT hne hP _ ↦ h.master hT hne hP

/-- The chain argument can use parameters available in every lifted model. -/
@[expose] def ChainMastersWith {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (B : ZFSet.{u} → Prop) : Prop :=
  ∀ {θ T p}, IsChain V θ T → (∃ N, N ∈ T) → (∀ N ∈ T, Q.P ∈ N) →
    (∀ N ∈ T, Q.le ∈ N) → (∀ N ∈ T, B N) → p ∈ Q.P → (∀ N ∈ T, p ∈ N) →
      ∃ q, Q.Le q p ∧ ∀ N ∈ T, IsNGenericIn V Q N q

theorem ChainMasters.withParams {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {B : ZFSet.{u} → Prop} (h : ChainMasters Q) : ChainMastersWith Q B :=
  fun ht hn hp hl _ ↦ h ht hn hp hl

/-- A lifted model contains the value of every name available from the
table and the coordinate in each ground model under consideration. -/
@[expose] def StageParameters (P : ForcingPoset M.carrier) (o c : ZFSet.{u})
    (G : Set ZFSet.{u}) (N : ZFSet.{u}) : Prop :=
  ∀ τ, IsName P.P τ → (∀ θ K, Model M.carrier θ K → o ∈ K → c ∈ K → τ ∈ K) → val G τ ∈ N

/-- An iteration with a table of largest conditions and chain proper iterands. -/
structure ChainIter (S : CSIterSpec M κ) (o : ZFSet.{u}) : Prop where
  top : TopName S o
  proper : CSIterAllProper M S
  chain : ∀ c (hc : c ∈ κ) G (hG : IsGeneric (before S hc) G),
    ChainMastersWith ((csIterStageQ M S hc).eval hG) (StageParameters (before S hc) o c G)

/-- Just the coordinate at `c` must be the tree forcing. -/
structure TreeStage (S : CSIterSpec M κ) (o c : ZFSet.{u}) : Prop where
  top : TopName S o
  proper : CSIterAllProper M S
  eval : ∀ (hc : c ∈ κ) G (hG : IsGeneric (before S hc) G),
    (csIterStageQ M S hc).eval hG = treePoset (M.extend _ hG).carrier

/-- An iteration of the tree poset, with table `o` of names for the largest conditions. -/
structure TreeIter (S : CSIterSpec M κ) (o : ZFSet.{u}) : Prop where
  top : TopName S o
  proper : CSIterAllProper M S
  eval : ∀ c (hc : c ∈ κ) G (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hc)) G),
    (csIterStageQ M S hc).eval hG = treePoset (M.extend _ hG).carrier

/-- A stage of an iteration of proper posets preserves `ω₁`. -/
theorem aleph1_stage (hS : CSIterAllProper M S) (ha : a ∈ insert κ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S ha) G) :
    aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
  proper_preserves_aleph1 M _ (csIter_isProper_of_shelahIH S ha
    (csIter_shelah_extension S hS ha)) hG

/-- The countable support iteration of the tree poset. -/
theorem treeIter_iterSpec (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    TreeIter (iterSpec M hκ ho) (ZFSet.prod κ {stageOne}) := by
  have hp : CSIterAllProper M (iterSpec M hκ ho) := fun c hc G hG ↦ by
    have : TransitiveModel (M.extend _ hG).carrier := (M.extend _ hG).model
    exact (ProperIteration.supplies_treePoset_isPicIn hκ ho c hc _ rfl _
      (csIterStageQ_QP _ hc) (csIterStageQ_Qle _ hc) (csIterStageQ_Qone _ hc) G hG).proper
  refine ⟨.constant stageOne_mem (fun c hc ↦ csIterStageQ_Qone _ hc), hp, fun c hc G hG ↦ ?_⟩
  exact stage_eval_eq_treePoset hκ ho hc hG (aleph1_stage hp _ hG)

/-- The successor of a stage before the last one is a stage. -/
theorem succ_stage (hc : c ∈ κ) (S : CSIterSpec M κ) : insert c c ∈ insert κ κ := by
  have hco := S.κ_ord.mem hc
  refine ZFSet.mem_insert_iff.mpr (((ZFSet.isOrdinal_succ hco).subset_iff_eq_or_mem S.κ_ord).mp
    fun x hx ↦ ?_)
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  exacts [hc, S.κ_ord.isTransitive _ hc hx]

/-- The entry at `c` of a condition, or the name of the largest condition. -/
abbrev entryAt (o c p : ZFSet.{u}) : ZFSet.{u} := apply (pad o {c} c p) c

section Entry

variable (ho : TopName S o) (hc : c ∈ κ)

include ho hc

omit ho in
/-- The coordinate `c` as a set of coordinates. -/
theorem pad_args (hκ : κ ∈ M.carrier) : ({c} : ZFSet.{u}) ∈ M.carrier ∧ {c} ⊆ κ ∧
    IsCountableIn M.carrier {c} := by
  have hcM := TransitiveModel.trans hκ hc
  exact ⟨singleton_mem hcM, fun x hx ↦ by rwa [ZFSet.mem_singleton.mp hx],
    isCountableIn_singleton hcM⟩

/-- Padding at `c` adds `c` to the domain. -/
theorem mem_dom_pad_self : c ∈ dom (pad o {c} c p) :=
  mem_dom_pad.mpr (.inr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_irrefl _, ho.dom_subset hc⟩)

/-- The entry at `c`, described by elements of the condition. -/
theorem entryAt_eq (hp : p ∈ (full S).P) : ZFSet.pair c (entryAt o c p) ∈ p ∨
    (c ∉ dom p ∧ entryAt o c p = apply o c) := by
  obtain ⟨hC, hCκ, hCc⟩ := pad_args hc S.κ_mem
  have h := pair_apply_mem (spec_of (pad_le ho hC hCκ hCc (ZFSet.mem_insert_of_mem κ hc)
    hp).mem_left).2.1 (mem_dom_pad_self ho hc)
  exact (pair_mem_pad.mp h).imp_right fun h ↦ ⟨h.2.2.1, (apply_eq_of_mem ho.func h.2.2.2).symm⟩

/-- The entry at `c` is determined by the elements of the condition. -/
theorem entryAt_of (hp : p ∈ (full S).P) {σ : ZFSet.{u}}
    (h : ZFSet.pair c σ ∈ p ∨ (c ∉ dom p ∧ σ = apply o c)) : entryAt o c p = σ := by
  rcases entryAt_eq ho hc hp with h' | h' <;> rcases h with h | h
  · exact (spec_of hp).2.1.2 _ _ _ h' h
  · exact (h.1 (mem_dom.mpr ⟨_, h'⟩)).elim
  · exact (h'.1 (mem_dom.mpr ⟨_, h⟩)).elim
  · rw [h'.2, h.2]

/-- The entries of comparable conditions are comparable in extensions containing their
restrictions. -/
theorem le_entry (hp : p ∈ (full S).P) (hq : q ∈ (full S).P)
    (hqc : dom q ⊆ insert c c) (htc : dom t ⊆ c)
    (htp : (full S).Le t (restrict p c)) (htq : (full S).Le t (restrict q c))
    (h : ∀ w, (full S).Le w p → (full S).Le (restrict w c) t → dom q ⊆ dom w →
      (full S).Le w q) {G : Set ZFSet.{u}} (hG : IsGeneric (before S hc) G) (htG : t ∈ G) :
    ZFSet.pair (val G (entryAt o c p)) (val G (entryAt o c q)) ∈
      ((csIterStageQ M S hc).eval hG).le := by
  obtain ⟨hC, hCκ, hCc⟩ := pad_args hc S.κ_mem
  have hcI := ZFSet.mem_insert_of_mem κ hc
  have hpp := pad_le ho hC hCκ hCc hcI hp
  have hqp := pad_le ho hC hCκ hCc hcI hq
  obtain ⟨hw, hwr, hwp, hwt⟩ := splice_spec hcI hpp.mem_left htc (by rwa [restrict_pad])
  have hcw : c ∈ dom (splice t c (pad o {c} c p)) :=
    mem_dom_splice.mpr (.inr ⟨mem_dom_pad_self ho hc, ZFSet.mem_irrefl _⟩)
  have hwq := h _ (hwp.trans hpp) (by rw [hwr]; exact .refl hwt.mem_right) fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.mp (hqc hx) with rfl | hxc
    · exact hcw
    · refine mem_dom_splice.mpr (.inl (dom_subset_of_le htq ?_))
      rw [dom_restrict]
      exact ZFSet.mem_inter.mpr ⟨hx, hxc⟩
  have hwq' := le_pad ho hC hCκ hCc hcI hwq fun x hx _ ↦ by
    rwa [ZFSet.mem_singleton.mp hx]
  have he := entry_le hwq' hc (mem_dom_pad_self ho hc)
  have hav : apply (splice t c (pad o {c} c p)) c = entryAt o c p := by
    refine apply_eq_of_mem (spec_of hw).2.1 (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
      ⟨pair_apply_mem (spec_of hpp.mem_left).2.1 (mem_dom_pad_self ho hc), _, _, rfl,
        ZFSet.mem_irrefl _⟩)))
  rw [hwr, hav] at he
  set Q := csIterStageQ M S hc
  have hB {p} (hp : p ∈ (full S).P) := (entry (pad_le ho hC hCκ hCc hcI hp).mem_left hc
    (mem_dom_pad_self ho hc)).1
  have := (truth_mem hG (opairName_mem (empty_mem _) (TransitiveModel.trans Q.B_mem (hB hp))
    (TransitiveModel.trans Q.B_mem (hB hq))) Q.Q_le_mem (isName_opairName
      (before S hc).one_mem_P (Q.B_names _ (hB hp)) (Q.B_names _ (hB hq))) Q.Q_le_name).mpr
        ⟨t, htG, he⟩
  rwa [val_opairName (show ∅ ∈ G from hG.one_mem), ← Q.eval_le hG] at this

/-- A local entry is equivalent to a representative in the extended model. -/
theorem exists_val_entry (h : Model M.carrier θ N) (hoN : o ∈ N) (hcN : c ∈ N)
    (hqc : dom q ⊆ insert c c) (hL : Loc S (insert c c) q N c) {G : Set ZFSet.{u}}
    (hG : IsGeneric (before S hc) G) (hqG : restrict q c ∈ G) :
    ∃ x ∈ genericSubmodel (before S hc) N G,
      ((csIterStageQ M S hc).eval hG).Le x (val G (entryAt o c q)) ∧
      ((csIterStageQ M S hc).eval hG).Le (val G (entryAt o c q)) x := by
  have hcI := ZFSet.mem_insert_of_mem κ hc
  obtain ⟨hC, hCκ, hCc⟩ := pad_args hc S.κ_mem
  obtain ⟨hq, -, -, hL⟩ := hL
  let D := ZFSet.sep (fun t ↦ ∃ p ∈ N, p ∈ (full S).P ∧ dom p ⊆ insert c c ∧
    (full S).Le t (restrict p c) ∧ Near S c t p q) (before S hc).P
  have hcM := TransitiveModel.trans S.κ_mem hc
  have hD : D ∈ M.carrier := by
    have hR := PureDelta0.bex 1 ((PureDelta0.mem 0 3).and ((pureDelta0_dom_subset 0 7).and
      ((pureDelta0_le_restrict 4 1 0 5).and (pureDelta0_near 3 4 5 1 0 6))))
    refine sep_mem_of_definable ((hR.toDefinable1 (M := M.carrier)
      [N, (full S).P, (full S).le, c, q, insert c c] ?_).of_iff fun ρ _ ↦ ?_) (before S hc).P_mem
    · simp [h.elem.1, (full S).P_mem, (full S).le_mem, hcM, (spec_of hq).1, insert_mem hcM hcM]
    · refine exists_congr fun p ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      exact near_iff.symm
  obtain ⟨t, htG, htD, -⟩ := hG.meets_denseBelow hqG hD fun t ht htq ↦ by
    obtain ⟨-, htc⟩ := (mem_stage hcI).mp ht
    obtain ⟨t', h₁, h₂, h₃⟩ := hL t ((le_stage hcI htc dom_restrict_subset).mp htq) htc
    exact ⟨t', ZFSet.mem_sep.mpr ⟨(mem_stage hcI).mpr ⟨h₁.mem_left, h₂⟩, h₃⟩,
      (le_stage hcI h₂ htc).mpr h₁⟩
  obtain ⟨ht, p, hpN, hp, hpc, htp, hn⟩ := ZFSet.mem_sep.mp htD
  obtain ⟨htP, htc⟩ := (mem_stage hcI).mp ht
  obtain ⟨u, huG, hut, huq⟩ := hG.directed htG hqG
  obtain ⟨-, huc⟩ := (mem_stage hcI).mp (hG.subset huG)
  have hut' := (le_stage hcI huc htc).mp hut
  have hup := hut'.trans htp
  have huq' := (le_stage hcI huc dom_restrict_subset).mp huq
  have h₁ := le_entry ho hc hq hp hpc huc huq' hup
    (fun w hw hwu _ ↦ hn.1 w hw (hwu.trans hut')) hG huG
  have h₂ := le_entry ho hc hp hq hqc huc hup huq'
    (fun w hw hwu ↦ hn.2 w hw (hwu.trans hut')) hG huG
  refine ⟨_, ?_, h₂, h₁⟩
  have hpp := pad_le ho hC hCκ hCc hcI hp
  refine (mem_genericSubmodel_iff _ hG.one_mem).mpr ⟨entryAt o c p, ?_,
    (csIterStageQ M S hc).B_names _ (entry hpp.mem_left hc (mem_dom_pad_self ho hc)).1, rfl⟩
  have hm := pair_apply_mem (spec_of hpp.mem_left).2.1 (mem_dom_pad_self ho hc)
  rcases pair_mem_pad.mp hm with h' | h'
  · have hcd := mem_dom.mpr ⟨_, h'⟩
    rw [entryAt, ← apply_eq_of_mem (spec_of hp).2.1 h']
    exact elemSubmodel_apply_mem h.mem h.regular h.elem.2.2 hpN hcN (spec_of hp).2.1 hcd
  · rw [entryAt, ← apply_eq_of_mem ho.func h'.2.2.2]
    exact elemSubmodel_apply_mem h.mem h.regular h.elem.2.2 hoN hcN ho.func (ho.dom_subset hc)

/-- For an antisymmetric order the entry itself belongs to the extended model. -/
theorem val_entry_mem (h : Model M.carrier θ N) (hoN : o ∈ N) (hcN : c ∈ N)
    (hqc : dom q ⊆ insert c c) (hL : Loc S (insert c c) q N c) {G : Set ZFSet.{u}}
    (hG : IsGeneric (before S hc) G) (hqG : restrict q c ∈ G)
    (hanti : ∀ x y, ZFSet.pair x y ∈ ((csIterStageQ M S hc).eval hG).le →
      ZFSet.pair y x ∈ ((csIterStageQ M S hc).eval hG).le → x = y) :
    val G (entryAt o c q) ∈ genericSubmodel (before S hc) N G := by
  obtain ⟨x, hx, h₁, h₂⟩ := exists_val_entry ho hc h hoN hcN hqc hL hG hqG
  exact hanti _ _ h₁ h₂ ▸ hx

end Entry

/-- Inserting an entry which is forced to be below the entry of `q`. -/
theorem insert_le (ho : TopName S o) (hc : c ∈ κ) (hq : q ∈ (full S).P)
    (hqc : dom q ⊆ insert c c) {σ : ZFSet.{u}} (hσ : σ ∈ (csIterStageQ M S hc).B)
    (hf : ForcesMem (before S hc) (restrict q c) σ (csIterStageQ M S hc).qP)
    (hle : ForcesMem (before S hc) (restrict q c) (opairName ∅ σ (entryAt o c q))
      (csIterStageQ M S hc).qLe) :
    (full S).Le (insert (ZFSet.pair c σ) (restrict q c)) q := by
  have hcI := ZFSet.mem_insert_of_mem κ hc
  have hsI := succ_stage hc S
  obtain ⟨hC, hCκ, hCc⟩ := pad_args hc S.κ_mem
  have hqp := pad_le ho hC hCκ hCc hcI hq
  have hqr : restrict q c ∈ (before S hc).P :=
    (mem_stage hcI).mpr ⟨restrict_mem_P hcI hq, dom_restrict_subset⟩
  obtain ⟨hr, hrr, hra⟩ := csIter_succ_insert S hc hsI (mem_twoStepP.mpr ⟨hqr, hσ, hf⟩)
  set r := insert (ZFSet.pair c σ) (restrict q c)
  obtain ⟨hrP, hrd⟩ := (mem_stage hsI).mp hr
  have hcr : c ∈ dom r := mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩
  refine ForcingPoset.Le.trans (le_of_entries hrP hqp.mem_left (fun x hx ↦ ?_)
    fun ξ hξ hx _ ↦ ?_) hqp
  · rcases mem_dom_pad.mp hx with hx | ⟨hx, -⟩
    · rcases ZFSet.mem_insert_iff.mp (hqc hx) with rfl | hxc
      · exact hcr
      · obtain ⟨y, hy⟩ := mem_dom.mp hx
        exact mem_dom.mpr ⟨y, ZFSet.mem_insert_of_mem _ (mem_restrict.mpr ⟨hy, x, hxc, y, rfl⟩)⟩
    · rwa [ZFSet.mem_singleton.mp hx]
  · by_cases hξc : ξ = c
    · subst hξc
      rw [hrr, hra]
      exact hle
    have hξc' : ξ ∈ c := by
      rcases mem_dom_pad.mp hx with hx | ⟨hx, -⟩
      · exact (ZFSet.mem_insert_iff.mp (hqc hx)).resolve_left hξc
      · exact (hξc (ZFSet.mem_singleton.mp hx)).elim
    have hsub := (S.κ_ord.mem hc).isTransitive _ hξc'
    have hrc : restrict r c = restrict (pad o {c} c q) c := by rw [hrr, restrict_pad]
    have h₁ : restrict r ξ = restrict (pad o {c} c q) ξ := by
      rw [← restrict_restrict_of_subset hsub, hrc, restrict_restrict_of_subset hsub]
    have hxr : ξ ∈ dom r := by
      have : ξ ∈ dom (restrict r c) := by
        rw [hrc, dom_restrict]
        exact ZFSet.mem_inter.mpr ⟨hx, hξc'⟩
      exact dom_restrict_subset' this
    have h₂ : apply r ξ = apply (pad o {c} c q) ξ := by
      rw [← apply_restrict (spec_of hrP).2.1 hxr hξc', hrc,
        apply_restrict (spec_of hqp.mem_left).2.1 hx hξc']
    rw [h₁, h₂]
    exact entry_le (.refl hqp.mem_left) hξ hx

/-- The order of the tree poset is antisymmetric. -/
private theorem treePoset_antisymm {V : Set ZFSet.{u}} [TransitiveModel V] {x y : ZFSet.{u}}
    (h : ZFSet.pair x y ∈ (treePoset V).le) (h' : ZFSet.pair y x ∈ (treePoset V).le) : x = y := by
  obtain ⟨hx, hy, h⟩ := le_iff.mp h
  obtain ⟨-, -, h'⟩ := le_iff.mp h'
  obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hx
  obtain ⟨b, G, rfl⟩ := exists_of_mem_conds hy
  obtain ⟨h₁, h₂⟩ := condLe_pair.mp h
  obtain ⟨h₃, h₄⟩ := condLe_pair.mp h'
  rw [h₁.antisymm h₃, h₂.antisymm h₄]

/-- A common lower bound, generic for all members of a chain, of a condition of the tree poset. -/
private theorem exists_generic_le {V : Set ZFSet.{u}} [TransitiveModel V] (hT : IsChain V θ T)
    (hne : ∃ N, N ∈ T) (hP : ∀ N ∈ T, conds V ∈ N) (hp : p ∈ conds V) (hpT : ∀ N ∈ T, p ∈ N) :
    ∃ q ∈ conds V, CondLe q p ∧ ∀ N ∈ T, Gen (conds V) N q := by
  obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hp
  obtain ⟨N, hN⟩ := hne
  have hh (K) (hK : K ∈ T) : Model.height V K ⊆ ZFSet.sUnion T ∩ aleph1In V := fun x hx ↦
    ZFSet.mem_inter.mpr ⟨ZFSet.mem_sUnion.mpr ⟨K, hK, (ZFSet.mem_inter.mp hx).1⟩,
      (ZFSet.mem_inter.mp hx).2⟩
  obtain ⟨b, G, h₁, h₂, -, -, h₃⟩ := exists_chain_generic hT hP (union_height_mem hT) hh hp hpT
    (spread_of_mem (hT.model N hN) (hP N hN) hp (hpT N hN) (union_height_mem hT) (hh N hN)).2
    (B := ∅) (mem_fins.mpr ⟨by simp, by simp⟩) (by simp) (by simp [Free])
  exact ⟨_, h₁, h₂, h₃⟩

/-- Jensen's tree forcing is proper over countable chains. -/
theorem chainProper_treePoset {V : Set ZFSet.{u}} [TransitiveModel V] :
    ChainProper (treePoset V) := by
  refine ⟨fun _ _ ↦ treePoset_antisymm, ?_⟩
  intro θ T p hT hne hP hp hpT
  obtain ⟨q, hq, hle, hg⟩ := exists_generic_le hT hne hP hp hpT
  exact ⟨q, le_iff.mpr ⟨hq, hp, hle⟩, fun N hN ↦ (gen_iff hq).mp (hg N hN)⟩

/-- The tree iteration has chain proper iterands. -/
theorem TreeIter.chainIter (h : TreeIter S o) : ChainIter S o := by
  refine ⟨h.top, h.proper, fun c hc G hG ↦ ?_⟩
  rw [h.eval c hc G hG]
  exact ChainMasters.withParams chainProper_treePoset.masters

/-- Every coordinate of the homogeneous tree iteration is a tree stage. -/
theorem TreeIter.stage (h : TreeIter S o) (c : ZFSet.{u}) : TreeStage S o c :=
  ⟨h.top, h.proper, h.eval c⟩

/-- **Single steps.** The set `X` contains the parameters of the iteration. -/
theorem extends_succ (hS : ChainIter S o) (hP : (full S).P ∈ X) (hl : (full S).le ∈ X)
    (hpow : powersetIn M.carrier (full S).P ∈ X) (hoX : o ∈ X) (hc : c ∈ κ)
    (hT : IsChain M.carrier θ T) : Extends S X (insert c c) c T := by
  intro hX q hL hq hqc hg
  by_cases hne : ∃ N, N ∈ T
  swap
  · exact ⟨q, .refl hq, rfl, hqc, fun N hN ↦ (hne ⟨N, hN⟩).elim⟩
  have hcI := ZFSet.mem_insert_of_mem κ hc
  have hsI := succ_stage hc S
  have hκI := ZFSet.mem_insert κ κ
  have hcN (N) (hN : N ∈ T) : c ∈ N := (hX N hN).2.2
  have hXN {x} (hx : x ∈ X) (N) (hN : N ∈ T) : x ∈ N := (hX N hN).1 hx
  have hst (N) (hN : N ∈ T) := by
    have h := hT.model N hN
    exact csIter_reflect_stage S h.mem h.regular hκI (h.hered (hXN hpow N hN)) h.elem
      (hXN hP N hN) (hXN hl N hN) hcI (S.κ_ord.isTransitive _ hc) (hcN N hN)
  have hts (N) (hN : N ∈ T) := by
    have h := hT.model N hN
    exact csIter_reflect_twoStep S h.mem h.regular h.omega hκI (h.hered (hXN hpow N hN)) h.elem
      (hXN hP N hN) (hXN hl N hN) hc (hcN N hN)
  set P := before S hc with hPdef
  set Q := csIterStageQ M S hc
  have hqr : restrict q c ∈ P.P :=
    (mem_stage hcI).mpr ⟨restrict_mem_P hcI hq, dom_restrict_subset⟩
  have hgen (N) (hN : N ∈ T) : IsNGenericIn M.carrier P N (restrict q c) :=
    (genAt_iff hcI).mp (hg N hN)
  -- the name of the chain in the extension
  obtain ⟨θ', K, hK, hKl⟩ := exists_model_list [P.P, P.one, T] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨P.P_mem, P.one_mem, hT.mem⟩)
  obtain ⟨Y, hY, hYm⟩ := exists_canonSet P hK (hKl _ (by simp)) (hKl _ (by simp))
    (hKl T (by simp)) hT.countable
  have hC := pad_args hc S.κ_mem
  obtain ⟨heB, -⟩ := entry (pad_le hS.top hC.1 hC.2.1 hC.2.2 hcI hq).mem_left hc
    (mem_dom_pad_self hS.top hc)
  have hvY {G} (hG : IsGeneric P G) := val_canonSet hG hYm
  obtain ⟨σ, hσ, hσf, hle, hσR⟩ := exists_master_name Q (hK.trans hY)
    (isName_canonSet hYm) heB hqr fun G hG hqG ↦ by
      have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
      have hQ : ChainMastersWith (Q.eval hG) (StageParameters P o c G) := hS.chain c hc G hG
      have h1 := aleph1_stage hS.proper hcI hG
      obtain ⟨T', hT', hTm⟩ := exists_chain_extend hG h1 hT (fun N hN ↦ (hst N hN).1)
        (fun N hN ↦ (hst N hN).2.1) (fun N hN ↦ elemSubmodel_empty_mem (hT.model N hN).mem
          (hT.model N hN).regular (hT.model N hN).omega (hT.model N hN).elem.2.2 ⟨_, hcN N hN⟩)
        (fun N hN ↦ (hst N hN).2.2) fun N hN ↦ ⟨_, hqG, hgen N hN⟩
      have hT'Y : val G Y = T' := ZFSet.ext fun x ↦ (hvY hG x).trans (hTm x).symm
      have hne' : ∃ N, N ∈ T' := by
        obtain ⟨N, hN⟩ := hne
        exact ⟨_, (hTm _).mpr ⟨N, hN, rfl⟩⟩
      have hmem (x) (hx : x ∈ T') : (Q.eval hG).P ∈ x ∧ (Q.eval hG).le ∈ x := by
        obtain ⟨N, hN, rfl⟩ := (hTm x).mp hx
        have h := hT.model N hN
        have hoN : P.one ∈ N := elemSubmodel_empty_mem h.mem h.regular h.omega h.elem.2.2
          ⟨_, hcN N hN⟩
        obtain ⟨A, -, hAn, -, -, hA, hAm, hAv⟩ := twoStep_canonical_QP_name M P Q h.mem h.regular
          h.omega h.elem (hts N hN).1
        obtain ⟨L, -, -, hLn, hL, hLv⟩ := twoStep_canonical_Qle_name M P Q h.mem h.regular
          h.omega h.elem (hts N hN).2.1 hoN P.one_mem_P P.le_one hAm hAv
        rw [mem_genericSubmodel_iff P hG.one_mem, mem_genericSubmodel_iff P hG.one_mem]
        exact ⟨⟨A, hA, hAn, hAv G hG⟩, ⟨L, hL, hLn, hLv G hG⟩⟩
      -- A representative from the first model belongs to every later one.
      obtain ⟨x, hx, hfirst⟩ := hT'.exists_least hne'
      obtain ⟨N, hN, rfl⟩ := (hTm x).mp hx
      obtain ⟨z, hz, hze, -⟩ := exists_val_entry hS.top hc (hT.model N hN) (hXN hoX N hN)
        (hcN N hN) hqc (hL N hN) hG hqG
      have hpar (x) (hx : x ∈ T') : StageParameters P o c G x := by
        obtain ⟨N, hN, rfl⟩ := (hTm x).mp hx
        intro τ hτ hm
        exact (mem_genericSubmodel_iff P hG.one_mem).mpr
          ⟨τ, hm _ _ (hT.model N hN) (hXN hoX N hN) (hcN N hN), hτ, rfl⟩
      obtain ⟨r, hr, hg⟩ := hQ hT' hne' (fun x hx ↦ (hmem x hx).1)
        (fun x hx ↦ (hmem x hx).2) hpar hze.mem_left fun x hx' ↦
          (hfirst x hx').elim (fun he ↦ he.symm ▸ hz) fun h ↦ hT'.subset hx hx' h hz
      rw [hT'Y]
      exact ⟨r, hr.trans hze, hg⟩
  have hpair : ZFSet.pair (restrict q c) σ ∈ twoStepP M P Q := mem_twoStepP.mpr ⟨hqr, hσ, hσf⟩
  obtain ⟨hr, hrr, hra⟩ := csIter_succ_insert S hc hsI hpair
  refine ⟨_, insert_le hS.top hc hq hqc hσ hσf hle, hrr, ((mem_stage hsI).mp hr).2,
    fun N hN ↦ (genAt_iff hsI).mpr ?_⟩
  have h := hT.model N hN
  refine csIter_succ_isNGeneric_of_twoStep S h.mem h.regular h.omega hc hsI h.elem (hcN N hN)
    (hts N hN).1 hpair ?_
  refine twoStep_isNGeneric_of_forced M P Q h.mem h.regular h.omega (hts N hN).2.2 h.elem
    (hst N hN).1 (hst N hN).2.1 hpair (hgen N hN) fun G hG hqG ↦ ?_
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  exact hσR G hG hqG (genericSubmodel P N G) ((hvY hG _).mpr ⟨N, hN, rfl⟩)

/-- Extension of generic conditions in a countable support iteration. -/
theorem ChainIter.extends (hS : ChainIter S o) (hP : (full S).P ∈ X) (hl : (full S).le ∈ X)
    (hpow : powersetIn M.carrier (full S).P ∈ X) (hoX : o ∈ X) (ha : a ∈ insert κ κ)
    (hb : b ∈ insert a a) (hT : IsChain M.carrier θ T) : Extends S X a b T :=
  extends_of_succ hS.top hP hl (fun _ hc _ hT ↦ extends_succ hS hP hl hpow hoX hc hT) ha hb hT

end TopologyByExample.Forcing.NoNewReals
