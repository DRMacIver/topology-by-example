/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.CountableTightness4.Generic
public import TopologyByExample.Forcing.CountableTightness.Proper
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.Proper.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Left-separated sequences in the spaces outside the maximal safe family

Let `Y` be a maximal safe subfamily of a family `X` of spaces, and let `i` be an index outside `Y`.
There are a finite set `v` of indices in `Y` and a promise `f` on `v ∪ {i}` which is not kept by
suitable late points. Some condition `p` in the generic filter contains the restriction of `f` to
`v`. We consider the tuples `t` on `v ∪ {i}` which belong to only countably many boxes of `f` and
whose points at the indices in `v` are given by the filter and do not belong to `p`. For countably
many such tuples, uncountably many boxes of `f` contain all their points at the indices in `v`. So
the points at the index `i` are not dense in any of the closed sets, and we obtain a left-separated
sequence in the space with index `i`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset RowHitting
open FarRelationRows (sup ht pro)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X Y U A : ZFSet.{u}}
variable {a b c e f g i p q s t v w x y z β γ : ZFSet.{u}}

/-! ### Restriction to a smaller set of indices -/

/-- The part of the box `b` at the indices in `v`. -/
def boxPart (V : Set ZFSet.{u}) [TransitiveModel V] (v b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun e ↦ ∃ j ∈ v, ∃ γ ∈ aleph1In V, e = ZFSet.pair j γ) b

theorem pair_mem_boxPart (hγ : γ ∈ aleph1In V) :
    ZFSet.pair i γ ∈ boxPart V v b ↔ ZFSet.pair i γ ∈ b ∧ i ∈ v := by
  refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨i, h, γ, hγ, rfl⟩⟩)
  rintro ⟨j, hj, γ', -, h⟩
  exact (ZFSet.pair_inj.mp h).1 ▸ hj

theorem isFunc_boxPart (hvw : v ⊆ w) (hb : ZFSet.IsFunc w (aleph1In V) b) :
    ZFSet.IsFunc v (aleph1In V) (boxPart V v b) := by
  refine ⟨fun e he ↦ ?_, fun j hj ↦ ?_⟩
  · obtain ⟨-, j, hj, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp he
    exact ZFSet.pair_mem_prod.mpr ⟨hj, hγ⟩
  · obtain ⟨γ, hγ, hu⟩ := hb.2 j (hvw hj)
    have hγ1 := (ZFSet.pair_mem_prod.mp (hb.1 hγ)).2
    exact ⟨γ, (pair_mem_boxPart hγ1).mpr ⟨hγ, hj⟩, fun γ' h ↦ hu γ' (ZFSet.mem_sep.mp h).1⟩

/-- The restriction of the promise `f` to the indices in `v`. -/
def promPart (V : Set ZFSet.{u}) [TransitiveModel V] (X Y v f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun e ↦ ∃ z ∈ aleph1In V, ∃ b ∈ boxes V X, ZFSet.pair z b ∈ f ∧
    e = ZFSet.pair z (boxPart V v b)) (ZFSet.prod (aleph1In V) (boxes V Y))

section Restrict

variable (S : Spaces V X U A) (hY : Y ∈ V) (hYX : Y ⊆ X) (hv : v ∈ b3FinSubsetsIn V Y)

include hY hv in
theorem boxPart_mem (hX : X ∈ V) (hb : b ∈ boxes V X) : boxPart V v b ∈ boxes V Y := by
  obtain ⟨-, hbf⟩ := (mem_boxes hX).mp hb
  refine (mem_boxes hY).mpr ⟨fun e he ↦ ?_, hbf.subset fun _ h ↦ (ZFSet.mem_sep.mp h).1⟩
  obtain ⟨-, j, hj, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp he
  exact ZFSet.pair_mem_prod.mpr ⟨((mem_finSubsetsIn_iff hY).mp hv).1 hj, hγ⟩

include S hY hYX hv

theorem promPart_mem (hvw : v ⊆ w) (hf : f ∈ proms V X U A) (hfw : BoxesOn V X U A w f) :
    promPart V X Y v f ∈ proms V Y U A := by
  have hX := S.index_mem
  have h1 := aleph1In_mem (M := V)
  have hB := boxes_mem (V := V) hX
  obtain ⟨hfV, hfs, -, hfo⟩ := (mem_proms hX).mp hf
  have hvV := trans (b3FinSubsetsIn_mem hY) hv
  refine (mem_proms hY).mpr ⟨?_, ZFSet.sep_subset, ⟨v, hv, fun z hz b' hb' h ↦ ?_⟩, fun γ hγ ↦ ?_⟩
  · have hd : Definable1 V fun e ↦ ∃ z ∈ aleph1In V, ∃ b ∈ boxes V X, ZFSet.pair z b ∈ f ∧
        ∃ b' ∈ boxes V Y, e = ZFSet.pair z b' ∧ (∀ e ∈ b', e ∈ b ∧ ∃ j ∈ v, ∃ γ ∈ aleph1In V,
          e = ZFSet.pair j γ) ∧ ∀ e ∈ b, (∃ j ∈ v, ∃ γ ∈ aleph1In V, e = ZFSet.pair j γ) →
            e ∈ b' := by
      have := boxes_mem (V := V) hY
      zfdef
    refine sep_mem_of_definable (hd.of_iff fun ρ _ ↦ ?_) (pairs_mem hY)
    refine exists_congr fun z ↦ and_congr_right fun _ ↦ exists_congr fun b ↦
      and_congr_right fun hb ↦ and_congr_right fun _ ↦ ⟨?_, fun h ↦
        ⟨_, boxPart_mem hY hv hX hb, h, fun _ h ↦ ZFSet.mem_sep.mp h,
          fun _ h h' ↦ ZFSet.mem_sep.mpr ⟨h, h'⟩⟩⟩
    rintro ⟨b', -, h, h2, h3⟩
    rw [h]
    exact congrArg _ (ZFSet.ext fun e ↦ ⟨fun h ↦ ZFSet.mem_sep.mpr (h2 e h),
      fun h ↦ h3 e (ZFSet.mem_sep.mp h).1 (ZFSet.mem_sep.mp h).2⟩)
  · obtain ⟨-, z', -, b, hb, hzb, he⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h2, h3⟩ := hfw z hz b hb hzb
    exact ⟨isFunc_boxPart hvw h2, fun j hj γ hγ h ↦
      h3 j (hYX hj) γ hγ ((pair_mem_boxPart hγ).mp h).1⟩
  · obtain ⟨z, hz, b, hb, h, -, hγz⟩ := hfo γ hγ
    have hb' := boxPart_mem hY hv hX hb
    exact ⟨z, hz, _, hb', ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hb'⟩, z, hz, b, hb, h,
      rfl⟩, trivial, hγz⟩

end Restrict

/-- A promise can be added to a condition. -/
theorem Spaces.exists_promise (S : Spaces V Y U A) (hp : p ∈ conds V Y U A)
    (hf : f ∈ proms V Y U A) :
    ∃ q ∈ conds V Y U A, CondLe V Y U A q p ∧ f ∈ pro q := by
  have hP := S.proms_mem
  obtain ⟨h1, h2, h3, h4⟩ := mem_conds hp
  obtain ⟨h5, h6, h7⟩ := (mem_ctbl hP).mp h3
  have hfV := trans hP hf
  refine ⟨cond Y U A (sup p) (ht p) (insert f (pro p)), mk_mem.mpr ⟨h1, h2, (mem_ctbl hP).mpr
    ⟨insert_mem hfV h5, fun g hg ↦ ?_, isCountableIn_insert hfV h5 h7⟩, h4⟩, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hg with rfl | hg
    exacts [hf, h6 hg]
  · rw [sup_mk]
  · rw [ht_mk]
  · rw [sup_mk]
    exact Within.of_eq (V := V)
  · intro g hg
    rw [sup_mk, restr_self, pro_mk]
    exact ZFSet.mem_insert_of_mem _ hg
  · rw [pro_mk]
    exact ZFSet.mem_insert _ _

/-! ### The tuples -/

/-- The tuples on `w` which belong to only countably many boxes of `f`. -/
def banned (V : Set ZFSet.{u}) [TransitiveModel V] (X U w f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ¬ Often V X (Within V X U t ∅) f) (tuples V X w)

theorem Spaces.banned_mem (S : Spaces V X U A) (hw : w ∈ V) (hf : f ∈ V) :
    banned V X U w f ∈ V := by
  have hX := S.index_mem
  have h1 := aleph1In_mem (M := V)
  have hB := boxes_mem (V := V) hX
  have h0 := empty_mem V
  refine sep_mem_of_definable ?_ (tuples_mem hX hw)
  unfold Often
  zfdef [S.definable_within]

section Generic

variable {N : CTM.{u}} (S : Spaces N.carrier X U A) (hYX : Y ⊆ X)
  (T : Spaces N.carrier Y U A) (hS : Safe N.carrier Y U A) {G : Set ZFSet.{u}}
  (hG : IsGeneric T.poset G) (hv : v ∈ b3FinSubsetsIn N.carrier Y)
  (hw : w ∈ b3FinSubsetsIn N.carrier X) (hvw : v ⊆ w) (hiw : i ∈ w) (hwv : ∀ j ∈ w, j ∈ v ∨ j = i)
  (hf : f ∈ proms N.carrier X U A) (hfw : BoxesOn N.carrier X U A w f)

/-- The banned tuples whose points at the indices in `v` are given by the filter and are not in the
condition `p`. -/
def labels (N : CTM.{u}) (X U : ZFSet.{u}) (G : Set ZFSet.{u}) (v w f p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∀ j ∈ v, ∀ x ∈ aleph1In N.carrier, ZFSet.pair j x ∈ t →
    Given G (ZFSet.pair j x) ∧ ZFSet.pair j x ∉ sup p) (banned N.carrier X U w f)

include S hS hG hv hw hvw hiw hf in
/-- There are labels with points in all closed sets. -/
theorem exists_label (hn : ∀ a ∈ aleph1In N.carrier, ∃ t ∈ boxes N.carrier X,
      Chooses N.carrier A w a t ∧ ¬ Often N.carrier X (Within N.carrier X U t ∅) f)
    (hp : p ∈ G) (ha : a ∈ aleph1In N.carrier) :
    ∃ t ∈ labels N X U G v w f p, ∃ x ∈ aleph1In N.carrier, ZFSet.pair i x ∈ t ∧ At A i a x := by
  have hX := S.index_mem
  have hY := T.index_mem
  have h1 := aleph1In_mem (M := N.carrier)
  have hA := S.closed_mem
  have hvN := trans (b3FinSubsetsIn_mem hY) hv
  have hiN := trans (trans (b3FinSubsetsIn_mem hX) hw) hiw
  have haN := trans h1 ha
  have hpN := trans T.conds_mem (hG.subset hp)
  have hspN := FarRelationRows.sup_mem hpN
  obtain ⟨hvY, hvf⟩ := (mem_finSubsetsIn_iff hY).mp hv
  have hwX := ((mem_finSubsetsIn_iff hX).mp hw).1
  have hfN := ((mem_proms hX).mp hf).1
  have hBn := S.banned_mem (trans (b3FinSubsetsIn_mem hX) hw) hfN
  obtain ⟨q, hq, ⟨t, ht, h2, x, hx, h3, h4⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ t ∈ banned N.carrier X U w f, (∀ j ∈ v, ∀ x ∈ aleph1In N.carrier,
      ZFSet.pair j x ∈ t → ZFSet.pair j x ∈ sup q ∧ ZFSet.pair j x ∉ sup p) ∧
        ∃ x ∈ aleph1In N.carrier, ZFSet.pair i x ∈ t ∧ At A i a x) (by
      unfold At
      zfdef [FarRelationRows.definable_sup]
      exact fun _ ↦ FarRelationRows.sup_mem) fun q hq hqp ↦ by
    obtain ⟨a', ha', h⟩ := T.exists_add hS hq hv
    obtain ⟨m, hm, ham, ham'⟩ := exists_max ha ha'
    obtain ⟨t, ht, htm, hto⟩ := hn m hm
    have hd {b j x} (hb : b ∈ aleph1In N.carrier) (hbm : b ⊆ m) (hj : j ∈ w)
        (hx : x ∈ aleph1In N.carrier) (hjx : ZFSet.pair j x ∈ t) : At A j b x :=
      S.closed_le (hwX hj) hm hbm hb hx (htm.2 j hj x hx hjx)
    obtain ⟨h2, r, hr, hrq, hrs⟩ := h (boxPart N.carrier v t) (boxPart_mem hY hv hX ht)
      ⟨isFunc_boxPart hvw htm.1, fun j hj x hx h ↦
        hd ha' ham' (hvw hj) hx ((pair_mem_boxPart hx).mp h).1⟩
    obtain ⟨x, hix, -⟩ := htm.1.2 i hiw
    have hx := (ZFSet.pair_mem_prod.mp (htm.1.1 hix)).2
    refine ⟨r, hr, T.le_iff.mpr ⟨hr, hq, hrq⟩, t, ZFSet.mem_sep.mpr ⟨mem_tuples.mpr ⟨ht, htm.1⟩,
      hto⟩, fun j hj y hy hjy ↦ ?_, x, hx, hix, hd ha ham hiw hx hix⟩
    have h3 := (pair_mem_boxPart (V := N.carrier) hy).mpr ⟨hjy, hj⟩
    refine ⟨?_, fun h4 ↦ h2 _ h3 ((T.le_iff.mp hqp).2.2.1 h4)⟩
    rw [hrs]
    exact ZFSet.mem_union.mpr (.inr h3)
  exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, fun j hj x hx hjx ↦
    ⟨⟨q, hq, (h2 j hj x hx hjx).1⟩, (h2 j hj x hx hjx).2⟩⟩, x, hx, h3, h4⟩

include S hG hv hw hiw hwv hf hfw in
/-- The points at the index `i` of countably many labels are not dense in a closed set. -/
theorem labels_apart (hω : aleph1In (N.extend _ hG).carrier = aleph1In N.carrier)
    (hp : p ∈ G) (hpf : promPart N.carrier X Y v f ∈ pro p) (ha : a ∈ aleph1In N.carrier)
    (hc : c ∈ (N.extend _ hG).carrier) (hcc : IsCountableIn (N.extend _ hG).carrier c)
    (hcE : c ⊆ labels N X U G v w f p) (hd : ∀ x ∈ aleph1In N.carrier, At A i a x →
      ∀ γ ∈ aleph1In N.carrier, At U i γ x → ∃ t ∈ c, ∃ y ∈ aleph1In N.carrier,
        ZFSet.pair i y ∈ t ∧ At U i γ y) : False := by
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hX := S.index_mem
  have hY := T.index_mem
  have h1 := aleph1In_mem (M := N.carrier)
  have hvY := ((mem_finSubsetsIn_iff hY).mp hv).1
  have hwX := ((mem_finSubsetsIn_iff hX).mp hw).1
  have hfN := ((mem_proms hX).mp hf).1
  have hct {t} (ht : t ∈ c) : t ∈ tuples N.carrier X w ∧
      ¬ Often N.carrier X (Within N.carrier X U t ∅) f :=
    ZFSet.mem_sep.mp (ZFSet.mem_sep.mp (hcE ht)).1
  obtain ⟨q, hq, hqp, h⟩ := T.exists_common_below hG hω hv hp hc hcc
    (fun t ht ↦ ((mem_boxes hX).mp (mem_tuples.mp (hct ht).1).1).2)
    fun t ht j hj x hx hjx ↦ ((ZFSet.mem_sep.mp (hcE ht)).2 j hj x hx hjx).1
  -- a common bound for the boxes which contain the labels
  obtain ⟨α, hα, hαb⟩ := exists_countable_bound hc hcc (R := fun t γ ↦ ∀ z ∈ aleph1In N.carrier,
    ∀ b ∈ boxes N.carrier X, ZFSet.pair z b ∈ f → Within N.carrier X U t ∅ b → γ ∉ z) (by
      have h1' := hsub h1
      have hB := hsub (boxes_mem (V := N.carrier) hX)
      have hf' := hsub hfN
      have hU := hsub S.open_mem
      have hX' := hsub hX
      have h0 := empty_mem (N.extend _ hG).carrier
      unfold Within At
      zfdef) fun t ht ↦ by
        rw [hω]
        have h2 := (hct ht).2
        unfold Often at h2
        push Not at h2
        obtain ⟨γ, hγ, h2⟩ := h2
        exact ⟨γ, hγ, fun z hz b hb hzb hw ↦ h2 z hz b hb hzb hw⟩
  rw [hω] at hα
  obtain ⟨m, hm, hαm, ham⟩ := exists_max hα ha
  -- a box which contains the points at the indices in `v`
  have hpr := (T.le_iff.mp hqp).2.2.2.2.2 _ hpf
  have hpr' := ((mem_ctbl T.proms_mem).mp (mem_conds (hG.subset hq)).2.2.1).2.1 hpr
  obtain ⟨z, hz, b', -, hzb, -, hmz⟩ := ((mem_proms hY).mp hpr').2.2.2 m hm
  obtain ⟨hzb, hbw⟩ := pair_mem_restr.mp hzb
  obtain ⟨-, z', -, b, hb, hzb', he⟩ := ZFSet.mem_sep.mp hzb
  clear hzb
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hO := isOrdinal_aleph1In (M := N.carrier)
  have hmz' : m ⊆ z := (hO.mem hz).isTransitive _ hmz
  obtain ⟨hbf, hbm⟩ := hfw z hz b hb hzb'
  obtain ⟨γ, hγ, hγu⟩ := hbf.2 i hiw
  have hγ1 := (ZFSet.pair_mem_prod.mp (hbf.1 hγ)).2
  obtain ⟨x, hx, hxz, hxγ⟩ := hbm i (hwX hiw) γ hγ1 hγ
  obtain ⟨t, ht, y, hy, hiy, hyγ⟩ := hd x hx
    (S.closed_le (hwX hiw) hz (fun _ h ↦ hmz' (ham h)) ha hx hxz) γ hγ1 hxγ
  obtain ⟨β, hβ, h2⟩ := hαb t ht
  refine h2 z hz b hb hzb' (fun j _ x' hx' hjx _ γ' hγ' hjγ ↦ ?_) (hmz' (hαm hβ))
  have htf := (mem_tuples.mp (hct ht).1).2
  rcases hwv j (ZFSet.pair_mem_prod.mp (htf.1 hjx)).1 with hj | rfl
  · exact hbw j (hvY hj) x' hx' (h t ht j hj x' hx' hjx)
      ((ZFSet.mem_sep.mp (hcE ht)).2 j hj x' hx' hjx).2 γ' hγ'
        ((pair_mem_boxPart hγ').mpr ⟨hjγ, hj⟩)
  · rw [hγu γ' hjγ, ((pair_mem_func htf).mp hjx).2, ← ((pair_mem_func htf).mp hiy).2]
    exact hyγ

include S hYX hS hG hv hw hvw hiw hwv hf hfw in
/-- **The spaces outside the safe family.** -/
theorem separatedAt_of_unsafe (hP : TotallyProper N.carrier T.poset)
    (hC : Captures N.carrier X U A) (hn : ∀ a ∈ aleph1In N.carrier, ∃ t ∈ boxes N.carrier X,
      Chooses N.carrier A w a t ∧ ¬ Often N.carrier X (Within N.carrier X U t ∅) f) :
    SeparatedAt (N.extend _ hG).carrier U i := by
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hω : aleph1In (N.extend _ hG).carrier = aleph1In N.carrier :=
    proper_preserves_aleph1 _ _ hP.isProperIn hG
  have hX := S.index_mem
  have hY := T.index_mem
  have h1 := aleph1In_mem (M := N.carrier)
  have hwN := trans (b3FinSubsetsIn_mem hX) hw
  have hiX := ((mem_finSubsetsIn_iff hX).mp hw).1 hiw
  have hiN := trans hX hiX
  have hU := S.open_mem
  obtain ⟨p, hp, hpf, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ promPart N.carrier X Y v f ∈ pro q) (by
      have := trans T.proms_mem (promPart_mem S hY hYX hv hvw hf hfw)
      zfdef [FarRelationRows.definable_pro]
      exact fun _ ↦ FarRelationRows.pro_mem) fun q hq _ ↦ by
        obtain ⟨r, hr, hrq, h⟩ := T.exists_promise hq (promPart_mem S hY hYX hv hvw hf hfw)
        exact ⟨r, hr, T.le_iff.mpr ⟨hr, hq, hrq⟩, h⟩
  have hE : labels N X U G v w f p ∈ (N.extend _ hG).carrier := by
    have hg := T.definable_given hG
    have h2 := hsub (trans (b3FinSubsetsIn_mem hY) hv)
    have h3 := hsub h1
    have h4 := hsub (FarRelationRows.sup_mem (trans T.conds_mem (hG.subset hp)))
    exact sep_mem_of_definable (by zfdef [hg])
      (hsub (S.banned_mem hwN ((mem_proms hX).mp hf).1))
  refine separatedAt_of_labels (A := A) (hsub hU) (hsub hiN) hE (fun a ha ↦ ?_)
    fun c hc hcE hcc ↦ ?_
  · rw [hω] at ha ⊢
    exact exists_label S T hS hG hv hw hvw hiw hf hn hp ha
  rw [hω]
  by_contra! hno
  -- the points at the index `i`
  have h1' := hsub h1
  have hiN' := hsub hiN
  let d := ZFSet.sep (fun y ↦ ∃ t ∈ c, ZFSet.pair t y ∈ ZFSet.pairSep (fun t y ↦
    ZFSet.pair i y ∈ t) c (aleph1In N.carrier)) (aleph1In N.carrier)
  have hdm {y} : y ∈ d ↔ y ∈ aleph1In N.carrier ∧ ∃ t ∈ c, ZFSet.pair i y ∈ t := by
    refine ZFSet.mem_sep.trans (and_congr_right fun hy ↦ exists_congr fun t ↦
      and_congr_right fun ht ↦ ?_)
    rw [pair_mem_sep]
    simp [ht, hy]
  have hR : Definable2 (N.extend _ hG).carrier fun t y ↦ ZFSet.pair i y ∈ t := by zfdef
  have hR' : Definable2 (N.extend _ hG).carrier fun t y ↦ ZFSet.pair t y ∈ ZFSet.pairSep
      (fun t y ↦ ZFSet.pair i y ∈ t) c (aleph1In N.carrier) := by
    have := pairSep_mem hR hc h1'
    zfdef
  have hdW : d ∈ (N.extend _ hG).carrier := sep_mem_of_definable (by zfdef [hR']) h1'
  have hdN : d ∈ N.carrier := by
    refine mem_of_countable hP hG hdW (fun _ h ↦ (hdm.mp h).1)
      (CccPrecaliber.isCountableIn_biUnion hc h1' hcc hR' fun t ht ↦ ?_)
    have htW := trans hc ht
    refine CccPrecaliber.isCountableIn_of_finite (sep_mem_of_definable (by zfdef [hR']) h1')
      (Set.Subsingleton.finite fun y hy y' hy' ↦ ?_)
    have htf := (mem_tuples.mp (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp (hcE ht)).1).1).2
    have h2 := (pair_mem_sep.mp (ZFSet.mem_sep.mp hy).2).2.2
    have h3 := (pair_mem_sep.mp (ZFSet.mem_sep.mp hy').2).2.2
    exact ((pair_mem_func htf).mp h2).2.trans ((pair_mem_func htf).mp h3).2.symm
  let C := ZFSet.sep (fun x ↦ ∀ γ ∈ aleph1In N.carrier, ZFSet.pair i (ZFSet.pair γ x) ∈ U →
    ∃ y ∈ d, ZFSet.pair i (ZFSet.pair γ y) ∈ U) (aleph1In N.carrier)
  have hCN : C ∈ N.carrier := sep_mem_of_definable (by zfdef) h1
  obtain ⟨a, ha, h⟩ := hC i hiX C ((mem_powersetIn h1).mpr ⟨hCN, ZFSet.sep_subset⟩)
    (fun x hx hn ↦ by
      have h2 : ¬ ∀ γ ∈ aleph1In N.carrier, ZFSet.pair i (ZFSet.pair γ x) ∈ U →
        ∃ y ∈ d, ZFSet.pair i (ZFSet.pair γ y) ∈ U := fun h ↦ hn (ZFSet.mem_sep.mpr ⟨hx, h⟩)
      push Not at h2
      obtain ⟨γ, hγ, h2, h3⟩ := h2
      refine ⟨γ, hγ, h2, fun y hy hyγ ↦ ?_⟩
      obtain ⟨y', hy', h4⟩ := (ZFSet.mem_sep.mp hy).2 γ hγ hyγ
      exact h3 y' hy' h4) fun z hz ↦ by
      obtain ⟨x, hx, hxz, h2⟩ := hno z hz
      refine ⟨x, ZFSet.mem_sep.mpr ⟨hx, fun γ hγ hxγ ↦ ?_⟩, hxz⟩
      obtain ⟨t, ht, y, hy, hiy, hyγ⟩ := h2 γ hγ hxγ
      exact ⟨y, hdm.mpr ⟨hy, t, ht, hiy⟩, hyγ⟩
  refine labels_apart S T hG hv hw hiw hwv hf hfw hω hp hpf ha hc hcc hcE
    fun x hx hxa γ hγ hxγ ↦ ?_
  obtain ⟨y, hy, hyγ⟩ := (ZFSet.mem_sep.mp (h x hx hxa)).2 γ hγ hxγ
  obtain ⟨hy, t, ht, hiy⟩ := hdm.mp hy
  exact ⟨t, ht, y, hy, hiy, hyγ⟩

end Generic

/-- **The poset for a family of spaces.** In a model of the continuum hypothesis let a family of
spaces satisfy the conditions of `Raw`, and let the closed subsets of the finite products have
countable local pi-bases. Then there is a totally proper poset with the isomorphism condition such
that each space of the family has a left-separated sequence in the extension. -/
theorem Raw.exists_poset {N : CTM.{u}} {I : ZFSet.{u}} (R : Raw N.carrier X U I)
    (hCH : CHIn N.carrier) (hL : LocalPibase N.carrier X U) :
    ∃ (Y A : ZFSet.{u}) (T : Tame N.carrier Y U A), Y ⊆ X ∧
      A ⊆ ZFSet.prod X (ZFSet.prod (aleph1In N.carrier) (aleph1In N.carrier)) ∧
      TotallyProper N.carrier T.poset ∧
      ProperIteration.IsPicIn N.carrier T.poset ∧ ∀ G (hG : IsGeneric T.poset G), ∀ i ∈ X,
        SeparatedAt (N.extend _ hG).carrier U i := by
  obtain ⟨A, Y, hA, S, hC, hYX, S', hm⟩ := R.exists_relevant_subset hCH hL
  have T := S'.tame
  have hP := T.totallyProper
  refine ⟨Y, A, T, hYX, hA, hP, T.isPicIn, fun G hG i hi ↦ ?_⟩
  by_cases hiY : i ∈ Y
  · exact T.separatedAt_of_mem hG S'.safe (proper_preserves_aleph1 _ _ hP.isProperIn hG) hiY
  · obtain ⟨v, hv, w, hw, hn, hiw, hvw, hwv⟩ := hm i hi hiY
    unfold SafeOn at hn
    push Not at hn
    obtain ⟨f, hf, hfw, hn⟩ := hn
    exact separatedAt_of_unsafe S hYX T.toSpaces S'.safe hG hv hw (fun j hj ↦ hvw j hj) hiw hwv hf
      hfw hP hC hn

end TopologyByExample.Forcing.SpacePromise
