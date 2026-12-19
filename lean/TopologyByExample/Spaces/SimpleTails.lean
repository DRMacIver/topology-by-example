/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactTests
import all TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Algebra.Module.LocallyConvex
import all TopologyByExample.Theorems.PairLoops
import Mathlib.Tactic.TypeStar

/-!
# A locally simply connected space without local arcs

In the product of the real sequence space and the real line, add an
endpoint at positive infinity in every fibre over a sequence of infinite
support. Every neighbourhood of the endpoint contains all but countably
many whole fibres. The complement of the exceptional set admits an
instantaneous deformation into sequences with a prescribed tail.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Set Filter
open scoped unitInterval

namespace TopologyByExample.SimpleTails

/-- The space of real sequences with the product topology. -/
abbrev E := ℕ → ℝ

/-- The sequences of finite support. -/
def finitePart : Set E := {x | ∀ᶠ n in atTop, x n = 0}

/-- Add a point at the top of certain fibres. -/
inductive Space
  /-- A point at finite height. -/
  | pt (z : E × ℝ)
  /-- The extra point. -/
  | tip

open Space

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (pt ⁻¹' U) ∧ (tip ∈ U →
    (∃ K : Set E, IsClosed K ∧ K.Countable ∧ ∀ x ∉ K, ∀ t, pt (x, t) ∈ U) ∧
    ∃ c : ℝ, ∀ x ∉ finitePart, ∀ t > c, pt (x, t) ∈ U)
  isOpen_univ := ⟨by simp, fun _ ↦ ⟨⟨∅, isClosed_empty, countable_empty,
    fun _ _ _ ↦ trivial⟩, ⟨0, fun _ _ _ _ ↦ trivial⟩⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    obtain ⟨⟨A, ha, da, hA⟩, c, hc⟩ := hu.2 h.1
    obtain ⟨⟨B, hb, db, hB⟩, d, hd⟩ := hv.2 h.2
    exact ⟨⟨A ∪ B, ha.union hb, da.union db,
      fun x hx t ↦ ⟨hA x (fun h ↦ hx (Or.inl h)) t, hB x (fun h ↦ hx (Or.inr h)) t⟩⟩,
      ⟨max c d, fun x hx t ht ↦ ⟨hc x hx t (max_lt_iff.mp ht).1, hd x hx t (max_lt_iff.mp ht).2⟩⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, fun h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp h
    obtain ⟨⟨A, ha, da, hA⟩, c, hc⟩ := (hs U hu).2 hm
    exact ⟨⟨A, ha, da, fun x hx t ↦ subset_sUnion_of_mem hu (hA x hx t)⟩,
      ⟨c, fun x hx t ht ↦ subset_sUnion_of_mem hu (hc x hx t ht)⟩⟩

instance : Nontrivial Space := ⟨tip, pt (0, 0), by simp⟩

private theorem continuous_pt : Continuous pt := continuous_def.mpr fun _ h ↦ h.1

private theorem open_pt : IsOpenMap pt := by
  intro U hu
  refine ⟨?_, fun h ↦ ?_⟩
  · rwa [preimage_image_eq _ (show Function.Injective pt from fun _ _ h ↦ pt.inj h)]
  · obtain ⟨_, _, he⟩ := h
    cases he

private theorem embedded : IsOpenEmbedding pt :=
  .of_continuous_injective_isOpenMap continuous_pt (fun _ _ h ↦ pt.inj h) open_pt

private def read : Space → E × ℝ
  | pt z => z
  | tip => (0, 0)

private theorem continuousAt_read (z : E × ℝ) : ContinuousAt read (pt z) := by
  refine tendsto_def.mpr fun U hu ↦ ?_
  obtain ⟨V, hs, hv, hz⟩ := mem_nhds_iff.mp hu
  refine mem_of_superset ((open_pt V hv).mem_nhds (mem_image_of_mem pt hz)) ?_
  rintro _ ⟨x, hx, rfl⟩
  exact hs hx

private theorem closed_image {A : Set (E × ℝ)} (ha : IsClosed A)
    {K : Set E} (hk : IsClosed K) (hc : K.Countable)
    (hs : ∀ z ∈ A, z.1 ∈ K) {c : ℝ} (hb : ∀ z ∈ A, z.2 ≤ c) :
    IsClosed (pt '' A) := by
  apply isOpen_compl_iff.mp
  refine ⟨?_, fun _ ↦ ⟨⟨K, hk, hc, fun x hx t ↦ ?_⟩, c, fun x _ t ht ↦ ?_⟩⟩
  · rw [preimage_compl, preimage_image_eq _ embedded.injective]
    exact ha.isOpen_compl
  · rintro ⟨z, hz, he⟩
    exact hx ((show z.1 = x from congrArg Prod.fst (pt.inj he)) ▸ hs z hz)
  · rintro ⟨z, hz, he⟩
    exact ht.not_ge ((show z.2 = t from congrArg Prod.snd (pt.inj he)) ▸ hb z hz)

instance : T1Space Space where
  t1 := by
    rintro (z | _)
    · rw [← image_singleton]
      exact closed_image isClosed_singleton (isClosed_singleton (x := z.1))
        (countable_singleton _) (by simp) (c := z.2) (by simp)
    · apply isOpen_compl_iff.mp
      refine ⟨?_, fun h ↦ (h rfl).elim⟩
      simp [preimage]

private theorem closed_trace {K : Set Space} (hk : IsCompact K) :
    IsClosed (pt ⁻¹' K) := by
  apply IsSeqClosed.isClosed
  intro u x hu hx
  let D := insert x (range u)
  have hd : IsCompact D := hx.isCompact_insert_range
  obtain ⟨c, hc⟩ := (hd.image continuous_snd).bddAbove
  have hi : IsClosed (pt '' D) := closed_image hd.isClosed
    (hd.image continuous_fst).isClosed (((countable_range u).insert x).image Prod.fst)
    (fun z hz ↦ mem_image_of_mem _ hz) (c := c) (fun z hz ↦ hc (mem_image_of_mem _ hz))
  have hi' : IsCompact (pt ⁻¹' K ∩ D) := by
    apply embedded.isEmbedding.isCompact_iff.mpr
    rw [image_preimage_inter]
    exact hk.inter_right hi
  exact (hi'.isClosed.mem_of_tendsto hx
    (.of_forall fun n ↦ ⟨hu n, Or.inr (mem_range_self n)⟩)).1

open CompactTests in
/-- Compact sets have closed trace in the original product space. -/
theorem kTwoHausdorff : KTwoHausdorff Space := by
  have h (x : E × ℝ) (y : Space) (hne : y ≠ pt x) : Avoids (pt x) y := by
    refine ⟨_, compl_singleton_mem_nhds hne, fun K hk hs ↦ ?_⟩
    intro hm
    have ht : x ∈ closure (pt ⁻¹' K) := open_pt.preimage_closure_subset_closure_preimage hm
    exact hs ((closed_trace hk).closure_subset_iff.mpr Subset.rfl ht) rfl
  apply k2h_of_avoids
  rintro (x | _) (y | _) hne
  · exact Or.inl (h x _ hne.symm)
  · exact Or.inl (h x _ hne.symm)
  · exact Or.inr (h y _ hne)
  · exact (hne rfl).elim

private theorem dense_finitePart : Dense finitePart := by
  intro x
  let u (n : ℕ) : E := fun i ↦ if i < n then x i else 0
  have hu (n : ℕ) : u n ∈ finitePart :=
    (eventually_ge_atTop n).mono fun _ h ↦ ite_eq_right (not_lt.mpr h)
  have ht : Tendsto u atTop (𝓝 x) := tendsto_pi_nhds.mpr fun i ↦
    tendsto_const_nhds.congr' ((eventually_gt_atTop i).mono fun _ h ↦ (ite_eq_left h).symm)
  exact mem_closure_of_tendsto ht (Eventually.of_forall hu)

private theorem open_away {x : E} (hx : x ∈ finitePart) :
    IsOpen {z | z = tip ∨ (read z).1 ≠ x} := by
  refine ⟨?_, fun _ ↦ ⟨⟨{x}, isClosed_singleton, countable_singleton _,
    fun _ hy _ ↦ Or.inr hy⟩, 0, fun y h _ _ ↦
      Or.inr (fun he : y = x ↦ h (he.symm ▸ hx))⟩⟩
  simpa [preimage, read, compl_def] using
    (isOpen_compl_singleton (x := x)).preimage (continuous_fst (Y := ℝ))

private theorem no_arc {x : E} (hx : x ∈ finitePart) (f : I → Space)
    (hf : IsEmbedding f) (h0 : f 0 = pt (x, 0)) (h1 : f 1 = tip) : False := by
  have hne (t : I) (ht : t < 1) : f t ≠ tip := fun h ↦
    ht.ne (hf.injective (h.trans h1.symm))
  have hc (t : I) (ht : t < 1) : (read (f t)).1 = x := by
    obtain ⟨U, hu, he⟩ := hf.isInducing.isOpen_iff.mp (isOpen_Ioi (a := t))
    have hm : tip ∈ U := h1 ▸ (show (1 : I) ∈ f ⁻¹' U from he.symm ▸ ht)
    obtain ⟨K, -, hk, hw⟩ := (hu.2 hm).1
    funext n
    let g (s : I) := (read (f s)).1 n
    have hcont : ContinuousOn g (Icc 0 t) := by
      intro s hs
      have hread : ContinuousAt read (f s) := by
        cases h : f s with
        | pt z => exact continuousAt_read z
        | tip => exact (hne s (hs.2.trans_lt ht) h).elim
      exact (((continuous_apply n).comp continuous_fst).continuousAt.comp
        (hread.comp hf.continuous.continuousAt)).continuousWithinAt
    have he0 : g 0 = x n := by simp [g, h0, read]
    change g t = x n
    by_contra h
    obtain ⟨_, hy, hne'⟩ := ((hk.image (fun v ↦ v n)).dense_compl ℝ).inter_open_nonempty
      (uIoo (g 0) (g t)) isOpen_Ioo
      (isConnected_uIoo (show g 0 ≠ g t by rwa [he0, ne_comm])).nonempty
    obtain ⟨s, hs, rfl⟩ := intermediate_value_uIcc
      (a := 0) (b := t) (by rwa [uIcc_of_le (show (0 : I) ≤ t from bot_le)] :
        ContinuousOn g (uIcc 0 t)) (uIoo_subset_uIcc_self hy)
    rw [uIcc_of_le (show (0 : I) ≤ t from bot_le)] at hs
    apply hs.2.not_gt
    rw [← mem_Ioi, ← he]
    have hpt := hw (read (f s)).1 (fun hm ↦ hne' ⟨_, hm, rfl⟩) (read (f s)).2
    change f s ∈ U
    cases hfs : f s with
    | pt z => rw [hfs] at hpt; exact hpt
    | tip => exact hm
  obtain ⟨s, hs, hs1⟩ := (dense_compl_singleton (1 : I)).inter_open_nonempty _
    ((open_away hx).preimage hf.continuous) ⟨1, Or.inl h1⟩
  have hlt : s < 1 := lt_of_le_of_ne le_top hs1
  exact hs.elim (hne s hlt) (fun h ↦ h (hc s hlt))

/-- Any open neighbourhood of the tip contains points on finite-support
fibres, from which no arc reaches the tip. -/
theorem not_localArc : ¬ LocallyArcConnectedSpace Space := by
  intro h
  obtain ⟨V, hv, hm, -, ha⟩ := h.exists_open tip univ isOpen_univ (mem_univ _)
  obtain ⟨K, hk, hc, hp⟩ := (hv.2 hm).1
  obtain ⟨x, hx, hi⟩ := dense_finitePart.inter_open_nonempty _ hk.isOpen_compl
    (hc.dense_compl ℝ).nonempty
  obtain ⟨p, he⟩ := ha.exists_arc ⟨pt (x, 0), hp x hx 0⟩ ⟨tip, hm⟩
    (fun h ↦ by cases congrArg Subtype.val h)
  exact no_arc hi _ (IsEmbedding.subtypeVal.comp he)
    (congrArg Subtype.val p.source) (congrArg Subtype.val p.target)

/-! ### Heights near the tip -/

private theorem countable_subsequence (u : ℕ → E) :
    ∃ (K : Set E), IsClosed K ∧ K.Countable ∧ ∃ᶠ n in atTop, u n ∈ K := by
  by_cases h : ∀ x (φ : ℕ → ℕ), StrictMono φ → ¬ Tendsto (u ∘ φ) atTop (𝓝 x)
  · exact ⟨range u, isClosed_range_of_not_tendsto h, countable_range _,
      Frequently.of_forall fun _ ↦ mem_range_self _⟩
  push Not at h
  obtain ⟨x, φ, hφ, ht⟩ := h
  exact ⟨insert x (range (u ∘ φ)), ht.isCompact_insert_range.isClosed,
    (countable_range _).insert _, frequently_atTop.mpr fun n ↦
      ⟨φ n, hφ.id_le n, Or.inr (mem_range_self n)⟩⟩

private theorem eventual_height {u : ℕ → Space} (hu : Tendsto u atTop (𝓝 tip)) (c : ℝ) :
    ∀ᶠ n in atTop, u n = tip ∨ c < (read (u n)).2 := by
  by_contra hn
  obtain ⟨φ, hφ, hf⟩ := extraction_of_frequently_atTop (not_eventually.mp hn)
  obtain ⟨K, hk, hc, hK⟩ := countable_subsequence fun n ↦ (read (u (φ n))).1
  let A : Set (E × ℝ) := Prod.fst ⁻¹' K ∩ Prod.snd ⁻¹' Iic c
  have ha : IsClosed (pt '' A) := closed_image
    ((hk.preimage continuous_fst).inter (isClosed_Iic.preimage continuous_snd))
    hk hc (fun _ h ↦ h.1) (c := c) (fun _ h ↦ h.2)
  have hm : tip ∉ pt '' A := by rintro ⟨_, _, he⟩; cases he
  obtain ⟨n, hn, hmiss⟩ := (hK.and_eventually
    ((hu.comp hφ.tendsto_atTop).eventually (ha.isOpen_compl.eventually_mem hm))).exists
  have h := hf n
  change u (φ n) ∉ pt '' A at hmiss
  cases he : u (φ n) with
  | tip => exact h (Or.inl he)
  | pt z =>
    rw [he] at hmiss h hn
    exact hmiss ⟨z, ⟨hn, not_lt.mp fun hc ↦ h (Or.inr hc)⟩, rfl⟩

/-! ### A deformation on paths -/

private def weight (s : I) (n : ℕ) : ℝ := min 1 (n * (s : ℝ))

private def shift (v : E) (s : I) (x : E) : E :=
  fun n ↦ (1 - weight s n) * x n + weight s n * v n

private theorem continuous_shift (v : E) :
    Continuous (fun z : I × E ↦ shift v z.1 z.2) := by
  apply continuous_pi
  intro n
  unfold shift weight
  fun_prop

private theorem shift_zero (v x : E) : shift v 0 x = x := by
  ext n
  simp [shift, weight]

private theorem shift_tail (v x : E) {s : I} (hs : s ≠ 0) :
    ∀ᶠ n in atTop, shift v s x n = v n := by
  have hpos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1
    (fun he ↦ hs (Subtype.ext he.symm))
  obtain ⟨m, hm⟩ := exists_nat_gt (1 / (s : ℝ))
  filter_upwards [eventually_ge_atTop m] with n hn
  have hw : weight s n = 1 := min_eq_left ((div_lt_iff₀ hpos).mp
    (hm.trans_le (Nat.cast_le.mpr hn))).le
  simp [shift, hw]

private def Good (v : E) (K : Set E) :=
  ∀ n, v n ≠ 0 ∧ ∀ y ∈ K, v n ≠ y n

private theorem find_tail {K : Set E} (hk : K.Countable) : ∃ v, Good v K := by
  have h (n : ℕ) : ∃ r : ℝ, r ∉ insert 0 ((fun x ↦ x n) '' K) :=
    (((hk.image (fun x ↦ x n)).insert 0).dense_compl ℝ).nonempty
  choose v hv using h
  exact ⟨v, fun n ↦ ⟨fun h ↦ hv n (Or.inl h), fun x hx h ↦ hv n (Or.inr ⟨x, hx, h.symm⟩)⟩⟩

variable {v : E} {K : Set E}

private theorem Good.avoids (hv : Good v K) {s : I} (hs : s ≠ 0) (x : E) :
    shift v s x ∉ K ∧ shift v s x ∉ finitePart := by
  have h := shift_tail v x hs
  constructor
  · obtain ⟨n, hn⟩ := h.exists
    exact fun hm ↦ (hv n).2 _ hm hn.symm
  · intro hm
    obtain ⟨n, hn, he⟩ := (h.and hm).exists
    exact (hv n).1 (hn.symm.trans he)

private def rise (s : I) : ℝ := (1 - (s : ℝ))⁻¹ - 1

private theorem rise_nonneg {s : I} (hs : s ≠ 1) : 0 ≤ rise s := by
  have h : 0 < 1 - (s : ℝ) :=
    sub_pos.mpr (lt_of_le_of_ne s.property.2 (fun he ↦ hs (Subtype.ext he)))
  exact sub_nonneg.mpr ((one_le_inv₀ h).mpr (sub_le_self _ s.property.1))

private theorem rise_top : Tendsto rise (𝓝[≠] (1 : I)) atTop := by
  unfold rise
  simp only [sub_eq_add_neg]
  apply tendsto_atTop_add_const_right
  apply tendsto_inv_nhdsGT_zero.comp (f := fun t : I ↦ 1 + -(t : ℝ))
  apply tendsto_nhdsWithin_iff.mpr
  refine ⟨?_, eventually_mem_nhdsWithin.mono fun s hs ↦ ?_⟩
  · have h : Continuous (fun t : I ↦ 1 + -(t : ℝ)) :=
      continuous_const.add continuous_subtypeVal.neg
    simpa using ((h.tendsto 1).mono_left (nhdsWithin_le_nhds (s := {1}ᶜ)))
  · change 0 < 1 + -(s : ℝ)
    rw [← sub_eq_add_neg]
    exact sub_pos.mpr (lt_of_le_of_ne s.property.2 (fun h ↦ hs (Subtype.ext h)))

private def move (v : E) (s : I) : Space → Space
  | tip => tip
  | pt z => if s = 1 then tip else pt (shift v s z.1, z.2 + rise s)

private theorem move_zero (v : E) (z : Space) : move v 0 z = z := by
  cases z <;> simp [move, shift_zero, rise]

private theorem move_one (v : E) (z : Space) : move v 1 z = tip := by
  cases z <;> simp [move]

private theorem nearby_pt {u : ℕ → Space} {z : E × ℝ} (hu : Tendsto u atTop (𝓝 (pt z))) :
    ∀ᶠ n in atTop, u n = pt (read (u n)) := by
  filter_upwards [hu.eventually (embedded.isOpen_range.eventually_mem (mem_range_self z))]
    with n hn
  obtain ⟨w, hw⟩ := hn
  rw [← hw]
  rfl

private theorem move_seq_pt {w : ℕ → I × Space} {s : I} {z : E × ℝ}
    (ht : Tendsto w atTop (𝓝 (s, pt z))) (hs : s ≠ 1) :
    Tendsto (fun n ↦ move v (w n).1 (w n).2) atTop (𝓝 (move v s (pt z))) := by
  have hread := (continuousAt_read z).tendsto.comp ht.snd_nhds
  have hx := ((continuous_shift v).tendsto (s, z.1)).comp (ht.fst_nhds.prodMk_nhds hread.fst_nhds)
  have hr : ContinuousAt rise s :=
    ((continuousAt_const.sub continuous_subtypeVal.continuousAt).inv₀
      (sub_ne_zero.mpr fun he ↦ hs (Subtype.ext he.symm))).sub continuousAt_const
  have hy := hread.snd_nhds.add (hr.tendsto.comp ht.fst_nhds)
  rw [move, ite_eq_right hs]
  apply ((continuous_pt.tendsto _).comp (hx.prodMk_nhds hy)).congr'
  filter_upwards [nearby_pt ht.snd_nhds,
    ht.fst_nhds.eventually (isOpen_compl_singleton.eventually_mem hs)]
    with n hn hm
  change pt (shift v (w n).1 (read (w n).2).1, (read (w n).2).2 + rise (w n).1) =
    move v (w n).1 (w n).2
  rw [show (w n).2 = _ from hn, move, ite_eq_right (show (w n).1 ≠ 1 from hm)]
  rfl

private theorem Good.move_seq_end (hv : Good v K) {w : ℕ → I × Space} {z : E × ℝ}
    (ht : Tendsto w atTop (𝓝 (1, pt z))) :
    Tendsto (fun n ↦ move v (w n).1 (w n).2) atTop (𝓝 tip) := by
  have hh := ((continuousAt_read z).tendsto.comp ht.snd_nhds).snd_nhds
  refine tendsto_nhds.mpr fun U hu hm ↦ ?_
  obtain ⟨c, hc⟩ := (hu.2 hm).2
  have hr := eventually_nhdsWithin_iff.mp (rise_top.eventually
    (eventually_gt_atTop (c - (z.2 - 1))))
  filter_upwards [nearby_pt ht.snd_nhds, ht.fst_nhds.eventually hr,
    ht.fst_nhds.eventually (isOpen_compl_singleton.eventually_mem (one_ne_zero (α := I))),
    hh.eventually (lt_mem_nhds (sub_one_lt z.2))] with n hn hn' h0 h1
  change move v (w n).1 (w n).2 ∈ U
  by_cases h : (w n).1 = 1
  · rw [h, move_one]; exact hm
  change z.2 - 1 < (read (w n).2).2 at h1
  rw [show (w n).2 = _ from hn, move, ite_eq_right h]
  apply hc _ (hv.avoids h0 _).2
  have hh' : c - (z.2 - 1) < rise (w n).1 := hn' h
  linarith

private theorem Good.move_seq_tip (hv : Good v K) {w : ℕ → I × Space} {s : I}
    (ht : Tendsto w atTop (𝓝 (s, tip))) :
    Tendsto (fun n ↦ move v (w n).1 (w n).2) atTop (𝓝 tip) := by
  refine tendsto_nhds.mpr fun U hu hm ↦ ?_
  obtain ⟨c, hc⟩ := (hu.2 hm).2
  filter_upwards [eventual_height ht.snd_nhds c, ht.snd_nhds.eventually (hu.eventually_mem hm)]
    with n hn hn'
  change move v (w n).1 (w n).2 ∈ U
  by_cases h : (w n).1 = 1
  · rw [h, move_one]; exact hm
  by_cases h0 : (w n).1 = 0
  · rw [h0, move_zero]; exact hn'
  change (w n).2 = tip ∨ c < (read (w n).2).2 at hn
  cases he : (w n).2 with
  | tip => exact hm
  | pt z =>
    rw [he] at hn
    rw [move, ite_eq_right h]
    exact hc _ (hv.avoids h0 _).2 _
      ((show c < z.2 from hn.resolve_left (by simp)).trans_le
        (le_add_of_nonneg_right (rise_nonneg h)))

private theorem Good.sequential (hv : Good v K) :
    SeqContinuous (fun w : I × Space ↦ move v w.1 w.2) := by
  rintro w ⟨s, z | _⟩ ht
  · by_cases hs : s = 1
    · subst s
      change Tendsto _ _ (𝓝 (move v 1 (pt z)))
      rw [move_one]
      exact hv.move_seq_end ht
    exact move_seq_pt ht hs
  · exact hv.move_seq_tip ht

private theorem simple_at_tip {U : Set Space} (hu : IsOpen U) (hm : tip ∈ U) :
    SimplyConnectedSpace U := by
  obtain ⟨D, -, hd, hD⟩ := (hu.2 hm).1
  obtain ⟨v, hv⟩ := find_tail hd
  have hmem (s : I) (z : U) : move v s z.val ∈ U := by
    by_cases hs : s = 0
    · rw [hs, move_zero]; exact z.property
    rcases z with ⟨z | _, hz⟩
    · simp only [move]
      split
      · exact hm
      · exact hD _ (hv.avoids hs _).1 _
    · exact hm
  let b : U := ⟨tip, hm⟩
  have toTip (x : U) : Joined x b := by
    have h : Continuous (fun t : I ↦ move v t x.val) := by
      refine SeqContinuous.continuous fun u t ht ↦ ?_
      exact hv.sequential (ht.prodMk_nhds (tendsto_const_nhds (x := x.val)))
    exact ⟨⟨⟨fun t ↦ ⟨move v t x.val, hmem t x⟩, h.subtype_mk _⟩,
      Subtype.ext (move_zero _ _), Subtype.ext (move_one _ _)⟩⟩
  let : PathConnectedSpace U :=
    ⟨⟨b⟩, fun x y ↦ (toTip x).trans (toTip y).symm⟩
  have hloop (p : Path b b) : p.Homotopic (Path.refl b) := by
    have h : Continuous (fun w : I × I ↦ move v w.1 (p w.2).val) := by
      have hc : Continuous (fun w : I × I ↦ (w.1, (p w.2).val)) :=
        continuous_fst.prodMk ((continuous_subtypeVal.comp p.continuous).comp continuous_snd)
      exact SeqContinuous.continuous fun _ _ h ↦ hv.sequential (hc.seqContinuous h)
    refine ⟨{
      toFun := fun w ↦ ⟨move v w.1 (p w.2).val, hmem w.1 (p w.2)⟩
      continuous_toFun := h.subtype_mk _
      map_zero_left := fun _ ↦ Subtype.ext (move_zero _ _)
      map_one_left := fun _ ↦ Subtype.ext (move_one _ _)
      prop' := ?_ }⟩
    intro s t ht
    have he : p t = b := by
      rcases ht with h | h
      · exact h.symm ▸ p.source
      · exact (mem_singleton_iff.mp h).symm ▸ p.target
    apply Subtype.ext
    change move v s (p t).val = (p t).val
    rw [he]
    rfl
  let := LocalHomotopy.subsingleton_of_loops b hloop
  apply simply_connected_iff_loops_nullhomotopic.mpr
  refine ⟨inferInstance, fun x p ↦ ?_⟩
  let e := FundamentalGroup.fundamentalGroupMulEquivOfPath (toTip x).somePath
  let : Subsingleton (FundamentalGroup U x) := e.injective.subsingleton
  have he : (CategoryTheory.End.of ⟦p⟧ : FundamentalGroup U x) = 1 := Subsingleton.elim _ _
  exact Quotient.exact (congrArg CategoryTheory.End.asHom he)

/-- The neighbourhoods at the tip can be taken simply connected, and
the rest of the space is an open locally convex product. -/
theorem localSimple : LocalHomotopy.LocalSimple Space := by
  rintro (z | _) U hu
  · have hh := continuous_pt.continuousAt.preimage_mem_nhds hu
    obtain ⟨V, hv, hc, hs⟩ := (locallyConvexSpace_iff_exists_convex_subset ℝ (E × ℝ)).mp
      inferInstance z (pt ⁻¹' U) hh
    have hm := mem_interior_iff_mem_nhds.mpr hv
    have hd : ContractibleSpace (interior V) := hc.interior.contractibleSpace ⟨z, hm⟩
    refine ⟨pt '' interior V, (open_pt _ isOpen_interior).mem_nhds (mem_image_of_mem _ hm),
      open_pt _ isOpen_interior, image_subset_iff.mpr (interior_subset.trans hs), ?_⟩
    exact (embedded.isEmbedding.homeomorphImage
      (interior V)).symm.toHomotopyEquiv.simplyConnectedSpace
  · obtain ⟨V, hs, hv, hm⟩ := mem_nhds_iff.mp hu
    exact ⟨V, hv.mem_nhds hm, hv, hs, simple_at_tip hv hm⟩

end TopologyByExample.SimpleTails
