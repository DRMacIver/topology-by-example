/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Theorems.ContractibleOrder
import all TopologyByExample.Theorems.ContractibleOrder

/-!
# The two possible open ends of a path-connected ordered space

Match a ray to an initial segment of the long ray by a maximal partial order
isomorphism. When both projections have upper bounds their suprema permit
a further extension by matching arcs. A bounded interval of the domain has
a countable order-dense set, so it cannot cover the entire long ray.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.LongRecognition

variable {X : Type*} [LinearOrder X]

/-- An end is long if every countable set is bounded towards it. -/
def BoundedCountables (X : Type*) [LinearOrder X] : Prop :=
  ∀ ⦃S : Set X⦄, S.Countable → BddAbove S

private structure Match (a : X) (R : Set (X × LongRay)) : Prop where
  start : (a, ⊥) ∈ R
  compare : ∀ p ∈ R, ∀ q ∈ R, p.1 ≤ q.1 ↔ p.2 ≤ q.2
  left : ∀ p ∈ R, ∀ x ∈ Icc a p.1, x ∈ Prod.fst '' R
  right : ∀ p ∈ R, ∀ y ≤ p.2, y ∈ Prod.snd '' R

private theorem maximal_match (a : X) : ∃ R, Maximal (Match a) R := by
  let P := {R : Set (X × LongRay) | Match a R}
  have init : {(a, (⊥ : LongRay))} ∈ P := by
    constructor
    · exact rfl
    · rintro _ (rfl : _ = (a, ⊥)) _ (rfl : _ = (a, ⊥))
      exact iff_of_true le_rfl le_rfl
    · rintro _ (rfl : _ = (a, ⊥)) x ⟨hl, hr⟩
      exact ⟨_, rfl, le_antisymm hl hr⟩
    · rintro _ (rfl : _ = (a, ⊥)) y hy
      exact ⟨_, rfl, le_antisymm bot_le hy⟩
  suffices h : ∀ C ⊆ P, IsChain (· ⊆ ·) C → C.Nonempty →
      ∃ B ∈ P, ∀ T ∈ C, T ⊆ B by
    obtain ⟨R, -, hR⟩ := zorn_subset_nonempty P h _ init
    exact ⟨R, hR⟩
  intro C hc hchain hne
  obtain ⟨S, hs⟩ := hne
  have good (R) (hr : R ∈ C) : Match a R := hc hr
  refine ⟨⋃₀ C, ?_, fun _ ht ↦ subset_sUnion_of_mem ht⟩
  constructor
  · exact mem_sUnion_of_mem (good S hs).start hs
  · intro p hp q hq
    obtain ⟨U, hu, hpu⟩ := mem_sUnion.mp hp
    obtain ⟨V, hv, hqv⟩ := mem_sUnion.mp hq
    rcases hchain.total hu hv with h | h
    · exact (good V hv).compare p (h hpu) q hqv
    · exact (good U hu).compare p hpu q (h hqv)
  · intro p hp x hx
    obtain ⟨U, hu, hpu⟩ := mem_sUnion.mp hp
    exact image_mono (subset_sUnion_of_mem hu) ((good U hu).left p hpu x hx)
  · intro p hp y hy
    obtain ⟨U, hu, hpu⟩ := mem_sUnion.mp hp
    exact image_mono (subset_sUnion_of_mem hu) ((good U hu).right p hpu y hy)

variable {a : X} {R : Set (X × LongRay)}

private theorem Match.ge (h : Match a R) {p} (hp : p ∈ R) : a ≤ p.1 :=
  (h.compare _ h.start _ hp).mpr bot_le

private theorem Match.extend (h : Match a R) {x u : X} {y v : LongRay}
    (hx : IsLUB (Prod.fst '' R) x) (hy : IsLUB (Prod.snd '' R) y)
    (hu : x < u) (hv : y < v) (e : Icc x u ≃o Icc y v) :
    ∃ S, Match a S ∧ R ⊂ S := by
  let G (t : Icc x u) : X × LongRay := (t.val, (e t).val)
  have hxl {p} (hp : p ∈ R) : p.1 ≤ x := hx.1 (mem_image_of_mem _ hp)
  have hyl {p} (hp : p ∈ R) : p.2 ≤ y := hy.1 (mem_image_of_mem _ hp)
  have hat {p} (hp : p ∈ R) : x ≤ p.1 ↔ y ≤ p.2 := by
    constructor
    · intro he
      exact hy.2 (by rintro _ ⟨q, hq, rfl⟩; exact (h.compare _ hq _ hp).mp ((hxl hq).trans he))
    · intro he
      exact hx.2 (by rintro _ ⟨q, hq, rfl⟩; exact (h.compare _ hq _ hp).mpr ((hyl hq).trans he))
  have : Fact (x ≤ u) := ⟨hu.le⟩
  have : Fact (y ≤ v) := ⟨hv.le⟩
  refine ⟨R ∪ range G, ?_, subset_union_left, fun hs ↦
    hu.not_ge (hxl (hs (.inr (mem_range_self (f := G) ⊤))))⟩
  constructor
  · exact .inl h.start
  · rintro p (hp | ⟨t, rfl⟩) q (hq | ⟨s, rfl⟩)
    · exact h.compare _ hp _ hq
    · exact iff_of_true ((hxl hp).trans s.property.1) ((hyl hp).trans (e s).property.1)
    · change t.val ≤ q.1 ↔ (e t).val ≤ q.2
      constructor
      · intro ht
        have he : t = ⊥ := Subtype.ext (le_antisymm (ht.trans (hxl hq)) t.property.1)
        rw [he, e.map_bot]
        exact (hat hq).mp (t.property.1.trans ht)
      · intro ht
        have he : e t = ⊥ := Subtype.ext (le_antisymm (ht.trans (hyl hq)) (e t).property.1)
        have ht' := (hat hq).mpr ((e t).property.1.trans ht)
        rw [e.injective (he.trans e.map_bot.symm)]
        exact ht'
    · exact e.le_iff_le.symm
  · rintro p (hp | ⟨t, rfl⟩) z hz
    · exact image_mono subset_union_left (h.left _ hp z hz)
    rcases lt_or_ge z x with hzx | hzx
    · obtain ⟨_, ⟨q, hq, rfl⟩, hqz⟩ := hx.exists_between hzx
      exact image_mono subset_union_left (h.left _ hq z ⟨hz.1, hqz.1.le⟩)
    · exact ⟨G ⟨z, hzx, hz.2.trans t.property.2⟩, .inr (mem_range_self _), rfl⟩
  · rintro p (hp | ⟨t, rfl⟩) z hz
    · exact image_mono subset_union_left (h.right _ hp z hz)
    rcases lt_or_ge z y with hzy | hzy
    · obtain ⟨_, ⟨q, hq, rfl⟩, hqz⟩ := hy.exists_between hzy
      exact image_mono subset_union_left (h.right _ hq z hqz.1.le)
    · let w : Icc y v := ⟨z, hzy, hz.trans (e t).property.2⟩
      exact ⟨G (e.symm w), .inr (mem_range_self _),
        congrArg Subtype.val (e.apply_symm_apply w)⟩

private theorem Match.iso (h : Match a R) (hR : ¬BddAbove (Prod.fst '' R))
    {T : Set LongRay} (he : Prod.snd '' R = T) : Nonempty (Ici a ≃o T) := by
  have graph (x : Ici a) : ∃ y : T, (x.val, y.val) ∈ R := by
    obtain ⟨_, ⟨p, hp, rfl⟩, hx⟩ := not_bddAbove_iff.mp hR x.val
    obtain ⟨q, hq, hqx⟩ := h.left _ hp _ ⟨x.property, hx.le⟩
    exact ⟨⟨q.2, he.le (mem_image_of_mem _ hq)⟩, hqx ▸ hq⟩
  choose f hf using graph
  have hmono : StrictMono f := fun x y hxy ↦
    lt_of_not_ge fun he' ↦ hxy.not_ge ((h.compare _ (hf y) _ (hf x)).mpr he')
  refine ⟨hmono.orderIsoOfSurjective f fun y ↦ ?_⟩
  obtain ⟨p, hp, hy⟩ := he.ge y.property
  let x : Ici a := ⟨p.1, h.ge hp⟩
  refine ⟨x, Subtype.ext ?_⟩
  rw [← hy]
  exact le_antisymm ((h.compare _ (hf x) _ hp).mp le_rfl) ((h.compare _ hp _ (hf x)).mp le_rfl)

private theorem Match.bdd (h : Match a R)
    {S : Set X} (hs : S.Countable) :
    BddAbove (Prod.snd '' (R ∩ Prod.fst ⁻¹' S)) := by
  have hm : MapsTo Prod.fst (R ∩ Prod.fst ⁻¹' S) S := fun _ hp ↦ hp.2
  have hi : InjOn Prod.fst (R ∩ Prod.fst ⁻¹' S) := by
    intro p hp q hq he
    exact Prod.ext he (le_antisymm ((h.compare _ hp.1 _ hq.1).mp he.le)
      ((h.compare _ hq.1 _ hp.1).mp he.ge))
  exact LongRay.bddAbove_of_countable ((hm.countable_of_injOn hi hs).image _)

private theorem Match.bdd_right_of_short (h : Match a R)
    (hR : ¬BddAbove (Prod.fst '' R)) (hs : ¬BoundedCountables X) :
    BddAbove (Prod.snd '' R) := by
  unfold BoundedCountables at hs
  push Not at hs
  obtain ⟨S, hS, hu⟩ := hs
  obtain ⟨u, hb⟩ := h.bdd hS
  refine ⟨u, ?_⟩
  rintro _ ⟨p, hp, rfl⟩
  obtain ⟨x, hx, hpx⟩ := not_bddAbove_iff.mp hu p.1
  obtain ⟨_, ⟨q, hq, rfl⟩, hxq⟩ := not_bddAbove_iff.mp hR x
  obtain ⟨r, hr, hrx⟩ := h.left _ hq _ ⟨(h.ge hp).trans hpx.le, hxq.le⟩
  exact ((h.compare _ hp _ hr).mp (hpx.le.trans hrx.ge)).trans
    (hb (mem_image_of_mem _ ⟨hr, show r.1 ∈ S from hrx.symm ▸ hx⟩))

private theorem Match.unbdd_right_of_long (h : Match a R)
    (hR : ¬BddAbove (Prod.fst '' R)) (hl : BoundedCountables X) :
    ¬BddAbove (Prod.snd '' R) := by
  rintro ⟨v, hv⟩
  obtain ⟨D, hd, hd'⟩ := LongRay.exists_countable_dense_Iic v
  have hm : MapsTo Prod.snd (R ∩ Prod.snd ⁻¹' D) D := fun _ hp ↦ hp.2
  have hi : InjOn Prod.snd (R ∩ Prod.snd ⁻¹' D) := by
    intro p hp q hq he
    exact Prod.ext (le_antisymm ((h.compare _ hp.1 _ hq.1).mpr he.le)
      ((h.compare _ hq.1 _ hp.1).mpr he.ge)) he
  obtain ⟨u, hb⟩ := hl ((hm.countable_of_injOn hi hd).image Prod.fst)
  obtain ⟨_, ⟨p, hp, rfl⟩, hup⟩ := not_bddAbove_iff.mp hR u
  obtain ⟨_, ⟨q, hq, rfl⟩, hpq⟩ := not_bddAbove_iff.mp hR p.1
  have lt : p.2 < q.2 := lt_of_not_ge fun he ↦ hpq.not_ge ((h.compare _ hq _ hp).mpr he)
  obtain ⟨y, hy, hpy, hyq⟩ := hd' _ _ lt (hv (mem_image_of_mem _ hq))
  obtain ⟨r, hr, hry⟩ := h.right _ hq y hyq.le
  exact hup.not_ge (((h.compare _ hp _ hr).mpr (hpy.le.trans hry.ge)).trans
    (hb (mem_image_of_mem _ ⟨hr, show r.2 ∈ D from hry.symm ▸ hy⟩)))

variable [TopologicalSpace X] [OrderTopology X] [PathPreconnectedSpace X]

/-- A path covering the interval gives a countable order-dense subset. -/
theorem dense_interval (a b : X) :
    ∃ D : Set X, D.Countable ∧ ∀ x y, a ≤ x → x < y → y ≤ b → ∃ d ∈ D, x < d ∧ d < y := by
  obtain ⟨γ⟩ := PathPreconnectedSpace.joined a b
  obtain ⟨Q, hq, hd⟩ := exists_countable_dense unitInterval
  refine ⟨γ '' Q, hq.image _, fun x y hx hxy hy ↦ ?_⟩
  have : DenselyOrdered X := denselyOrdered_of_preconnected
  obtain ⟨z, hz, hz'⟩ := exists_between hxy
  obtain ⟨t, rfl⟩ := (isPreconnected_range γ.continuous).Icc_subset
    ⟨0, γ.source⟩ ⟨1, γ.target⟩ (show z ∈ Icc a b from
      ⟨hx.trans hz.le, hz'.le.trans hy⟩)
  obtain ⟨s, hs, hs'⟩ := hd.inter_nhds_nonempty
    (γ.continuous.continuousAt.preimage_mem_nhds (isOpen_Ioo.mem_nhds ⟨hz, hz'⟩))
  exact ⟨_, mem_image_of_mem _ hs, hs'⟩

private theorem Match.unbounded [NoMaxOrder X] (h : Maximal (Match a) R) :
    ¬BddAbove (Prod.fst '' R) := by
  intro hb
  have hR := h.1
  obtain ⟨b, hbx⟩ := hb
  obtain ⟨D, hd, hd'⟩ := dense_interval a b
  obtain ⟨c, hc⟩ := hR.bdd hd
  have hy : BddAbove (Prod.snd '' R) := by
    by_contra hn
    obtain ⟨_, ⟨p, hp, rfl⟩, hcp⟩ := not_bddAbove_iff.mp hn c
    obtain ⟨_, ⟨q, hq, rfl⟩, hpq⟩ := not_bddAbove_iff.mp hn p.2
    have lt : p.1 < q.1 := lt_of_not_ge fun he ↦ hpq.not_ge ((hR.compare _ hq _ hp).mp he)
    obtain ⟨x, hx, hpx, hxq⟩ := hd' _ _ (hR.ge hp) lt (hbx (mem_image_of_mem _ hq))
    obtain ⟨r, hr, hrx⟩ := hR.left _ hq x ⟨(hR.ge hp).trans hpx.le, hxq.le⟩
    exact hcp.not_ge (((hR.compare _ hp _ hr).mp (hpx.le.trans hrx.ge)).trans
      (hc (mem_image_of_mem _ ⟨hr, show r.1 ∈ D from hrx.symm ▸ hx⟩)))
  have : Nonempty X := ⟨a⟩
  let := conditionallyCompleteLinearOrderOfExistsIsLUB X fun _ ↦ exists_isLUB_of_preconnected
  obtain ⟨x, hx⟩ := exists_isLUB_of_preconnected
    ⟨a, mem_image_of_mem Prod.fst hR.start⟩ (show BddAbove (Prod.fst '' R) from ⟨b, hbx⟩)
  obtain ⟨y, hy'⟩ := LongRay.exists_isLUB _ ⟨⊥, mem_image_of_mem Prod.snd hR.start⟩ hy
  obtain ⟨u, hu⟩ := exists_gt x
  obtain ⟨v, hv⟩ := exists_gt y
  obtain ⟨_, hd₁, hd₂⟩ := dense_interval x u
  obtain ⟨_, hd₃, hd₄⟩ := LongRay.exists_countable_dense y v
  obtain ⟨e⟩ := nonempty_orderIso_Icc_of_countable_dense hu hd₁ hd₂
  obtain ⟨f⟩ := nonempty_orderIso_Icc_of_countable_dense hv hd₃ hd₄
  obtain ⟨S, hS, hs, hn⟩ := hR.extend hx hy' hu hv (e.trans f.symm)
  exact hn (h.2 hS hs)

/-- A proper initial segment of the long ray without a maximum is short. -/
theorem initialChart {v : LongRay} (hv : ⊥ < v) :
    Nonempty (Iio v ≃o Ico (0 : ℝ) 1) := by
  obtain ⟨_, hd, h⟩ := LongRay.exists_countable_dense ⊥ v
  obtain ⟨e⟩ := nonempty_orderIso_Icc_of_countable_dense hv hd h
  have : Fact ((⊥ : LongRay) ≤ v) := ⟨hv.le⟩
  have : Fact ((0 : ℝ) ≤ 1) := ⟨zero_le_one⟩
  let i (x : Iio v) : Icc ⊥ v := ⟨x, bot_le, x.property.le⟩
  have lt (x : Iio v) : e (i x) < ⊤ := by
    rw [← e.map_top]
    exact e.strictMono (show i x < ⊤ from x.property)
  let f (x : Iio v) : Ico (0 : ℝ) 1 := ⟨e (i x), (e (i x)).property.1, lt x⟩
  have mono : StrictMono f := fun _ _ h ↦ e.strictMono h
  refine ⟨mono.orderIsoOfSurjective f fun y ↦ ?_⟩
  let t : Icc (0 : ℝ) 1 := ⟨y, y.property.1, y.property.2.le⟩
  have ht := e.symm.strictMono (show t < ⊤ from y.property.2)
  rw [e.symm.map_top] at ht
  exact ⟨⟨e.symm t, ht⟩, Subtype.ext
    (congrArg (fun z : Icc (0 : ℝ) 1 ↦ z.val) (e.apply_symm_apply t))⟩

variable [NoMaxOrder X]

/-- A side on which every countable set is bounded is a long ray. -/
theorem long_end (a : X) (hl : BoundedCountables X) : Nonempty (Ici a ≃o LongRay) := by
  obtain ⟨R, hm⟩ := maximal_match a
  have hu := Match.unbounded hm
  have hv := hm.1.unbdd_right_of_long hu hl
  have he : Prod.snd '' R = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨_, ⟨p, hp, rfl⟩, hy⟩ := not_bddAbove_iff.mp hv y
    exact hm.1.right _ hp y hy.le
  obtain ⟨e⟩ := hm.1.iso hu he
  exact ⟨e.trans OrderIso.Set.univ⟩

/-- A countably cofinal side without an endpoint is a half-open real interval. -/
theorem short_end (a : X) (hs : ¬BoundedCountables X) :
    Nonempty (Ici a ≃o Ico (0 : ℝ) 1) := by
  obtain ⟨R, hm⟩ := maximal_match a
  have hu := Match.unbounded hm
  have hv := hm.1.bdd_right_of_short hu hs
  obtain ⟨v, hl⟩ := LongRay.exists_isLUB _ ⟨⊥, mem_image_of_mem Prod.snd hm.1.start⟩ hv
  have he : Prod.snd '' R = Iio v := by
    apply Subset.antisymm
    · rintro _ ⟨p, hp, rfl⟩
      obtain ⟨_, ⟨q, hq, rfl⟩, hpq⟩ := not_bddAbove_iff.mp hu p.1
      have h : p.2 < q.2 := lt_of_not_ge fun he ↦ hpq.not_ge ((hm.1.compare _ hq _ hp).mpr he)
      exact h.trans_le (hl.1 (mem_image_of_mem _ hq))
    · intro y hy
      obtain ⟨_, ⟨p, hp, rfl⟩, h, -⟩ := hl.exists_between hy
      exact hm.1.right _ hp _ h.le
  obtain ⟨e⟩ := hm.1.iso hu he
  obtain ⟨f⟩ := initialChart (show ⊥ < v from he.le (mem_image_of_mem _ hm.1.start))
  exact ⟨e.trans f⟩

end TopologyByExample.LongRecognition
