/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.SouslinExtension.Basic
public import TopologyByExample.Forcing.SouslinPair.Coherent
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Fan

/-!
# Countable predictions in a Souslin extension

The test for a colour reads a countable set of labelled columns of a matrix.
Following Dow and Tall, *Normality versus paracompactness in locally compact
spaces*, Lemma 4.3, a generic colour escapes any such test omitting at least
one colour in each row.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RowEscape

open TransitiveModel CanjarIteration SouslinPair

/-- The code C predicts colour n at a using some column below b. -/
def Hit (R C b a n : ZFSet.{u}) : Prop :=
  ∃ i ∈ b, ZFSet.pair a i ∈ R ∧ ZFSet.pair i n ∈ C

/-- A partial colouring escaping every countable prediction that omits
at least one colour per row. -/
def EscapeAt (M : Set ZFSet.{u}) (w κ : ZFSet.{u}) : Prop :=
  ∀ R ∈ M, ∃ F ∈ M,
    (∀ a ∈ κ, ∀ n ∈ w, ∀ m ∈ w, ZFSet.pair a n ∈ F → ZFSet.pair a m ∈ F → n = m) ∧
    ∀ b ∈ κ, ∀ C ∈ M, (∀ z ∈ C, ∃ i ∈ b, ∃ n ∈ w, z = ZFSet.pair i n) →
      (∀ a ∈ κ, ∃ n ∈ w, ¬ Hit R C b a n) →
      ∃ a ∈ κ, ∃ n ∈ w, ZFSet.pair a n ∈ F ∧ ¬ Hit R C b a n

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S E q f t w d b C n : ZFSet.{u}}

private theorem Fan.start (h : Fan w S E q f) (hf : ZFSet.IsFunc ZFSet.omega S f)
    {n x : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hx : ZFSet.pair n x ∈ f) :
    ∃ r ∈ S, ZFSet.pair ∅ r ∈ f ∧ q ⊆ r ∧ r ⊆ x ∧ Settled S E (dom q) r := by
  obtain ⟨a, -, ha, r, hr, hp, hqr, hs⟩ := h.1
  refine ⟨r, hr, hp, hqr, ?_, (dom_eq_of_isFunc ha).symm ▸ hs⟩
  have hi := isFunction_of_isFunc hf
  rw [← apply_eq_of_mem hi hx, ← apply_eq_of_mem hi hp]
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  have hpair (k : ℕ) := pair_apply_mem hi ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega k)
  clear hx
  induction j with
  | zero => exact fun _ h ↦ h
  | succ j ih =>
    have hxy := (h.2 _ (zfNat_mem_omega j) _ (apply_mem_codomain hf (zfNat_mem_omega j))
      _ (apply_mem_codomain hf (zfNat_mem_omega (j + 1))) (hpair j) (hpair (j + 1))).1
    exact fun _ h ↦ hxy (ih (zfNat_mem_omega j) h)

private theorem Label.above (hl : Label w S f n t) (h : Fan w S E q f)
    (hf : ZFSet.IsFunc ZFSet.omega S f) (hn : n ∈ ZFSet.omega) : q ⊆ t := by
  obtain ⟨_, -, hx, hxt, -⟩ := hl
  obtain ⟨_, -, -, hqr, hrx, -⟩ := h.start hf hn hx
  exact fun _ h ↦ hxt (hrx (hqr h))

private theorem Label.mono (hl : Label w S f n t) {u} (htu : t ⊆ u) : Label w S f n u := by
  obtain ⟨x, hx, hp, hxt, a, ha, hxa, ht⟩ := hl
  exact ⟨x, hx, hp, fun _ h ↦ htu (hxt h), a, ha, hxa, htu ht⟩

private theorem Label.exists_node (hT : IsBinarySouslinTreeIn V S)
    (hf : ZFSet.IsFunc ZFSet.omega S f) {n} (hn : n ∈ ZFSet.omega) :
    ∃ t ∈ S, Label (aleph1In V) S f n t := by
  obtain ⟨x, hx, -⟩ := hf.2 _ hn
  have hs := (ZFSet.pair_mem_prod.mp (hf.1 hx)).2
  obtain ⟨a, ha, hxa⟩ := hT.1 x hs
  have ht := hT.2.2.2.1 x hs (zfNat 1) (zfNat_mem_iff.mpr (by decide))
  rw [dom_eq_of_isFunc hxa] at ht
  exact ⟨_, ht, x, hs, hx, fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inr h),
    a, ha, hxa, ZFSet.mem_insert _ _⟩

private def Chosen (w S B D d a n : ZFSet.{u}) : Prop :=
  ∃ q ∈ S, ZFSet.IsFunc a (zfNat 2) q ∧ ∃ f ∈ D, ZFSet.pair q f ∈ d ∧
    ∃ t ∈ B, Label w S f n t

private def Test (E C b a r n : ZFSet.{u}) : Prop :=
  ∃ i ∈ b, ZFSet.pair r (ZFSet.pair a i) ∈ E ∧ ZFSet.pair i n ∈ C

private def Wins (w S E D d b C t : ZFSet.{u}) : Prop :=
  ∃ a ∈ w, b ⊆ a ∧ ∃ q ∈ S, ZFSet.IsFunc a (zfNat 2) q ∧
  ∃ f ∈ D, ZFSet.pair q f ∈ d ∧ ∃ n ∈ ZFSet.omega, Label w S f n t ∧
  ∃ r ∈ S, r ⊆ t ∧ Settled S E a r ∧
    ((∀ m ∈ ZFSet.omega, Test E C b a r m) ∨ ¬ Test E C b a r n)

private theorem dense (hS : S ∈ V) (hT : IsBinarySouslinTreeIn V S)
    (hd : ZFSet.IsFunc S (funsIn V ZFSet.omega S) d)
    (hF : ∀ q f, ZFSet.pair q f ∈ d → Fan (aleph1In V) S E q f)
    (hb : b ∈ aleph1In V) (hq : q ∈ S) (C : ZFSet.{u}) :
    ∃ t ∈ S, q ⊆ t ∧ Wins (aleph1In V) S E (funsIn V ZFSet.omega S) d b C t := by
  have hq' := hT.isOrdinal_dom hq
  obtain ⟨a, ha, hba, hqa⟩ : ∃ a ∈ aleph1In V, b ⊆ a ∧ dom q ⊆ a := by
    rcases (isOrdinal_aleph1In.mem hb).mem_trichotomous (isOrdinal_aleph1In.mem hq')
      with h | rfl | h
    · exact ⟨_, hq', (isOrdinal_aleph1In.mem hq').isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨_, hq', fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨_, hb, fun _ h ↦ h, (isOrdinal_aleph1In.mem hb).isTransitive _ h⟩
  obtain ⟨p, hp, he, hqp⟩ := hT.2.2.2.2.1 _ hq _ ha hqa
  obtain ⟨a', -, hpa⟩ := hT.1 _ hp
  have ea := (dom_eq_of_isFunc hpa).symm.trans he
  subst a'
  obtain ⟨f, hpf, -⟩ := hd.2 _ hp
  have hf := (ZFSet.pair_mem_prod.mp (hd.1 hpf)).2
  have hff := (mem_funsIn omega_mem hS).mp hf |>.2
  have h := hF p f hpf
  obtain ⟨r, -, hrp, -, -, -⟩ := h.start hff ZFSet.omega_zero
    (pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ ZFSet.omega_zero))
  have hchoose : ∃ n ∈ ZFSet.omega, (∀ m ∈ ZFSet.omega, Test E C b a r m) ∨
      ¬ Test E C b a r n := by
    by_cases hall : ∀ m ∈ ZFSet.omega, Test E C b a r m
    · exact ⟨_, ZFSet.omega_zero, .inl hall⟩
    push Not at hall
    obtain ⟨n, hn, hn'⟩ := hall
    exact ⟨n, hn, .inr hn'⟩
  obtain ⟨n, hn, hn'⟩ := hchoose
  obtain ⟨t, ht, hl⟩ := Label.exists_node hT hff hn
  obtain ⟨x, -, hx, hxt, -⟩ := id hl
  obtain ⟨r', hr', hrp', -, hrx, hs⟩ := h.start hff hn hx
  have her : r' = r := (isFunction_of_isFunc hff).2 _ _ _ hrp' hrp
  subst r'
  exact ⟨_, ht, fun _ hz ↦ hl.above h hff hn (hqp hz), _, ha, hba, p, hp, hpa, f, hf,
    hpf, n, hn, hl, r, hr', fun _ hz ↦ hxt (hrx hz), he ▸ hs, hn'⟩

private theorem def_wins {D} (hS : S ∈ V) (hE : E ∈ V) (hD : D ∈ V)
    (hd : d ∈ V) (hb : b ∈ V) (hC : C ∈ V) :
    Definable1 V (Wins (aleph1In V) S E D d b C) := by
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  unfold Definable1 Wins Label Settled Test
  zfdef

private theorem chosen_mem {D B} (hw : w ∈ V) (hS : S ∈ V) (hB : B ∈ V)
    (hD : D ∈ V) (hd : d ∈ V) :
    ZFSet.pairSep (Chosen w S B D d) w ZFSet.omega ∈ V := by
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  refine pairSep_mem ?_ hw omega_mem
  unfold Definable2 Chosen Label
  zfdef

private theorem same_node {a x y} (hx : Bin a x) (hy : Bin a y) (ht : t ∈ S)
    (hT : IsBinarySouslinTreeIn V S) (hxt : x ⊆ t) (hyt : y ⊆ t) : x = y := by
  obtain ⟨_, -, ht'⟩ := hT.1 t ht
  ext p
  constructor
  · intro hp
    obtain ⟨i, hi, b, -, rfl⟩ := hx.cases hp
    exact hy.mem_of_subset ht' hyt hi (hxt hp)
  · intro hp
    obtain ⟨i, hi, b, -, rfl⟩ := hy.cases hp
    exact hx.mem_of_subset ht' hxt hi (hyt hp)

/-- The colouring principle in any extension by a binary Souslin tree. -/
theorem tree_escape (M : CTM.{u}) (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G) :
    EscapeAt (M.extend _ hG).carrier ZFSet.omega (aleph1In (M.extend _ hG).carrier) := by
  let P := b3SouslinTreePoset S hS hT
  let κ := aleph1In M.carrier
  let N := (M.extend P hG).carrier
  have hκ : κ ∈ M.carrier := aleph1In_mem
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hle := @souslinTreePoset_le_iff M S hS hT
  have heq : aleph1In N = κ := ccc_aleph1In_eq M P (b3SouslinTreePoset_hasCCC S hS hT) hG
  change EscapeAt N _ (aleph1In N)
  rw [heq]
  intro R hR
  obtain ⟨E, hE, hm, he⟩ := exists_decisions M P hG hR (prod_mem hκ hκ)
  obtain ⟨d, hd, hdf, hfan⟩ := fans hS hT hE fun p hp q hq hpq z ↦
    hm p q z (hle.mpr ⟨hq, hp, hpq⟩)
  let D := funsIn M.carrier ZFSet.omega S
  have hD : D ∈ M.carrier := funsIn_mem omega_mem hS
  let B := genericSet P G
  have hB : B ∈ N := genericSet_mem_genericExtension P hG.toIsFilter
  have hg {x} : x ∈ B ↔ x ∈ G := mem_genericSet hG.subset
  let F := ZFSet.pairSep (Chosen κ S B D d) κ ZFSet.omega
  have hF {a n} (ha : a ∈ κ) (hn : n ∈ ZFSet.omega) :
      ZFSet.pair a n ∈ F ↔ Chosen κ S B D d a n := by
    unfold F
    rw [ZFSet.mem_pairSep]
    refine ⟨?_, fun h ↦ ⟨_, ha, _, hn, rfl, h⟩⟩
    rintro ⟨a', -, n', -, eq, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
    exact h
  refine ⟨F, chosen_mem (hsub hκ) (hsub hS) hB (hsub hD) (hsub hd), ?_, ?_⟩
  · intro a ha n hn m hm' hnF hmF
    obtain ⟨q, -, hq, f, hf, hqf, t, ht, hl⟩ := (hF ha hn).mp hnF
    obtain ⟨p, -, hp, g, hg', hpg, u, hu, hl'⟩ := (hF ha hm').mp hmF
    obtain ⟨v, hv, hvt, hvu⟩ := hG.directed (hg.mp ht) (hg.mp hu)
    have hlt := hl.mono (hle.mp hvt).2.2
    have hlu := hl'.mono (hle.mp hvu).2.2
    have hff := ((mem_funsIn omega_mem hS).mp hf).2
    have hgg := ((mem_funsIn omega_mem hS).mp hg').2
    obtain rfl := same_node hq hp (hle.mp hvt).1 hT
      (hlt.above (hfan _ _ hqf) hff hn) (hlu.above (hfan _ _ hpg) hgg hm')
    obtain rfl := (isFunction_of_isFunc hdf).2 _ _ _ hqf hpg
    exact label_unique hT hff (hfan _ _ hqf) hn hm' (hG.subset hv) hlt hlu
  intro b hb C hC hc hmiss
  have hbM := trans hκ hb
  have hCM := souslinTree_subset_mem M hS hT hG hC (prod_mem hbM omega_mem)
    (isCountableIn_prod hbM omega_mem (isCountableIn_of_mem_aleph1In hb) isCountableIn_omega)
    fun z hz ↦ ZFSet.mem_prod.mpr (hc z hz)
  obtain ⟨t, htG, ⟨a, ha, hba, q, hq, hqa, f, hf, hqf, n, hn, hl, r, hr, hrt, hs, hwin⟩, -⟩ :=
    hG.meets_definable_denseBelow hG.one_mem (def_wins hS hE hD hd hbM hCM) fun p hp _ ↦ by
      obtain ⟨t, ht, hpt, hw⟩ := dense hS hT hdf hfan hb hp C
      exact ⟨_, ht, hle.mpr ⟨ht, hp, hpt⟩, hw⟩
  have htest (m) : Test E C b a r m ↔ Hit R C b a m := by
    refine exists_congr fun i ↦ and_congr_right fun hi ↦ and_congr ?_ Iff.rfl
    refine Iff.trans ?_ (he _ (ZFSet.pair_mem_prod.mpr
      ⟨ha, isOrdinal_aleph1In.isTransitive _ hb hi⟩)).symm
    constructor
    · exact fun h ↦ ⟨t, htG, hm r t _ (hle.mpr ⟨hG.subset htG, hr, hrt⟩) h⟩
    rintro ⟨p, hp, h⟩
    obtain ⟨v, hv, hvt, hvp⟩ := hG.directed htG hp
    exact (hs i (hba hi)).resolve_right fun hno ↦ hno v (hG.subset hv)
      (fun _ hz ↦ (hle.mp hvt).2.2 (hrt hz)) (hm _ _ _ hvp h)
  refine ⟨a, ha, n, hn, (hF ha hn).mpr ⟨q, hq, hqa, f, hf, hqf, t, hg.mpr htG, hl⟩, ?_⟩
  obtain ⟨m, hm', hmiss'⟩ := hmiss a ha
  exact fun h ↦ (hwin.resolve_left fun hall ↦ hmiss' ((htest m).mp (hall m hm')))
    ((htest n).mpr h)

end TopologyByExample.Forcing.RowEscape
