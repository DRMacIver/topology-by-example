/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.SouslinFree
public import TopologyByExample.Forcing.Sequence.Subtrees
public import TopologyByExample.Forcing.Unpredictable.LocalSwap
public import TopologyByExample.Forcing.Unpredictable.Trees

/-!
# The unpredictability principle in the models with promises

A condition of the forcing with promises is a perfect binary tree with a family of closed sets
which are nowhere dense in it. The exchange of the first values `0` and `1`, in the tree and in all
members of the family, is an automorphism of order two. So the unpredictability principle holds in
the models of Souslin's hypothesis obtained from this forcing, together with their profiles.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel ProperIteration CoherentNormality UniverseProfile DiamondModels TreePoset
  PartitionPromise PartitionForcing Runs

variable {V : Set ZFSet.{u}} [TransitiveModel V] {F F' S T T' a b p s t x : ZFSet.{u}}

/-! ### The images of trees and families -/

/-- The image of a set of sequences. -/
private noncomputable abbrev turned (a : ZFSet.{u}) : ZFSet.{u} :=
  img (finSeqs ZFSet.omega) exchanges a

/-- The images of the members of a family. -/
private noncomputable def turnedAll (F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun b ↦ ∃ a ∈ F, b = turned a) (ZFSet.powerset rndBinSeqs)

private theorem isInv : IsInvolution (finSeqs ZFSet.omega) exchanges.{u} :=
  turns_isInvolution exchange_isLevelwise

private theorem turn_turn_bin (ht : t ∈ rndBinSeqs.{u}) :
    turn ZFSet.omega exchange (turn ZFSet.omega exchange t) = t :=
  turn_turn exchange_isLevelwise (node_fin ht)

private theorem turned_mem (ha : a ∈ V) : turned a ∈ V := by
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hR : exchanges.{u} ∈ V := exchanges_mem
  exact sep_mem_of_definable (by zfdef) hF

private theorem mem_turned (ht : t ∈ rndBinSeqs.{u}) :
    t ∈ turned a ↔ turn ZFSet.omega exchange t ∈ a :=
  (mem_img_turns exchange_isLevelwise).trans (and_iff_right (node_fin ht))

private theorem turned_sub (ha : a ⊆ rndBinSeqs.{u}) : turned a ⊆ rndBinSeqs := fun t ht ↦ by
  obtain ⟨h1, h2⟩ := (mem_img_turns exchange_isLevelwise).mp ht
  exact turn_turn exchange_isLevelwise h1 ▸ turn_bin (ha h2)

private theorem turned_turned (ha : a ⊆ rndBinSeqs.{u}) : turned (turned a) = a :=
  isInv.img_img fun _ ht ↦ node_fin (ha ht)

private theorem mem_turnedAll (hF : ∀ a ∈ F, a ⊆ rndBinSeqs.{u}) :
    b ∈ turnedAll F ↔ ∃ a ∈ F, b = turned a := by
  rw [turnedAll, ZFSet.mem_sep, ZFSet.mem_powerset]
  refine and_iff_right_of_imp ?_
  rintro ⟨a, ha, rfl⟩
  exact turned_sub (hF a ha)

private theorem turnedAll_sub (hF : ∀ a ∈ F, a ⊆ rndBinSeqs.{u}) :
    ∀ b ∈ turnedAll F, b ⊆ rndBinSeqs := by
  intro b hb
  obtain ⟨a, ha, rfl⟩ := (mem_turnedAll hF).mp hb
  exact turned_sub (hF a ha)

private theorem turnedAll_turnedAll (hF : ∀ a ∈ F, a ⊆ rndBinSeqs.{u}) :
    turnedAll (turnedAll F) = F := by
  ext b
  rw [mem_turnedAll (turnedAll_sub hF)]
  constructor
  · rintro ⟨c, hc, rfl⟩
    obtain ⟨a, ha, rfl⟩ := (mem_turnedAll hF).mp hc
    rwa [turned_turned (hF a ha)]
  · intro hb
    exact ⟨_, (mem_turnedAll hF).mpr ⟨b, hb, rfl⟩, (turned_turned (hF b hb)).symm⟩

/-- The set `b` is the image of `a`. -/
private theorem isImage_iff : IsImage V a b exchanges ↔ b = turned a := by
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  constructor
  · rintro ⟨h1, h2⟩
    ext t
    rw [isInv.mem_img]
    exact ⟨h1 t, fun ⟨s, hs, hst⟩ ↦
      h2 t (trans hF (ZFSet.pair_mem_prod.mp (isInv.sub hst)).2) s hs hst⟩
  · rintro rfl
    exact ⟨fun t ht ↦ isInv.mem_img.mp ht, fun t _ s hs hst ↦ isInv.mem_img.mpr ⟨s, hs, hst⟩⟩

private theorem turnedAll_mem (hFV : F ∈ V) (hF : ∀ a ∈ F, a ⊆ rndBinSeqs.{u}) :
    turnedAll F ∈ V := by
  have hN := nodeSets_mem (V := V)
  have hR : exchanges.{u} ∈ V := exchanges_mem
  have hI : Definable2 V fun a b ↦ IsImage V a b exchanges :=
    ((isImage_def.toDefinablePred (M := V)).reindex
      (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hR
  have h : ZFSet.sep (fun b ↦ ∃ a ∈ F, IsImage V a b exchanges) (nodeSets V) ∈ V :=
    sep_mem_of_definable (by zfdef [hI]) hN
  convert h using 1
  ext b
  rw [mem_turnedAll hF, ZFSet.mem_sep, mem_nodeSets]
  simp only [isImage_iff]
  refine (and_iff_right_of_imp ?_).symm
  rintro ⟨a, ha, rfl⟩
  exact ⟨turned_mem (trans hFV ha), turned_sub (hF a ha)⟩

/-- The image of a point. -/
private noncomputable def turnedPoint (x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun n j ↦ ∃ i ∈ zfNat 2, ZFSet.pair n i ∈ x ∧
    ZFSet.pair n (ZFSet.pair i j) ∈ exchange) ZFSet.omega (zfNat 2)

private theorem turnedPoint_mem (hx : x ∈ V) : turnedPoint x ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h2 : zfNat.{u} 2 ∈ V := trans hw (zfNat_mem_omega 2)
  have hE : exchange.{u} ∈ V := exchange_mem
  exact pairSep_mem (by zfdef) hw h2

private theorem turnedPoint_isPoint (hx : IsPoint x) : IsPoint (turnedPoint x) := by
  have hl := exchange_isLevelwise.{u}
  refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨n, hn, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hj⟩
  · obtain ⟨i, hi, hu⟩ := hx.2 n hn
    have hi2 := (ZFSet.pair_mem_prod.mp (hx.1 hi)).2
    have hiω : i ∈ ZFSet.omega := isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hi2
    obtain ⟨j, hj⟩ := hl.total n hn i hiω
    have hj2 : j ∈ zfNat 2 := by
      rw [mem_zfNat_two_iff] at hi2 ⊢
      have := (tr_exchange.mp hj).2.2.2
      grind
    refine ⟨j, pair_mem_pairSep.mpr ⟨hn, hj2, i, hi2, hi, hj⟩, fun k hk ↦ ?_⟩
    obtain ⟨-, -, i', -, hi', hik⟩ := pair_mem_pairSep.mp hk
    obtain rfl := hu i' hi'
    exact hl.unique hik hj

/-- The point lies in the image of a set if its image lies in the set. -/
private theorem branch_turned (h : Branch (turned a) x) :
    Branch a (turnedPoint x) := fun t ht htx ↦ by
  have hl := exchange_isLevelwise.{u}
  have h1 := turn_bin ht
  have h2 := h _ h1 fun z hz ↦ by
    obtain ⟨m, -, hf⟩ := mem_finSeqs.mp h1
    obtain ⟨n, -, i, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨j, hj, hji⟩ := (mem_turn hl (node_fin ht)).mp hz
    obtain ⟨-, -, i', -, hi', hij⟩ := pair_mem_pairSep.mp (htx hj)
    exact hl.unique (hl.symm hij) hji ▸ hi'
  rw [mem_turned h1, turn_turn_bin ht] at h2
  exact h2

private theorem rows_turned (h : Rows V F) : Rows V (turnedAll F) where
  mem := turnedAll_mem h.mem h.sub
  sub := turnedAll_sub h.sub
  pre b hb t ht s hs hst := by
    obtain ⟨a, ha, rfl⟩ := (mem_turnedAll h.sub).mp hb
    have htB := turned_sub (h.sub a ha) ht
    exact (mem_turned hs).mpr (h.pre a ha _ ((mem_turned htB).mp ht) _ (turn_bin hs)
      (turn_mono exchange_isLevelwise (node_fin hs) (node_fin htB) hst))
  count x hx hxp := by
    obtain ⟨e, he, h1, h2⟩ := h.count _ (turnedPoint_mem hx) (turnedPoint_isPoint hxp)
    have hw : ZFSet.omega.{u} ∈ V := omega_mem
    have hR : exchanges.{u} ∈ V := exchanges_mem
    have hFV := h.mem
    have hI : Definable2 V fun a b ↦ IsImage V a b exchanges :=
      ((isImage_def.toDefinablePred (M := V)).reindex
        (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hR
    refine ⟨ZFSet.pairSep (fun n b ↦ ∃ a ∈ F, ZFSet.pair n a ∈ e ∧ IsImage V a b exchanges)
      ZFSet.omega (turnedAll F), pairSep_mem (by zfdef [hI]) hw (turnedAll_mem h.mem h.sub),
        fun b hb hbx ↦ ?_, fun n _ b _ b' _ hn hn' ↦ ?_⟩
    · obtain ⟨a, ha, rfl⟩ := (mem_turnedAll h.sub).mp hb
      obtain ⟨n, hn, hna⟩ := h1 a ha (branch_turned hbx)
      exact ⟨n, hn, pair_mem_pairSep.mpr ⟨hn, hb, a, ha, hna, isImage_iff.mpr rfl⟩⟩
    · obtain ⟨hnω, -, a, ha, hna, hab⟩ := pair_mem_pairSep.mp hn
      obtain ⟨-, -, a', ha', hna', hab'⟩ := pair_mem_pairSep.mp hn'
      rw [isImage_iff.mp hab, isImage_iff.mp hab', h2 n hnω a ha a' ha' hna hna']

private theorem thin_turned (hF : ∀ a ∈ F, a ⊆ rndBinSeqs.{u}) (h : Thin V F T) :
    Thin V (turnedAll F) (turned T) := by
  refine ⟨mem_sacksP.mp (sacks_symmetric.img T (mem_sacksP.mpr h.1)), fun b hb t ht ↦ ?_⟩
  obtain ⟨a, ha, rfl⟩ := (mem_turnedAll hF).mp hb
  have htB := turned_sub h.1.2.1 ht
  obtain ⟨s, hs, hts, hsa⟩ := h.2 a ha _ ((mem_turned htB).mp ht)
  have hsB := h.1.2.1 hs
  have h1 := turn_mono exchange_isLevelwise (node_fin (turn_bin htB)) (node_fin hsB) hts
  rw [turn_turn_bin htB] at h1
  refine ⟨_, (mem_turned (turn_bin hsB)).mpr ((turn_turn_bin hsB).symm ▸ hs), h1, fun h2 ↦ hsa ?_⟩
  rw [mem_turned (turn_bin hsB), turn_turn_bin hsB] at h2
  exact h2

private theorem below_turned (hF : ∀ a ∈ F, a ⊆ rndBinSeqs.{u})
    (hF' : ∀ a ∈ F', a ⊆ rndBinSeqs.{u}) (hT' : T' ⊆ rndBinSeqs) (h : Below V T' F' T F) :
    Below V (turned T') (turnedAll F') (turned T) (turnedAll F) := by
  refine ⟨isInv.img_mono h.1, fun S hS hSt ↦ ?_⟩
  have h1 := thin_turned (turnedAll_sub hF') hSt
  rw [turnedAll_turnedAll hF'] at h1
  have h2 := isInv.img_mono hS
  rw [show img _ _ (turned T') = T' from turned_turned hT'] at h2
  have h3 := thin_turned hF (h.2 _ h2 h1)
  rwa [turned_turned hSt.1.2.1] at h3

/-! ### The involution -/

open Classical in
/-- The image of a condition. -/
private noncomputable def turnedCond (p : ZFSet.{u}) : ZFSet.{u} :=
  if h : ∃ q : ZFSet.{u} × ZFSet.{u}, p = ZFSet.pair q.1 q.2 then
    ZFSet.pair (turned h.choose.1) (turnedAll h.choose.2) else p

private theorem turnedCond_pair :
    turnedCond (ZFSet.pair T F) = ZFSet.pair (turned T) (turnedAll F) := by
  have h : ∃ q : ZFSet.{u} × ZFSet.{u}, ZFSet.pair T F = ZFSet.pair q.1 q.2 := ⟨(T, F), rfl⟩
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h.choose_spec
  rw [turnedCond, dite_eq_left h, ← h1, ← h2]

private def imageCond (V : Set ZFSet.{u}) (q p c : ZFSet.{u}) : Prop :=
  ∃ T F, q = ZFSet.pair T F ∧ ∃ T' F', p = ZFSet.pair T' F' ∧ IsImage V T T' c ∧
    (∀ b ∈ F', ∃ a ∈ F, IsImage V a b c) ∧ ∀ a ∈ F, ∃ b ∈ F', IsImage V a b c

private theorem pure_imageCond : PureFormula.{u} fun V ρ ↦ imageCond V (ρ 0) (ρ 1) (ρ 2) := by
  have h3 := isImage_def.{u}.reindex (fun | 0 => 3 | 1 => 1 | _ => 6)
  have h4 := (isImage_def.{u}.reindex (fun | 0 => 0 | 1 => 1 | _ => 8)).bex 3 |>.ball 0
  have h5 := (isImage_def.{u}.reindex (fun | 0 => 1 | 1 => 0 | _ => 8)).bex 1 |>.ball 2
  exact PureFormula.bex_pair 0 (.bex_pair 3 (h3.and (h4.and h5)))

private def imagePair (q p : ZFSet.{u}) : Prop :=
  ∃ T F, q = ZFSet.pair T F ∧ ∃ T' F', p = ZFSet.pair T' F' ∧ T' = turned T ∧
    (∀ b ∈ F', ∃ a ∈ F, b = turned a) ∧ ∀ a ∈ F, ∃ b ∈ F', b = turned a

private theorem imageCond_iff {q : ZFSet.{u}} :
    imageCond V q p exchanges ↔ imagePair q p := by
  simp only [imageCond, imagePair, isImage_iff]

private theorem definable_imagePair : Definable2 V imagePair := by
  have hR : exchanges.{u} ∈ V := exchanges_mem
  exact (((pure_imageCond.toDefinablePred (M := V)).reindex
    (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hR).of_iff fun _ _ ↦ imageCond_iff

private theorem imagePair_iff {q : ZFSet.{u}} (hq : q ∈ (promisePoset V).P) :
    imagePair q p ↔ p = turnedCond q := by
  obtain ⟨T, F, rfl⟩ := exists_pair hq
  have hr := (PartitionPromise.mem_iff.mp hq).1
  rw [turnedCond_pair]
  constructor
  · rintro ⟨T₁, F₁, he, T', F', rfl, rfl, h1, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    congr 1
    ext b
    rw [mem_turnedAll hr.sub]
    refine ⟨h1 b, fun ⟨a, ha, h⟩ ↦ ?_⟩
    obtain ⟨b', hb', he⟩ := h2 a ha
    exact (h.trans he.symm).symm ▸ hb'
  · rintro rfl
    exact ⟨_, _, rfl, _, _, rfl, rfl, fun b hb ↦ (mem_turnedAll hr.sub).mp hb,
      fun a ha ↦ ⟨_, (mem_turnedAll hr.sub).mpr ⟨a, ha, rfl⟩, rfl⟩⟩

/-- The condition `p` is weaker than the image of the condition `q`. -/
private theorem exists_weaker : ∃ W : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
    (PureFormula fun V ρ ↦ W V (ρ 0) (ρ 1) (ρ 2)) ∧
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ∀ p ∈ (promisePoset V).P,
        ∀ q ∈ (promisePoset V).P,
          W V p q exchanges ↔ (promisePoset V).Le (turnedCond q) p := by
  obtain ⟨φ, hφ⟩ := PartitionPromise.uniform_le.{u}
  have h1 : PureFormula fun (V : Set ZFSet.{u}) ρ ↦ Realize V φ ρ := ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩
  refine ⟨fun V p q c ↦ ∃ r ∈ V, Realize V φ (envCons r fun _ ↦ p) ∧
    imageCond V q r c, ?_, ?_⟩
  · have h2 : PureFormula fun (V : Set ZFSet.{u}) ρ ↦ Realize V φ (envCons (ρ 0) fun _ ↦ ρ 1) :=
      (h1.reindex (fun | 0 => 0 | _ => 1)).of_iff fun V _ ρ _ ↦ by
        apply Iff.of_eq
        apply congrArg
        funext i
        rcases i with _ | i <;> rfl
    have h3 := pure_imageCond.{u}.reindex (fun | 0 => 2 | 1 => 0 | _ => 3)
    exact (h2.and h3).ex
  · intro V _ p hp q hq
    have hle {r : ZFSet.{u}} (hrV : r ∈ V) :
        Realize V φ (envCons r fun _ ↦ p) ↔ (promisePoset V).Le r p :=
      hφ V _ fun i ↦ by
        rcases i with _ | i
        exacts [hrV, trans (promisePoset V).P_mem hp]
    constructor
    · rintro ⟨r, hrV, h1, h2⟩
      obtain rfl := (imagePair_iff hq).mp (imageCond_iff.mp h2)
      exact (hle hrV).mp h1
    · intro h
      have hrV := trans (promisePoset V).P_mem h.mem_left
      exact ⟨_, hrV, (hle hrV).mpr h, imageCond_iff.mpr ((imagePair_iff hq).mpr rfl)⟩

/-- The condition of the sequences which begin with `0`, with the empty family. -/
private noncomputable def zeroCone : ZFSet.{u} :=
  ZFSet.pair (subtreeAt rndBinSeqs zeroSeq) ∅

private theorem zeroCone_mem : zeroCone.{u} ∈ (promisePoset V).P :=
  (cone_le (promisePoset V).one_mem_P zeroSeq_mem_bin).mem_left

/-- No perfect tree is contained in both cones. -/
private theorem not_both (N : CTM.{u}) (hS : IsSacksTree N.carrier S)
    (h1 : S ⊆ subtreeAt rndBinSeqs zeroSeq)
    (h2 : S ⊆ turned (subtreeAt rndBinSeqs zeroSeq)) : False := by
  have := N.model
  obtain ⟨f, hf, hT, -, he, hi⟩ := hasInvolution_sacks N
  have hm := hf _ he
  have h3 := (hT _ he _ (sacks_symmetric.img _ he)).mp (isImage_iff.mpr rfl)
  refine hi ⟨S, mem_sacksP.mpr hS, sacksPoset_le_iff.mpr ⟨hS, mem_sacksP.mp he, h1⟩, ?_⟩
  rw [← h3]
  exact sacksPoset_le_iff.mpr ⟨hS, mem_sacksP.mp (sacks_symmetric.img _ he), h2⟩

private theorem zero_or_turned (h : IsSacksTree V T) :
    zeroSeq ∈ T ∨ zeroSeq ∈ turned T := by
  obtain ⟨t, ht, -, hd⟩ := exists_long h h.2.2.1 1
  obtain ⟨i, hi⟩ := mem_dom.mp (hd (ZFSet.mem_insert ∅ ∅))
  obtain ⟨n, -, hf⟩ := exists_isFunc_of_mem_rndBinSeqs (h.2.1 ht)
  have h0 {v : ZFSet.{u}} (hv : ZFSet.pair ∅ ∅ ∈ v) : zeroSeq ⊆ v := fun z hz ↦ by
    rw [zeroSeq, mem_snoc, dom_empty, or_iff_left (ZFSet.notMem_empty z)] at hz
    exact hz ▸ hv
  rcases mem_zfNat_two_iff.mp (ZFSet.pair_mem_prod.mp (hf.1 hi)).2 with rfl | rfl
  · exact .inl (h.prefix_mem ht zeroSeq_mem (h0 hi))
  · have hT : IsSacksTree V (turned T) :=
      mem_sacksP.mp (sacks_symmetric.img _ (mem_sacksP.mpr h))
    exact .inr (hT.prefix_mem ((mem_turned (turn_bin (h.2.1 ht))).mpr
      ((turn_turn_bin (h.2.1 ht)).symm ▸ ht)) zeroSeq_mem
      (h0 ((mem_turn exchange_isLevelwise (node_fin (h.2.1 ht))).mpr ⟨_, hi, tr_exchange.mpr
        ⟨ZFSet.omega_zero, zfNat_mem_omega 1, ZFSet.omega_zero, .inr (.inl ⟨rfl, rfl, rfl⟩)⟩⟩)))

private theorem compat_zero (h : ZFSet.pair T F ∈ (promisePoset V).P) (hz : zeroSeq ∈ T) :
    (promisePoset V).Compat (ZFSet.pair T F) zeroCone := by
  have hl := cone_le h hz
  obtain ⟨hr, ht⟩ := PartitionPromise.mem_iff.mp hl.mem_left
  refine ⟨_, hl.mem_left, hl, le_of_subset zeroCone_mem hr ht ?_ (ZFSet.empty_subset _)⟩
  exact fun t h ↦ ZFSet.mem_sep.mpr ⟨ht.1.2.1 h, (ZFSet.mem_sep.mp h).2⟩

private theorem turned_mono {q : ZFSet.{u}} (h : (promisePoset V).Le p q) :
    (promisePoset V).Le (turnedCond p) (turnedCond q) := by
  obtain ⟨T', F', rfl⟩ := exists_pair h.mem_left
  obtain ⟨T, F, rfl⟩ := exists_pair h.mem_right
  obtain ⟨⟨h1, h2⟩, ⟨h3, h4⟩, h5⟩ := PartitionPromise.le_iff.mp h
  rw [turnedCond_pair, turnedCond_pair]
  exact PartitionPromise.le_iff.mpr ⟨⟨rows_turned h1, thin_turned h1.sub h2⟩, ⟨rows_turned h3,
    thin_turned h3.sub h4⟩, below_turned h3.sub h1.sub h2.1.2.1 h5⟩

/-- The exchange acts by an absolute relation on conditions. The two images of a generic filter
disagree about membership of the zero cone. -/
theorem exists_hasSwap_promise_exact :
    ∃ (W : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (c e : ZFSet.{u})
        (R : ZFSet.{u} → ZFSet.{u} → Prop),
      (PureFormula fun V ρ ↦ W V (ρ 0) (ρ 1) (ρ 2)) ∧
        (∀ (V : Set ZFSet.{u}) [TransitiveModel V], c ∈ V ∧ e ∈ V ∧ Definable2 V R) ∧
          ∀ N : CTM.{u}, letI := N.model; let Q := promisePoset N.carrier
            HasSwap W c e N Q ∧ ∀ H, IsGeneric Q H →
              (∀ p, p ∈ moved W c N Q H ↔ ∃ q ∈ H, R q p) ∧
              (e ∈ moved W c N Q H ↔ e ∉ H) := by
  obtain ⟨W, hW, hWT⟩ := exists_weaker.{u}
  refine ⟨W, exchanges, zeroCone, imagePair, hW, fun V _ ↦ ⟨exchanges_mem, trans
    (promisePoset V).P_mem zeroCone_mem, definable_imagePair⟩, fun N ↦ ?_⟩
  have := N.model
  have hf : ∀ p ∈ (promisePoset N.carrier).P, turnedCond p ∈ (promisePoset N.carrier).P ∧
      turnedCond (turnedCond p) = p := by
    intro p hp
    obtain ⟨T, F, rfl⟩ := exists_pair hp
    obtain ⟨hr, ht⟩ := PartitionPromise.mem_iff.mp hp
    rw [turnedCond_pair, turnedCond_pair, turned_turned ht.1.2.1, turnedAll_turnedAll hr.sub]
    exact ⟨PartitionPromise.mem_iff.mpr ⟨rows_turned hr, thin_turned hr.sub ht⟩, rfl⟩
  have hs : HasSwap W exchanges zeroCone N (promisePoset N.carrier) := by
    refine hasSwap_of_local hW exchanges_mem {p | p ∈ (promisePoset N.carrier).P} turnedCond
      (fun p hp ↦ hp) (fun p hp ↦ ⟨p, hp, .refl hp⟩) (fun p _ q hq ↦ hq.mem_left) hf
      (fun _ _ _ _ h ↦ turned_mono h)
      (fun p hp q hq ↦ (hWT _ p hp q hq).trans (and_iff_right hq).symm)
      zeroCone_mem fun q hq hqe ↦ ?_
    obtain ⟨T, F, rfl⟩ := exists_pair hq
    rw [turnedCond_pair]
    rintro ⟨r, hr, h1, h2⟩
    obtain ⟨S, G, rfl⟩ := exists_pair hr
    exact not_both N (PartitionPromise.mem_iff.mp hr).2.1 (PartitionPromise.le_iff.mp h2).2.2.1
      ((PartitionPromise.le_iff.mp h1).2.2.1.trans
        (isInv.img_mono (PartitionPromise.le_iff.mp hqe).2.2.1))
  refine ⟨hs, fun H hH ↦ ⟨fun p ↦ ?_, fun he h ↦ (hs.2 _ hH).2.2 h he, fun he ↦ ?_⟩⟩
  · constructor
    · rintro ⟨hp, q, hq, h⟩
      have hl := turned_mono ((hWT _ p hp q (hH.subset hq)).mp h)
      rw [(hf _ (hH.subset hq)).2] at hl
      have htp := (hf _ hp).1
      exact ⟨_, hH.upward hq htp hl, (imagePair_iff htp).mpr (hf _ hp).2.symm⟩
    · rintro ⟨q, hq, h⟩
      obtain rfl := (imagePair_iff (hH.subset hq)).mp h
      have hp := (hf _ (hH.subset hq)).1
      exact ⟨hp, q, hq, (hWT _ _ hp _ (hH.subset hq)).mpr (.refl hp)⟩
  · by_contra hne
    obtain ⟨p, hp, hi⟩ := exists_incompat hH hs.1 he
    obtain ⟨s, ⟨hs', q, hq, hsq⟩, hj⟩ := exists_incompat (hs.2 _ hH).1 hs.1 hne
    obtain ⟨r, hr, hrp, hrq⟩ := hH.directed hp hq
    have h1 := (turned_mono hrq).trans ((hWT _ _ hs' _ (hH.subset hq)).mp hsq)
    obtain ⟨T, F, rfl⟩ := exists_pair (hH.subset hr)
    rw [turnedCond_pair] at h1
    rcases zero_or_turned (PartitionPromise.mem_iff.mp (hH.subset hr)).2.1 with h | h
    · obtain ⟨r, hr, h1, h2⟩ := compat_zero hrp.mem_left h
      exact hi ⟨r, hr, h1.trans hrp, h2⟩
    · obtain ⟨r, hr, h2, h3⟩ := compat_zero h1.mem_left h
      exact hj ⟨r, hr, h2.trans h1, h3⟩

/-- The forcing with promises has a uniformly definable involution of the generic filters. -/
theorem exists_hasSwap_promise :
    ∃ (W : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (c e : ZFSet.{u}),
      (PureFormula fun V ρ ↦ W V (ρ 0) (ρ 1) (ρ 2)) ∧
        (∀ V : Set ZFSet.{u}, TransitiveModel V → c ∈ V ∧ e ∈ V) ∧
          ∀ N : CTM.{u}, letI := N.model; HasSwap W c e N (promisePoset N.carrier) := by
  obtain ⟨W, c, e, _, hW, hce, h⟩ := exists_hasSwap_promise_exact.{u}
  exact ⟨W, c, e, hW, fun V _ ↦ ⟨(hce V).1, (hce V).2.1⟩, fun N ↦ (h N).1⟩

/-- **The unpredictability principle in the models with promises and without Souslin trees**, with
`𝔡 = non(ℳ) = ℵ₁` and without partitions into closed sets, and with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_noSouslin_promise_unpredictable (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨W, c, e, hW, hc, hi⟩ := exists_hasSwap_promise.{u}
  obtain ⟨M, G, hG, N, h1, -, h2⟩ := exists_noPartition_noTree.{u} power
  refine exists_unpredictable_of_hasSwap
    (A := fun M ↦ promiseSpec M aleph2In_mem isOrdinal_aleph2In) ⟨M, G, hG, N, h1, h2⟩
    (fun M ↦ supplies_promise_isPicIn M _ _) (fun M ↦ supplies_promise_addsReal M _ _)
    (fun M ↦ (isDetermined_of_eq promisePoset (supplies_promise M _ _)).invariant_souslinFree)
    fun M ↦ ?_
  exact ⟨W, c, e, hW, (hc _ M.model).1, (hc _ M.model).2, Supplies.atLimits_alternate
    ((supplies_promise M _ _).mono fun N _ h ↦ h ▸ hi N)⟩

end TopologyByExample.Forcing.Unpredictable
