/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Spaces.AlteredLongRay
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.ModifiedTelophase

/-!
# Compatible local orders from ray coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore


variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [LinearOrder Y]
  [OrderTopology Y] [DenselyOrdered Y]

private theorem order_on {s : Set X} (p : X) (f : X → Y) (hf : Continuous f) (hi : InjOn f s)
    (ordinary : ∀ x ∈ s, x ≠ p → ∀ U ∈ 𝓝 x, f '' (s ∩ U) ∈ 𝓝 (f x))
    (special : p ∈ s → ∀ U ∈ 𝓝 p, ∃ V ∈ 𝓝 (f p), ∀ z ∈ s, f z ∈ V → z ∈ U)
    (left : p ∈ s → ∀ b < f p, ∃ z ∈ s, f z ∈ Ioo b (f p))
    (right : p ∈ s → ∀ b > f p, ∃ z ∈ s, f z ∈ Ioo (f p) b) :
    ∃ o : LinearOrder s, @OrderTopology s _ o.toPreorder := by
  let g : s → Y := f ∘ Subtype.val
  have hinj : Function.Injective g := fun _ _ h ↦ Subtype.ext (hi (Subtype.property _)
    (Subtype.property _) h)
  have he : IsInducing g := by
    apply isInducing_iff_nhds.mpr
    intro x
    refine le_antisymm (((hf.comp continuous_subtypeVal).tendsto x).le_comap) ?_
    rw [nhds_subtype_eq_comap]
    intro A ha
    obtain ⟨U, hu, hsub⟩ := mem_comap.mp ha
    by_cases h : x.val = p
    · rw [show g x = f p by simp [g, h]]
      rw [h] at hu
      obtain ⟨V, hv, hv'⟩ := special (h ▸ x.property) U hu
      exact mem_comap.mpr ⟨V, hv, fun z hz ↦ hsub (hv' z z.property hz)⟩
    refine mem_comap.mpr ⟨_, ordinary _ x.property h U hu, ?_⟩
    rintro z ⟨y, ⟨hy, hy'⟩, he⟩
    exact hsub (show z.val ∈ U from (hi hy z.property he) ▸ hy')
  let := LinearOrder.lift' g hinj
  refine ⟨inferInstance, ⟨he.eq_induced.trans ?_⟩⟩
  refine (induced_orderTopology' g (fun {_ _} ↦ Iff.rfl) ?_ ?_).topology_eq_generate_intervals
  · rintro ⟨x, hx⟩ b (hb : b < f x)
    have ht : ∃ z ∈ s, f z ∈ Ioo b (f x) := by
      by_cases h : x = p
      · subst x; exact left hx b hb
      have hh : f x ∈ closure (Ioo b (f x)) := by rw [closure_Ioo hb.ne]; exact ⟨hb.le, le_rfl⟩
      obtain ⟨_, ⟨z, ⟨hz, -⟩, rfl⟩, h'⟩ :=
        mem_closure_iff_nhds.mp hh _ (ordinary x hx h _ univ_mem)
      exact ⟨z, hz, h'⟩
    obtain ⟨z, hz, hl, hr⟩ := ht
    exact ⟨⟨z, hz⟩, hr, hl.le⟩
  · rintro ⟨x, hx⟩ b (hb : f x < b)
    have ht : ∃ z ∈ s, f z ∈ Ioo (f x) b := by
      by_cases h : x = p
      · subst x; exact right hx b hb
      have hh : f x ∈ closure (Ioo (f x) b) := by rw [closure_Ioo hb.ne]; exact ⟨le_rfl, hb.le⟩
      obtain ⟨_, ⟨z, ⟨hz, -⟩, rfl⟩, h'⟩ :=
        mem_closure_iff_nhds.mp hh _ (ordinary x hx h _ univ_mem)
      exact ⟨z, hz, h'⟩
    obtain ⟨z, hz, hl, hr⟩ := ht
    exact ⟨⟨z, hz⟩, hl, hr.le⟩

omit [LinearOrder Y] [OrderTopology Y] [DenselyOrdered Y] in
private theorem ordinary_of_open {Z : Type*} [TopologicalSpace Z] {e : Z → X}
    {f : X → Y} (he : Continuous e) (ho : IsOpenMap (f ∘ e)) {s : Set X} (hs : IsOpen s)
    {x : X} (hx : x ∈ s) (hr : x ∈ range e) (U : Set X) (hu : U ∈ 𝓝 x) :
    f '' (s ∩ U) ∈ 𝓝 (f x) := by
  obtain ⟨z, rfl⟩ := hr
  refine mem_of_superset (ho.image_mem_nhds (he.tendsto z (inter_mem (hs.mem_nhds hx) hu))) ?_
  rintro _ ⟨y, hy, rfl⟩
  exact ⟨e y, hy, rfl⟩


open DeletedSequenceOfIntervals in
/-- Away from zero use the punctured line. At zero use the complement
of the deleted intervals, with zero approached from both sides. -/
theorem intervals : LocallyOrderableSpace DeletedSequenceOfIntervals := by
  constructor
  intro x
  let p := toReal.symm 0
  obtain ⟨s, hs, hx, hp⟩ : ∃ s, IsOpen s ∧ x ∈ s ∧
      (p ∈ s → s = toReal ⁻¹' aSetᶜ) := by
    by_cases h : x = p
    · subst x
      exact ⟨_, isOpen_compl_aSet, toReal_symm_zero_notMem, fun _ ↦ rfl⟩
    · exact ⟨_, isOpen_preimage_toReal (isOpen_compl_singleton (x := (0 : ℝ))),
        fun he ↦ h (toReal.injective he), fun k ↦ (k rfl).elim⟩
  refine ⟨s, hs.mem_nhds hx, order_on p toReal continuous_toReal toReal.injective.injOn
    ?_ ?_ ?_ ?_⟩
  · intro y hy hn U hu
    have h : toReal y ≠ 0 := fun he ↦ hn (toReal.injective he)
    rw [toReal.image_eq_preimage_symm]
    exact preimage_mem_nhds h (by simpa using inter_mem (hs.mem_nhds hy) hu)
  · intro h U hu
    obtain ⟨r, hr, ht⟩ := nhds_zero_basis.mem_iff.mp hu
    exact ⟨Ioo (-r) r, Ioo_mem_nhds (neg_lt_zero.mpr hr) hr,
      fun z hz hv ↦ ht ⟨hv, (hp h ▸ hz : z ∈ toReal ⁻¹' aSetᶜ)⟩⟩
  · intro h b hb
    obtain ⟨t, ht, ht'⟩ := exists_between (show b < 0 from hb)
    rw [hp h]
    exact ⟨toReal.symm t, fun hn ↦ (pos_of_mem_aSet hn).not_ge ht'.le, ht, ht'⟩
  · intro h b hb
    obtain ⟨t, ht, ht', hlt⟩ := exists_pos_mem_of_mem_nhds
      ((isOpen_preimage_toReal (isOpen_Iio (a := b))).mem_nhds hb)
    rw [hp h]
    exact ⟨toReal.symm t, ht', ht, hlt⟩

open ModifiedTelophase in
/-- At infinity, deleting one endpoint and the corresponding parity leaves
a cofinal subset of the extended nonnegative reals. -/
theorem modified_telo : LocallyOrderableSpace ModifiedTelophase := by
  constructor
  intro p
  rcases eq_top_or_eq_emb p with ⟨i, rfl⟩ | ⟨x, rfl⟩
  · have cases' (z) (hz : z ∈ S i) : z = top i ∨ ∃ t, z = emb t := by
      rcases eq_top_or_eq_emb z with ⟨j, rfl⟩ | h
      · by_cases h : j = i
        · exact .inl (by rw [h])
        have he : j = !i := by cases j <;> cases i <;> simp_all
        exact (top_not_mem_S i (he ▸ hz)).elim
      exact .inr h
    refine ⟨S i, (isOpen_S i).mem_nhds (top_mem_S i),
      order_on (top i) coord continuous_coord ?_ ?_ ?_ ?_ ?_⟩
    · intro a ha b hb he
      rcases cases' _ ha with rfl | ⟨u, rfl⟩ <;>
        rcases cases' _ hb with rfl | ⟨v, rfl⟩ <;> simp_all only
          [coord_top, coord_emb, ENNReal.coe_ne_top, ENNReal.coe_inj, ENNReal.top_ne_coe]
    · intro z hz he
      exact ordinary_of_open (f := coord) continuous_emb ENNReal.isOpenEmbedding_coe.isOpenMap
        (isOpen_S i) hz (by simpa only [mem_range, eq_comm] using (cases' _ hz).resolve_left he)
    · intro _ U hu
      obtain ⟨a, ha⟩ := exists_of_mem_nhds_top hu
      refine ⟨Ioi (a : ENNReal), Ioi_mem_nhds ENNReal.coe_lt_top, ?_⟩
      intro z hz hk
      rcases cases' z hz with rfl | ⟨t, rfl⟩
      · exact mem_of_mem_nhds hu
      · exact ha _ (ENNReal.coe_lt_coe.mp hk) ((emb_mem_S_iff _ _).mp hz)
    · intro _ b hb
      obtain ⟨a, rfl⟩ := WithTop.ne_top_iff_exists.mp (show b ≠ ⊤ from hb.ne)
      obtain ⟨y, hy, -, hn⟩ := exists_btwn_ne_nat (lt_add_one a)
      exact ⟨emb y, emb_mem_S_of_ne hn i, ENNReal.coe_lt_coe.mpr hy, ENNReal.coe_lt_top⟩
    · exact fun _ _ h ↦ (not_top_lt h).elim
  · have := LocallyOrderableSpace.of_orderable (X := NNReal) ⟨inferInstance, inferInstance⟩
    exact LocallyOrderableSpace.image isOpenEmbedding_emb x

open AlteredLongRay LongRay Prod.Lex in
/-- The positive portions of the ordinal blocks and the top point form
an orderable neighbourhood. -/
theorem altered : LocallyOrderableSpace AlteredLongRay := by
  constructor
  intro p
  rcases eq_infty_or_exists p with rfl | ⟨x, rfl⟩
  · obtain ⟨e, he, he'⟩ := ClosedLongRay.exists_homeomorph_withTop
    let f := e ∘ toClosedLongRay
    have htop : f infty = ⊤ := he'
    have hcoe (z : LongRay) : f (ofLongRay z) = z := he _
    have hopen : IsOpenMap (f ∘ ofLongRay) := by
      rw [show f ∘ ofLongRay = WithTop.some from funext hcoe]
      exact WithTop.isOpenEmbedding_coe.isOpenMap
    refine ⟨U ⊥, (isOpen_U _).mem_nhds (mem_insert _ _),
      order_on infty f (e.continuous.comp continuous_toClosedLongRay)
        (e.injective.comp toClosedLongRay_injective).injOn ?_ ?_ ?_ ?_⟩
    · intro z hz hn
      obtain ⟨y, rfl⟩ := (eq_infty_or_exists z).resolve_left hn
      exact ordinary_of_open continuous_ofLongRay hopen (isOpen_U _) hz (mem_range_self _)
    · intro _ V hv
      obtain ⟨a, -, ha⟩ := hasBasis_nhds_infty.mem_iff.mp hv
      let y : LongRay := toLex (a, icoZero)
      refine ⟨Ioi (y : WithTop LongRay), Ioi_mem_nhds (by rw [htop]; exact WithTop.coe_lt_top _),
        fun z hz hh ↦ ha ?_⟩
      rcases hz with rfl | ⟨b, hb, rfl⟩
      · exact mem_insert _ _
      · rw [mem_Ioi, hcoe, WithTop.coe_lt_coe] at hh
        refine ofLongRay_mem_U.mpr ⟨?_, hb.2⟩
        obtain ⟨⟨c, t⟩, rfl⟩ := toLex.surjective b
        rcases toLex_lt_toLex.mp hh with h | ⟨h, -⟩
        · exact h.le
        · exact le_of_eq h
    · intro _ b hb
      rw [htop] at hb
      obtain ⟨b, rfl⟩ := WithTop.ne_top_iff_exists.mp hb.ne
      obtain ⟨⟨a, t⟩, rfl⟩ := toLex.surjective b
      let z : LongRay := toLex (Order.succ a, icoHalf)
      have hz : toLex (a, t) < z := toLex_lt_toLex.mpr (.inl (Order.lt_succ _))
      refine ⟨ofLongRay z, ofLongRay_mem_U.mpr
        (upper_anti bot_le (toLex_half_mem_upper _)), ?_⟩
      rw [hcoe, htop]
      exact ⟨WithTop.coe_lt_coe.mpr hz, WithTop.coe_lt_top _⟩
    · intro _ b hb
      rw [htop] at hb
      exact (not_top_lt hb).elim
  · have := LocallyOrderableSpace.of_orderable (X := LongRay) ⟨inferInstance, inferInstance⟩
    exact LocallyOrderableSpace.image isOpenEmbedding_ofLongRay x

end TopologyByExample.LocalMore
