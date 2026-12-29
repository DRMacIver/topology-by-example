/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Spaces.SparseTwin001

/-!
# A locally connected continuum without a basis of locally connected closures

Each coordinate is a planar comb increasing with a common time parameter.
At its critical time the comb is the usual non-locally-connected one.
Before this time it has only finitely many teeth. Afterwards a filled
strip covers all but finitely many teeth. We repeat every critical time
uncountably often.

A basic neighbourhood controls only finitely many coordinates. Moving
slightly forward in time avoids their critical values and gives connected
neighbourhoods. In contrast, at the supremum of the times in an open set,
some coordinate with exactly that critical value is unrestricted along
a sequence approaching the supremum. The closure of the open set then
maps onto the ordinary comb.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Resolved.IncreasingCombs

open CombSpace

noncomputable section

private abbrev Plane := ℝ × ℝ
private abbrev J := unitInterval × ℝ

private def abscissae (q t : ℝ) : Set ℝ :=
  (unitInterval ∩ Iic (t - q)) ∪ {x ∈ teeth | q ≤ t + x}

private def stage (q t : ℝ) := combOf (abscissae q t)

private theorem inside (q t : ℝ) : abscissae q t ⊆ unitInterval :=
  union_subset inter_subset_left fun _ hx => teeth_subset_Icc hx.1

private theorem connected_stage (q t : ℝ) : IsPreconnected (stage q t) :=
  (isPathConnected_combOf (inside q t)).isConnected.isPreconnected

private theorem stage_mono (q : ℝ) {s t : ℝ} (h : s ≤ t) : stage q s ⊆ stage q t := by
  rintro p (hb | ⟨ha | ha, hy⟩)
  · exact Or.inl hb
  · exact Or.inr ⟨Or.inl ⟨ha.1, le_trans ha.2 (sub_le_sub h le_rfl)⟩, hy⟩
  · exact Or.inr ⟨Or.inr ⟨ha.1, ha.2.trans (add_le_add_left h _)⟩, hy⟩

private theorem critical (q : ℝ) : stage q q = comb := by
  have e : abscissae q q = teeth := by
    apply Subset.antisymm
    · rintro x (⟨hx, hl⟩ | ⟨h, _⟩)
      · have hx0 : x = 0 := le_antisymm (by simpa using hl) hx.1
        exact hx0.symm ▸ zero_mem_teeth
      · exact h
    · exact fun x hx => Or.inr ⟨hx, le_add_of_nonneg_right (teeth_subset_Icc hx).1⟩
  rw [stage, e, comb]

private theorem finite_teeth {a : ℝ} (ha : 0 < a) :
    {x ∈ teeth | a ≤ x}.Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds ha))
  refine ((finite_Iio N).image (fun n : ℕ => 1 / ((n : ℝ) + 1))).subset ?_
  rintro _ ⟨rfl | ⟨n, rfl⟩, hx⟩
  · exact (ha.not_ge hx).elim
  · exact ⟨n, lt_of_not_ge fun h => (hN n h).not_ge hx, rfl⟩

private theorem finite_pieces {q t : ℝ} (hne : t ≠ q) :
    ∃ F : Set (Set Plane), F.Finite ∧
      (∀ A ∈ F, IsClosed A ∧ Convex ℝ A ∧ A ⊆ stage q t) ∧ stage q t ⊆ ⋃₀ F := by
  let B := unitInterval ×ˢ ({0} : Set ℝ)
  let C := (unitInterval ∩ Iic (t - q)) ×ˢ unitInterval
  let T := {x ∈ teeth | q ≤ t + x ∧ t - q < x}
  let V := fun x : ℝ => ({x} : Set ℝ) ×ˢ unitInterval
  have ht : T.Finite := by
    apply (finite_teeth (abs_pos.mpr (sub_ne_zero.mpr hne))).subset
    rintro x ⟨hx, hu, hl⟩
    exact ⟨hx, abs_le.mpr ⟨by linarith, hl.le⟩⟩
  refine ⟨insert B (insert C (V '' T)), ((ht.image V).insert C).insert B, ?_, ?_⟩
  · rintro A (rfl | rfl | ⟨x, hx, rfl⟩)
    · exact ⟨isClosed_Icc.prod isClosed_singleton, (convex_Icc _ _).prod (convex_singleton _),
        subset_union_left⟩
    · exact ⟨(isClosed_Icc.inter isClosed_Iic).prod isClosed_Icc,
        ((convex_Icc _ _).inter (convex_Iic _)).prod (convex_Icc _ _),
        fun _ hp => Or.inr ⟨Or.inl hp.1, hp.2⟩⟩
    · refine ⟨isClosed_singleton.prod isClosed_Icc,
        (convex_singleton _).prod (convex_Icc _ _), ?_⟩
      rintro p ⟨hpx, hp⟩
      exact Or.inr ⟨Or.inr ((mem_singleton_iff.mp hpx).symm ▸ And.intro hx.1 hx.2.1), hp⟩
  · rintro p (h | ⟨h | h, hp⟩)
    · exact ⟨B, mem_insert _ _, h⟩
    · exact ⟨C, mem_insert_of_mem _ (mem_insert _ _), h, hp⟩
    · by_cases he : p.1 ≤ t - q
      · exact ⟨C, mem_insert_of_mem _ (mem_insert _ _), ⟨teeth_subset_Icc h.1, he⟩, hp⟩
      · exact ⟨V p.1, mem_insert_of_mem _ (mem_insert_of_mem _
          ⟨p.1, ⟨h.1, h.2, lt_of_not_ge he⟩, rfl⟩), rfl, hp⟩

private theorem near_stage {q t : ℝ} (hne : t ≠ q) {p : Plane}
    {U : Set Plane} (hu : U ∈ 𝓝 p) :
    ∃ V ∈ 𝓝 p, V ⊆ U ∧ IsPreconnected (V ∩ stage q t) := by
  obtain ⟨F, hf, hc, hcov⟩ := finite_pieces hne
  let G := {A ∈ F | p ∉ A}
  have hG : IsClosed (⋃ A ∈ G, A) :=
    (hf.subset (sep_subset _ _)).isClosed_biUnion fun A hA => (hc A hA.1).1
  have hnot : p ∉ ⋃ A ∈ G, A := fun h => by
    obtain ⟨A, hA, hpA⟩ := mem_iUnion₂.mp h
    exact hA.2 hpA
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp
    (inter_mem hu (hG.isOpen_compl.mem_nhds hnot))
  refine ⟨ball p r, ball_mem_nhds p hr, hsub.trans inter_subset_left,
    isPreconnected_of_forall p ?_⟩
  rintro y ⟨hy, hs⟩
  obtain ⟨A, ha, hya⟩ := hcov hs
  have hpa : p ∈ A := by
    by_contra h
    exact (hsub hy).2 (mem_iUnion₂.mpr ⟨A, ⟨ha, h⟩, hya⟩)
  exact ⟨ball p r ∩ A, inter_subset_inter_right _ (hc A ha).2.2,
    ⟨mem_ball_self hr, hpa⟩, ⟨hy, hya⟩, ((convex_ball p r).inter (hc A ha).2.1).isPreconnected⟩

private abbrev Ambient := ℝ × (J → Plane)

private def space : Set Ambient :=
  {z | z.1 ∈ Icc 0 2 ∧ ∀ i : J, z.2 i ∈ stage i.1 z.1}

private theorem closed_coord (i : J) :
    IsClosed {z : Ambient | z.2 i ∈ stage i.1 z.1} := by
  have h : Continuous (fun z : Ambient => z.2 i) :=
    (continuous_apply i).comp continuous_snd
  have hx := h.fst
  have hy := h.snd
  exact ((isClosed_Icc.prod isClosed_singleton).preimage h).union
    ((((isClosed_Icc.preimage hx).inter
      (isClosed_le hx (continuous_fst.sub continuous_const))).union
      ((isCompact_teeth.isClosed.preimage hx).inter
        (isClosed_le continuous_const (continuous_fst.add hx)))).inter
          (isClosed_Icc.preimage hy))

private theorem compact_space : IsCompact space := by
  have hc : IsClosed space := by
    unfold space
    rw [Set.ofPred_and, Set.ofPred_forall]
    exact (isClosed_Icc.preimage continuous_fst).inter (isClosed_iInter closed_coord)
  have hi : IsCompact unitInterval := isCompact_Icc
  apply IsCompact.of_isClosed_subset
    ((isCompact_Icc : IsCompact (Icc (0 : ℝ) 2)).prod
      (isCompact_univ_pi fun _ : J => hi.prod hi)) hc
  intro z hz
  refine ⟨hz.1, fun i _ => ?_⟩
  rcases hz.2 i with h | h
  · refine ⟨h.1, ?_⟩
    rw [mem_singleton_iff.mp h.2]
    exact ⟨le_rfl, zero_le_one⟩
  · exact ⟨inside _ _ h.1, h.2⟩

private def axis (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 2) : space :=
  ⟨(t, fun _ => (0, 0)), ht, fun _ => Or.inl ⟨⟨le_rfl, zero_le_one⟩, rfl⟩⟩

private def block (a b : ℝ) (V : J → Set Plane) : Set Ambient :=
  (Icc a b ×ˢ univ.pi V) ∩ space

/-- Move every point vertically to the top slice, keeping all its planar
coordinates fixed. No restriction on the number of coordinates is needed. -/
private theorem connected_block {a b : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 2)
    {V : J → Set Plane} (hv : ∀ i, IsPreconnected (V i ∩ stage i.1 b)) :
    IsPreconnected (block a b V) := by
  let B := ({b} : Set ℝ) ×ˢ univ.pi (fun i : J => V i ∩ stage i.1 b)
  have hc : IsPreconnected B := isPreconnected_singleton.prod (isPreconnected_univ_pi hv)
  have hB : B ⊆ block a b V := by
    rintro ⟨t, z⟩ ⟨ht, hz⟩
    change t = b at ht
    subst t
    exact ⟨⟨⟨hab, le_rfl⟩, fun i h => (hz i h).1⟩, ⟨ha.trans hab, hb⟩,
      fun i => (hz i (mem_univ i)).2⟩
  let L (z : Ambient) := Icc z.1 b ×ˢ ({z.2} : Set (J → Plane))
  have move : ∀ z ∈ block a b V, L z ⊆ block a b V ∧ z ∈ L z ∧
      (b, z.2) ∈ L z ∧ (b, z.2) ∈ B := by
    rintro ⟨t, z⟩ ⟨⟨⟨ha', hb'⟩, hz⟩, _, hs⟩
    refine ⟨?_, ⟨⟨le_rfl, hb'⟩, rfl⟩, ⟨⟨hb', le_rfl⟩, rfl⟩,
      rfl, fun i hi => ⟨hz i hi, stage_mono _ hb' (hs i)⟩⟩
    rintro ⟨u, w⟩ ⟨⟨hu, hu'⟩, hw⟩
    change w = z at hw
    subst w
    exact ⟨⟨⟨ha'.trans hu, hu'⟩, hz⟩, ⟨ha.trans (ha'.trans hu), hu'.trans hb⟩,
      fun i => stage_mono _ hu (hs i)⟩
  apply isPreconnected_of_forall_pair
  intro x hx y hy
  obtain ⟨sx, hxx, hix, hbx⟩ := move x hx
  obtain ⟨sy, hyy, hiy, hby⟩ := move y hy
  have hl (z : Ambient) : IsPreconnected (L z) :=
    isPreconnected_Icc.prod isPreconnected_singleton
  exact ⟨B ∪ L x ∪ L y, union_subset (union_subset hB sx) sy, Or.inl (Or.inr hxx),
    Or.inr hyy, (hc.union _ hbx hix (hl x)).union _ (Or.inl hby) hiy (hl y)⟩

private theorem connected_space : IsPreconnected space := by
  have he : space = block 0 2 (fun _ => univ) := by
    exact Subset.antisymm (fun z hz => ⟨⟨hz.1, fun _ _ => trivial⟩, hz⟩) inter_subset_right
  rw [he]
  apply connected_block le_rfl (by norm_num) le_rfl
  intro i
  rw [univ_inter]
  exact connected_stage _ _

private theorem rectangle {z : space} {U : Set space} (hu : U ∈ 𝓝 z) :
    ∃ (W : Set ℝ) (F : Set J) (V : J → Set Plane),
      W ∈ 𝓝 z.val.1 ∧ F.Finite ∧ (∀ i, V i ∈ 𝓝 (z.val.2 i)) ∧
        ∀ w : space, w.val.1 ∈ W → (∀ i ∈ F, w.val.2 i ∈ V i) → w ∈ U := by
  rw [nhds_subtype_eq_comap, Filter.mem_comap] at hu
  obtain ⟨A, ha, hsub⟩ := hu
  obtain ⟨W, hw, E, he, hs⟩ := mem_nhds_prod_iff.mp ha
  rw [nhds_pi, Filter.mem_pi] at he
  obtain ⟨F, hf, V, hv, h⟩ := he
  exact ⟨W, F, V, hw, hf, hv, fun _ ht hu => hsub (hs ⟨ht, h hu⟩)⟩

private theorem times {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 2) {W : Set ℝ} (hw : W ∈ 𝓝 t)
    {F : Set J} (hf : F.Finite) :
    ∃ a b : ℝ, 0 ≤ a ∧ a ≤ t ∧ t ≤ b ∧ b ≤ 2 ∧ Icc a b ⊆ W ∧
      (∀ i ∈ F, b ≠ (i.1 : ℝ)) ∧ ∃ L ∈ 𝓝 t, L ∩ Icc 0 2 ⊆ Icc a b := by
  obtain ⟨r, hr, h⟩ := Metric.mem_nhds_iff.mp hw
  rw [Real.ball_eq_Ioo] at h
  have hex : ∃ c, t < c ∧ min 2 c < t + r ∧ ∀ i ∈ F, min 2 c ≠ (i.1 : ℝ) := by
    rcases ht.2.eq_or_lt with he | he
    · refine ⟨3, by linarith, by rw [min_eq_left (by norm_num : (2 : ℝ) ≤ 3)]; linarith, ?_⟩
      intro i _
      rw [min_eq_left (by norm_num : (2 : ℝ) ≤ 3)]
      linarith [i.1.property.2]
    · obtain ⟨c, ⟨hc, hc'⟩, hn⟩ :=
        (Ioo_infinite (lt_min he (show t < t + r by linarith))).exists_notMem_finite
          (hf.image fun i => i.1.val)
      rw [lt_min_iff] at hc'
      exact ⟨c, hc, by rw [min_eq_right hc'.1.le]; exact hc'.2,
        fun i hi e => hn ⟨i, hi, e.symm.trans (min_eq_right hc'.1.le)⟩⟩
  obtain ⟨c, hc, hb, hn⟩ := hex
  refine ⟨max 0 (t - r / 2), min 2 c, le_max_left _ _, max_le ht.1 (by linarith),
    le_min ht.2 hc.le, min_le_left _ _, ?_, hn, Ioo (t - r / 2) c,
    Ioo_mem_nhds (by linarith) hc, ?_⟩
  · rintro u ⟨hu, hu'⟩
    exact h ⟨lt_of_lt_of_le (by linarith) ((le_max_right _ _).trans hu), hu'.trans_lt hb⟩
  · rintro u ⟨⟨h₁, h₂⟩, h₃, h₄⟩
    exact ⟨max_le h₃ h₁.le, le_min h₄ h₂.le⟩

private theorem locally_connected : LocallyConnectedSpace space := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro z U hu
  obtain ⟨W, F, V, hw, hf, hv, hsub⟩ := rectangle hu
  obtain ⟨a, b, ha, hat, htb, hb, hab, hn, L, hl, hL⟩ := times z.property.1 hw hf
  have near (i : J) :
      ∃ E ∈ 𝓝 (z.val.2 i), (i ∈ F → E ⊆ V i) ∧ (i ∉ F → E = univ) ∧
        IsPreconnected (E ∩ stage i.1 b) := by
    by_cases hi : i ∈ F
    · obtain ⟨E, he, hs, hc⟩ := near_stage (hn i hi) (hv i)
      exact ⟨E, he, fun _ => hs, fun h => (h hi).elim, hc⟩
    · exact ⟨univ, univ_mem, fun h => (hi h).elim, fun _ => rfl,
        by rw [univ_inter]; exact connected_stage _ _⟩
  choose E he hs he' hc using near
  refine ⟨Subtype.val ⁻¹' block a b E, ?_, ?_, ?_⟩
  · rw [nhds_subtype_eq_comap, Filter.mem_comap]
    refine ⟨L ×ˢ F.pi E, prod_mem_nhds hl (set_pi_mem_nhds hf fun i _ => he i), ?_⟩
    intro w hw
    refine ⟨⟨hL ⟨hw.1, w.property.1⟩, ?_⟩, w.property⟩
    intro i _
    by_cases hi : i ∈ F
    · exact hw.2 i hi
    · rw [he' i hi]
      exact mem_univ _
  · apply IsInducing.subtypeVal.isPreconnected_image.mp
    rw [image_preimage_eq_of_subset (by
      rw [Subtype.range_val]
      exact inter_subset_right)]
    exact connected_block ha (hat.trans htb) hb hc
  · intro w hw
    exact hsub w (hab hw.1.1) fun i hi => hs i hi (hw.1.2 i (mem_univ i))

private def time (z : space) := z.val.1

private theorem continuous_time : Continuous time :=
  continuous_subtypeVal.fst

private def coord (i : J) (z : space) : Plane := z.val.2 i

private theorem continuous_coord (i : J) : Continuous (coord i) :=
  (continuous_apply i).comp continuous_subtypeVal.snd

private theorem unrestricted {z : space} {U : Set space} (hu : U ∈ 𝓝 z) :
    ∃ F : Set J, F.Finite ∧ ∀ i ∉ F, stage i.1 (time z) ⊆ coord i '' U := by
  classical
  obtain ⟨W, F, V, hw, hf, hv, hsub⟩ := rectangle hu
  refine ⟨F, hf, ?_⟩
  intro i hi p hp
  let w := Function.update z.val.2 i p
  have hm : (z.val.1, w) ∈ space := by
    refine ⟨z.property.1, ?_⟩
    intro j
    change w j ∈ stage j.1 z.val.1
    by_cases he : j = i
    · subst j
      simpa only [time, w, Function.update_self] using hp
    · rw [show w j = z.val.2 j from Function.update_of_ne he _ _]
      exact z.property.2 _
  refine ⟨⟨(z.val.1, w), hm⟩, hsub _ (mem_of_mem_nhds hw) ?_,
    by simp only [coord, w, Function.update_self]⟩
  intro j hj
  change w j ∈ V j
  rw [show w j = z.val.2 j from Function.update_of_ne (ne_of_mem_of_not_mem hj hi) _ _]
  exact mem_of_mem_nhds (hv j)

private theorem cover_comb {u : ℕ → ℝ} {q : ℝ} (hu : Tendsto u atTop (𝓝 q))
    {S : Set Plane} (hc : IsClosed S) (h : ∀ n, stage q (u n) ⊆ S) : comb ⊆ S := by
  have tooth (n : ℕ) (y : ℝ) (hy : y ∈ unitInterval) :
      (1 / ((n : ℝ) + 1), y) ∈ S := by
    have hpos : q - 1 / ((n : ℝ) + 1) < q := sub_lt_self _ (by positivity)
    obtain ⟨k, hk⟩ := (hu.eventually (lt_mem_nhds hpos)).exists
    exact h k (Or.inr ⟨Or.inr ⟨one_div_succ_mem_teeth n, by linarith⟩, hy⟩)
  rintro ⟨x, y⟩ (hb | ⟨hx, hy⟩)
  · exact h 0 (Or.inl hb)
  · change x ∈ teeth at hx
    rcases hx with rfl | ⟨n, rfl⟩
    · exact hc.mem_of_tendsto
        (tendsto_one_div_add_atTop_nhds_zero_nat.prodMk_nhds
          (tendsto_const_nhds (x := y)))
        (.of_forall fun n => tooth n y hy)
    · exact tooth n y hy

private theorem full_projection {U : Set space} (hu : IsOpen U) (hne : U.Nonempty)
    (hslab : ∀ z ∈ U, time z < 1) : ∃ i, coord i '' closure U = comb := by
  have hU : (time '' U).Nonempty := hne.image time
  have hb : (1 : ℝ) ∈ upperBounds (time '' U) := by
    rintro _ ⟨z, hz, rfl⟩
    exact (hslab _ hz).le
  let q := sSup (time '' U)
  have hq : q ∈ unitInterval := by
    obtain ⟨z, hz⟩ := hne
    exact ⟨z.property.1.1.trans (le_csSup ⟨1, hb⟩ (mem_image_of_mem time hz)), csSup_le hU hb⟩
  obtain ⟨u, _, hlim, hm⟩ := exists_seq_tendsto_sSup hU ⟨1, hb⟩
  choose z hz he using hm
  choose F hf hfree using fun n => unrestricted (hu.mem_nhds (hz n))
  have hcount : (Prod.snd '' (⋃ n, F n)).Countable :=
    (countable_iUnion fun n => (hf n).countable).image _
  obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem _).mp fun h =>
    not_countable_univ (α := ℝ) (h ▸ hcount)
  let i : J := (⟨q, hq⟩, r)
  refine ⟨i, Subset.antisymm ?_ ?_⟩
  · have hle : closure U ⊆ time ⁻¹' Iic q :=
      closure_minimal (fun w hw => le_csSup ⟨1, hb⟩ (mem_image_of_mem time hw))
        (isClosed_Iic.preimage continuous_time)
    rintro _ ⟨w, hw, rfl⟩
    rw [← critical q]
    exact stage_mono q (hle hw) (w.property.2 i)
  · have : CompactSpace space := isCompact_iff_compactSpace.mp compact_space
    have hc := (isClosed_closure.isCompact.image (continuous_coord i) :
      IsCompact (coord i '' closure U)).isClosed
    refine cover_comb hlim hc ?_
    intro n
    have hi : i ∉ F n := fun e => hr ⟨i, mem_iUnion.mpr ⟨n, e⟩, rfl⟩
    rw [← he n]
    exact (hfree n i hi).trans (image_mono subset_closure)

private theorem no_local_closure {U : Set space} (hu : IsOpen U) (hne : U.Nonempty)
    (hslab : ∀ z ∈ U, time z < 1) : ¬ LocallyConnectedSpace (closure U) := by
  intro hl
  obtain ⟨i, hi⟩ := full_projection hu hne hslab
  have : CompactSpace space := isCompact_iff_compactSpace.mp compact_space
  have : CompactSpace (closure U) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  let f : closure U → CombSpace := fun z => ⟨coord i z.val,
    hi.subset (mem_image_of_mem _ z.property)⟩
  have hf : Continuous f := ((continuous_coord i).comp continuous_subtypeVal).subtype_mk _
  have hs : Function.Surjective f := by
    intro y
    obtain ⟨z, hz, he⟩ := hi.symm.subset y.property
    exact ⟨⟨z, hz⟩, Subtype.ext he⟩
  exact CombSpace.not_locallyConnectedSpace
    (hf.isClosedMap.isQuotientMap hf hs).isCoinducing.locallyConnectedSpace

/-- TBE-OP-4466. A locally connected continuum with no basis of open sets whose closures are
locally connected: no nonempty open set of points with time below `1` has locally connected
closure. -/
public theorem op4466 :
    PearlTopologyProceedings1.PearlF29LocallyConnectedContinuumNoLcClosureBase := by
  let x := axis 0 ⟨le_rfl, by norm_num⟩
  let y := axis 2 ⟨by norm_num, le_rfl⟩
  have hxy : x ≠ y := fun h => (show (0 : ℝ) ≠ 2 by norm_num) (congrArg time h)
  have : Nontrivial space := ⟨x, y, hxy⟩
  have : PreconnectedSpace space := isPreconnected_iff_preconnectedSpace.mp connected_space
  have : ConnectedSpace space := { toNonempty := ⟨x⟩ }
  refine ⟨space, inferInstance,
    ⟨inferInstance, isCompact_iff_compactSpace.mp compact_space, inferInstance, inferInstance⟩,
    locally_connected, ?_⟩
  rintro ⟨B, hb, hl⟩
  obtain ⟨U, hu, hx, hs⟩ := hb.exists_subset_of_mem_open
    (show x ∈ time ⁻¹' Iio 1 from zero_lt_one) (isOpen_Iio.preimage continuous_time)
  exact no_local_closure (hb.isOpen hu) ⟨x, hx⟩ (fun _ h => hs h) (hl U hu)

end

end TopologyByExample.OpenProblems.Resolved.IncreasingCombs
