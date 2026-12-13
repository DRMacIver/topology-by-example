/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TychonoffPlank
public import TopologyByExample.Spaces.MysiorPlaneCovering
public import TopologyByExample.Theorems.Realcompact
import Mathlib.Topology.Instances.AddCircle.DenseSubgroup

/-!
# Failure of realcompactness via real-valued maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace Topology Function

namespace TopologyByExample.CoverMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]


private theorem detects [RealcompactSpace X] {A : Type*} {F : Filter A} [F.NeBot] (u : A → X)
    (h : ∀ f : C(X,ℝ), ∃ y, Tendsto (f ∘ u) F (𝓝 y)) : ∃ x, Tendsto u F (𝓝 x) := by
  choose y hy using h
  have ht : Tendsto (realEvaluation ∘ u) F (𝓝 y) := tendsto_pi_nhds.mpr hy
  have he := RealcompactSpace.isClosedEmbedding_realEvaluation (X := X)
  obtain ⟨x,rfl⟩ := he.isClosed_range.mem_of_tendsto ht
    (Eventually.of_forall fun _ ↦ mem_range_self _)
  exact ⟨x, by rw [he.isEmbedding.nhds_eq_comap]; exact tendsto_iff_comap.mp ht⟩

open _root_.OnePoint ThomasPlank in
/-- Every real-valued map converges along the right edge, which has no limit. -/
theorem thomas : ¬RealcompactSpace ThomasPlank := by
  intro h
  let u (n : ℕ) := mkNat ∞ n
  have hf (f : C(ThomasPlank,ℝ)) : ∃ y, Tendsto (f ∘ u) atTop (𝓝 y) := by
    have hc (n : ℕ) :
        {x : WithDiscreteTopology ℝ | f (mkNat x n) ≠ f (u n)}.Countable := by
      have ht := (f.continuous.comp (continuous_mkNat n)).tendsto ∞
      rw [FortSpaces.nhds_infty_eq_cofinite] at ht
      have ht' : Tendsto (fun x : WithDiscreteTopology ℝ ↦ f (mkNat x n)) cofinite
          (𝓝 (f (u n))) := tendsto_map'_iff.mp (ht.mono_left le_sup_left)
      have hfin (k : ℕ) : {x : WithDiscreteTopology ℝ |
          ¬dist (f (mkNat x n)) (f (u n)) < 1 / (k+1 : ℝ)}.Finite :=
        ht' (Metric.ball_mem_nhds _ (by positivity))
      refine (countable_iUnion fun k ↦ (hfin k).countable).mono ?_
      intro x hx
      obtain ⟨k,hk⟩ := exists_nat_one_div_lt (dist_pos.mpr hx)
      exact mem_iUnion.mpr ⟨k,not_lt.mpr hk.le⟩
    obtain ⟨x,hx⟩ := Set.nonempty_compl.mpr (fun he ↦
      not_countable_univ (he ▸ countable_iUnion hc :
         (univ : Set (WithDiscreteTopology ℝ)).Countable))
    have he (n : ℕ) : f (mkNat x n) = f (u n) :=
      by_contra fun hn ↦ hx (mem_iUnion.mpr ⟨n,hn⟩)
    exact ⟨_,(((f.continuous.comp (continuous_mkCoe x)).tendsto ∞).comp
      TychonoffPlank.tendsto_coe_nat_infty).congr' (Eventually.of_forall he)⟩
  obtain ⟨x,hx⟩ := detects (F := atTop) u hf
  have ha : x.val.1 = ∞ := tendsto_nhds_unique
    (((continuous_fst.comp continuous_subtypeVal).tendsto x).comp hx) tendsto_const_nhds
  have hb : x.val.2 = ∞ := tendsto_nhds_unique
    (((continuous_snd.comp continuous_subtypeVal).tendsto x).comp hx)
    TychonoffPlank.tendsto_coe_nat_infty
  exact x.property (Prod.ext ha hb)

open MysiorPlane

private theorem thicken {W : Set ℝ} (ho : IsOpen W) (hw : W.Nonempty)
    (A : ℕ → Set ℝ) (ha : W ⊆ ⋃ n, A n) :
    ∃ n, (W ∩ interior (closure (A n))).Nonempty := by
  let C (n : ℕ) := closure (A n) ∪ Wᶜ
  have he : ⋃ n, C n = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ W
    · obtain ⟨n,hn⟩ := mem_iUnion.mp (ha hx)
      exact mem_iUnion.mpr ⟨n,.inl (subset_closure hn)⟩
    exact mem_iUnion.mpr ⟨0,.inr hx⟩
  obtain ⟨x,hx,hx'⟩ := (dense_iUnion_interior_of_closed
    (f := C) (fun _ ↦ isClosed_closure.union ho.isClosed_compl) he).exists_mem_open ho hw
  obtain ⟨n,hn⟩ := mem_iUnion.mp hx
  refine ⟨n,x,hx',mem_interior_iff_mem_nhds.mpr ?_⟩
  filter_upwards [ho.mem_nhds hx',mem_interior_iff_mem_nhds.mp hn] with y hy h
  exact h.resolve_right (not_not.mpr hy)

private theorem slant {d x t ε : ℝ} (hd : d ∈ ({Real.sqrt 2,1} : Set ℝ))
    (ht : 0 < t) (he : t < ε) : (basic x ε ∩ basic (x+d+t) ε).Nonempty := by
  rcases hd with rfl|hd
  · refine ⟨point (x+Real.sqrt 2+t) (-t),.inr (.inr ⟨?_,neg_lt_zero.mpr ht,?_⟩),
      .inl ⟨rfl,?_⟩⟩
    · change _ = x + Real.sqrt 2 - -t
      simp [point,horizontal]
    · simpa [vertical,point]
    simpa [point,vertical,abs_of_pos ht]
  change d = 1 at hd
  subst d
  exact ⟨point (x+1+t) t,.inr (.inl ⟨rfl,ht,he⟩),
    .inl ⟨rfl,show |t| < ε by rwa [abs_of_pos ht]⟩⟩

private theorem shift {d x ε : ℝ} {G : Set MysiorPlane}
    (hd : d ∈ ({Real.sqrt 2,1} : Set ℝ)) (he : 0 < ε)
    (hx : x ∈ interior (closure {a | basic a ε ⊆ G})) :
    axis (x+d) ∈ closure G ∧ axis (x-d) ∈ closure G := by
  let V := interior (closure {a | basic a ε ⊆ G})
  have h (a : ℝ) (ha : a ∈ V) :
      (a ∈ closure {b | basic b ε ⊆ G}) := interior_subset ha
  constructor
  · refine (mem_closure_iff_nhds_basis' (hasBasis_axis _)).mpr fun δ hδ ↦ ?_
    obtain ⟨a,ha,ha'⟩ := Filter.nonempty_of_mem (inter_mem (Ioo_mem_nhdsLT (show x - min ε δ < x by
      exact sub_lt_self _ (lt_min he hδ)))
        (mem_nhdsWithin_of_mem_nhds (isOpen_interior.mem_nhds hx)))
    obtain ⟨b,⟨hb,hb'⟩,hs⟩ := mem_closure_iff.mp (h a ha') _ isOpen_Ioo ha
    obtain ⟨p,hp,hp'⟩ := slant (x := b) hd (sub_pos.mpr hb') (sub_lt_comm.mp hb)
    rw [show b+d+(x-b) = x+d by ring] at hp'
    exact ⟨p,basic_mono _ (min_le_right ..) hp',hs (basic_mono _ (min_le_left ..) hp)⟩
  refine (mem_closure_iff_nhds_basis' (hasBasis_axis _)).mpr fun δ hδ ↦ ?_
  obtain ⟨a,ha,ha'⟩ := Filter.nonempty_of_mem (inter_mem (Ioo_mem_nhdsGT (show x < x + min ε δ by
    exact lt_add_of_pos_right _ (lt_min he hδ)))
      (mem_nhdsWithin_of_mem_nhds (isOpen_interior.mem_nhds hx)))
  obtain ⟨b,⟨hb,hb'⟩,hs⟩ := mem_closure_iff.mp (h a ha') _ isOpen_Ioo ha
  obtain ⟨p,hp,hp'⟩ := slant (x := x-d) hd (sub_pos.mpr hb)
    (show b-x < min ε δ by linarith)
  rw [show x-d+d+(b-x) = b by ring] at hp'
  exact ⟨p,basic_mono _ (min_le_right ..) hp,hs (basic_mono _ (min_le_left ..) hp')⟩

private def Moves (f : C(MysiorPlane, ℝ)) (d : ℝ) : Prop :=
  ∀ (W : Set ℝ), IsOpen W → W.Nonempty → ∀ r t : ℝ, r < t →
    (∀ x ∈ W, |f (axis x)| ≤ r) →
    ∃ V ⊆ W, IsOpen V ∧ V.Nonempty ∧ ∀ x ∈ V, |f (axis (x+d))| ≤ t

private theorem movesAdd {f : C(MysiorPlane, ℝ)} {a b : ℝ} (ha : Moves f a) (hb : Moves f b) :
    Moves f (a+b) := by
  intro W ho hw r t hrt h
  obtain ⟨s,hs,ht⟩ := exists_between hrt
  obtain ⟨V,hv,hvo,⟨x,hx⟩,hv'⟩ := ha W ho hw r s hs h
  let U := (fun y ↦ y-a) ⁻¹' V
  have hu : x+a ∈ U := by simpa [U]
  obtain ⟨T,htv,hto,⟨z,hz⟩,ht'⟩ := hb U (hvo.preimage (continuous_id.sub continuous_const))
    ⟨_,hu⟩ s t ht (fun y hy ↦ by simpa using hv' (y-a) hy)
  refine ⟨(fun y ↦ y+a) ⁻¹' T,fun y hy ↦ hv ?_,hto.preimage (continuous_id.add continuous_const),
    ⟨z-a,by simpa⟩,fun y hy ↦ by simpa only [add_assoc] using ht' (y+a) hy⟩
  simpa [U] using htv hy

private theorem movesGen (f : C(MysiorPlane, ℝ)) {d : ℝ}
    (hd : d ∈ ({Real.sqrt 2,1} : Set ℝ)) : Moves f d ∧ Moves f (-d) := by
  have h (W : Set ℝ) (ho : IsOpen W) (hw : W.Nonempty) (r t : ℝ) (hrt : r < t)
      (hW : ∀ x ∈ W, |f (axis x)| ≤ r) :
      ∃ V ⊆ W, IsOpen V ∧ V.Nonempty ∧
        ∀ x ∈ V, |f (axis (x+d))| ≤ t ∧ |f (axis (x-d))| ≤ t := by
    let G := {p | |f p| < t}
    have hg : IsOpen G := isOpen_lt f.continuous.abs continuous_const
    let A (n : ℕ) := {x | basic x (1/(n+1 : ℝ)) ⊆ G}
    have ha : W ⊆ ⋃ n, A n := by
      intro x hx
      obtain ⟨ε,he,hs⟩ := (hasBasis_axis x).mem_iff.mp
        (hg.mem_nhds (show axis x ∈ G from (hW x hx).trans_lt hrt))
      obtain ⟨n,hn⟩ := exists_nat_one_div_lt he
      exact mem_iUnion.mpr ⟨n,(basic_mono _ hn.le).trans hs⟩
    obtain ⟨n,hn⟩ := thicken ho hw A ha
    refine ⟨_,inter_subset_left,ho.inter isOpen_interior,hn,fun x hx ↦ ?_⟩
    have hc : closure G ⊆ {p | |f p| ≤ t} :=
      closure_minimal (fun p h ↦ (show |f p| < t from h).le)
        (isClosed_le f.continuous.abs continuous_const)
    exact (shift (G := G) (ε := 1/(n+1 : ℝ)) hd (by positivity) hx.2).imp
      (fun hx ↦ hc hx) (fun hx ↦ hc hx)
  constructor
  · intro W ho hw r t hrt hW
    obtain ⟨V,hv,hvo,hvn,hv'⟩ := h W ho hw r t hrt hW
    exact ⟨V,hv,hvo,hvn,fun x hx ↦ (hv' x hx).1⟩
  intro W ho hw r t hrt hW
  obtain ⟨V,hv,hvo,hvn,hv'⟩ := h W ho hw r t hrt hW
  exact ⟨V,hv,hvo,hvn,fun x hx ↦ by rw [← sub_eq_add_neg]; exact (hv' x hx).2⟩

private theorem movesGroup (f : C(MysiorPlane, ℝ)) {d : ℝ}
    (hd : d ∈ AddSubgroup.closure ({Real.sqrt 2,1} : Set ℝ)) : Moves f d ∧ Moves f (-d) := by
  induction hd using AddSubgroup.closure_induction with
  | mem x hx => exact movesGen f hx
  | zero =>
    have h : Moves f 0 := by
      intro W ho hw r t hrt hW
      exact ⟨W,subset_rfl,ho,hw,fun x hx ↦ by simpa using (hW x hx).trans hrt.le⟩
    exact ⟨h,by rwa [neg_zero]⟩
  | add x y _ _ hx hy => exact ⟨movesAdd hx.1 hy.1,by rw [neg_add]; exact movesAdd hx.2 hy.2⟩
  | neg x _ hx => exact ⟨hx.2,by rw [neg_neg];exact hx.1⟩

private theorem bounded (f : C(MysiorPlane, ℝ)) :
    ∃ t, ∀ᶠ x in residual ℝ, |f (axis x)| ≤ t := by
  let G (n : ℕ) := {p | |f p| < (n : ℝ)}
  let A (n : ℕ) := {x | basic x (1/(n+1 : ℝ)) ⊆ G n}
  have ha : univ ⊆ ⋃ n, A n := by
    intro x _
    obtain ⟨n,hn⟩ := exists_nat_gt |f (axis x)|
    have hg : IsOpen (G n) := isOpen_lt f.continuous.abs continuous_const
    obtain ⟨ε,he,hs⟩ := (hasBasis_axis x).mem_iff.mp (hg.mem_nhds hn)
    obtain ⟨k,hk⟩ := exists_nat_one_div_lt he
    let m := max k n
    refine mem_iUnion.mpr ⟨m,fun y hy ↦ ?_⟩
    have hm : 1/(m+1 : ℝ) ≤ 1/(k+1 : ℝ) :=
      one_div_le_one_div_of_le (by positivity)
        (add_le_add_left (Nat.cast_le.mpr (le_max_left _ _)) _)
    exact (show |f y| < (n : ℝ) from hs (basic_mono _ (hm.trans hk.le) hy)).trans_le
      (Nat.cast_le.mpr (le_max_right _ _))
  obtain ⟨n,x,_,hx⟩ := thicken isOpen_univ univ_nonempty A ha
  let U := (fun y ↦ y-1) ⁻¹' interior (closure (A n))
  have ho : IsOpen U := isOpen_interior.preimage (continuous_id.sub continuous_const)
  have hu : x+1 ∈ U := by simpa [U]
  have hc (y : ℝ) (hy : y ∈ U) : |f (axis y)| ≤ n := by
    have hm := (shift (G := G n) (d := 1) (ε := 1/(n+1 : ℝ)) (x := y-1)
      (.inr rfl) (by positivity) hy).1
    rw [sub_add_cancel] at hm
    exact (closure_minimal (s := G n) (t := {p | |f p| ≤ (n : ℝ)})
      (fun p h ↦ (show |f p| < (n : ℝ) from h).le)
      (isClosed_le f.continuous.abs continuous_const)) hm
  let s := {y | |f (axis y)| ≤ (n : ℝ)+1}
  have hd : Dense s := by
    apply dense_iff_inter_open.mpr
    rintro V hv ⟨v,hv'⟩
    have hg : Dense (AddSubgroup.closure ({Real.sqrt 2,1} : Set ℝ) : Set ℝ) :=
      dense_addSubgroupClosure_pair_iff.mpr (by simpa using irrational_sqrt_two)
    obtain ⟨d,hd,hd'⟩ := hg.exists_mem_open (hv.preimage (continuous_const.add continuous_id))
      (show ((fun y ↦ (x+1)+y) ⁻¹' V).Nonempty from ⟨v-(x+1),by simpa⟩)
    let W := U ∩ (fun y ↦ y+d) ⁻¹' V
    obtain ⟨T,ht,_,⟨y,hy⟩,ht'⟩ := (movesGroup f hd).1 W
      (ho.inter (hv.preimage (continuous_id.add continuous_const))) ⟨x+1,hu,hd'⟩
      n (n+1 : ℝ) (by linarith) (fun z hz ↦ hc z hz.1)
    exact ⟨y+d,(ht hy).2,ht' y hy⟩
  let H := {p | |f p| < (n : ℝ)+2}
  have hH : IsOpen H := isOpen_lt f.continuous.abs continuous_const
  have hh : axis '' s ⊆ H := by
    rintro _ ⟨y,hy,rfl⟩
    exact lt_of_le_of_lt (show |f (axis y)| ≤ (n : ℝ)+1 from hy) (by linarith)
  refine ⟨n+2,?_⟩
  filter_upwards [eventually_axis_mem_closure hd hH hh] with y hy
  exact (closure_minimal (s := H) (t := {p | |f p| ≤ (n : ℝ)+2})
    (fun p h ↦ (show |f p| < (n : ℝ)+2 from h).le)
    (isClosed_le f.continuous.abs continuous_const)) hy

/-- An ultrafilter containing the residual sets would have to converge on the axis. -/
theorem mysior : ¬RealcompactSpace MysiorPlane := by
  intro h
  have : (residual ℝ).NeBot := by
    refine ⟨fun h ↦ ?_⟩
    have he : (∅ : Set ℝ) ∈ residual ℝ := by rw [h]; exact mem_bot
    exact not_nonempty_empty (dense_of_mem_residual he).nonempty
  let F := Ultrafilter.of (residual ℝ)
  have hf (f : C(MysiorPlane, ℝ)) : ∃ y, Tendsto (f ∘ axis) F (𝓝 y) := by
    obtain ⟨t,ht⟩ := bounded f
    have hm : ↑(F.map (f ∘ axis)) ≤ 𝓟 (Icc (-t) t) := by
      rw [Ultrafilter.coe_map,le_principal_iff]
      exact Ultrafilter.of_le _ (ht.mono fun _ h ↦ abs_le.mp h)
    obtain ⟨y,_,hy⟩ := isCompact_iff_ultrafilter_le_nhds.mp isCompact_Icc _ hm
    exact ⟨y,hy⟩
  obtain ⟨p,hp⟩ := detects (F := F) axis hf
  obtain ⟨x,_,rfl⟩ := (isClosed_axis_image univ).mem_of_tendsto hp
    (Eventually.of_forall fun y ↦ mem_image_of_mem _ (mem_univ y))
  have hx := hp.eventually
    ((isOpen_basic x zero_lt_one).eventually_mem (axis_mem_basic x zero_lt_one))
  have hn : {x}ᶜ ∈ (F : Filter ℝ) :=
    Ultrafilter.of_le _ (residual_of_dense_open isOpen_compl_singleton (dense_compl_singleton x))
  obtain ⟨y,hy,hy'⟩ := (hx.and hn).exists
  exact hy' ((axis_mem_basic_iff zero_lt_one).mp hy)

end TopologyByExample.CoverMore
