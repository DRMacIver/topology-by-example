/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0696.Bridge
public import TopologyByExample.OpenProblems.Solutions.TbeOp0718.Extension

/-!
# Small paths in hyperspaces of finite trees

Join points of two compact sets using a compact correspondence and an interpolation
on the tree. First grow the tracks out of the first set. Then shorten the tracks
toward the second set. At every stage each track meets a common endpoint set, so
connectedness of the endpoints suffices even when the correspondence is disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0696

open TbeOp0718 Family

variable {X K : Type} [MetricSpace X] {P : Prop}

private theorem connected_tracks [Nonempty K] {f : I × K → X}
    (hc : ∀ k, Continuous fun t ↦ f (t, k)) {u : I}
    (hu : IsConnected (range fun k ↦ f (u, k))) : IsConnected (range f) := by
  let A := range fun k ↦ f (u, k)
  obtain ⟨a, ha⟩ := hu.nonempty
  refine ⟨range_nonempty _, isPreconnected_of_forall a ?_⟩
  rintro _ ⟨⟨t, k⟩, rfl⟩
  let B := range fun s ↦ f (s, k)
  have hm : (A ∩ B).Nonempty := ⟨f (u, k), mem_range_self k, mem_range_self u⟩
  refine ⟨A ∪ B, union_subset ?_ ?_, .inl ha, .inr (mem_range_self t),
    (hu.union hm (isConnected_range (hc k))).isPreconnected⟩
  · exact range_subset_iff.mpr fun j ↦ mem_range_self (u, j)
  · exact range_subset_iff.mpr fun s ↦ mem_range_self (s, k)

section Tracks

variable [TopologicalSpace K] [CompactSpace K] [Nonempty K]

private def tracks (q : I × K → X) (hq : Continuous q) (w : I → I) (hw : Continuous w)
    (hc : P → IsConnected (range fun p : I × K ↦ q (w p.1, p.2))) : Family X P :=
  ⟨NonemptyCompacts.map (fun p : I × K ↦ q (w p.1, p.2))
    (hq.comp ((hw.comp continuous_fst).prodMk continuous_snd))
    ⟨⟨univ, isCompact_univ⟩, univ_nonempty⟩, fun h ↦ by
      change IsConnected ((fun p : I × K ↦ q (w p.1, p.2)) '' univ)
      rw [image_univ]
      exact hc h⟩

private theorem pts_tracks {q : I × K → X} {hq : Continuous q} {w : I → I}
    {hw : Continuous w} {hc} :
    pts (tracks (P := P) q hq w hw hc) = range fun p : I × K ↦ q (w p.1, p.2) :=
  image_univ

private theorem continuous_tracks {q : I × K → X} (hq : Continuous q) (w : I → I → I)
    (hw : Continuous (Function.uncurry w)) {hw' : ∀ t, Continuous (w t)}
    {hc : ∀ t, P → IsConnected (range fun z : I × K ↦ q (w t z.1, z.2))} :
    Continuous fun t ↦ tracks (P := P) q hq (w t) (hw' t) (hc t) := by
  let F : NonemptyCompacts (I × K) := ⟨⟨univ, isCompact_univ⟩, univ_nonempty⟩
  have hF : Continuous fun _ : I ↦ F := continuous_const
  exact (hF.nonemptyCompacts_map' (g := fun t p ↦ q (w t p.1, p.2))
    (hq.comp ((hw.comp (continuous_fst.prodMk continuous_snd.fst)).prodMk
      continuous_snd.snd))).subtype_mk _

private theorem sweep_tracks {A B : Family X P} {q : I × K → X} (hq : Continuous q)
    (ha : range (fun k ↦ q (0, k)) = pts A) (hb : range (fun k ↦ q (1, k)) = pts B) :
    ∃ p : Path A B, ∀ t, ∃ w : I → I, pts (p t) = range fun z : I × K ↦ q (w z.1, z.2) := by
  have hmin (t : I) : P → IsConnected (range fun z : I × K ↦ q (min t z.1, z.2)) := by
    intro h
    apply connected_tracks (f := fun z : I × K ↦ q (min t z.1, z.2)) (u := 0)
      (fun k ↦ hq.comp ((continuous_const.min continuous_id).prodMk continuous_const))
    dsimp only
    rw [min_eq_right (show 0 ≤ t from t.property.1), ha]
    exact A.property h
  have hmax (t : I) : P → IsConnected (range fun z : I × K ↦ q (max t z.1, z.2)) := by
    intro h
    apply connected_tracks (f := fun z : I × K ↦ q (max t z.1, z.2)) (u := 1)
      (fun k ↦ hq.comp ((continuous_const.max continuous_id).prodMk continuous_const))
    dsimp only
    rw [max_eq_right (show t ≤ 1 from t.property.2), hb]
    exact B.property h
  let l (t : I) := tracks q hq (min t) (continuous_const.min continuous_id) (hmin t)
  let r (t : I) := tracks q hq (max t) (continuous_const.max continuous_id) (hmax t)
  have h0 : l 0 = A := by
    apply eq_of_pts
    rw [show pts (l 0) = _ from pts_tracks, ← ha]
    simp only [show ∀ t : I, min 0 t = 0 from fun t ↦ min_eq_left t.property.1]
    exact Subset.antisymm (range_subset_iff.mpr fun p ↦ mem_range_self p.2)
      (range_subset_iff.mpr fun k ↦ mem_range_self ((0 : I), k))
  have h1 : r 1 = B := by
    apply eq_of_pts
    rw [show pts (r 1) = _ from pts_tracks, ← hb]
    simp only [show ∀ t : I, max 1 t = 1 from fun t ↦ max_eq_left t.property.2]
    exact Subset.antisymm (range_subset_iff.mpr fun p ↦ mem_range_self p.2)
      (range_subset_iff.mpr fun k ↦ mem_range_self ((0 : I), k))
  have he : l 1 = r 0 := by
    apply eq_of_pts
    rw [show pts (l 1) = _ from pts_tracks, show pts (r 0) = _ from pts_tracks]
    exact congrArg range (funext fun p ↦ by
      rw [min_eq_right (show p.1 ≤ 1 from p.1.property.2),
        max_eq_right (show 0 ≤ p.1 from p.1.property.1)])
  let p : Path A (r 0) := ⟨⟨l, continuous_tracks hq min (continuous_fst.min continuous_snd)⟩,
    h0, he⟩
  let u : Path (r 0) B := ⟨⟨r, continuous_tracks hq max (continuous_fst.max continuous_snd)⟩,
    rfl, h1⟩
  refine ⟨p.trans u, fun t ↦ ?_⟩
  have h := mem_range_self (f := ⇑(p.trans u)) t
  rw [Path.trans_range] at h
  rcases h with ⟨s, hs⟩ | ⟨s, hs⟩
  · rw [← hs]
    exact ⟨min s, show pts (l s) = _ from pts_tracks⟩
  · rw [← hs]
    exact ⟨max s, show pts (r s) = _ from pts_tracks⟩

end Tracks

private theorem interpolation (hX : IsDendroid X) (T : TreeMap X) :
    ∃ m : I × T.carrier × T.carrier → T.carrier, Continuous m ∧
      (∀ a b, m (0, a, b) = a) ∧ (∀ a b, m (1, a, b) = b) ∧ ∀ t a, m (t, a, a) = a := by
  classical
  let Y := ↥T.carrier
  let L := {z : I × Y × Y | z.1 = 0} ∪ {z | z.2.1 = z.2.2}
  let R := {z : I × Y × Y | z.1 = 1}
  have hl : IsClosed L := (isClosed_eq continuous_fst continuous_const).union
    (isClosed_eq continuous_snd.fst continuous_snd.snd)
  have hr : IsClosed R := isClosed_eq continuous_fst continuous_const
  let f (z : I × Y × Y) := if z.1 = 1 then z.2.2 else z.2.1
  have el : EqOn f (fun z ↦ z.2.1) L := by
    rintro z (h | h)
    · exact ite_eq_right (fun e ↦ zero_ne_one (Eq.trans (Eq.symm h) e))
    · change z.2.1 = z.2.2 at h
      simp only [f, h, ite_self]
  have er : EqOn f (fun z ↦ z.2.2) R := fun _ h ↦ ite_eq_left h
  have hf := (continuous_snd.fst.continuousOn.congr el).union_of_isClosed
    (continuous_snd.snd.continuousOn.congr er) hl hr
  obtain ⟨g, hg, hm, he⟩ := T.extend hX (hl.union hr)
    (continuous_subtypeVal.comp_continuousOn hf) (fun z _ ↦ (f z).property)
  let m (z) : Y := ⟨g z, hm z⟩
  have h : EqOn m f (L ∪ R) := fun _ hz ↦ Subtype.ext (he hz)
  exact ⟨m, hg.subtype_mk _,
    fun a b ↦ (h (x := (0, a, b)) (.inl (.inl rfl))).trans (el (.inl rfl)),
    fun a b ↦ (h (x := (1, a, b)) (.inr rfl)).trans (er rfl),
    fun t a ↦ (h (x := (t, a, a)) (.inl (.inr rfl))).trans (el (.inr rfl))⟩

/-- A compact correspondence with both projections surjective, of width arbitrarily
close to the Hausdorff distance. -/
private theorem matching (A B : Family X P) {η : ℝ} (hη : 0 < η) :
    ∃ K : Set (X × X), IsCompact K ∧ K.Nonempty ∧
      (range fun z : K ↦ z.val.1) = pts A ∧ (range fun z : K ↦ z.val.2) = pts B ∧
      ∀ z ∈ K, dist z.1 z.2 ≤ dist A B + η := by
  let K := (pts A ×ˢ pts B) ∩ {z | dist z.1 z.2 ≤ dist A B + η}
  have hc : IsCompact K := (A.val.isCompact.prod B.val.isCompact).inter_right
    (isClosed_le (continuous_fst.dist continuous_snd) continuous_const)
  have hd : hausdorffDist (pts A) (pts B) < dist A B + η := lt_add_of_pos_right _ hη
  have hfin : hausdorffEDist (pts A) (pts B) ≠ ⊤ := edist_ne_top A.val B.val
  have ha (a) (ha : a ∈ pts A) : ∃ b, (a, b) ∈ K := by
    obtain ⟨b, hb, hab⟩ := exists_dist_lt_of_hausdorffDist_lt ha hd hfin
    exact ⟨b, ⟨ha, hb⟩, hab.le⟩
  obtain ⟨a, ha'⟩ := A.val.nonempty
  obtain ⟨b, hb⟩ := ha a ha'
  refine ⟨K, hc, ⟨_, hb⟩, ?_, ?_, fun _ h ↦ h.2⟩
  · refine Subset.antisymm (range_subset_iff.mpr fun z ↦ z.property.1.1) ?_
    intro x hx
    obtain ⟨y, hy⟩ := ha x hx
    exact ⟨⟨_, hy⟩, rfl⟩
  · refine Subset.antisymm (range_subset_iff.mpr fun z ↦ z.property.1.2) ?_
    intro y hy
    obtain ⟨x, hx, hxy⟩ := exists_dist_lt_of_hausdorffDist_lt' hy hd hfin
    exact ⟨⟨(x, y), ⟨hx, hy⟩, hxy.le⟩, rfl⟩

private theorem small_paths_of_interpolation [CompactSpace X]
    {m : I × X × X → X} (hm : Continuous m)
    (h0 : ∀ a b, m (0, a, b) = a) (h1 : ∀ a b, m (1, a, b) = b)
    (hdiag : ∀ t a, m (t, a, a) = a) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ A B : Family X P, ∃ p : Path A B,
      dist A B < δ → ∀ t, dist (p t) A ≤ ε := by
  obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hm) ε hε
  refine ⟨δ / 2, half_pos hδ, fun A B ↦ ?_⟩
  obtain ⟨K, hk, hn, ha, hb, hd⟩ := matching A B (half_pos hδ)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : Nonempty K := hn.to_subtype
  let q (z : I × K) := m (z.1, z.2.val)
  have hq : Continuous q := hm.comp (continuous_fst.prodMk continuous_snd.subtypeVal)
  have hqa : range (fun k ↦ q (0, k)) = pts A := by simpa only [q, h0] using ha
  have hqb : range (fun k ↦ q (1, k)) = pts B := by simpa only [q, h1] using hb
  obtain ⟨p, hp⟩ := sweep_tracks hq hqa hqb
  refine ⟨p, fun h t ↦ ?_⟩
  have close (u : I) (k : K) : dist (q (u, k)) k.val.1 ≤ ε := by
    have hd' : dist k.val.2 k.val.1 < δ := by
      rw [dist_comm]
      exact (hd _ k.property).trans_lt ((add_lt_add_left h _).trans_eq (add_halves δ))
    have hlt : dist (u, k.val) (u, k.val.1, k.val.1) < δ := by
      simpa [Prod.dist_eq, hδ] using hd'
    simpa only [hdiag] using (hu hlt).le
  obtain ⟨w, hw⟩ := hp t
  change hausdorffDist (pts (p t)) (pts A) ≤ ε
  rw [hw, ← ha]
  refine hausdorffDist_le_of_mem_dist hε.le ?_ ?_
  · rintro _ ⟨⟨u, k⟩, rfl⟩
    exact ⟨_, mem_range_self k, close _ _⟩
  · rintro _ ⟨k, rfl⟩
    exact ⟨_, mem_range_self ((0 : I), k), (dist_comm _ _).le.trans (close _ _)⟩

/-- In either hyperspace of the tree, any two members can be joined by a path,
and one can keep the whole path small when the endpoints are sufficiently close. -/
theorem small_paths (hX : IsDendroid X) (T : TreeMap X) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ A B : Family T.carrier P, ∃ p : Path A B,
      dist A B < δ → ∀ t, dist (p t) A ≤ ε := by
  have : CompactSpace T.carrier := T.tree.1.1
  obtain ⟨m, hm, h0, h1, hd⟩ := interpolation hX T
  exact small_paths_of_interpolation hm h0 h1 hd hε

end TopologyByExample.OpenProblems.Solutions.TbeOp0696
