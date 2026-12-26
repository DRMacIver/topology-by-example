/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.GuidedIter.Order
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Select
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Suffix

/-!
# Projection, amalgamation, and mixing in a guided iteration

This file transfers the geometric lemmas of `CaptureIteration` to the
`P₀`-parameterized guided iteration: projection along complete embeddings,
amalgamation at agreeing guides over a common prefix, segment dominance, and
uniform mixing along a tail pattern using `Law₀.mix`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Boolean.GuidedIter

open TransitiveModel CapturePatterns CapturePatterns.System CaptureIteration CaptureIteration.Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {P₀ : ForcingPoset V} {C : Plan V true}
variable {i j k f g p q r w p₀ q₀ r₀ x y u e : ZFSet.{u}}
variable {G : Set ZFSet.{u}}

/-- The filter projected to the shorter guided iteration. -/
def project₀ (P₀ : ForcingPoset V) (C : Plan V true) (j : ZFSet.{u})
    (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {z | z ∈ pool₀ P₀ C j ∧ z ∈ G}

/-- Projections compose along nested cuts. -/
theorem project₀_project₀ (P₀ : ForcingPoset V) (C : Plan V true) (h : j ⊆ i) :
    project₀ P₀ C j (project₀ P₀ C i G) = project₀ P₀ C j G :=
  Set.ext fun _ ↦ ⟨fun hz ↦ ⟨hz.1, hz.2.2⟩, fun hz ↦
    ⟨hz.1, mem_pool₀.mpr ((mem_pool₀.mp hz.1).mono h), hz.2⟩⟩

namespace Iter₀

variable (I : Iter₀ P₀ C f i)

/-- Reflect compatibility to a shorter cut by restricting the common extension. -/
theorem compat_of_lift (J : Iter₀ P₀ C f j) (hx : Valid₀ P₀ C j x) (hy : Valid₀ P₀ C j y)
    (h : I.poset.Compat x y) : J.poset.Compat x y := by
  obtain ⟨z, -, hzx, hzy⟩ := h
  have h₁ := I.cut_le J hzx
  have h₂ := I.cut_le J hzy
  rw [hx.cut_eq fun _ hz ↦ hz] at h₁
  rw [hy.cut_eq fun _ hz ↦ hz] at h₂
  exact ⟨_, h₁.mem_left, h₁, h₂⟩

/-- The inclusion of a shorter guided iteration is a complete embedding. -/
def inclusion (J : Iter₀ P₀ C f j) (h : j ⊆ i) : CompleteEmbedding J.poset I.poset where
  fn := idFunc J.poset.P
  fn_mem := idFunc_mem J.poset.P_mem
  isFunc := by
    have hf := (isBijection_idFunc J.poset.P).1.1
    refine ⟨fun z hz ↦ ?_, hf.2⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, I.mem_iff.mpr ((J.mem_iff.mp hb).mono h)⟩
  map_one := eval_id J.poset.one_mem_P
  mono := by
    intro a ha b hb hl
    rw [eval_id ha, eval_id hb]
    exact I.lift_le J h hl
  incompat := by
    intro a ha b hb hn
    rw [eval_id ha, eval_id hb]
    exact fun hc ↦ hn (I.compat_of_lift J (J.mem_iff.mp ha) (J.mem_iff.mp hb) hc)
  reduction := by
    intro a ha
    have ha' := I.mem_iff.mp ha
    refine ⟨_, J.mem_iff.mpr (ha'.cut J.mem), fun b hb hl ↦ ?_⟩
    rw [eval_id hb]
    exact I.restriction_compat J h ha' hl

/-- Projection is the preimage along the inclusion embedding. -/
theorem project₀_eq (J : Iter₀ P₀ C f j) (h : j ⊆ i) :
    project₀ P₀ C j G = (I.inclusion J h).preimage G := by
  ext z
  change z ∈ J.poset.P ∧ z ∈ G ↔ z ∈ J.poset.P ∧ apply (idFunc J.poset.P) z ∈ G
  exact and_congr_right fun hz ↦ by rw [eval_id hz]

/-- The projected filter is generic for the shorter iteration. -/
theorem project₀_generic (J : Iter₀ P₀ C f j) (h : j ⊆ i) (hG : IsGeneric I.poset G) :
    IsGeneric J.poset (project₀ P₀ C j G) := by
  rw [I.project₀_eq J h]
  exact (I.inclusion J h).preimage_isGeneric hG

/-- The generic extension by the projection is an intermediate model. -/
theorem project₀_subset (J : Iter₀ P₀ C f j) (h : j ⊆ i) :
    genericExtension V J.poset.P (project₀ P₀ C j G) ⊆
      genericExtension V I.poset.P G := by
  rw [I.project₀_eq J h]
  exact (I.inclusion J h).genericExtension_subset G

/-- The restriction of any condition in the filter lies in the projection. -/
theorem cut_mem_project₀ (J : Iter₀ P₀ C f j) (h : j ⊆ i) (hG : IsGeneric I.poset G)
    (hx : x ∈ G) : cut₀ j x ∈ project₀ P₀ C j G := by
  have h' := I.mem_iff.mp (hG.subset hx)
  have hl := I.le_cut J h h'
  exact ⟨mem_pool₀.mpr (h'.cut J.mem), hG.upward hx hl.mem_right hl⟩

/-- For two conditions with the same root and guide, choose a common extension
with the same root and guide preserving all coordinates where they agree. -/
theorem meet_same (hp₀ : p₀ ∈ P₀.P) (hp : C.Valid i p) (hq : C.Valid i q)
    (hg : guide p C.indices = guide q C.indices) :
    ∃ r, I.poset.Le (ZFSet.pair p₀ r) (ZFSet.pair p₀ p) ∧
      I.poset.Le (ZFSet.pair p₀ r) (ZFSet.pair p₀ q) ∧
      guide r C.indices = guide p C.indices ∧
      ∀ k ∈ dom r, apply p k = apply q k → apply r k = apply p k := by
  let R (k a : ZFSet.{u}) := (apply p k = apply q k → a = apply p k) ∧
    ∀ v ∈ pool₀ P₀ C k, Test f k v a (apply p k) ∧ Test f k v a (apply q k)
  have hpm := hp.mem
  have hqm := hq.mem
  have hfm := I.book
  have hR : Definable2 V R := by
    unfold R Test
    zfdef [pool₀_def P₀ C, pool₀_internal P₀ C, apply_def (V := V), apply_internal (V := V)]
  have hsel : ∀ k n, ZFSet.pair k n ∈ guide p C.indices →
      ∃ ξ ∈ aleph1In V, R k (ZFSet.pair n ξ) := by
    intro k n hn
    have hk : k ∈ dom p := hp.dom_eq ▸ mem_dom.mpr ⟨n, hn⟩
    have hn' := hg ▸ hn
    have hk' : k ∈ dom q := hq.dom_eq ▸ mem_dom.mpr ⟨n, hn'⟩
    obtain ⟨ξ, hξ, he⟩ := (hp.guide_iff hk).mp hn
    obtain ⟨η, hη, he'⟩ := (hq.guide_iff hk').mp hn'
    have L := I.laws k (hp.bound hk)
    by_cases heq : apply p k = apply q k
    · refine ⟨ξ, hξ, fun _ ↦ he.symm, fun v hv ↦ ?_⟩
      rw [← he, ← heq]
      have hr := L.refl (mem_pool₀.mp hv) (hp.entry hk)
      exact ⟨hr, hr⟩
    obtain ⟨ζ, hζ, hm⟩ := L.meet (pair_mem_guide.mp hn).1 hξ hη
    refine ⟨ζ, hζ, fun h ↦ (heq h).elim, ?_⟩
    rw [he, he']
    exact hm
  obtain ⟨r, hr, hgr, hR'⟩ := C.select (hp.guide_mem I.mem) hR hsel
  have h₁ : dom r = dom p := by rw [← hr.dom_eq, hgr, hp.dom_eq]
  have h₂ : dom r = dom q := by rw [← hr.dom_eq, hgr, hg, hq.dom_eq]
  have hrefl := P₀.le_refl p₀ hp₀
  refine ⟨r, I.le_pair_iff.mpr ⟨hp₀, hr, hp₀, hp, hrefl, fun _ hk ↦ h₁.symm ▸ hk, ?_⟩,
    I.le_pair_iff.mpr ⟨hp₀, hr, hp₀, hq, hrefl, fun _ hk ↦ h₂.symm ▸ hk, ?_⟩,
    hgr, fun k hk ↦ (hR' k hk).1⟩
  · intro k hk
    exact ((hR' k (h₁.symm ▸ hk)).2 _ (mem_pool₀.mpr
      ⟨p₀, _, rfl, hp₀, hr.cut (trans I.mem (hp.bound hk))⟩)).1
  · intro k hk
    exact ((hR' k (h₂.symm ▸ hk)).2 _ (mem_pool₀.mpr
      ⟨p₀, _, rfl, hp₀, hr.cut (trans I.mem (hq.bound hk))⟩)).2

/-- Common extension preserving any common restriction, with guide the union. -/
theorem meet_cut (hp₀ : p₀ ∈ P₀.P) (hp : C.Valid i p) (hq : C.Valid i q)
    (ha : Agree (guide p C.indices) (guide q C.indices))
    (hc : restrict p j = restrict q j) :
    ∃ r, I.poset.Le (ZFSet.pair p₀ r) (ZFSet.pair p₀ p) ∧
      I.poset.Le (ZFSet.pair p₀ r) (ZFSet.pair p₀ q) ∧
      guide r C.indices = guide p C.indices ∪ guide q C.indices ∧
      restrict r j = restrict p j := by
  have hg := hp.guide_union_mem hq ha I.mem
  obtain ⟨p', hp', he, hsub⟩ := hp.enlarge hg fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  obtain ⟨q', hq', he', hsub'⟩ := hq.enlarge hg fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  obtain ⟨r, h₁, h₂, hr, h⟩ := I.meet_same hp₀ hp' hq' (he.trans he'.symm)
  have hr' := (I.le_pair_iff.mp h₁).2.1
  have hg' := hr.trans he
  have hf (k a : ZFSet.{u}) (hk : k ∈ j) (hka : ZFSet.pair k a ∈ p) : apply r k = a := by
    have hka' : ZFSet.pair k a ∈ q :=
      (pair_mem_restrict.mp (show ZFSet.pair k a ∈ restrict q j by
        rw [← hc]; exact pair_mem_restrict.mpr ⟨hka, hk⟩)).1
    have hkr := (I.le_pair_iff.mp h₁).2.2.2.2.2.1 (mem_dom.mpr ⟨a, hsub hka⟩)
    have hpa := apply_eq_of_mem hp'.fn (hsub hka)
    have hqa := apply_eq_of_mem hq'.fn (hsub' hka')
    exact (h k hkr (hpa.trans hqa.symm)).trans hpa
  have hrefl := P₀.le_refl p₀ hp₀
  refine ⟨r, I.poset.le_trans h₁ (I.le_of_subset hp₀ hp₀ hp' hp hrefl hsub),
    I.poset.le_trans h₂ (I.poset.le_refl _ (I.mem_iff.mpr ⟨p₀, _, rfl, hp₀, hq'⟩) |>
      fun _ ↦ I.le_of_subset hp₀ hp₀ hq' hq hrefl hsub'), hg', ?_⟩
  ext z
  constructor
  · intro hz
    obtain ⟨hz, k, hk, a, rfl⟩ := mem_restrict.mp hz
    have hkr := mem_dom.mpr ⟨a, hz⟩
    rw [← hr'.dom_eq, hg'] at hkr
    obtain ⟨n, hn⟩ := mem_dom.mp hkr
    have hkp : k ∈ dom p := by
      rcases ZFSet.mem_union.mp hn with hkp | hkq
      · exact hp.dom_eq ▸ mem_dom.mpr ⟨n, hkp⟩
      obtain ⟨b, hb⟩ := mem_dom.mp (show k ∈ dom q from hq.dom_eq ▸ mem_dom.mpr ⟨n, hkq⟩)
      exact mem_dom.mpr ⟨_, (pair_mem_restrict.mp (show ZFSet.pair k b ∈ restrict p j by
        rw [hc]; exact pair_mem_restrict.mpr ⟨hb, hk⟩)).1⟩
    obtain ⟨b, hb⟩ := mem_dom.mp hkp
    have hab := (apply_eq_of_mem hr'.fn hz).symm.trans (hf k b hk hb)
    exact pair_mem_restrict.mpr ⟨hab.symm ▸ hb, hk⟩
  intro hz
  obtain ⟨hz, k, hk, a, rfl⟩ := mem_restrict.mp hz
  have hkr := (I.le_pair_iff.mp h₁).2.2.2.2.2.1 (mem_dom.mpr ⟨a, hsub hz⟩)
  exact pair_mem_restrict.mpr ⟨hf k a hk hz ▸ pair_apply_mem hr'.fn hkr, hk⟩

/-- Amalgamate over a common stronger prefix, taking the union of the tail guides. -/
theorem meet_over (J : Iter₀ P₀ C f j) (h : j ⊆ i)
    (hp₀ : p₀ ∈ P₀.P) (hp : C.Valid i p) (hq₀ : q₀ ∈ P₀.P) (hq : C.Valid i q)
    (hp' : J.poset.Le (ZFSet.pair r₀ r) (ZFSet.pair p₀ (restrict p j)))
    (hq' : J.poset.Le (ZFSet.pair r₀ r) (ZFSet.pair q₀ (restrict q j)))
    (ha : Agree (restrict (guide p C.indices) (i \ j)) (restrict (guide q C.indices) (i \ j))) :
    ∃ s, I.poset.Le (ZFSet.pair r₀ s) (ZFSet.pair p₀ p) ∧
      I.poset.Le (ZFSet.pair r₀ s) (ZFSet.pair q₀ q) ∧
      restrict s j = r ∧
      restrict (guide s C.indices) (i \ j) =
        restrict (guide p C.indices) (i \ j) ∪ restrict (guide q C.indices) (i \ j) := by
  obtain ⟨hr₀, hr, -, -, -, -, -⟩ := J.le_pair_iff.mp hp'
  have h₁ := hp.splice hr I.mem J.mem h
  have h₂ := hq.splice hr I.mem J.mem h
  have he : restrict (splice i j p r) j = restrict (splice i j q r) j :=
    (splice_cut hr).trans (splice_cut hr).symm
  obtain ⟨s, hsp, hsq, hs, hsr⟩ := I.meet_cut hr₀ h₁ h₂ (agree_splice hr ha) he
  refine ⟨s, I.poset.le_trans hsp (I.splice₀_le J h hp₀ hp hp'),
    I.poset.le_trans hsq (I.splice₀_le J h hq₀ hq hq'), hsr.trans (splice_cut hr), ?_⟩
  have he' (a b : ZFSet.{u}) : restrict (a ∪ b) (i \ j) =
      restrict a (i \ j) ∪ restrict b (i \ j) := by
    ext z
    simp only [mem_restrict, ZFSet.mem_union, or_and_right]
  rw [hs, he', ← guide_restrict, ← guide_restrict, splice_tail hr, splice_tail hr,
    guide_restrict, guide_restrict]

/-- A common prefix in a filter suffices for simultaneous extension over that filter. -/
theorem meet_generic (J : Iter₀ P₀ C f j) (h : j ⊆ i) (hG : IsGeneric J.poset G)
    (hp₀ : p₀ ∈ P₀.P) (hp : C.Valid i p) (hq₀ : q₀ ∈ P₀.P) (hq : C.Valid i q)
    (hp' : ZFSet.pair p₀ (restrict p j) ∈ G) (hq' : ZFSet.pair q₀ (restrict q j) ∈ G)
    (ha : Agree (restrict (guide p C.indices) (i \ j)) (restrict (guide q C.indices) (i \ j))) :
    ∃ s r₀, I.poset.Le (ZFSet.pair r₀ s) (ZFSet.pair p₀ p) ∧
      I.poset.Le (ZFSet.pair r₀ s) (ZFSet.pair q₀ q) ∧
      ZFSet.pair r₀ (restrict s j) ∈ G ∧
      restrict (guide s C.indices) (i \ j) =
        restrict (guide p C.indices) (i \ j) ∪ restrict (guide q C.indices) (i \ j) := by
  obtain ⟨z, hz, hzp, hzq⟩ := hG.directed hp' hq'
  obtain ⟨r₀, r, rfl, -, -⟩ := J.mem_iff.mp (hG.subset hz)
  obtain ⟨s, hsp, hsq, he, hsg⟩ := I.meet_over J h hp₀ hp hq₀ hq hzp hzq ha
  exact ⟨s, r₀, hsp, hsq, he.symm ▸ hz, hsg⟩

/-- Combining comparisons on a prefix and on the remaining coordinates. -/
theorem le_by_tail (J : Iter₀ P₀ C f j) (hp₀ : p₀ ∈ P₀.P) (hq₀ : q₀ ∈ P₀.P)
    (hp : C.Valid i p) (hq : C.Valid i q)
    (hl : J.poset.Le (ZFSet.pair p₀ (restrict p j)) (ZFSet.pair q₀ (restrict q j)))
    (ht : ∀ k ∈ dom q, k ∉ j → k ∈ dom p ∧
      Test f k (ZFSet.pair p₀ (restrict p k)) (apply p k) (apply q k)) :
    I.poset.Le (ZFSet.pair p₀ p) (ZFSet.pair q₀ q) := by
  obtain ⟨-, -, -, -, hle, hd, hc⟩ := J.le_pair_iff.mp hl
  have hdom : dom q ⊆ dom p := by
    intro k hk
    by_cases hj : k ∈ j
    · have hkj := hd (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hj⟩)
      rw [dom_restrict] at hkj
      exact (ZFSet.mem_inter.mp hkj).1
    exact (ht k hk hj).1
  refine I.le_pair_iff.mpr ⟨hp₀, hp, hq₀, hq, hle, hdom, ?_⟩
  intro k hk
  by_cases hj : k ∈ j
  · have := hc k (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hj⟩)
    rw [apply_restrict hp.fn (hdom hk) hj, apply_restrict hq.fn hk hj,
      restrict_twice (J.ord.isTransitive k hj)] at this
    exact this
  exact (ht k hk hj).2

/-- Tests under a condition on the prefix suffice once both prefix requirements are met. -/
theorem dominates_segment (J : Iter₀ P₀ C f j) (hq₀ : q₀ ∈ P₀.P) (hq : C.Valid i q)
    (hm : ∀ k ∈ dom q, k ∉ j → k ∈ dom p ∧ Test f k u (apply p k) (apply q k))
    (hw : I.poset.Le (ZFSet.pair r₀ w) (ZFSet.pair p₀ p))
    (h₀ : J.poset.Le (ZFSet.pair r₀ (restrict w j)) u)
    (h₁ : J.poset.Le (ZFSet.pair r₀ (restrict w j)) (ZFSet.pair q₀ (restrict q j))) :
    I.poset.Le (ZFSet.pair r₀ w) (ZFSet.pair q₀ q) := by
  obtain ⟨hr₀, hw', -, hp, -, hdom, hwp⟩ := I.le_pair_iff.mp hw
  refine I.le_by_tail J hr₀ hq₀ hw' hq h₁ ?_
  intro k hk hkj
  obtain ⟨hkp, he⟩ := hm k hk hkj
  have hkw := hdom hkp
  have K := I.stage k (hq.bound hk)
  have h : j ⊆ k := (K.ord.mem_or_subset J.ord).resolve_left hkj
  have hlu := K.le_cut J h ⟨r₀, _, rfl, hr₀, hw'.cut K.mem⟩
  rw [cut₀_pair, restrict_twice h] at hlu
  obtain ⟨hwk, hu, hwu⟩ := K.le_iff.mp (K.poset.le_trans hlu (K.lift_le J h h₀))
  have L := I.laws k (hq.bound hk)
  exact ⟨hkw, L.trans hwk (hw'.entry hkw) (hp.entry hkp) (hq.entry hk) (hwp k hkp)
    (L.mono hwk hu hwu (hp.entry hkp) (hq.entry hk) he)⟩

/-- A mixed witness fires as soon as its prefix occurs in the generic filter. -/
theorem mem_by_segment (J : Iter₀ P₀ C f j) (hG : IsGeneric I.poset G)
    (_hp₀ : p₀ ∈ P₀.P) (hq₀ : q₀ ∈ P₀.P) (hq : C.Valid i q)
    (hm : ∀ k ∈ dom q, k ∉ j → k ∈ dom p ∧ Test f k u (apply p k) (apply q k))
    (hp : ZFSet.pair p₀ p ∈ G) (hu : u ∈ project₀ P₀ C j G)
    (h₁ : ZFSet.pair q₀ (restrict q j) ∈ G) : ZFSet.pair q₀ q ∈ G := by
  obtain ⟨v, hv, hvu, hvq⟩ := hG.directed hu.2 h₁
  obtain ⟨z, hz, hzp, hzv⟩ := hG.directed hp hv
  obtain ⟨r₀, w, rfl, -, -⟩ := I.mem_iff.mp (hG.subset hz)
  have hwu := I.cut_le J (I.poset.le_trans hzv hvu)
  have hwq := I.cut_le J (I.poset.le_trans hzv hvq)
  rw [cut₀_pair, (mem_pool₀.mp hu.1).cut_eq (fun _ h ↦ h)] at hwu
  rw [cut₀_pair, cut₀_pair, restrict_twice (fun _ h ↦ h : j ⊆ j)] at hwq
  have hqmem : ZFSet.pair q₀ q ∈ I.poset.P := I.mem_iff.mpr ⟨q₀, q, rfl, hq₀, hq⟩
  exact hG.upward hz hqmem (I.dominates_segment J hq₀ hq hm hzp hwu hwq)

/-- Uniformly mix tag functions over a definable family of antichains along a tail guide. -/
theorem mix_tail {MFunc hFunc : ZFSet.{u}} (hg : g ∈ (C.sys.poset I.mem).P)
    (hM : MFunc ∈ V) (hh : hFunc ∈ V)
    (hsub : ∀ k ∈ dom g, apply MFunc k ⊆ pool₀ P₀ C k)
    (hanti : ∀ k ∈ dom g, ∀ u ∈ apply MFunc k, ∀ v ∈ apply MFunc k, u ≠ v →
      ¬ ∃ z ∈ pool₀ P₀ C k, Extends₀ P₀ f z u ∧ Extends₀ P₀ f z v)
    (hfn : ∀ k ∈ dom g, ZFSet.IsFunc (apply MFunc k) (aleph1In V) (apply hFunc k)) :
    ∃ w, C.Valid i w ∧ guide w C.indices = g ∧
      ∀ k ∈ dom w, ∀ u ∈ apply MFunc k,
        Test f k u (apply w k) (ZFSet.pair (apply g k) (apply (apply hFunc k) u)) ∧
        Test f k u (ZFSet.pair (apply g k) (apply (apply hFunc k) u)) (apply w k) := by
  let R (k a : ZFSet.{u}) := ∀ u ∈ apply MFunc k,
    Test f k u a (ZFSet.pair (apply g k) (apply (apply hFunc k) u)) ∧
    Test f k u (ZFSet.pair (apply g k) (apply (apply hFunc k) u)) a
  have hgm := C.sys.internal (System.mem_poset.mp hg).1
  have hfm := I.book
  have hR : Definable2 V R := by
    unfold R Test
    zfdef [apply_def (V := V), apply_internal (V := V)]
  have hsel : ∀ k n, ZFSet.pair k n ∈ g → ∃ ξ ∈ aleph1In V, R k (ZFSet.pair n ξ) := by
    intro k n hn
    have hk := mem_dom.mpr ⟨n, hn⟩
    have hki := (System.mem_poset.mp hg).2 hk
    have hkV := trans I.mem hki
    have hgn : apply g k = n := apply_eq_of_mem (C.sys.function (System.mem_poset.mp hg).1) hn
    have hn' := C.sys.value (System.mem_poset.mp hg).1 hn
    obtain ⟨ζ, hζ, hm⟩ := (I.laws k hki).mix hn' (apply_mem hM hkV) (hsub k hk) (hanti k hk)
      (apply_mem hh hkV) (hfn k hk)
    exact ⟨ζ, hζ, fun u hu ↦ by rw [hgn]; exact hm u hu⟩
  obtain ⟨w, hw, hgw, hR'⟩ := C.select hg hR hsel
  exact ⟨w, hw, hgw, hR'⟩

end Iter₀

end TopologyByExample.Forcing.Boolean.GuidedIter
