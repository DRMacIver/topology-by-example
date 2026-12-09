/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Forcing.Bridge.Tree
public import TopologyByExample.Forcing.Examples.HigherSouslinGCH
public import TopologyByExample.Forcing.Examples.BucketDGCH
public import TopologyByExample.Cardinals.SpacesHigherSuslin
public import TopologyByExample.Cardinals.SpacesBucketD
public import TopologyByExample.Crosswalk.AssertDecl

/-!
# Faithfulness and Relative Consistency Certificates for Buckets B and D under GCH

This module bridges the forcing models built in
`TopologyByExample.Forcing.Examples.HigherSouslinGCH` (for Bucket B) and
`TopologyByExample.Forcing.Examples.BucketDGCH` (for Bucket D) to the Lean-level topological
hypotheses in `TopologyByExample.Cardinals`:

* `gchIn_univ_iff`: `GCHIn (Set.univ : Set ZFSet.{0}) ↔ GCH.{0}`.
* `existsHigherSouslinTrees123In_univ_iff`:
  `ExistsHigherSouslinTrees123In (Set.univ : Set ZFSet.{0}) ↔ ExistsHigherSouslinTrees123`.
* `existsBucketD1WitnessIn_univ_iff`:
  `ExistsBucketD1WitnessIn (Set.univ : Set ZFSet.{0}) ↔ ExistsBucketD1Witness`.
* `existsBucketD2WitnessIn_univ_iff`:
  `ExistsBucketD2WitnessIn (Set.univ : Set ZFSet.{0}) ↔ ExistsBucketD2Witness`.
* `gchConsistentWithZFC : ConsistentWithZFC GCH.{0}`.
* `gchAndHigherSouslinTrees123ConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ExistsHigherSouslinTrees123)`.
* `gchAndBucketDWitnessesConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness)`.

As with all `ConsistentWithZFC` certificates in this library, each bundle certifies that a closed
first-order sentence of set theory—which in the ambient universe `ZFSet.{0}` says exactly the
stated Lean proposition—holds in a countable transitive model of ZFC.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal
open TopologyByExample.Forcing

namespace TopologyByExample.Cardinals

/-! ### Part 1: Faithfulness of `GCH` -/

/-- `ω.toZFSet = ZFSet.omega` at universe `0`. -/
private theorem omega0_toZFSet_eq : (ω : Ordinal.{0}).toZFSet = ZFSet.omega.{0} := by
  rw [← alephNatIn_zero (M := (Set.univ : Set ZFSet.{0})), alephNatIn_univ, Nat.cast_zero,
    Ordinal.omega_zero]

/-- In `Set.univ`, every initial ordinal `κ.ord.toZFSet` is an internal cardinal. -/
private theorem isCardinalIn_univ_ord_toZFSet (κ : Cardinal.{0}) :
    IsCardinalIn (Set.univ : Set ZFSet.{0}) κ.ord.toZFSet := by
  refine ⟨ZFSet.isOrdinal_toZFSet _, fun α hα hInj => ?_⟩
  obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hα
  rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Ordinal.card_toZFSet,
    Cardinal.card_ord] at hInj
  exact not_lt.mpr hInj (Cardinal.lt_ord.mp ho)

/-- The Generalized Continuum Hypothesis computed in the ambient universe `ZFSet.{0}` is
`TopologyByExample.Cardinals.GCH.{0}`. -/
theorem gchIn_univ_iff :
    GCHIn (Set.univ : Set ZFSet.{0}) ↔ GCH.{0} := by
  constructor
  · intro hGCH κ hκ
    have hOrdSub : ZFSet.omega.{0} ⊆ κ.ord.toZFSet := by
      rw [← omega0_toZFSet_eq, Ordinal.toZFSet_subset_toZFSet_iff, ← Cardinal.ord_aleph0]
      exact Cardinal.ord_le_ord.mpr hκ
    have hInj := hGCH κ.ord.toZFSet (Set.mem_univ _) (isCardinalIn_univ_ord_toZFSet κ) hOrdSub
    rw [hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, cardSuccIn_univ,
      Ordinal.card_toZFSet, Ordinal.card_toZFSet, Cardinal.card_ord, Cardinal.card_ord] at hInj
    exact le_antisymm hInj (Order.succ_le_of_lt (Cardinal.cantor κ))
  · intro hGCH κ _ _ hWκ
    have hInf : (ℵ₀ : Cardinal.{0}) ≤ ZFSet.card κ := by
      have hInj : HasInjectionIn (Set.univ : Set ZFSet.{0}) ZFSet.omega.{0} κ :=
        hasInjectionIn_of_subset (Set.mem_univ _) hWκ
      rwa [hasInjectionIn_univ_iff, card_omega] at hInj
    rw [hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, cardSuccIn_univ,
      Ordinal.card_toZFSet, Cardinal.card_ord]
    exact (hGCH (ZFSet.card κ) hInf).le

/-- The closed sentence `gchSentence`, read in `ZFSet.{0}`, says `GCH.{0}`. -/
theorem satisfies_gchSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) gchSentence ↔ GCH.{0} :=
  satisfies_gchSentence_iff.trans gchIn_univ_iff

/-- `GCH.{0}` is expressed in `ZFSet.{0}` by `gchSentence`, which holds in a countable transitive
model of ZFC (the constructible model `L`). -/
def gchConsistentWithZFC : ConsistentWithZFC GCH.{0} where
  sentence := gchSentence
  isSentence := isSentence_gchSentence
  faithful := satisfies_gchSentence_univ_iff
  model :=
    let ⟨M, hGCH, _⟩ := exists_ctm_satisfies_gch_and_higherSouslinTrees123.{0}
    ⟨M, hGCH⟩

/-! ### Part 2: Faithfulness of Higher Souslin Trees (`ExistsHigherSouslinTrees123`) -/

/-- The height of a coded binary sequence on `o.ToType`: the first position where it vanishes. -/
private def higherHeightOf {o : Ordinal.{0}} [Nonempty o.ToType] (f : o.ToType → ℤ) : o.ToType :=
  open Classical in
  if h : {a | f a = 0}.Nonempty then
    (wellFounded_lt (α := o.ToType)).min {a | f a = 0} h
  else Classical.arbitrary o.ToType

private theorem higherHeightOf_binaryCode {o : Ordinal.{0}} [Nonempty o.ToType] {h : o.ToType}
    {t : ZFSet.{0}} (ht : ZFSet.IsFunc (toZFSetOrderIso o h : ZFSet.{0}) (zfNat 2) t) :
    higherHeightOf (binaryCode o t) = h := by
  classical
  have hne : {a : o.ToType | binaryCode o t a = 0}.Nonempty := ⟨h, binaryCode_of_le ht le_rfl⟩
  unfold higherHeightOf
  rw [dite_eq_left hne]
  have hmem : (wellFounded_lt (α := o.ToType)).min {a | binaryCode o t a = 0} hne ∈
      {a | binaryCode o t a = 0} :=
    (wellFounded_lt (α := o.ToType)).min_mem _ hne
  have hge : h ≤ (wellFounded_lt (α := o.ToType)).min {a | binaryCode o t a = 0} hne :=
    (binaryCode_eq_zero_iff ht).mp hmem
  have hle : (wellFounded_lt (α := o.ToType)).min {a | binaryCode o t a = 0} hne ≤ h :=
    not_lt.mp ((wellFounded_lt (α := o.ToType)).not_lt_min _ (binaryCode_of_le ht le_rfl))
  exact le_antisymm hle hge

/-- Cardinality of a `ZFSet` compared with a `Cardinal.{0}` via its `Set ZFSet.{0}` coercion. -/
private theorem zfset_card_le_iff {A : ZFSet.{0}} {κ : Cardinal.{0}} :
    ZFSet.card A ≤ κ ↔ #(A : Set ZFSet.{0}) ≤ Cardinal.lift.{1, 0} κ := by
  rw [← Cardinal.lift_le.{1, 0}, ← ZFSet.cardinalMk_coe_sort]
  rfl

private theorem cardSuccIn_univ_alephNatIn (k : ℕ) :
    cardSuccIn (Set.univ : Set ZFSet.{0}) (alephNatIn (Set.univ : Set ZFSet.{0}) k) =
      (Order.succ (Cardinal.aleph.{0} k)).ord.toZFSet := by
  rw [cardSuccIn_univ, card_alephNatIn_univ]

private theorem existsHigherBinarySouslinTree_of_in (k : ℕ)
    (hT : ExistsHigherBinarySouslinTreeIn (Set.univ : Set ZFSet.{0})
      (alephNatIn (Set.univ : Set ZFSet.{0}) k)) :
    ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} k) := by
  classical
  let κ : Cardinal.{0} := Cardinal.aleph.{0} k
  let o : Ordinal.{0} := (Order.succ κ).ord
  have : Nonempty o.ToType :=
    ⟨Ordinal.ToType.mk ⟨0, Cardinal.ord_pos.mpr
      (Cardinal.aleph0_pos.trans_le ((Cardinal.aleph0_le_aleph k).trans (Order.le_succ _)))⟩⟩
  have hNoMax : NoMaxOrder (SuccOrdIdx κ) := noMaxOrder_succOrdIdx (Cardinal.aleph0_le_aleph k)
  obtain ⟨T, -, hfun, hne, hinit, hsplit, hnorm, hanti⟩ := hT
  rw [cardSuccIn_univ_alephNatIn k] at hfun hnorm
  have hseq : ∀ t ∈ T, ∃ h : SuccOrdIdx κ,
      ZFSet.IsFunc (toZFSetOrderIso o h : ZFSet.{0}) (zfNat 2) t := by
    intro t ht
    obtain ⟨α, hα, hf⟩ := hfun t ht
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hα
    exact ⟨a, hf⟩
  let nodes : Set (Lex (SuccOrdIdx κ → ℤ)) :=
    (fun t => toLex (binaryCode o t)) '' (T : Set ZFSet.{0})
  let height : nodes → SuccOrdIdx κ := fun n => higherHeightOf (ofLex n.val)
  let mk : ∀ t, t ∈ T → nodes := fun t ht => ⟨toLex (binaryCode o t), t, ht, rfl⟩
  have hmk : ∀ n : nodes, ∃ t, ∃ ht : t ∈ T, n = mk t ht := by
    rintro ⟨_, t, ht, rfl⟩; exact ⟨t, ht, rfl⟩
  have height_mk : ∀ {t : ZFSet.{0}} {h : SuccOrdIdx κ} (ht : t ∈ T),
      ZFSet.IsFunc (toZFSetOrderIso o h : ZFSet.{0}) (zfNat 2) t →
        height (mk t ht) = h :=
    fun _ hf => higherHeightOf_binaryCode hf
  have prefix_mk : ∀ {t s : ZFSet.{0}} {h k' : SuccOrdIdx κ} (ht : t ∈ T) (hs : s ∈ T),
      ZFSet.IsFunc (toZFSetOrderIso o h : ZFSet.{0}) (zfNat 2) t →
      ZFSet.IsFunc (toZFSetOrderIso o k' : ZFSet.{0}) (zfNat 2) s →
        (HigherIsPrefix height (mk t ht) (mk s hs) ↔ t ⊆ s) := by
    intro t s h k' ht hs htf hsf
    rw [subset_iff_binaryCode htf hsf, HigherIsPrefix, height_mk ht htf, height_mk hs hsf]
    rfl
  refine ⟨⟨nodes, ?_, height, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · obtain ⟨t, ht⟩ : ∃ t, t ∈ T := by
      by_contra hc
      exact hne ((ZFSet.eq_empty T).2 fun y hy => hc ⟨y, hy⟩)
    exact ⟨_, t, ht, rfl⟩
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    exact binaryCode_eq_neg_one_or_one htf ha
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    exact binaryCode_of_le htf ha
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    rcases ha.lt_or_eq with ha | rfl
    · have hr := hinit t ht (toZFSetOrderIso o a)
        (by rw [dom_eq_of_isFunc htf]; exact toZFSetOrderIso_mem_iff.2 ha)
      have hrf := isFunc_sep_restrict htf ha.le
      exact ⟨mk _ hr, height_mk hr hrf, (prefix_mk hr ht hrf htf).2 ZFSet.sep_subset⟩
    · exact ⟨mk t ht, height_mk ht htf, le_rfl, fun _ _ => rfl⟩
  · intro n e he
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    let c : ZFSet.{0} := if e = 1 then zfNat 1 else zfNat 0
    have hc : c ∈ zfNat.{0} 2 := by
      by_cases he1 : e = 1
      · simp only [c, he1, ↓reduceIte]; exact mem_zfNat_two.2 (Or.inr rfl)
      · simp only [c, he1, ↓reduceIte]; exact mem_zfNat_two.2 (Or.inl rfl)
    have hs := hsplit t ht c hc
    rw [dom_eq_of_isFunc htf] at hs
    have hcov : h ⋖ Order.succ h := Order.covBy_succ h
    have hsf := isFunc_insert_pair htf hcov hc
    refine ⟨mk _ hs, ?_, ?_, ?_⟩
    · rw [height_mk hs hsf, height_mk ht htf]
    · exact (prefix_mk ht hs htf hsf).2 fun x hx => ZFSet.mem_insert_of_mem _ hx
    · rw [height_mk ht htf]
      change binaryCode o _ h = e
      rw [binaryCode_insert_pair_self htf hcov hc]
      rcases he with rfl | rfl
      · have h01 := zfNat_zero_ne_zfNat_one.{0}
        simp [c, h01]
      · simp [c]
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    obtain ⟨s, hs, hdom, hts⟩ := hnorm t ht _ (toZFSetOrderIso o a).property
      (by rw [dom_eq_of_isFunc htf]; exact toZFSetOrderIso_subset_iff.2 ha)
    obtain ⟨k', hsf⟩ := hseq s hs
    have hka : k' = a := toZFSetOrderIso_injective ((dom_eq_of_isFunc hsf).symm.trans hdom)
    subst hka
    exact ⟨mk s hs, height_mk hs hsf, (prefix_mk ht hs htf hsf).2 hts⟩
  · intro A hA
    let A' : ZFSet.{0} := ZFSet.sep (fun t => ∃ ht : t ∈ T, mk t ht ∈ A) T
    have hA' : HasInjectionIn (Set.univ : Set ZFSet.{0}) A'
        (alephNatIn (Set.univ : Set ZFSet.{0}) k) := by
      refine hanti A' (Set.mem_univ _) ZFSet.sep_subset fun s hs t ht hne hst => ?_
      obtain ⟨hsT, hsT', hsA⟩ := ZFSet.mem_sep.1 hs
      obtain ⟨htT, htT', htA⟩ := ZFSet.mem_sep.1 ht
      obtain ⟨h, hsf⟩ := hseq s hsT
      obtain ⟨k', htf⟩ := hseq t htT
      refine hA _ hsA _ htA (fun he => hne ?_) ((prefix_mk hsT' htT' hsf htf).2 hst)
      exact eq_of_binaryCode_eq hsf htf (toLex.injective (congrArg Subtype.val he))
    rw [hasInjectionIn_univ_iff, card_alephNatIn_univ, zfset_card_le_iff] at hA'
    have hsurj : Function.Surjective (fun t : (A' : Set ZFSet.{0}) =>
        (⟨mk t.val (ZFSet.mem_sep.1 t.property).1,
          (ZFSet.mem_sep.1 t.property).2.2⟩ : A)) := by
      intro ⟨n, hnA⟩
      obtain ⟨t, ht, rfl⟩ := hmk n
      exact ⟨⟨t, ZFSet.mem_sep.2 ⟨ht, ht, hnA⟩⟩, rfl⟩
    have hle : Cardinal.lift.{1, 0} #A ≤ #(A' : Set ZFSet.{0}) := by
      have := Cardinal.mk_le_of_surjective (f := fun t : (A' : Set ZFSet.{0}) =>
        ULift.up (⟨mk t.val (ZFSet.mem_sep.1 t.property).1,
          (ZFSet.mem_sep.1 t.property).2.2⟩ : A)) (fun ⟨x⟩ => by
        obtain ⟨t, ht⟩ := hsurj x; exact ⟨t, congrArg ULift.up ht⟩)
      simpa only [Cardinal.mk_uLift] using this
    exact Cardinal.lift_le.mp (hle.trans hA')

private theorem existsHigherBinarySouslinTreeIn_of_ext (k : ℕ)
    (hB : ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} k)) :
    ExistsHigherBinarySouslinTreeIn (Set.univ : Set ZFSet.{0})
      (alephNatIn (Set.univ : Set ZFSet.{0}) k) := by
  classical
  let κ : Cardinal.{0} := Cardinal.aleph.{0} k
  let o : Ordinal.{0} := (Order.succ κ).ord
  have : Nonempty o.ToType :=
    ⟨Ordinal.ToType.mk ⟨0, Cardinal.ord_pos.mpr
      (Cardinal.aleph0_pos.trans_le ((Cardinal.aleph0_le_aleph k).trans (Order.le_succ _)))⟩⟩
  have hNoMax : NoMaxOrder (SuccOrdIdx κ) := noMaxOrder_succOrdIdx (Cardinal.aleph0_le_aleph k)
  obtain ⟨B⟩ := hB
  let D : B.nodes → ZFSet.{0} := fun n => binaryDecode o (B.height n) (ofLex n.val)
  have hD : ∀ n, ZFSet.IsFunc (toZFSetOrderIso o (B.height n) : ZFSet.{0}) (zfNat 2) (D n) :=
    fun n => isFunc_binaryDecode _ _
  have hcode : ∀ n, binaryCode o (D n) = ofLex n.val :=
    fun n => binaryCode_binaryDecode (B.binary n) (B.zero n)
  have hsub : ∀ n m, D n ⊆ D m ↔ HigherIsPrefix B.height n m := by
    intro n m
    rw [subset_iff_binaryCode (hD n) (hD m), hcode, hcode]
    rfl
  have hinj : ∀ n m, D n = D m → n = m := by
    intro n m he
    have := congrArg (binaryCode o) he
    rw [hcode, hcode] at this
    exact Subtype.ext (ofLex.injective this)
  have hmemT : ∀ {t}, t ∈ ZFSet.range D ↔ ∃ n, D n = t := ZFSet.mem_range
  refine ⟨ZFSet.range D, Set.mem_univ _, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro t ht
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    exact ⟨_, by rw [cardSuccIn_univ_alephNatIn k]; exact (toZFSetOrderIso o (B.height n)).property,
      hD n⟩
  · obtain ⟨x, hx⟩ := B.nonempty
    intro he
    have hmem : D ⟨x, hx⟩ ∈ ZFSet.range D := hmemT.2 ⟨_, rfl⟩
    rw [he] at hmem
    exact ZFSet.notMem_empty _ hmem
  · intro t ht β hβ
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    rw [dom_eq_of_isFunc (hD n)] at hβ
    obtain ⟨a, ha, rfl⟩ := mem_toZFSetOrderIso_iff.1 hβ
    obtain ⟨s, hsa, hpre⟩ := B.initial n a ha.le
    have hr := isFunc_sep_restrict (hD n) ha.le
    have hDs : ZFSet.IsFunc (toZFSetOrderIso o a : ZFSet.{0}) (zfNat 2) (D s) := by
      rw [← hsa]; exact hD s
    have heq := eq_of_binaryCode_eq_of_lt hr hDs fun b hb => by
      rw [((subset_iff_binaryCode hr (hD n)).1 ZFSet.sep_subset).2 b hb, hcode, hcode]
      exact (hpre.2 b (hsa ▸ hb)).symm
    rw [heq]
    exact hmemT.2 ⟨s, rfl⟩
  · intro t ht b hb
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    let e : ℤ := if b = zfNat 1 then 1 else -1
    have he : e = -1 ∨ e = 1 := by
      by_cases hb1 : b = zfNat 1
      · exact Or.inr (by simp [e, hb1])
      · exact Or.inl (by simp [e, hb1])
    obtain ⟨s, hsh, hpre, hval⟩ := B.split n e he
    rw [dom_eq_of_isFunc (hD n)]
    have hcov : B.height n ⋖ Order.succ (B.height n) := Order.covBy_succ (B.height n)
    have hins := isFunc_insert_pair (hD n) hcov hb
    have hDs : ZFSet.IsFunc (toZFSetOrderIso o (Order.succ (B.height n)) : ZFSet.{0})
        (zfNat 2) (D s) := by
      rw [← hsh]; exact hD s
    have heq := eq_of_binaryCode_eq_of_lt hins hDs fun x hx => by
      rcases ((Order.lt_succ_iff (α := SuccOrdIdx κ)).1 hx).lt_or_eq with hx | rfl
      · rw [((subset_iff_binaryCode (hD n) hins).1
          fun y hy => ZFSet.mem_insert_of_mem _ hy).2 x hx |>.symm, hcode, hcode]
        exact hpre.2 x hx
      · rw [binaryCode_insert_pair_self (hD n) hcov hb, hcode]
        exact hval.symm
    rw [heq]
    exact hmemT.2 ⟨s, rfl⟩
  · intro t ht β hβ hle
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    rw [cardSuccIn_univ_alephNatIn k] at hβ
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hβ
    rw [dom_eq_of_isFunc (hD n)] at hle
    replace hle := toZFSetOrderIso_subset_iff.1 hle
    obtain ⟨s, hsa, hpre⟩ := B.normal n a hle
    exact ⟨D s, hmemT.2 ⟨s, rfl⟩, by rw [dom_eq_of_isFunc (hD s), hsa], (hsub n s).2 hpre⟩
  · intro A _ hAT hA
    rw [hasInjectionIn_univ_iff, card_alephNatIn_univ, zfset_card_le_iff]
    let Bset : Set B.nodes := {n | D n ∈ A}
    have hBcard : #Bset ≤ κ :=
      B.antichains Bset fun s hs t ht hne hpre =>
        hA (D s) hs (D t) ht (fun he => hne (hinj _ _ he)) ((hsub s t).2 hpre)
    have hsurj : Function.Surjective (fun x : ULift.{1} Bset =>
        (⟨D x.down.val, x.down.property⟩ : (A : Set ZFSet.{0}))) := by
      intro ⟨t, htA⟩
      obtain ⟨n, rfl⟩ := hmemT.1 (hAT htA)
      exact ⟨ULift.up ⟨n, htA⟩, rfl⟩
    have hle := Cardinal.mk_le_of_surjective hsurj
    rw [Cardinal.mk_uLift] at hle
    exact hle.trans (Cardinal.lift_le.mpr hBcard)

/-- For every `k : ℕ`, internal existence of a normal binary `(ℵ_k)^+`-Souslin tree in `ZFSet.{0}`
is equivalent to `ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} k)`. -/
theorem existsHigherBinarySouslinTreeIn_univ_iff (k : ℕ) :
    ExistsHigherBinarySouslinTreeIn (Set.univ : Set ZFSet.{0})
      (alephNatIn (Set.univ : Set ZFSet.{0}) k) ↔
      ExistsHigherBinarySouslinTree (Cardinal.aleph.{0} k) :=
  ⟨existsHigherBinarySouslinTree_of_in k, existsHigherBinarySouslinTreeIn_of_ext k⟩

/-- Simultaneous existence of normal binary `κ⁺`-Souslin trees at `κ ∈ {ℵ₁, ℵ₂, ℵ₃}` in `ZFSet.{0}`
is equivalent to `ExistsHigherSouslinTrees123`. -/
theorem existsHigherSouslinTrees123In_univ_iff :
    ExistsHigherSouslinTrees123In (Set.univ : Set ZFSet.{0}) ↔ ExistsHigherSouslinTrees123 := by
  unfold ExistsHigherSouslinTrees123In ExistsHigherSouslinTrees123
  rw [← alephNatIn_one, ← alephNatIn_two, aleph3In]
  have h1 := existsHigherBinarySouslinTreeIn_univ_iff 1
  have h2 := existsHigherBinarySouslinTreeIn_univ_iff 2
  have h3 := existsHigherBinarySouslinTreeIn_univ_iff 3
  simp only [Nat.cast_one, Nat.cast_ofNat] at h1 h2 h3
  exact and_congr h1 (and_congr h2 h3)

/-- The closed sentence `existsHigherSouslinTrees123Sentence`, read in `ZFSet.{0}`, says
`ExistsHigherSouslinTrees123`. -/
theorem satisfies_existsHigherSouslinTrees123Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) existsHigherSouslinTrees123Sentence ↔
      ExistsHigherSouslinTrees123 :=
  satisfies_existsHigherSouslinTrees123Sentence_iff.trans existsHigherSouslinTrees123In_univ_iff

/-- **Bucket B Relative Consistency Certificate:** the conjunction
`gchSentence ∧ existsHigherSouslinTrees123Sentence`, which in `ZFSet.{0}` says
`GCH.{0} ∧ ExistsHigherSouslinTrees123`, holds in a countable transitive model of ZFC. -/
def gchAndHigherSouslinTrees123ConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ExistsHigherSouslinTrees123) where
  sentence := gchSentence.and existsHigherSouslinTrees123Sentence
  isSentence := by
    change max gchSentence.freeBound existsHigherSouslinTrees123Sentence.freeBound = 0
    rw [show gchSentence.freeBound = 0 from isSentence_gchSentence,
      show existsHigherSouslinTrees123Sentence.freeBound = 0 from
        isSentence_existsHigherSouslinTrees123Sentence]
    rfl
  faithful := by
    simp only [Satisfies, Realize]
    exact and_congr satisfies_gchSentence_univ_iff
      satisfies_existsHigherSouslinTrees123Sentence_univ_iff
  model :=
    let ⟨M, hGCH, hT⟩ := exists_ctm_satisfies_gch_and_higherSouslinTrees123.{0}
    ⟨M, by simp only [Satisfies, Realize]; exact ⟨hGCH, hT⟩⟩

/-! ### Part 3: Faithfulness of Bucket D Witnesses -/

private theorem aleph2In_univ_eq_ord :
    aleph2In (Set.univ : Set ZFSet.{0}) = (Cardinal.aleph.{0} 2).ord.toZFSet := by
  rw [aleph2In_univ, Cardinal.ord_aleph]

/-- Bijection between `ℕ` and the elements of `ZFSet.omega.{0}`. -/
private def natEquivOmega : ℕ ≃ {x : ZFSet.{0} // x ∈ ZFSet.omega.{0}} where
  toFun n := ⟨zfNat.{0} n, zfNat_mem_omega n⟩
  invFun x := Classical.choose (mem_omega_iff.mp x.property)
  left_inv n := by
    have h := Classical.choose_spec (mem_omega_iff.mp (zfNat_mem_omega.{0} n))
    exact zfNat_injective h.symm
  right_inv x := Subtype.ext (Classical.choose_spec (mem_omega_iff.mp x.property)).symm

private theorem zfNat_succ_eq_zfSucc (n : ℕ) : zfNat.{0} (n + 1) = zfSucc (zfNat.{0} n) := rfl

/-- Decode an internal base `B` on `ω₂` into an external `FirstCountableOmegaTwoBase`. -/
private def decodeBucketDBase (B : ZFSet.{0})
    (hB : IsFirstCountableOmegaTwoBaseIn (Set.univ : Set ZFSet.{0}) B) :
    FirstCountableOmegaTwoBase where
  nbhd α n :=
    {β : OmegaTwo | (toZFSetOrderIso (Cardinal.aleph.{0} 2).ord β : ZFSet.{0}) ∈
      apply B (ZFSet.pair (toZFSetOrderIso (Cardinal.aleph.{0} 2).ord α) (zfNat.{0} n))}
  mem_self α n := by
    have hα : (toZFSetOrderIso _ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ α).property
    exact hB.2.1 _ hα _ (zfNat_mem_omega n)
  antitone α n β hβ := by
    have hα : (toZFSetOrderIso _ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ α).property
    exact hB.2.2.1 _ hα _ (zfNat_mem_omega n) (Set.mem_ofPred.mp hβ)
  open_base α n β hβ := by
    have hα : (toZFSetOrderIso _ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ α).property
    obtain ⟨m, hmW, hmSub⟩ := hB.2.2.2.1 _ hα _ (zfNat_mem_omega n) _ (Set.mem_ofPred.mp hβ)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hmW
    exact ⟨k, fun γ hγ => hmSub (Set.mem_ofPred.mp hγ)⟩
  closed_base α n β hβ := by
    have hα : (toZFSetOrderIso _ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ α).property
    have hβ2 : (toZFSetOrderIso _ β : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ β).property
    obtain ⟨m, hmW, hmDisj⟩ := hB.2.2.2.2.1 _ hα _ (zfNat_mem_omega n) _ hβ2 hβ
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hmW
    refine ⟨k, Set.disjoint_left.mpr fun γ hγ1 hγ2 => ?_⟩
    exact ZFSet.notMem_empty _
      (hmDisj ▸ ZFSet.mem_inter.mpr ⟨Set.mem_ofPred.mp hγ1, Set.mem_ofPred.mp hγ2⟩)
  separates α β hne := by
    have hα : (toZFSetOrderIso _ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ α).property
    have hβ : (toZFSetOrderIso _ β : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso _ β).property
    have hne' : (toZFSetOrderIso (Cardinal.aleph.{0} 2).ord α : ZFSet.{0}) ≠
        (toZFSetOrderIso (Cardinal.aleph.{0} 2).ord β : ZFSet.{0}) :=
      fun h => hne (toZFSetOrderIso_injective h)
    obtain ⟨n, hnW, hn⟩ := hB.2.2.2.2.2 _ hα _ hβ hne'
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    exact ⟨k, hn⟩

/-- Encode an external `FirstCountableOmegaTwoBase` into a `ZFSet` function `B`. -/
private def encodeBucketDBase (W : FirstCountableOmegaTwoBase) : ZFSet.{0} :=
  let o₂ := (Cardinal.aleph.{0} 2).ord
  ZFSet.range fun p : OmegaTwo × ℕ =>
    ZFSet.pair (ZFSet.pair (toZFSetOrderIso o₂ p.1) (zfNat.{0} p.2))
      (setEquivSubset o₂ (W.nbhd p.1 p.2) : ZFSet.{0})

private theorem isFunc_encodeBucketDBase (W : FirstCountableOmegaTwoBase) :
    ZFSet.IsFunc (ZFSet.prod (Cardinal.aleph.{0} 2).ord.toZFSet ZFSet.omega.{0})
      (ZFSet.powerset (Cardinal.aleph.{0} 2).ord.toZFSet) (encodeBucketDBase W) := by
  let o₂ := (Cardinal.aleph.{0} 2).ord
  refine ⟨fun z hz => ?_, fun z hz => ?_⟩
  · obtain ⟨p, rfl⟩ := ZFSet.mem_range.mp hz
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨(toZFSetOrderIso o₂ p.1).property, zfNat_mem_omega p.2⟩,
        ZFSet.mem_powerset.mpr (setEquivSubset o₂ _).property⟩
  · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    refine ⟨(setEquivSubset o₂ (W.nbhd α n) : ZFSet.{0}),
      ZFSet.mem_range.mpr ⟨(α, n), rfl⟩, fun w hw => ?_⟩
    obtain ⟨⟨β, m⟩, hEq⟩ := ZFSet.mem_range.mp hw
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨hαβ, hnm⟩ := ZFSet.pair_inj.mp h1
    have hα : β = α := toZFSetOrderIso_injective hαβ
    have hn : m = n := zfNat_injective hnm
    subst hα; subst hn; exact h2.symm

private theorem apply_encodeBucketDBase (W : FirstCountableOmegaTwoBase)
    (α : OmegaTwo) (n : ℕ) :
    apply (encodeBucketDBase W)
      (ZFSet.pair (toZFSetOrderIso (Cardinal.aleph.{0} 2).ord α) (zfNat.{0} n)) =
      (setEquivSubset (Cardinal.aleph.{0} 2).ord (W.nbhd α n) : ZFSet.{0}) :=
  apply_eq_of_mem (isFunction_of_isFunc (isFunc_encodeBucketDBase W))
    (ZFSet.mem_range.mpr ⟨(α, n), rfl⟩)

private theorem isFirstCountableOmegaTwoBaseIn_encode (W : FirstCountableOmegaTwoBase) :
    IsFirstCountableOmegaTwoBaseIn (Set.univ : Set ZFSet.{0}) (encodeBucketDBase W) := by
  rw [IsFirstCountableOmegaTwoBaseIn, aleph2In_univ_eq_ord, powersetIn_univ]
  refine ⟨isFunc_encodeBucketDBase W, ?_, ?_, ?_, ?_, ?_⟩
  · intro x hx y hy
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
    exact W.mem_self α n
  · intro x hx y hy z hz
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    rw [← zfNat_succ_eq_zfSucc, apply_encodeBucketDBase, mem_setEquivSubset] at hz
    obtain ⟨γ, hγ, rfl⟩ := hz
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
    exact W.antitone α n hγ
  · intro x hx y hy z hz
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    rw [apply_encodeBucketDBase, mem_setEquivSubset] at hz
    obtain ⟨β, hβ, rfl⟩ := hz
    obtain ⟨m, hm⟩ := W.open_base α n β hβ
    refine ⟨zfNat.{0} m, zfNat_mem_omega m, fun w hw => ?_⟩
    rw [apply_encodeBucketDBase, mem_setEquivSubset] at hw
    obtain ⟨γ, hγ, rfl⟩ := hw
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
    exact hm hγ
  · intro x hx y hy z hz hNot
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    obtain ⟨β, rfl⟩ := exists_toZFSetOrderIso_eq hz
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff] at hNot
    obtain ⟨m, hm⟩ := W.closed_base α n β hNot
    refine ⟨zfNat.{0} m, zfNat_mem_omega m, ?_⟩
    ext w
    simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hw1 hw2
    rw [apply_encodeBucketDBase, mem_setEquivSubset] at hw1
    obtain ⟨γ, hγ1, rfl⟩ := hw1
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff] at hw2
    exact Set.disjoint_left.mp hm hγ1 hw2
  · intro x hx y hy hne
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨β, rfl⟩ := exists_toZFSetOrderIso_eq hy
    obtain ⟨n, hn⟩ := W.separates α β (fun h => hne (by rw [h]))
    refine ⟨zfNat.{0} n, zfNat_mem_omega n, ?_⟩
    rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
    exact hn

private theorem cellularity_decode (B : ZFSet.{0})
    (hB : IsFirstCountableOmegaTwoBaseIn (Set.univ : Set ZFSet.{0}) B)
    (hCell : HasBasicCellularityAleph1In (Set.univ : Set ZFSet.{0}) B) :
    ∀ A : Set (OmegaTwo × ℕ),
      (∀ p ∈ A, ∀ q ∈ A, p ≠ q →
        Disjoint ((decodeBucketDBase B hB).nbhd p.1 p.2)
          ((decodeBucketDBase B hB).nbhd q.1 q.2)) →
      #A ≤ Cardinal.aleph.{0} 1 := by
  classical
  let o₂ := (Cardinal.aleph.{0} 2).ord
  intro A hDisj
  let enc : OmegaTwo × ℕ → ZFSet.{0} := fun p =>
    ZFSet.pair (toZFSetOrderIso o₂ p.1) (zfNat.{0} p.2)
  have hencInj : Function.Injective enc := fun p q h => by
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
    exact Prod.ext (toZFSetOrderIso_injective h1) (zfNat_injective h2)
  let A' : ZFSet.{0} := ZFSet.range (fun p : A => enc p.val)
  have hA'Sub : A' ⊆ ZFSet.prod (aleph2In (Set.univ : Set ZFSet.{0})) ZFSet.omega.{0} := by
    intro z hz
    obtain ⟨p, rfl⟩ := ZFSet.mem_range.mp hz
    rw [aleph2In_univ_eq_ord]
    exact ZFSet.pair_mem_prod.mpr ⟨(toZFSetOrderIso o₂ p.val.1).property, zfNat_mem_omega _⟩
  have hA'Disj : ∀ p ∈ A', ∀ q ∈ A', p ≠ q → apply B p ∩ apply B q = ∅ := by
    intro p hp q hq hne
    obtain ⟨⟨p₀, hp₀⟩, rfl⟩ := ZFSet.mem_range.mp hp
    obtain ⟨⟨q₀, hq₀⟩, rfl⟩ := ZFSet.mem_range.mp hq
    have hne0 : p₀ ≠ q₀ := fun h => hne (congrArg enc h)
    ext z
    simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hz1 hz2
    have hsub1 : apply B (enc p₀) ⊆ o₂.toZFSet := by
      have hm := apply_mem_codomain hB.1 (hA'Sub hp)
      rw [powersetIn_univ, aleph2In_univ_eq_ord, ZFSet.mem_powerset] at hm
      exact hm
    obtain ⟨γ, rfl⟩ := exists_toZFSetOrderIso_eq (hsub1 hz1)
    exact Set.disjoint_left.mp (hDisj p₀ hp₀ q₀ hq₀ hne0) hz1 hz2
  have hInj := hCell A' (Set.mem_univ _) hA'Sub hA'Disj
  rw [hasInjectionIn_univ_iff, card_aleph1In_univ, zfset_card_le_iff] at hInj
  have hle : Cardinal.lift.{1, 0} #A ≤ #(A' : Set ZFSet.{0}) := by
    have := Cardinal.mk_le_of_injective (f := fun p : ULift.{1} A =>
      (⟨enc p.down.val, ZFSet.mem_range.mpr ⟨p.down, rfl⟩⟩ : (A' : Set ZFSet.{0})))
      (fun a b h => by
        cases a; cases b
        exact congrArg ULift.up (Subtype.ext (hencInj (congrArg Subtype.val h))))
    simpa only [Cardinal.mk_uLift] using this
  exact Cardinal.lift_le.mp (hle.trans hInj)

private theorem cellularity_encode (W : FirstCountableOmegaTwoBase)
    (hCell : ∀ A : Set (OmegaTwo × ℕ),
      (∀ p ∈ A, ∀ q ∈ A, p ≠ q → Disjoint (W.nbhd p.1 p.2) (W.nbhd q.1 q.2)) →
      #A ≤ Cardinal.aleph.{0} 1) :
    HasBasicCellularityAleph1In (Set.univ : Set ZFSet.{0}) (encodeBucketDBase W) := by
  classical
  let o₂ := (Cardinal.aleph.{0} 2).ord
  intro A _ hASub hADisj
  rw [hasInjectionIn_univ_iff, card_aleph1In_univ, zfset_card_le_iff]
  let enc : OmegaTwo × ℕ → ZFSet.{0} := fun p =>
    ZFSet.pair (toZFSetOrderIso o₂ p.1) (zfNat.{0} p.2)
  let A₀ : Set (OmegaTwo × ℕ) := {p | enc p ∈ A}
  have hA₀Card : #A₀ ≤ Cardinal.aleph.{0} 1 := by
    refine hCell A₀ fun p hp q hq hne => Set.disjoint_left.mpr fun γ hγp hγq => ?_
    have hne' : enc p ≠ enc q := fun h => by
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
      exact hne (Prod.ext (toZFSetOrderIso_injective h1) (zfNat_injective h2))
    have hD := hADisj (enc p) hp (enc q) hq hne'
    have h1 : (toZFSetOrderIso o₂ γ : ZFSet.{0}) ∈ apply (encodeBucketDBase W) (enc p) := by
      dsimp only [enc]; rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
      exact hγp
    have h2 : (toZFSetOrderIso o₂ γ : ZFSet.{0}) ∈ apply (encodeBucketDBase W) (enc q) := by
      dsimp only [enc]; rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
      exact hγq
    exact ZFSet.notMem_empty _ (hD ▸ ZFSet.mem_inter.mpr ⟨h1, h2⟩)
  have hsurj : Function.Surjective (fun p : ULift.{1} A₀ =>
      (⟨enc p.down.val, p.down.property⟩ : (A : Set ZFSet.{0}))) := by
    intro ⟨z, hzA⟩
    have hzP := hASub hzA
    rw [aleph2In_univ_eq_ord] at hzP
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hzP
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    exact ⟨ULift.up ⟨(α, n), hzA⟩, rfl⟩
  have hle := Cardinal.mk_le_of_surjective hsurj
  rw [Cardinal.mk_uLift] at hle
  exact hle.trans (Cardinal.lift_le.mpr hA₀Card)

/-- Internal existence of a Bucket D1 witness in `ZFSet.{0}` is equivalent to
`ExistsBucketD1Witness`. -/
theorem existsBucketD1WitnessIn_univ_iff :
    ExistsBucketD1WitnessIn (Set.univ : Set ZFSet.{0}) ↔ ExistsBucketD1Witness := by
  let o₂ := (Cardinal.aleph.{0} 2).ord
  constructor
  · rintro ⟨B, -, hBase, hCell, hLind⟩
    refine ⟨⟨decodeBucketDBase B hBase, cellularity_decode B hBase hCell, ?_⟩⟩
    intro f
    let fZF : ZFSet.{0} := funGraph o₂.toZFSet fun x =>
      zfNat.{0} (f ((toZFSetOrderIso o₂).symm x))
    have hfFuns : fZF ∈ TransitiveModel.funsIn (Set.univ : Set ZFSet.{0})
        (aleph2In (Set.univ : Set ZFSet.{0})) ZFSet.omega.{0} := by
      rw [TransitiveModel.mem_funsIn (Set.mem_univ _) (Set.mem_univ _), aleph2In_univ_eq_ord]
      exact ⟨Set.mem_univ _, isFunc_funGraph fun _ => zfNat_mem_omega _⟩
    obtain ⟨S, -, hSSub, hSInj, hSCov⟩ := hLind fZF hfFuns
    rw [aleph2In_univ_eq_ord] at hSSub
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hSInj
    let S₀ : Set OmegaTwo := (setEquivSubset o₂).symm ⟨S, hSSub⟩
    have hS₀Card : #S₀ ≤ Cardinal.aleph.{0} 1 := by
      have hcard := card_setEquivSubset o₂ S₀
      simp only [S₀, Equiv.apply_symm_apply] at hcard
      exact hcard ▸ hSInj
    refine ⟨S₀, hS₀Card, fun β => ?_⟩
    have hβ2 : (toZFSetOrderIso o₂ β : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso o₂ β).property
    obtain ⟨x, hxS, hxβ⟩ := hSCov _ hβ2
    obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq (hSSub hxS)
    have hfApp : apply fZF (toZFSetOrderIso o₂ α : ZFSet.{0}) = zfNat.{0} (f α) := by
      dsimp only [fZF]
      rw [apply_funGraph _ (toZFSetOrderIso o₂ α).property]
      simp only [Subtype.coe_eta, OrderIso.symm_apply_apply]
    rw [hfApp] at hxβ
    exact ⟨α, by simp only [S₀, mem_setEquivSubset_symm]; exact hxS, hxβ⟩
  · rintro ⟨W⟩
    refine ⟨encodeBucketDBase W.toFirstCountableOmegaTwoBase, Set.mem_univ _,
      isFirstCountableOmegaTwoBaseIn_encode _, cellularity_encode _ W.cellularity_aleph1, ?_⟩
    intro f hfFuns
    rw [TransitiveModel.mem_funsIn (Set.mem_univ _) (Set.mem_univ _), aleph2In_univ_eq_ord]
      at hfFuns
    let f₀ : OmegaTwo → ℕ := fun α =>
      natEquivOmega.symm ⟨apply f (toZFSetOrderIso o₂ α),
        apply_mem_codomain hfFuns.2 (toZFSetOrderIso o₂ α).property⟩
    obtain ⟨S₀, hS₀Card, hS₀Cov⟩ := W.lindelof_aleph1 f₀
    let S : ZFSet.{0} := (setEquivSubset o₂ S₀ : ZFSet.{0})
    refine ⟨S, Set.mem_univ _, ?_, ?_, ?_⟩
    · rw [aleph2In_univ_eq_ord]; exact (setEquivSubset o₂ S₀).property
    · rw [hasInjectionIn_univ_iff, card_aleph1In_univ, card_setEquivSubset]
      exact hS₀Card
    · intro y hy
      rw [aleph2In_univ_eq_ord] at hy
      obtain ⟨β, rfl⟩ := exists_toZFSetOrderIso_eq hy
      obtain ⟨α, hαS, hβα⟩ := hS₀Cov β
      have hfEq : zfNat.{0} (f₀ α) = apply f (toZFSetOrderIso o₂ α) := by
        have h := natEquivOmega.apply_symm_apply
          ⟨apply f (toZFSetOrderIso o₂ α),
            apply_mem_codomain hfFuns.2 (toZFSetOrderIso o₂ α).property⟩
        exact congrArg Subtype.val h
      refine ⟨toZFSetOrderIso o₂ α, toZFSetOrderIso_mem_setEquivSubset_iff.2 hαS, ?_⟩
      rw [← hfEq, apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff]
      exact hβα

/-- Internal existence of a Bucket D2 witness in `ZFSet.{0}` is equivalent to
`ExistsBucketD2Witness`. -/
theorem existsBucketD2WitnessIn_univ_iff :
    ExistsBucketD2WitnessIn (Set.univ : Set ZFSet.{0}) ↔ ExistsBucketD2Witness := by
  let o₂ := (Cardinal.aleph.{0} 2).ord
  constructor
  · rintro ⟨B, -, hBase, hCell, E, -, hESub, hEInj, hEDisc⟩
    refine ⟨⟨decodeBucketDBase B hBase, cellularity_decode B hBase hCell, ?_⟩⟩
    rw [aleph2In_univ_eq_ord] at hESub
    rw [hasInjectionIn_univ_iff, card_aleph2In_univ] at hEInj
    let E₀ : Set OmegaTwo := (setEquivSubset o₂).symm ⟨E, hESub⟩
    have hE₀Card : #E₀ = Cardinal.aleph.{0} 2 := by
      have hcard := card_setEquivSubset o₂ E₀
      simp only [E₀, Equiv.apply_symm_apply] at hcard
      refine le_antisymm ?_ (hcard ▸ hEInj)
      calc
        #E₀ ≤ #OmegaTwo := Cardinal.mk_set_le E₀
        _ = Cardinal.aleph.{0} 2 := mk_omegaTwo
    refine ⟨E₀, hE₀Card, fun α => ?_⟩
    have hα2 : (toZFSetOrderIso o₂ α : ZFSet.{0}) ∈ aleph2In (Set.univ : Set ZFSet.{0}) := by
      rw [aleph2In_univ_eq_ord]; exact (toZFSetOrderIso o₂ α).property
    obtain ⟨n, hnW, hn⟩ := hEDisc _ hα2
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    refine ⟨k, fun β hβE hβα => ?_⟩
    have hβE' : (toZFSetOrderIso o₂ β : ZFSet.{0}) ∈ E := by
      simpa only [E₀, mem_setEquivSubset_symm] using hβE
    exact toZFSetOrderIso_injective (hn _ hβE' hβα)
  · rintro ⟨W⟩
    refine ⟨encodeBucketDBase W.toFirstCountableOmegaTwoBase, Set.mem_univ _,
      isFirstCountableOmegaTwoBaseIn_encode _, cellularity_encode _ W.cellularity_aleph1, ?_⟩
    obtain ⟨E₀, hE₀Card, hE₀Disc⟩ := W.closedDiscrete_aleph2
    let E : ZFSet.{0} := (setEquivSubset o₂ E₀ : ZFSet.{0})
    refine ⟨E, Set.mem_univ _, ?_, ?_, ?_⟩
    · rw [aleph2In_univ_eq_ord]; exact (setEquivSubset o₂ E₀).property
    · rw [hasInjectionIn_univ_iff, card_aleph2In_univ, card_setEquivSubset, hE₀Card]
    · intro x hx
      rw [aleph2In_univ_eq_ord] at hx
      obtain ⟨α, rfl⟩ := exists_toZFSetOrderIso_eq hx
      obtain ⟨n, hn⟩ := hE₀Disc α
      refine ⟨zfNat.{0} n, zfNat_mem_omega n, fun y hyE hyU => ?_⟩
      obtain ⟨β, hβE, rfl⟩ := mem_setEquivSubset.mp hyE
      rw [apply_encodeBucketDBase, toZFSetOrderIso_mem_setEquivSubset_iff] at hyU
      rw [hn β hβE hyU]

/-- The closed sentence `existsBucketD1Sentence`, read in `ZFSet.{0}`, says
`ExistsBucketD1Witness`. -/
theorem satisfies_existsBucketD1Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) existsBucketD1Sentence ↔ ExistsBucketD1Witness :=
  (satisfies_existsBucketD1Sentence_iff (Set.univ : Set ZFSet.{0})).trans
    existsBucketD1WitnessIn_univ_iff

/-- The closed sentence `existsBucketD2Sentence`, read in `ZFSet.{0}`, says
`ExistsBucketD2Witness`. -/
theorem satisfies_existsBucketD2Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) existsBucketD2Sentence ↔ ExistsBucketD2Witness :=
  (satisfies_existsBucketD2Sentence_iff (Set.univ : Set ZFSet.{0})).trans
    existsBucketD2WitnessIn_univ_iff

/-- **Bucket D Relative Consistency Certificate:** the conjunction
`gchSentence ∧ (existsBucketD1Sentence ∧ existsBucketD2Sentence)`, which in `ZFSet.{0}` says
`GCH.{0} ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness`, holds in a countable transitive model
of ZFC. -/
def gchAndBucketDWitnessesConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness) where
  sentence := gchSentence.and (existsBucketD1Sentence.and existsBucketD2Sentence)
  isSentence := by
    change max gchSentence.freeBound
      (max existsBucketD1Sentence.freeBound existsBucketD2Sentence.freeBound) = 0
    rw [show gchSentence.freeBound = 0 from isSentence_gchSentence,
      show existsBucketD1Sentence.freeBound = 0 from isSentence_existsBucketD1Sentence,
      show existsBucketD2Sentence.freeBound = 0 from isSentence_existsBucketD2Sentence]
    rfl
  faithful := by
    simp only [Satisfies, Realize]
    exact and_congr satisfies_gchSentence_univ_iff
      (and_congr satisfies_existsBucketD1Sentence_univ_iff
        satisfies_existsBucketD2Sentence_univ_iff)
  model := exists_ctm_satisfies_gch_and_bucketD.{0}

/-! ### Axiom Verification -/

assert_standard_axioms gchConsistentWithZFC
assert_standard_axioms gchAndHigherSouslinTrees123ConsistentWithZFC
assert_standard_axioms gchAndBucketDWitnessesConsistentWithZFC

end TopologyByExample.Cardinals
