/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.OrdinalCovering
import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Order.Sum.Order

/-!
# Linear orderability of subspaces of ordinals

In the inherited well order a limit point may have become isolated. Call this
a gap. Starting at selected gaps, reverse intervals ending just before the
next gap. Each reversal repairs one or two cuts. The first cut has neither
a last point below nor a first point above, and the second has adjacent
endpoints. The new order induces the given subspace topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Subspaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace OrdinalOrder

/-! ## A criterion for the order topology -/

private def Test (r : X → X → Prop) (s : Set X) : Prop :=
  s = univ ∨ ∃ a, s = {x | r a x} ∨ s = {x | r x a}

private def Windows (r : X → X → Prop) : Prop :=
  ∀ x : X, ∀ U ∈ 𝓝 x, ∃ A B, Test r A ∧ Test r B ∧ x ∈ A ∧ x ∈ B ∧ A ∩ B ⊆ U

private theorem of_windows [o : LinearOrder X]
    (ho : ∀ x : X, IsOpen (Ioi x) ∧ IsOpen (Iio x))
    (hb : Windows ((· < ·) : X → X → Prop)) : OrderTopology X := by
  have ht (s : Set X) (hs : Test ((· < ·) : X → X → Prop) s) :
      @IsOpen X (Preorder.topology X) s := by
    rcases hs with rfl | ⟨a, ha⟩
    · exact @isOpen_univ X (Preorder.topology X)
    exact GenerateOpen.basic _ ⟨a, ha⟩
  refine ⟨?_⟩
  apply le_antisymm
  · apply le_generateFrom_iff_subset_isOpen.mpr
    rintro _ ⟨x, rfl | rfl⟩
    · exact (ho x).1
    exact (ho x).2
  intro U hu
  refine (@isOpen_iff_forall_mem_open X (Preorder.topology X) U).mpr fun x hx ↦ ?_
  obtain ⟨A, B, ha, hb, hxa, hxb, hs⟩ := hb x U (hu.mem_nhds hx)
  exact ⟨A ∩ B, hs, @IsOpen.inter X (Preorder.topology X) A B (ht A ha) (ht B hb), hxa, hxb⟩

private theorem from_relation (o : LinearOrder X) (r : X → X → Prop)
    (he : ∀ x y, x < y ↔ r x y)
    (ho : ∀ x : X, IsOpen {y | r x y} ∧ IsOpen {y | r y x}) (hb : Windows r) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  have heq : ((· < ·) : X → X → Prop) = r := funext fun x ↦ funext fun y ↦ propext (he x y)
  subst r
  exact ⟨o, of_windows ho hb⟩

section Intervals

variable [LinearOrder X]

/-- Closed initial segments are open and the neighbourhoods approach from the left. -/
private structure LeftBasis (X : Type*) [TopologicalSpace X] [LinearOrder X] : Prop where
  clopen : ∀ x : X, IsClopen (Iic x)
  refine : ∀ x : X, ∀ U ∈ 𝓝 x, IsOpen {x} ∨ ∃ a < x, Ioc a x ⊆ U

private def Gap (x : X) : Prop :=
  IsOpen {x} ∧ (∃ a, a < x) ∧ ∀ a < x, ∃ b, a < b ∧ b < x

private theorem LeftBasis.open_Ioi (h : LeftBasis X) (x : X) : IsOpen (Ioi x) := by
  simpa using (h.clopen x).isClosed.isOpen_compl

private theorem LeftBasis.open_Iio (h : LeftBasis X) (x : X) : IsOpen (Iio x) :=
  isOpen_iff_forall_mem_open.mpr fun y hy ↦
    ⟨Iic y, fun _ hz ↦ lt_of_le_of_lt hz hy, (h.clopen y).isOpen, le_rfl⟩

private theorem LeftBasis.open_tail (h : LeftBasis X) {x : X} (hx : Gap x) : IsOpen (Ici x) := by
  rw [← insert_Ioi]
  exact hx.1.union (h.open_Ioi x)

private theorem LeftBasis.narrow (h : LeftBasis X) {x : X} (hx : ¬Gap x)
    {U : Set X} (hu : U ∈ 𝓝 x) : Iic x ⊆ U ∨ ∃ a < x, Ioc a x ⊆ U := by
  rcases h.refine x U hu with hi | ha
  · by_cases hp : ∃ a, a < x
    · have hn : ¬ ∀ a < x, ∃ b, a < b ∧ b < x := fun he ↦ hx ⟨hi, hp, he⟩
      push Not at hn
      obtain ⟨a, ha, he⟩ := hn
      refine Or.inr ⟨a, ha, fun b hb ↦ ?_⟩
      exact (le_antisymm hb.2 (he b hb.1)).symm ▸ mem_of_mem_nhds hu
    refine Or.inl fun y hy ↦ ?_
    exact (le_antisymm hy (le_of_not_gt fun h ↦ hp ⟨y, h⟩)).symm ▸ mem_of_mem_nhds hu
  exact Or.inr ha

/-! ## Selecting and reversing intervals -/

variable [WellFoundedLT X]

/-- A gap is selected unless it immediately follows a selected gap. -/
private noncomputable def picked (x : X) : Prop :=
  wellFounded_lt.fix (C := fun _ : X ↦ Prop) (fun y rec ↦
    Gap y ∧ ¬ ∃ (r : X) (hr : r < y), rec r hr ∧ ∀ d, Gap d → r < d → y ≤ d) x

private theorem picked_iff (x : X) :
    picked x ↔ Gap x ∧ ¬ ∃ r < x, picked r ∧ ∀ d, Gap d → r < d → x ≤ d := by
  rw [picked, WellFounded.fix_eq]
  simp only [picked, exists_prop]

private theorem picked_gap {r : X} (hr : picked r) : Gap r := ((picked_iff _).mp hr).1

private def Band (r x : X) : Prop := picked r ∧ r ≤ x ∧ ∀ d, Gap d → r < d → x < d

private theorem Band.self {r : X} (hr : picked r) : Band r r := ⟨hr, le_rfl, fun _ _ h ↦ h⟩

private theorem Band.bound {x y r s : X} (hx : Band r x) (hy : Band s y) (h : x ≤ y) :
    r ≤ s := le_of_not_gt fun hs ↦ (hy.2.2 r (picked_gap hx.1) hs).not_ge (hx.2.1.trans h)

open Classical in
private noncomputable def key (x : X) : X :=
  if h : ∃ r, Band r x then h.choose else x

private theorem key_spec (x : X) : Band (key x) x ∨ key x = x ∧ ¬ ∃ r, Band r x := by
  classical
  unfold key
  split
  · rename_i h
    exact Or.inl h.choose_spec
  · exact Or.inr ⟨rfl, by assumption⟩

private theorem Band.key_eq {x r : X} (h : Band r x) : key x = r := by
  rcases key_spec x with he | ⟨-, hn⟩
  · exact le_antisymm (he.bound h le_rfl) (h.bound he le_rfl)
  exact (hn ⟨r, h⟩).elim

private theorem key_le (x : X) : key x ≤ x :=
  (key_spec x).elim (·.2.1) fun h ↦ h.1.le

private theorem key_gap {d : X} (hd : Gap d) : key d = d := by
  refine (key_le d).eq_or_lt.resolve_right fun h ↦ ?_
  rcases key_spec d with he | he
  · exact lt_irrefl d (he.2.2 d hd h)
  exact h.ne he.1

private theorem key_mono : Monotone (key : X → X) := by
  intro x y h
  rcases key_spec y with hy | ⟨hy, -⟩
  · by_contra! hn
    have hx : Band (key y) x := ⟨hy.1, hn.le.trans (key_le x),
      fun d hd he ↦ h.trans_lt (hy.2.2 d hd he)⟩
    exact hn.ne hx.key_eq.symm
  exact ((key_le x).trans h).trans_eq hy.symm

private theorem key_key (x : X) : key (key x) = key x := by
  rcases key_spec x with h | ⟨h, -⟩
  · exact key_gap (picked_gap h.1)
  exact congrArg key h

private theorem band_iff {r x : X} (hr : picked r) : Band r x ↔ key x = r := by
  refine ⟨Band.key_eq, fun he ↦ ?_⟩
  rw [← he]
  rcases key_spec x with h | ⟨h, hn⟩
  · exact h
  exact (hn ⟨x, Band.self ((he.symm.trans h) ▸ hr)⟩).elim

private def Plain (x : X) : Prop := ¬ ∃ r, Band r x

private theorem Plain.eq {x : X} (hx : Plain x) : key x = x := by
  rcases key_spec x with h | h
  · exact (hx ⟨_, h⟩).elim
  exact h.1

private theorem Plain.unique {x y : X} (hx : Plain x) (he : key y = key x) : y = x := by
  rcases key_spec y with h | h
  · exact (hx ⟨_, (band_iff h.1).mpr he.symm⟩).elim
  exact h.1.symm.trans (he.trans hx.eq)

private theorem plain_of_gap {d : X} (hd : Gap d) (hn : ¬picked d) : Plain d := by
  rintro ⟨r, hr⟩
  exact hn ((hr.key_eq.symm.trans (key_gap hd)) ▸ hr.1)

/-- Order the blocks by their anchors, reversing the order in each fibre. -/
private def Before (x y : X) : Prop := key x < key y ∨ key x = key y ∧ y < x

private theorem Plain.before {x : X} (hx : Plain x) (y : X) : Before x y ↔ x < y := by
  constructor
  · rintro (h | ⟨he, h⟩)
    · exact lt_of_not_ge fun h' ↦ h.not_ge (key_mono h')
    exact (h.ne (hx.unique he.symm)).elim
  exact fun h ↦ Or.inl ((key_mono h.le).lt_of_ne fun he ↦ h.ne' (hx.unique he.symm))

private theorem Plain.after {x : X} (hx : Plain x) (y : X) : Before y x ↔ y < x := by
  constructor
  · rintro (h | ⟨he, h⟩)
    · exact lt_of_not_ge fun h' ↦ h.not_ge (key_mono h')
    exact (h.ne' (hx.unique he)).elim
  exact fun h ↦ Or.inl ((key_mono h.le).lt_of_ne fun he ↦ h.ne (hx.unique he))

private theorem Band.inside {r x y : X} (h : Band r y) (hx : r ≤ x) (hy : x ≤ y) :
    Band r x := ⟨h.1, hx, fun _ hd hrd ↦ hy.trans_lt (h.2.2 _ hd hrd)⟩

private theorem open_band (h : LeftBasis X) {r : X} (hr : picked r) :
    IsOpen {x | Band r x} := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  change Band r x at hx
  exact ⟨Icc r x, fun _ hy ↦ hx.inside hy.1 hy.2,
    (h.open_tail (picked_gap hr)).inter (h.clopen x).isOpen, hx.2.1, le_rfl⟩

private theorem open_above (h : LeftBasis X) {r : X} (hr : picked r) :
    IsOpen {x | r < key x} := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  have hnot : ¬ Band r x := fun he ↦ (show r < key x from hx).ne' he.key_eq
  have hd : ∃ d, Gap d ∧ r < d ∧ d ≤ x := by
    by_contra! hn
    exact hnot ⟨hr, (show r < key x from hx).le.trans (key_le x), hn⟩
  obtain ⟨d, hd, hrd, hdx⟩ := hd
  refine ⟨Ici d, fun y hy ↦ ?_, h.open_tail hd, hdx⟩
  exact hrd.trans_le ((key_gap hd).symm.le.trans (key_mono hy))

private theorem open_rays (h : LeftBasis X) (x : X) :
    IsOpen {y | Before x y} ∧ IsOpen {y | Before y x} := by
  rcases key_spec x with hx | ⟨-, hx⟩
  · have h₁ : {y | Before x y} = {y | key x < key y} ∪ ({y | Band (key x) y} ∩ Iio x) := by
      ext y
      simp only [Before, mem_ofPred_eq, mem_union, mem_inter_iff, band_iff hx.1, mem_Iio]
      rw [eq_comm]
    have h₂ : {y | Before y x} = Iio (key x) ∪ ({y | Band (key x) y} ∩ Ioi x) := by
      ext y
      have hlt : key y < key x ↔ y < key x := by
        refine ⟨fun he ↦ lt_of_not_ge fun h' ↦ he.not_ge ?_, fun he ↦ (key_le y).trans_lt he⟩
        exact (key_key x).symm.le.trans (key_mono h')
      simp only [Before, mem_ofPred_eq, mem_union, mem_inter_iff, band_iff hx.1, mem_Iio,
        mem_Ioi, hlt]
    rw [h₁, h₂]
    exact ⟨(open_above h hx.1).union ((open_band h hx.1).inter (h.open_Iio x)),
      (h.open_Iio _).union ((open_band h hx.1).inter (h.open_Ioi x))⟩
  change Plain x at hx
  simp only [hx.before, hx.after]
  exact ⟨h.open_Ioi x, h.open_Iio x⟩

/-! ## Open intervals in the new order refine the given neighbourhoods -/

private theorem before_key (a z : X) : Before (key a) z ↔ key a < key z := by
  rw [Before, key_key]
  exact or_iff_left fun he ↦ he.2.not_ge (he.1.le.trans (key_le z))

private theorem below_next {r d z : X} (hr : picked r)
    (hn : ∀ a, Gap a → r < a → d ≤ a) (hz : z < d) : key z ≤ r := by
  rcases le_or_gt z r with h | h
  · exact (key_le z).trans h
  have hb : Band r z := ⟨hr, h.le, fun a ha h' ↦ hz.trans_le (hn a ha h')⟩
  exact hb.key_eq.le

private theorem test_below {r : X} (hr : picked r) :
    Test Before {z | key z ≤ r} := by
  by_cases h : {a | Gap a ∧ r < a}.Nonempty
  · obtain ⟨d, ⟨hd, hrd⟩, hmin⟩ := wellFounded_lt.has_min _ h
    have hn (a : X) (ha : Gap a) (h : r < a) : d ≤ a := le_of_not_gt (hmin a ⟨ha, h⟩)
    have hp : Plain d := plain_of_gap hd fun he ↦
      ((picked_iff _).mp he).2 ⟨r, hrd, hr, hn⟩
    refine Or.inr ⟨d, Or.inr ?_⟩
    ext z
    change key z ≤ r ↔ Before z d
    rw [hp.after]
    refine ⟨fun hz ↦ lt_of_not_ge fun hdz ↦ ?_, below_next hr hn⟩
    exact hrd.not_ge ((key_gap hd).symm.le.trans ((key_mono hdz).trans hz))
  refine Or.inl (eq_univ_of_forall fun z ↦ ?_)
  rcases le_or_gt z r with he | he
  · exact (key_le z).trans he
  have hb : Band r z := ⟨hr, he.le, fun a ha h' ↦ (h ⟨a, ha, h'⟩).elim⟩
  exact hb.key_eq.le

omit [TopologicalSpace X] in
private theorem first_after {x : X} (h : ∃ y, x < y) :
    ∃ y, x < y ∧ ∀ z, x < z → y ≤ z := by
  obtain ⟨y, hy, hm⟩ := wellFounded_lt.has_min (Ioi x) h
  exact ⟨y, hy, fun z hz ↦ le_of_not_gt (hm z hz)⟩

omit [WellFoundedLT X] in
private theorem next_not_gap {x y : X} (hxy : x < y) (hm : ∀ z, x < z → y ≤ z) :
    ¬Gap y := by
  intro h
  obtain ⟨z, hxz, hzy⟩ := h.2.2 x hxy
  exact hzy.not_ge (hm z hxz)

private theorem Plain.test {x : X} (hx : Plain x) : Test Before (Iic x) := by
  by_cases h : ∃ y, x < y
  · obtain ⟨y, hxy, hm⟩ := first_after h
    have hy : Plain y := by
      rintro ⟨r, hr⟩
      have hrx : r ≤ x := le_of_not_gt fun he ↦
        next_not_gap hxy hm ((le_antisymm hr.2.1 (hm r he)) ▸ picked_gap hr.1)
      exact hx ⟨r, hr.inside hrx hxy.le⟩
    refine Or.inr ⟨y, Or.inr ?_⟩
    ext z
    change z ≤ x ↔ Before z y
    rw [hy.after]
    exact ⟨fun hz ↦ hz.trans_lt hxy, fun hz ↦ le_of_not_gt fun he ↦ hz.not_ge (hm z he)⟩
  exact Or.inl (eq_univ_of_forall fun z ↦ le_of_not_gt fun hz ↦ h ⟨z, hz⟩)

private theorem plain_window (h : LeftBasis X) {x : X} (hx : Plain x)
    {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ B, Test Before B ∧ x ∈ B ∧ Iic x ∩ B ⊆ U := by
  by_cases hg : Gap x
  · have hn : ¬picked x := fun he ↦ hx ⟨_, Band.self he⟩
    rw [picked_iff, and_iff_right hg, not_not] at hn
    obtain ⟨r, hrx, hr, hnext⟩ := hn
    have he : key r = r := key_gap (picked_gap hr)
    refine ⟨{z | Before (key r) z}, Or.inr ⟨_, Or.inl rfl⟩,
      (before_key _ _).mpr (by rwa [he, hx.eq]), ?_⟩
    rintro z ⟨hz, hz'⟩
    have hlt := (before_key _ _).mp hz'
    rw [he] at hlt
    have heq := le_antisymm hz (le_of_not_gt fun h' ↦ hlt.not_ge (below_next hr hnext h'))
    exact heq.symm ▸ mem_of_mem_nhds hu
  rcases h.narrow hg hu with hs | ⟨a, ha, hs⟩
  · exact ⟨univ, Or.inl rfl, trivial, inter_subset_left.trans hs⟩
  refine ⟨{z | Before (key a) z}, Or.inr ⟨_, Or.inl rfl⟩,
    (before_key _ _).mpr ((key_le a).trans_lt (ha.trans_eq hx.eq.symm)), ?_⟩
  rintro z ⟨hz, hz'⟩
  exact hs ⟨lt_of_not_ge fun he ↦ ((before_key _ _).mp hz').not_ge (key_mono he), hz⟩

private theorem reversed_window (h : LeftBasis X) {x r : X} (hx : Band r x)
    {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ B, Test Before B ∧ x ∈ B ∧
      ∀ z ∈ B, key z ≤ r ∧ (r ≤ key z → z ≤ x → z ∈ U) := by
  rcases hx.2.1.eq_or_lt with hxr | hrx
  · refine ⟨_, test_below hx.1, hx.key_eq.le, fun z hz' ↦ ⟨hz', fun hz hzx ↦ ?_⟩⟩
    have he := le_antisymm hzx (hxr.symm.le.trans (hz.trans (key_le z)))
    exact he.symm ▸ mem_of_mem_nhds hu
  have hn : ¬Gap x := fun hg ↦ hrx.ne (hx.key_eq.symm.trans (key_gap hg))
  have aux : ∃ a, r ≤ a ∧ a < x ∧ Ioc a x ⊆ U := by
    rcases h.narrow hn hu with hs | ⟨a, ha, hs⟩
    · exact ⟨r, le_rfl, hrx, Ioc_subset_Iic_self.trans hs⟩
    exact ⟨max r a, le_max_left _ _, max_lt hrx ha,
      (Ioc_subset_Ioc_left (le_max_right _ _)).trans hs⟩
  obtain ⟨a, hra, hax, hs⟩ := aux
  have ha := (hx.inside hra hax.le).key_eq
  refine ⟨{z | Before z a}, Or.inr ⟨_, Or.inr rfl⟩,
    Or.inr ⟨hx.key_eq.trans ha.symm, hax⟩, ?_⟩
  rintro z (he | ⟨heq, he⟩)
  · exact ⟨he.le.trans ha.le, fun hz ↦ (he.not_ge (ha.le.trans hz)).elim⟩
  exact ⟨(heq.trans ha).le, fun _ hzx ↦ hs ⟨he, hzx⟩⟩

private theorem windows (h : LeftBasis X) (hn : ∀ d : X, Gap d → NoMaxOrder X) :
    Windows (Before : X → X → Prop) := by
  intro x U hu
  by_cases hp : Plain x
  · obtain ⟨B, hb, hx, hs⟩ := plain_window h hp hu
    exact ⟨Iic x, B, hp.test, hb, le_rfl, hx, hs⟩
  obtain ⟨r, hr⟩ := not_not.mp hp
  obtain ⟨B, hb, hxb, hs⟩ := reversed_window h hr hu
  have := hn r (picked_gap hr.1)
  obtain ⟨y, hxy, hm⟩ := first_after (exists_gt x)
  have hy : Band r y := by
    refine ⟨hr.1, hr.2.1.trans hxy.le, fun d hd hrd ↦ ?_⟩
    exact (hm d (hr.2.2 d hd hrd)).lt_of_ne fun he ↦ next_not_gap hxy hm (he.symm ▸ hd)
  refine ⟨{z | Before y z}, B, Or.inr ⟨_, Or.inl rfl⟩, hb,
    Or.inr ⟨hy.key_eq.trans hr.key_eq.symm, hxy⟩, hxb, ?_⟩
  rintro z ⟨hz, hzb⟩
  obtain ⟨hle, hsub⟩ := hs z hzb
  rcases hz with hl | ⟨he, hl⟩
  · exact (hl.not_ge (hle.trans hy.key_eq.symm.le)).elim
  exact hsub (hy.key_eq.symm.trans he).le (le_of_not_gt fun hz ↦ hl.not_ge (hm z hz))

private noncomputable def code (x : X) : X ×ₗ Xᵒᵈ := toLex (key x, OrderDual.toDual x)

private theorem code_injective : Function.Injective (code : X → X ×ₗ Xᵒᵈ) :=
  fun _ _ h ↦ congrArg (fun z : X ×ₗ Xᵒᵈ ↦ OrderDual.ofDual (ofLex z).2) h

private theorem orderable (h : LeftBasis X) (hn : ∀ d : X, Gap d → NoMaxOrder X) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  refine from_relation (LinearOrder.lift' code code_injective) Before ?_
    (open_rays h) (windows h hn)
  intro x y
  change code x < code y ↔ _
  exact Prod.Lex.toLex_lt_toLex

end Intervals

/-! ## Removing a possible last point -/

private theorem orderable_of_code {Z : Type*} [LinearOrder Z] [WellFoundedLT Z] (f : X → Z)
    (hi : Function.Injective f) (hn : ∀ x, ∃ y, f x < f y)
    (hc : ∀ x, IsClopen {z | f z ≤ f x})
    (hb : ∀ x, ∀ U ∈ 𝓝 x, IsOpen {x} ∨
      ∃ a, f a < f x ∧ {z | f a < f z ∧ f z ≤ f x} ⊆ U) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  let : LinearOrder X := LinearOrder.lift' f hi
  have : WellFoundedLT X := InvImage.wf f wellFounded_lt
  exact orderable ⟨hc, hb⟩ (fun _ _ ↦ ⟨hn⟩)

section Rotate

variable [LinearOrder X]

private def rotate (d x : X) : X ⊕ₗ X :=
  if x < d then toLex (Sum.inr x) else toLex (Sum.inl x)

omit [TopologicalSpace X] in
private theorem rotate_injective (d : X) : Function.Injective (rotate d) := by
  have hi : Function.LeftInverse (fun z : X ⊕ₗ X ↦ Sum.elim id id (ofLex z)) (rotate d) := by
    intro x
    unfold rotate
    split <;> rfl
  exact hi.injective

private theorem rotate_noMax {d : X} (hd : Gap d) (x : X) :
    ∃ y, rotate d x < rotate d y := by
  by_cases hx : x < d
  · obtain ⟨y, hy, hy'⟩ := hd.2.2 x hx
    refine ⟨y, ?_⟩
    rw [rotate, rotate, ite_eq_left hx, ite_eq_left hy']
    exact Sum.Lex.inr_lt_inr_iff.mpr hy
  obtain ⟨y, hy⟩ := hd.2.1
  exact ⟨y, by rw [rotate, rotate, ite_eq_right hx, ite_eq_left hy]
               exact Sum.Lex.inl_lt_inr _ _⟩

private theorem rotate_clopen (h : LeftBasis X) {d : X} (hd : Gap d) (x : X) :
    IsClopen {z | rotate d z ≤ rotate d x} := by
  have ht : IsClopen (Ici d) :=
    ⟨by simpa using (h.open_Iio d).isClosed_compl, h.open_tail hd⟩
  by_cases hx : x < d
  · have he : {z | rotate d z ≤ rotate d x} = Ici d ∪ Iic x := by
      ext z
      by_cases hz : z < d
      · simp [rotate, hx, hz, hz.not_ge]
      simp [rotate, hx, hz, le_of_not_gt hz]
    rw [he]
    exact ht.union (h.clopen x)
  have he : {z | rotate d z ≤ rotate d x} = Ici d ∩ Iic x := by
    ext z
    by_cases hz : z < d
    · simp [rotate, hx, hz, hz.not_ge]
    simp [rotate, hx, hz, le_of_not_gt hz]
  rw [he]
  exact ht.inter (h.clopen x)

omit [TopologicalSpace X] in
private theorem rotate_interval {d a x : X} (ha : a < x) (hs : x < d ∨ d ≤ a) :
    rotate d a < rotate d x ∧
      {z | rotate d a < rotate d z ∧ rotate d z ≤ rotate d x} ⊆ Ioc a x := by
  rcases hs with hx | hd
  · rw [rotate, rotate, ite_eq_left (ha.trans hx), ite_eq_left hx]
    refine ⟨Sum.Lex.inr_lt_inr_iff.mpr ha, ?_⟩
    rintro z ⟨hz, hz'⟩
    by_cases hzd : z < d
    · rw [rotate, ite_eq_left hzd] at hz hz'
      exact ⟨Sum.Lex.inr_lt_inr_iff.mp hz, Sum.Lex.inr_le_inr_iff.mp hz'⟩
    rw [rotate, ite_eq_right hzd] at hz
    exact (Sum.Lex.not_inr_lt_inl hz).elim
  rw [rotate, rotate, ite_eq_right hd.not_gt, ite_eq_right (hd.trans ha.le).not_gt]
  refine ⟨Sum.Lex.inl_lt_inl_iff.mpr ha, ?_⟩
  rintro z ⟨hz, hz'⟩
  by_cases hzd : z < d
  · rw [rotate, ite_eq_left hzd] at hz'
    exact (Sum.Lex.not_inr_le_inl hz').elim
  rw [rotate, ite_eq_right hzd] at hz hz'
  exact ⟨Sum.Lex.inl_lt_inl_iff.mp hz, Sum.Lex.inl_le_inl_iff.mp hz'⟩

/-- When there is a last point and a gap, move the clopen tail beginning
at that gap to the front. This gives a well order without a last point. -/
private theorem orderable_all [WellFoundedLT X] (h : LeftBasis X) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  by_cases hn : ∀ d : X, Gap d → NoMaxOrder X
  · exact orderable h hn
  push Not at hn
  obtain ⟨d, hd, -⟩ := hn
  refine orderable_of_code (rotate d) (rotate_injective d) (rotate_noMax hd)
    (rotate_clopen h hd) ?_
  intro x U hu
  rcases h.refine x U hu with hi | ⟨a, ha, hs⟩
  · exact Or.inl hi
  rcases lt_trichotomy x d with hx | rfl | hx
  · obtain ⟨he, he'⟩ := rotate_interval ha (Or.inl hx)
    exact Or.inr ⟨a, he, he'.trans hs⟩
  · exact Or.inl hd.1
  obtain ⟨he, he'⟩ := rotate_interval (max_lt hx ha) (Or.inr (le_max_left d a))
  exact Or.inr ⟨_, he, he'.trans ((Ioc_subset_Ioc_left (le_max_right _ _)).trans hs)⟩

end Rotate

end OrdinalOrder

open OrdinalOrder in
/-- Every space embedded in an ordinal space admits a compatible linear order. -/
public theorem linearlyOrderable_of_ordinal [hX : OrdinalTopologySpace X] {e : Y → X}
    (he : IsEmbedding e) : ∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder := by
  obtain ⟨o, hw, ht⟩ := hX.out
  let : LinearOrder Y := LinearOrder.lift' e he.injective
  have : WellFoundedLT Y := InvImage.wf e hw
  refine orderable_all ⟨fun y ↦ ?_, fun y U hu ↦ ?_⟩
  · have h : IsClopen (Iic (e y)) := ⟨isClosed_Iic, WellOrderTopology.open_initial _⟩
    exact h.preimage he.continuous
  rw [he.nhds_eq_comap] at hu
  obtain ⟨A, ha, hs⟩ := mem_comap.mp hu
  obtain ⟨V, ⟨⟨hv, hc⟩, hy⟩, hv'⟩ := (nhds_basis_isOpen_ordConnected (e y)).mem_iff.mp ha
  by_cases hn : ∃ z : Y, e z ∈ V ∧ z < y
  · obtain ⟨z, hz, hzy⟩ := hn
    exact Or.inr ⟨z, hzy, fun x hx ↦ hs (hv' (hc.out hz hy ⟨hx.1.le, hx.2⟩))⟩
  have heq : e ⁻¹' (V ∩ Iic (e y)) = {y} := by
    refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr ⟨hy, le_rfl⟩)
    exact le_antisymm (show z ≤ y from hz.2) (le_of_not_gt fun h ↦ hn ⟨z, hz.1, h⟩)
  exact Or.inl (heq ▸ (hv.inter (WellOrderTopology.open_initial _)).preimage he.continuous)

end TopologyByExample.Subspaces
