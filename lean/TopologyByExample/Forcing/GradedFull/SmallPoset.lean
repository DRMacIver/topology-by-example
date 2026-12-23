/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Params
public import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.TreePoset.Iso
public import TopologyByExample.Forcing.TreePoset.Main

/-!
# Small conditions which destroy Souslin trees

The poset of countable antichains and promises destroys all Souslin trees. Its promises may be sets
of the size of the power set of `ω₁`. We consider the conditions whose promises have at most `ℵ₁`
elements. Each condition can be replaced by a small one with the same antichain, such that every
extension of the small one is compatible with the given condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.SmallTrees

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T x c s a α X Z θ K F G p q : ZFSet.{u}}

/-- Sets which are hereditarily countable are small. -/
theorem small_of_hered (hx : x ∈ heredCardLtIn V (aleph1In V)) : x ∈ Small V := by
  have h1 := aleph1In_mem (M := V)
  have h2 := aleph2In_mem (M := V)
  obtain ⟨hxV, κ, hκ, hi⟩ := (mem_heredCardLtIn h1 isCardinalIn_aleph1In).mp hx
  exact (mem_heredCardLtIn h2 isCardinalIn_aleph2In).mpr ⟨hxV, κ,
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hκ, hi⟩

/-- A countable set of small sets is small. -/
theorem small_of_countable (ha : a ∈ V) (hs : a ⊆ Small V) (hc : IsCountableIn V a) :
    a ∈ Small V :=
  small_of_subset ha hs (hasInjectionIn_trans ha omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)))

/-- A Souslin tree has at most `ℵ₁` nodes. -/
theorem tree_size (hT : T ∈ trees V) : HasInjectionIn V T (aleph1In V) := by
  obtain ⟨hTV, hS⟩ := mem_trees.mp hT
  have h1 := aleph1In_mem (M := V)
  have hpow := powersetIn_mem hTV
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
    (P := fun α A ↦ ∀ x ∈ T, x ∈ A ↔ dom x = α) h1 hpow (by zfdef) (fun α hα ↦ by
      have hαV := trans h1 hα
      exact ⟨ZFSet.sep (fun x ↦ dom x = α) T, (mem_powersetIn hTV).mpr
        ⟨sep_mem_of_definable (by zfdef) hTV, ZFSet.sep_subset⟩,
        fun x hx ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hx, h⟩⟩⟩)
  have hU := sUnion_mem (ran_mem hF)
  refine hasInjectionIn_trans hTV hU h1 (hasInjectionIn_of_subset hTV fun x hx ↦ ?_)
    (hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
      h1 (hasInjectionIn_of_subset h1 fun _ h ↦ h) hF (isFunction_of_isFunc hFf)
      (dom_eq_of_isFunc hFf) fun α hα ↦ ?_)
  · have hd := hS.isOrdinal_dom hx
    exact ZFSet.mem_sUnion.mpr ⟨apply F (dom x), mem_ran.mpr ⟨_,
      pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hd)⟩,
      (hFs _ hd x hx).mpr rfl⟩
  · obtain ⟨hA, hAT⟩ := (mem_powersetIn hTV).mp (apply_mem_codomain hFf hα)
    refine hasInjectionIn_trans hA omega_mem h1 (hS.2.2.2.2.2 _ hA hAT fun s hs t ht hne hst ↦
      hne ?_) (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))
    exact eq_of_dom (tree_isFunction hS (hAT ht)) hst (fun _ h ↦ h)
      (((hFs α hα s (hAT hs)).mp hs).trans ((hFs α hα t (hAT ht)).mp ht).symm)

/-- Souslin trees are small. -/
theorem tree_small (hT : T ∈ trees V) : T ∈ Small V :=
  small_of_subset (mem_trees.mp hT).1 (fun _ hx ↦ small_of_hered (node_hered hT hx)) (tree_size hT)

/-- Nodes are small. -/
theorem node_small (hc : c ∈ nodes V) : c ∈ Small V := by
  obtain ⟨T, hT, x, hx, rfl⟩ := mem_nodes.mp hc
  exact small_pair (tree_small hT) (small_of_hered (node_hered hT hx))

variable (V) in
/-- The small conditions. -/
def conds' : ZFSet.{u} := conds V ∩ Small V

/-- The set of small conditions belongs to the model. -/
theorem conds'_mem : conds' V ∈ V := inter_mem conds_mem small_mem

/-- A condition is small if its promises are small. -/
theorem pair_mem_conds' : ZFSet.pair a F ∈ conds' V ↔
    ZFSet.pair a F ∈ conds V ∧ ∀ Z ∈ F, Z ∈ Small V := by
  rw [conds', ZFSet.mem_inter]
  refine and_congr_right fun h ↦ ⟨fun hs Z hZ ↦ ?_, fun hs ↦ ?_⟩
  · have h1 : ({a, F} : ZFSet.{u}) ∈ ZFSet.pair a F := by
      rw [ZFSet.pair]; exact ZFSet.mem_pair.mpr (.inr rfl)
    exact small_trans (small_trans (small_trans hs h1) (ZFSet.mem_pair.mpr (.inr rfl))) hZ
  · obtain ⟨⟨ha, han, hac⟩, ⟨hF, -, hFc⟩, -⟩ := pair_mem_conds.mp h
    exact small_pair (small_of_countable ha (fun _ h ↦ node_small (han h)) hac)
      (small_of_countable hF hs hFc)

variable (V) in
/-- **The small poset which destroys all Souslin trees.** -/
def smallPoset : ForcingPoset V where
  P := conds' V
  le := ZFSet.pairSep CondLe (conds' V) (conds' V)
  one := ZFSet.pair ∅ ∅
  P_mem := conds'_mem
  le_mem := pairSep_mem ((pureDelta0_condLe 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    conds'_mem conds'_mem
  one_mem := trans conds_mem one_mem_conds
  one_mem_P := pair_mem_conds'.mpr ⟨one_mem_conds, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ by
    obtain ⟨a, F, rfl⟩ := exists_of_mem_conds (ZFSet.mem_inter.mp hp).1
    exact pair_mem_sep.mpr ⟨hp, hp, condLe_pair.mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, -, h₁⟩ := pair_mem_sep.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_sep.mp h'
    exact pair_mem_sep.mpr ⟨hp, hr, h₁.trans h₂⟩
  le_one := fun p hp ↦ by
    obtain ⟨a, F, rfl⟩ := exists_of_mem_conds (ZFSet.mem_inter.mp hp).1
    exact pair_mem_sep.mpr ⟨hp, pair_mem_conds'.mpr ⟨one_mem_conds, fun _ h ↦
      (ZFSet.notMem_empty _ h).elim⟩, condLe_pair.mpr ⟨ZFSet.empty_subset _, ZFSet.empty_subset _⟩⟩

/-- The conditions of the poset. -/
theorem smallPoset_P : (smallPoset V).P = conds' V := rfl

/-- The order of the poset is `CondLe` between small conditions. -/
theorem small_le_iff : (smallPoset V).Le p q ↔ p ∈ conds' V ∧ q ∈ conds' V ∧ CondLe p q :=
  pair_mem_sep

/-- The nodes of the trees of a countable set. -/
private theorem nodes_size {N : ZFSet.{u}} (hN : N ∈ V) (hc : IsCountableIn V N) :
    ZFSet.sep (fun c ↦ ∃ T ∈ N, ∃ x ∈ T, c = ZFSet.pair T x) (nodes V) ∈ V ∧
      HasInjectionIn V (ZFSet.sep (fun c ↦ ∃ T ∈ N, ∃ x ∈ T, c = ZFSet.pair T x) (nodes V))
        (aleph1In V) := by
  have h1 := aleph1In_mem (M := V)
  have hn := nodes_mem (V := V)
  have hsub : ZFSet.omega ⊆ aleph1In V := omega_subset_alephNatIn 1
  have hX : ZFSet.sep (fun c ↦ ∃ T ∈ N, ∃ x ∈ T, c = ZFSet.pair T x) (nodes V) ∈ V :=
    sep_mem_of_definable (by zfdef) hn
  have hI : N ∩ trees V ∈ V := inter_mem hN trees_mem
  have hIc : IsCountableIn V (N ∩ trees V) :=
    isCountableIn_of_subset hI hN (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hc
  have hI1 : HasInjectionIn V (N ∩ trees V) (aleph1In V) :=
    hasInjectionIn_trans hI omega_mem h1 hIc (hasInjectionIn_of_subset omega_mem hsub)
  have hU := sUnion_mem hI
  have hf := (isBijection_idFunc (N ∩ trees V)).1.1
  have ha (T) (hT : T ∈ N ∩ trees V) : apply (idFunc (N ∩ trees V)) T = T :=
    apply_eq_of_mem (isFunction_of_isFunc hf) (pair_mem_idFunc.mpr ⟨hT, rfl⟩)
  have hr : ran (idFunc (N ∩ trees V)) = N ∩ trees V := ZFSet.ext fun T ↦ by
    rw [mem_ran]
    exact ⟨fun ⟨S, h⟩ ↦ (pair_mem_idFunc.mp h).2 ▸ (pair_mem_idFunc.mp h).1,
      fun h ↦ ⟨T, pair_mem_idFunc.mpr ⟨h, rfl⟩⟩⟩
  have hU1 : HasInjectionIn V (ZFSet.sUnion (N ∩ trees V)) (aleph1In V) := by
    have := hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In hsub hI hI1
      (idFunc_mem hI) (isFunction_of_isFunc hf) (dom_eq_of_isFunc hf) fun T hT ↦
        (ha T hT).symm ▸ tree_size (ZFSet.mem_inter.mp hT).2
    rwa [hr] at this
  have hprod := prod_mem hI hU
  refine ⟨hX, hasInjectionIn_trans hX hprod h1 (hasInjectionIn_of_subset hX fun c hc ↦ ?_)
    (hasInjectionIn_trans hprod (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map hI hU h1 h1 hI1 hU1)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub))⟩
  obtain ⟨hc, T, hT, x, hx, rfl⟩ := ZFSet.mem_sep.mp hc
  have hT' := ZFSet.mem_inter.mpr ⟨hT, (pair_mem_nodes.mp hc).1⟩
  exact ZFSet.pair_mem_prod.mpr ⟨hT', ZFSet.mem_sUnion.mpr ⟨T, hT', hx⟩⟩

/-- **Small conditions suffice.** Each condition has a small version with the same antichain: it
keeps the small promises, and each promise contains one of the small version. -/
theorem exists_thin (hp : ZFSet.pair a F ∈ conds V) : ∃ G, ZFSet.pair a G ∈ conds' V ∧
    (∀ Z ∈ F, Z ∈ Small V → Z ∈ G) ∧ ∀ Z ∈ F, ∃ Y ∈ G, Y ⊆ Z := by
  obtain ⟨⟨haV, han, hac⟩, ⟨hFV, hFp, hFc⟩, hanti, hw, α, hα, hl, hs⟩ := pair_mem_conds.mp hp
  have h1 := aleph1In_mem (M := V)
  have hfV := fins_mem (V := V)
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V) [a, F, α, fins V] (by
    simp [haV, hFV, trans h1 hα, hfV])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨haK, hFK, hαK, hfK⟩ := hk
  obtain ⟨hX, hX1⟩ := nodes_size hK.elem.1 hK.elem.2.1
  set X := ZFSet.sep (fun c ↦ ∃ T ∈ K, ∃ x ∈ T, c = ZFSet.pair T x) (nodes V) with hXd
  have hXm {T x} : ZFSet.pair T x ∈ X ↔ ZFSet.pair T x ∈ nodes V ∧ T ∈ K := by
    rw [hXd, ZFSet.mem_sep]
    refine and_congr_right fun h ↦ ⟨?_, fun hT ↦ ⟨T, hT, x, (pair_mem_nodes.mp h).2, rfl⟩⟩
    rintro ⟨S, hS, y, -, he⟩
    exact (ZFSet.pair_inj.mp he).1 ▸ hS
  have hB := b3FinSubsetsIn_mem hX
  let W := ZFSet.prod (aleph1In V) (b3FinSubsetsIn V X)
  have hWV : W ∈ V := prod_mem h1 hB
  have hsub : ZFSet.omega ⊆ aleph1In V := omega_subset_alephNatIn 1
  have hB1 := b3_hasInjectionIn_finSubsetsIn hX h1 isCardinalIn_aleph1In hsub hX1
  have hW1 : HasInjectionIn V W (aleph1In V) := hasInjectionIn_trans hWV (prod_mem h1 h1) h1
    (hasInjectionIn_prod_map h1 hB h1 h1 (hasInjectionIn_of_subset h1 fun _ h ↦ h) hB1)
    (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)
  have hfs {s} (hs : s ∈ b3FinSubsetsIn V X) : s ∈ fins V := by
    obtain ⟨h, hf⟩ := (mem_finSubsetsIn_iff hX).mp hs
    exact mem_fins.mpr ⟨fun _ hc ↦ ZFSet.sep_subset (h hc), hf⟩
  have hWs : W ⊆ Small V := fun z hz ↦ by
    obtain ⟨β, hβ, s, hs, rfl⟩ := ZFSet.mem_prod.mp hz
    refine small_pair (ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hβ)) ?_
    have hsV := trans hB hs
    exact small_of_subset hsV (fun c hc ↦ node_small ((mem_fins.mp (hfs hs)).1 hc))
      (hasInjectionIn_trans hsV hX h1 (hasInjectionIn_of_subset hsV
        ((mem_finSubsetsIn_iff hX).mp hs).1) hX1)
  -- the thinned promises
  have hprom {Z} (hZ : Z ∈ F) : Z ∩ W ∈ proms V := by
    obtain ⟨hZV, hZs, hZp⟩ := mem_proms.mp (hFp hZ)
    refine mem_proms.mpr ⟨inter_mem hZV hWV, fun _ h ↦ hZs (ZFSet.mem_inter.mp h).1,
      fun β hβ s hs hz ↦ ?_⟩
    obtain ⟨hz, hzW⟩ := ZFSet.mem_inter.mp hz
    obtain ⟨hl, he⟩ := hZp β hβ s hs hz
    refine ⟨hl, fun γ hγ hβγ ↦ ?_⟩
    obtain ⟨t, ht, htZ, hts⟩ := he γ hγ hβγ
    refine ⟨t, ht, ZFSet.mem_inter.mpr ⟨htZ, ZFSet.pair_mem_prod.mpr ⟨hγ,
      (mem_finSubsetsIn_iff hX).mpr ⟨fun c hc ↦ ?_, (mem_fins.mp ht).2⟩⟩⟩, hts⟩
    obtain ⟨T, hT, x, hx, rfl⟩ := mem_nodes.mp ((mem_fins.mp ht).1 hc)
    obtain ⟨d, hd, S, y, rfl, _, _, h, rfl, -⟩ := hts _ hc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact hXm.mpr ⟨(mem_fins.mp ht).1 hc, (hXm.mp (((mem_finSubsetsIn_iff hX).mp
      (ZFSet.pair_mem_prod.mp hzW).2).1 hd)).2⟩
  let F₁ := F ∩ Small V
  let F₂ := ZFSet.sep (fun Y ↦ ∃ Z ∈ F, Y = Z ∩ W) (proms V)
  have hpV := proms_mem (V := V)
  have hF₁ : F₁ ∈ V := inter_mem hFV small_mem
  have hdef : Definable2 V fun Y Z ↦ Y = Z ∩ W := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ z ∈ ρ 0, z ∈ ρ 1 ∧ z ∈ ρ 2) ∧
        ∀ z ∈ ρ 1, z ∈ ρ 2 → z ∈ ρ 0) :=
      (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 3))).and
        (PureDelta0.ball 1 ((PureDelta0.mem 0 3).imp (PureDelta0.mem 0 1)))
    refine (h.toDefinable2 (M := V) [W] (by simp [hWV])).of_iff fun ρ _ ↦ ?_
    change ((∀ z ∈ ρ 0, z ∈ ρ 1 ∧ z ∈ W) ∧ ∀ z ∈ ρ 1, z ∈ W → z ∈ ρ 0) ↔ ρ 0 = ρ 1 ∩ W
    rw [ZFSet.ext_iff]
    simp only [ZFSet.mem_inter]
    exact ⟨fun h z ↦ ⟨h.1 z, fun h' ↦ h.2 z h'.1 h'.2⟩, fun h ↦ ⟨fun z ↦ (h z).mp,
      fun z h₁ h₂ ↦ (h z).mpr ⟨h₁, h₂⟩⟩⟩
  have hF₂ : F₂ ∈ V := sep_mem_of_definable (by zfdef [hdef]) hpV
  have hF₂c : IsCountableIn V F₂ := by
    obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable
      (P := fun Y Z ↦ Y = Z ∩ W) hF₂ hFV hdef fun Y hY ↦ (ZFSet.mem_sep.mp hY).2
    refine hasInjectionIn_trans hF₂ hFV omega_mem ⟨g, hg, hgf, fun z hz z' hz' c _ h h' ↦ ?_⟩ hFc
    have hn := isFunction_of_isFunc hgf
    rw [hgs z hz, hgs z' hz', apply_eq_of_mem hn h, apply_eq_of_mem hn h']
  have hF₁c : IsCountableIn V F₁ :=
    isCountableIn_of_subset hF₁ hFV (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hFc
  have hm₂ {Z} (hZ : Z ∈ F) : Z ∩ W ∈ F₁ ∪ F₂ :=
    ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hprom hZ, Z, hZ, rfl⟩))
  refine ⟨F₁ ∪ F₂, pair_mem_conds'.mpr ⟨pair_mem_conds.mpr ⟨⟨haV, han, hac⟩,
    ⟨union_mem hF₁ hF₂, fun Y hY ↦ ?_, isCountableIn_union hF₁ hF₂ hF₁c hF₂c⟩, hanti,
    fun c hc ↦ ?_, α, hα, hl, fun Y hY E hE ↦ ?_⟩, fun Y hY ↦ ?_⟩,
    fun Z hZ hZs ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_inter.mpr ⟨hZ, hZs⟩)),
    fun Z hZ ↦ ⟨_, hm₂ hZ, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩⟩
  · rcases ZFSet.mem_union.mp hY with hY | hY
    exacts [hFp (ZFSet.mem_inter.mp hY).1, ZFSet.sep_subset hY]
  · obtain ⟨Z, hZ, h⟩ := hw c hc
    exact ⟨_, hm₂ hZ, fun z hz ↦ h z (ZFSet.mem_inter.mp hz).1⟩
  · rcases ZFSet.mem_union.mp hY with hY | hY
    · exact hs Y (ZFSet.mem_inter.mp hY).1 E hE
    obtain ⟨-, Z, hZ, rfl⟩ := ZFSet.mem_sep.mp hY
    have hZK := hK.countable_subset hFK hFc hZ
    obtain ⟨hEn, hEf⟩ := mem_fins.mp hE
    let E' := ZFSet.sep (fun c ↦ c ∈ K) E
    have hE'f : Set.Finite {x | x ∈ E'} := hEf.subset fun _ h ↦ ZFSet.sep_subset h
    have hE'K : E' ∈ K := hK.finite_mem hαK hE'f fun c hc ↦ (ZFSet.mem_sep.mp hc).2
    have hE'm : E' ∈ fins V := mem_fins.mpr ⟨fun _ h ↦ hEn (ZFSet.sep_subset h), hE'f⟩
    have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2 ∧
        (∀ c ∈ ρ 0, c ∉ ρ 3) ∧ Free (ρ 0) (ρ 4)) :=
      (PureDelta0.pair_mem 1 0 2).and ((PureDelta0.ball 0 (PureDelta0.mem 0 4).not).and
        (pureDelta0_free 0 4))
    obtain ⟨s, hsK, hsf, hsZ, hsE, hsa⟩ := hK.witness hfK hR [α, Z, E', a]
      (by simp [hαK, hZK, hE'K, haK]) (fun _ _ ↦ Iff.rfl) (hs Z hZ _ hE'm)
    have hss := fins_subset hK hsK hsf
    refine ⟨s, hsf, ZFSet.mem_inter.mpr ⟨hsZ, ZFSet.pair_mem_prod.mpr ⟨hα,
      (mem_finSubsetsIn_iff hX).mpr ⟨fun c hc ↦ ?_, (mem_fins.mp hsf).2⟩⟩⟩,
      fun c hc hcE ↦ hsE c hc (ZFSet.mem_sep.mpr ⟨hcE, hss hc⟩), hsa⟩
    obtain ⟨T, hT, x, hx, rfl⟩ := mem_nodes.mp ((mem_fins.mp hsf).1 hc)
    exact hXm.mpr ⟨(mem_fins.mp hsf).1 hc, (hK.unpair (hss hc)).1⟩
  · rcases ZFSet.mem_union.mp hY with hY | hY
    · exact (ZFSet.mem_inter.mp hY).2
    obtain ⟨hYp, Z, hZ, rfl⟩ := ZFSet.mem_sep.mp hY
    have hV := inter_mem (mem_proms.mp (hFp hZ)).1 hWV
    exact small_of_subset hV (fun _ h ↦ hWs (ZFSet.mem_inter.mp h).2) (hasInjectionIn_trans hV hWV
      h1 (hasInjectionIn_of_subset hV fun _ h ↦ (ZFSet.mem_inter.mp h).2) hW1)

/-- Extensions of the small version of a condition are compatible with the condition. -/
theorem compatible_of_thin {b H : ZFSet.{u}} (hp : ZFSet.pair a F ∈ conds V)
    (hG : ∀ Z ∈ F, ∃ Y ∈ G, Y ⊆ Z) (hq : ZFSet.pair b H ∈ conds V) (hGH : G ⊆ H) :
    ZFSet.pair b (H ∪ F) ∈ conds V := by
  obtain ⟨-, ⟨hFV, hFp, hFc⟩, -⟩ := pair_mem_conds.mp hp
  obtain ⟨hb, ⟨hHV, hHp, hHc⟩, hanti, hw, α, hα, hl, hs⟩ := pair_mem_conds.mp hq
  refine pair_mem_conds.mpr ⟨hb, ⟨union_mem hHV hFV, fun Z hZ ↦ ?_,
    isCountableIn_union hHV hFV hHc hFc⟩, hanti, fun c hc ↦ ?_, α, hα, hl, fun Z hZ E hE ↦ ?_⟩
  · rcases ZFSet.mem_union.mp hZ with hZ | hZ
    exacts [hHp hZ, hFp hZ]
  · obtain ⟨Z, hZ, h⟩ := hw c hc
    exact ⟨Z, ZFSet.mem_union.mpr (.inl hZ), h⟩
  · rcases ZFSet.mem_union.mp hZ with hZ | hZ
    · exact hs Z hZ E hE
    obtain ⟨Y, hY, hYZ⟩ := hG Z hZ
    obtain ⟨s, hsf, hsY, h⟩ := hs Y (hGH hY) E hE
    exact ⟨s, hsf, hYZ hsY, h⟩

end TopologyByExample.Forcing.PartitionForcing.SmallTrees
