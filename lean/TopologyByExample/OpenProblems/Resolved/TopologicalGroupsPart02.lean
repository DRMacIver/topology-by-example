/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TopologicalGroups
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Analysis.Normed.Order.Lattice
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Topology.NoetherianSpace
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.TopologicalGroupsPart02`

Consolidated from 3 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0081/Selection.lean
section _Consolidated_001

/-!
# Selecting trees in reserved subsets of planar compacta

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter Metric
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

private theorem rational_strip {x : ℝ} {W : Set ℝ} (hW : W ∈ 𝓝 x) :
    ∃ U : Set ℝ, IsOpen U ∧ x ∈ U ∧ closure U ⊆ W ∧
      ∀ y, Irrational y → y ∈ closure U → y ∈ U := by
  obtain ⟨δ, hd, hs⟩ := Metric.mem_nhds_iff.mp hW
  obtain ⟨a, ha, ha'⟩ := exists_rat_btwn (sub_lt_self x hd)
  obtain ⟨b, hb, hb'⟩ := exists_rat_btwn (lt_add_of_pos_right x hd)
  refine ⟨Ioo a b, isOpen_Ioo, ⟨ha', hb⟩, ?_, ?_⟩
  · rw [closure_Ioo (ha'.trans hb).ne]
    intro y hy
    apply hs
    rw [mem_ball, Real.dist_eq, abs_lt]
    exact ⟨by linarith [hy.1], by linarith [hy.2]⟩
  · rw [closure_Ioo (ha'.trans hb).ne]
    intro y hi hy
    exact ⟨hy.1.lt_of_ne fun he ↦ hi ⟨a, he⟩, hy.2.lt_of_ne fun he ↦ hi ⟨b, he.symm⟩⟩

namespace Reserves

variable (R : Reserves) (S : Set (ℝ × ℝ)) (i : Obstacles)

private structure Node where
  d : ℝ × ℝ
  k : ℕ
  U : Set ℝ
  B : Set (ℝ × ℝ)
  good : d ∈ S ∩ R.C i
  layer : d.1 ∈ R.L k
  opened : IsOpen U
  clopen : ∀ y, Irrational y → y ∈ closure U → y ∈ U
  closed : IsClosed B
  center : d ∈ interior B
  strip : B ⊆ Prod.fst ⁻¹' U

variable {R S i}

private structure Child (p q : R.Node S i) (a n : ℕ) : Prop where
  nested : q.B ⊆ p.B
  sub : q.U ⊆ p.U
  away : Disjoint (closure q.U) (R.L p.k)
  small : q.B ⊆ ball q.d ((1 / 2 : ℝ) ^ a)
  narrow : q.U ⊆ ball q.d.1 ((1 / 2 : ℝ) ^ a)
  near : q.B ⊆ ball p.d ((1 / 2 : ℝ) ^ n)
  close : closure q.U ⊆ ball p.d.1 ((1 / 2 : ℝ) ^ n)

private theorem newChild (hs : Rich S) (p : R.Node S i) (a n : ℕ) {W : Set ℝ}
    (ho : IsOpen W) (hw : p.d.1 ∈ W) :
    ∃ q, Child p q a n ∧ q.U ⊆ W := by
  let V := interior p.B ∩ ball p.d ((1 / 2 : ℝ) ^ n) ∩ Prod.fst ⁻¹' W
  have hV : IsOpen V := (isOpen_interior.inter isOpen_ball).inter (ho.preimage continuous_fst)
  have hp : p.d ∈ V := ⟨⟨p.center, mem_ball_self (by positivity)⟩, hw⟩
  obtain ⟨z, ⟨hz, hC⟩, hS, hn, m, hm⟩ :=
    R.select S hs i V hV ⟨p.d, hp, p.good.2⟩ p.k
  have h₁ : z.1 ∈ ball p.d.1 ((1 / 2 : ℝ) ^ n) := by
    have hf := mem_ball.mp hz.1.2
    rw [Prod.dist_eq] at hf
    exact (max_lt_iff.mp hf).1
  have h₂ : z.1 ∈ p.U := p.strip (interior_subset hz.1.1)
  have h₃ : z.1 ∈ ball z.1 ((1 / 2 : ℝ) ^ a) := mem_ball_self (by positivity)
  obtain ⟨U, hu, huz, huc, hir⟩ := rational_strip
    (inter_mem (inter_mem (ho.mem_nhds hz.2) (p.opened.mem_nhds h₂))
      (inter_mem (inter_mem (isOpen_ball.mem_nhds h₁) (isOpen_ball.mem_nhds h₃))
        ((R.closed p.k).isOpen_compl.mem_nhds hn)))
  have h₄ : z ∈ ball z ((1 / 2 : ℝ) ^ a) := mem_ball_self (by positivity)
  obtain ⟨δ, hd, hb⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    (inter_mem (inter_mem (hV.mem_nhds hz) (isOpen_ball.mem_nhds h₄))
      ((hu.preimage continuous_fst).mem_nhds (show z ∈ Prod.fst ⁻¹' U from huz)))
  refine ⟨⟨z, m, U, closedBall z δ, ⟨hS, hC⟩, hm, hu, hir, isClosed_closedBall,
    mem_interior_iff_mem_nhds.mpr (closedBall_mem_nhds _ hd), fun _ h ↦ (hb h).2⟩,
    ⟨fun _ h ↦ interior_subset (hb h).1.1.1.1, fun _ h ↦ (huc (subset_closure h)).1.2,
      disjoint_left.mpr fun _ h ↦ (huc h).2.2, fun _ h ↦ (hb h).1.2,
      fun _ h ↦ (huc (subset_closure h)).2.1.2, fun _ h ↦ (hb h).1.1.1.2,
      fun _ h ↦ (huc h).2.1.1⟩, fun _ h ↦ (huc (subset_closure h)).1.1⟩

private theorem children (hs : Rich S) (p : R.Node S i) (a : ℕ) :
    ∃ f : ℕ → R.Node S i, (∀ n, Child p (f n) a n) ∧
      Pairwise (Disjoint on fun n ↦ (f n).U) := by
  let P (x : ℕ × R.Node S i) := Child p x.2 a x.1
  let r (x y : ℕ × R.Node S i) := x.1 < y.1 ∧ Disjoint x.2.U y.2.U
  have h (s : Finset (ℕ × R.Node S i)) (h : ∀ x ∈ s, P x) : ∃ y, P y ∧ ∀ x ∈ s, r x y := by
    let W := (⋃ x ∈ s, closure x.2.U)ᶜ
    have ho : IsOpen W := (s.finite_toSet.isClosed_biUnion fun _ _ ↦ isClosed_closure).isOpen_compl
    have hw : p.d.1 ∈ W := by
      intro hm
      obtain ⟨x, hx, hz⟩ := mem_iUnion₂.mp hm
      exact disjoint_left.mp (h x hx).away hz p.layer
    obtain ⟨q, hq, hW⟩ := newChild hs p a (s.sup Prod.fst + 1) ho hw
    refine ⟨⟨_, q⟩, hq, fun x hx ↦ ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hx), ?_⟩⟩
    exact disjoint_left.mpr fun _ hu hv ↦ hW hv (mem_iUnion₂.mpr ⟨x, hx, subset_closure hu⟩)
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists P r h
  have hi : StrictMono fun n ↦ (f n).1 := fun m n h ↦ (hr m n h).1
  refine ⟨fun n ↦ (f n).2, fun n ↦ ?_, ?_⟩
  · have hle := pow_le_pow_of_le_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by norm_num) (hi.id_le n)
    exact { hf n with
      near := (hf n).near.trans (ball_subset_ball hle)
      close := (hf n).close.trans (ball_subset_ball hle) }
  · intro m n hn
    rcases hn.lt_or_gt with h | h
    · exact (hr m n h).2
    · exact (hr n m h).2.symm

private theorem small_sets {X : Type} [MetricSpace X] {x : X} {V : Set X}
    (ho : IsOpen V) (hx : x ∈ V) :
    ∀ᶠ n : ℕ in atTop, ball x ((1 / 2 : ℝ) ^ n) ⊆ V := by
  obtain ⟨δ, hd, hV⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds hx)
  filter_upwards [(tendsto_pow_atTop_nhds_zero_of_lt_one
    (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)).eventually_lt_const hd] with n hn
  exact (ball_subset_ball hn.le).trans hV

variable (R i) in
/-- Build a tree inside one reserved set with all nodes in the retained set. -/
theorem tree (hs : Rich S) : ∃ A : StripTree R.L, ∀ t, A.d t ∈ S ∩ R.C i := by
  obtain ⟨z, ⟨_, hc⟩, hz, _, m, hm⟩ := R.select S hs i univ isOpen_univ
    (by simpa using R.nonempty i) 0
  let root : R.Node S i :=
    ⟨z, m, univ, univ, ⟨hz, hc⟩, hm, isOpen_univ, fun _ _ _ ↦ trivial, isClosed_univ,
      by simp, fun _ _ ↦ trivial⟩
  choose f hf hpair using fun (p : R.Node S i) (a : ℕ) ↦ children hs p a
  let N : List ℕ → R.Node S i := List.rec root fun n t p ↦ f p t.length n
  have h (t : List ℕ) (n : ℕ) : Child (N t) (N (n :: t)) t.length n :=
    hf (N t) t.length n
  refine ⟨{
    d := fun t ↦ (N t).d
    k := fun t ↦ (N t).k
    U := fun t ↦ (N t).U
    B := fun t ↦ (N t).B
    belongs := fun t ↦ (N t).layer
    root := rfl
    opened := fun t ↦ (N t).opened
    clopen := fun t ↦ (N t).clopen
    closed := fun t ↦ (N t).closed
    center := fun t ↦ interior_subset (N t).center
    strip := fun t ↦ (N t).strip
    nested := fun t n ↦ (h t n).nested
    sub := fun t n ↦ (h t n).sub
    away := fun t n ↦ (h t n).away.mono_left subset_closure
    siblings := fun t ↦ hpair (N t) t.length
    small := fun t n ↦ (h t n).small
    narrow := fun t n ↦ (h t n).narrow
    accum := ?_
    collects := ?_
  }, fun t ↦ (N t).good⟩
  · intro t V ho hx
    filter_upwards [small_sets ho hx] with n hn
    exact (h t n).near.trans hn
  · intro t V ho hx
    filter_upwards [small_sets ho hx] with n hn
    exact (h t n).close.trans hn

end Reserves

/-- All remaining hypotheses concern only compact sets and selection of points
in the ordinary plane. -/
theorem disproof_of_reserves (R : Reserves) :
    ¬ TopologicalGroups.ArhangelskiiCountableNetworkGroupIndEqDim := by
  refine disproof_of_planar_families fun S hs ↦ ?_
  choose A hA using fun i ↦ R.tree i hs
  exact ⟨Obstacles, R.planarFamily A hA⟩

end TopologyByExample.OpenProblems.TierS.Op0081

end
end _Consolidated_001

-- Source: TbeOp0081/Codes.lean
section _Consolidated_002

/-!
# Disjoint compact subsets with countably many layers

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter Metric
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

open Cardinal

private abbrev Bits := ℕ → Bool

private theorem bits_card : #Bits = 𝔠 := by
  rw [Bits, mk_arrow, lift_id, lift_id, mk_nat, mk_bool, two_power_aleph0]

private theorem bits_open {V : Set Bits} {x : Bits} (hx : V ∈ 𝓝 x) :
    ∃ f : Bits → Bits, Injective f ∧ range f ⊆ V := by
  rw [nhds_pi, Filter.mem_pi] at hx
  obtain ⟨I, hI, t, ht, h⟩ := hx
  obtain ⟨m, hm⟩ := hI.bddAbove
  let f (y : Bits) (n : ℕ) := if n ≤ m then x n else y (n - (m + 1))
  refine ⟨f, fun y z he ↦ funext fun j ↦ ?_, range_subset_iff.mpr fun y ↦ h fun n hn ↦ ?_⟩
  · have he' := congrFun he (j + (m + 1))
    have hu : ¬ j + (m + 1) ≤ m := by omega
    simpa [f, hu] using he'
  · simp only [f, ite_eq_left (hm hn)]
    exact mem_of_mem_nhds (ht n)

private theorem dense_avoid {D : Set Bits} (hd : Dense D) (t : Bits) :
    Dense (D \ {t}) := by
  intro x
  apply _root_.mem_closure_iff.mpr
  intro V ho hx
  obtain ⟨f, hf, hs⟩ := bits_open (ho.mem_nhds hx)
  have hn : (V \ {t}).Nonempty := by
    by_cases h : f (fun _ ↦ true) = t
    · refine ⟨_, hs (mem_range_self fun _ ↦ false), ?_⟩
      intro he
      have := congrFun (hf ((show f (fun _ ↦ false) = t from he).trans h.symm)) 0
      contradiction
    · exact ⟨_, hs (mem_range_self fun _ ↦ true), h⟩
  obtain ⟨y, hy, hD⟩ := hd.inter_open_nonempty _ (ho.sdiff isClosed_singleton) hn
  exact ⟨y, hy.1, hD, hy.2⟩

private structure Cube where
  map : Bits → ℝ
  cont : Continuous map
  inj : Injective map
  irr : ∀ x, Irrational (map x)

private theorem exists_cube {U : Set ℝ} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ c : Cube, range c.map ⊆ U := by
  let Q := range (fun q : ℚ ↦ (q : ℝ))
  let Y := U ∩ Qᶜ
  have hQ : Q.Countable := countable_range _
  have : PolishSpace Y := (ho.isGδ.inter hQ.isGδ_compl).polishSpace
  have hu : ¬ Y.Countable := by
    intro h
    obtain ⟨a, b, hab, hs⟩ := ho.exists_Ioo_subset hn
    have hc : (Ioo a b).Countable := (hQ.union h).mono fun x hx ↦
      or_iff_not_imp_left.mpr fun h' ↦ ⟨hs hx, h'⟩
    have h' := le_aleph0_iff_set_countable.mpr hc
    rw [mk_Ioo_real hab] at h'
    exact aleph0_lt_continuum.not_ge h'
  have hY : ¬ (univ : Set Y).Countable := fun h ↦ hu (by simpa using h.image Subtype.val)
  obtain ⟨f, _, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hY
  exact ⟨⟨Subtype.val ∘ f, continuous_subtypeVal.comp hf, Subtype.val_injective.comp hi,
    fun t ↦ (f t).prop.2⟩, range_subset_iff.mpr fun t ↦ (f t).prop.1⟩

private theorem cubes :
    ∃ c : ℕ → Cube, Pairwise (Disjoint on fun n ↦ range (c n).map) ∧
      ∀ U : Set ℝ, IsOpen U → U.Nonempty → ∃ n, range (c n).map ⊆ U := by
  obtain ⟨b, hb, he, hb'⟩ := exists_countable_basis ℝ
  have hbn : b.Nonempty := by
    obtain ⟨U, hu, _⟩ := hb'.exists_subset_of_mem_open (mem_univ (0 : ℝ)) isOpen_univ
    exact ⟨U, hu⟩
  obtain ⟨B, hB⟩ := hb.exists_surjective hbn
  have hstep (n : ℕ) (f : Fin n → Cube) :
      ∃ q : Cube, range q.map ⊆ (B n).val ∧ ∀ m, Disjoint (range (f m).map) (range q.map) := by
    let V := ⋃ m, range (f m).map
    have hv : IsClosed V :=
      isClosed_iUnion_of_finite fun m ↦ (isCompact_range (f m).cont).isClosed
    have ho := hb'.isOpen (B n).prop
    have hn : (B n).val.Nonempty :=
      ne_empty_iff_nonempty.mp fun h ↦ he (h ▸ (B n).prop)
    obtain ⟨x, hx, hq⟩ := Dense.inter_open_nonempty (Rat.denseRange_cast (𝕜 := ℝ)) _ ho hn
    have hnv : x ∉ V := by
      intro h
      obtain ⟨m, t, rfl⟩ := mem_iUnion.mp h
      exact (f m).irr t hq
    obtain ⟨q, hq'⟩ := exists_cube (ho.sdiff hv) ⟨x, hx, hnv⟩
    exact ⟨q, hq'.trans sdiff_subset, fun m ↦ disjoint_left.mpr fun _ h1 h2 ↦
      (hq' h2).2 (mem_iUnion.mpr ⟨m, h1⟩)⟩
  choose step hsub hdis using hstep
  let c := Nat.strongRec (motive := fun _ ↦ Cube)
    fun n f ↦ step n (fun m ↦ f m m.prop)
  have hc (n) : c n = step n (fun m ↦ c m) := Nat.strongRec_eq _ _
  have hd (i j) (h : i < j) : Disjoint (range (c i).map) (range (c j).map) := by
    rw [hc j]
    exact hdis j (fun m ↦ c m) ⟨i, h⟩
  refine ⟨c, fun i j hn ↦ hn.lt_or_gt.elim (hd _ _) (fun h ↦ (hd _ _ h).symm), ?_⟩
  rintro U ho ⟨x, hx⟩
  obtain ⟨V, hv, _, hs⟩ := hb'.exists_subset_of_mem_open hx ho
  obtain ⟨n, hn⟩ := hB ⟨V, hv⟩
  refine ⟨n, ?_⟩
  rw [hc n]
  exact (hsub n _).trans (by rw [hn]; exact hs)

private def interleave (b : Bits × Bits) (n : ℕ) :=
  if (Nat.unpair n).1 = 0 then b.1 (Nat.unpair n).2 else b.2 (Nat.unpair n).2

private theorem interleave_inj : Injective interleave := by
  intro a b h
  apply Prod.ext
  · exact funext fun n ↦ by simpa [interleave] using congrFun h (Nat.pair 0 n)
  · exact funext fun n ↦ by simpa [interleave] using congrFun h (Nat.pair 1 n)

private theorem interleave_cont : Continuous interleave := by
  apply continuous_pi
  intro n
  unfold interleave
  exact continuous_if_const _ (fun _ ↦ (continuous_apply _).comp continuous_fst)
    (fun _ ↦ (continuous_apply _).comp continuous_snd)

private theorem labels : ∃ f : Obstacles → Bits, Injective f := by
  let g : Obstacles → {A : Set (ℝ × ℝ) // MeasurableSet A} :=
    fun i ↦ ⟨i.val, i.prop.1.measurableSet⟩
  have hg : Injective g := fun _ _ h ↦ Subtype.ext (Subtype.mk.inj h)
  have hb := (mk_le_of_injective hg).trans (borel_bound _)
  rw [← bits_card] at hb
  obtain ⟨f⟩ := (Cardinal.le_def Obstacles Bits).mp hb
  exact ⟨f, f.injective⟩

/-- Pairwise disjoint compact subsets of the horizontal projections of the
obstacles. The layers cut each of these compacta in large sets. -/
structure Columns where
  /-- Countably many closed layers. -/
  L : ℕ → Set ℝ
  /-- Compact horizontal projections. -/
  H : Obstacles → Set ℝ
  closed : ∀ n, IsClosed (L n)
  disjoint : Pairwise (Disjoint on L)
  compact : ∀ i, IsCompact (H i)
  nonempty : ∀ i, (H i).Nonempty
  sub : ∀ i, H i ⊆ Prod.fst '' i.val
  irr : ∀ i, ∀ x ∈ H i, Irrational x
  apart : Pairwise (Disjoint on H)
  wide : ∀ i V, IsOpen V → (V ∩ H i).Nonempty →
    ∀ n, ∃ m, m ≠ n ∧ 𝔠 ≤ #↥(V ∩ H i ∩ L m)

/-- Use three Cantor coordinates. The first identifies the obstacle, the second
identifies a layer, and the third supplies continuum many horizontal positions. -/
theorem exists_columns : Nonempty Columns := by
  obtain ⟨c, hdis, hc⟩ := cubes
  choose b hb using fun i : Obstacles ↦
    hc (interior (Prod.fst '' i.val)) isOpen_interior i.prop.2
  obtain ⟨z, hz⟩ := labels
  obtain ⟨D, hD, hd⟩ := exists_countable_dense Bits
  have := hD.to_subtype
  have := hd.nonempty.to_subtype
  let := Encodable.ofCountable (ℕ × D)
  let := Denumerable.ofEncodableOfInfinite (ℕ × D)
  let e := (Denumerable.eqv (ℕ × D)).symm
  let r (n : ℕ) (u : Bits × Bits × Bits) :=
    (c n).map (interleave (u.1, interleave u.2))
  have hr (n) : Continuous (r n) := (c n).cont.comp
    (interleave_cont.comp (continuous_fst.prodMk (interleave_cont.comp continuous_snd)))
  have inj {n m} {u v} (he : r n u = r m v) : n = m ∧ u = v := by
    obtain rfl : n = m := by_contra fun hn ↦ disjoint_left.mp (hdis hn)
      (mem_range_self _) ⟨_, he.symm⟩
    have he' := interleave_inj ((c n).inj he)
    exact ⟨rfl, Prod.ext (Prod.mk.inj he').1 (interleave_inj (Prod.mk.inj he').2)⟩
  let L (n : ℕ) := range (fun p : Bits × Bits ↦ r (e n).1 (p.1, (e n).2.val, p.2))
  let H (i : Obstacles) := range (fun p : Bits × Bits ↦ r (b i) (z i, p))
  refine ⟨{
    L := L
    H := H
    closed := fun n ↦ (isCompact_range ((hr (e n).1).comp
      (continuous_fst.prodMk (continuous_const.prodMk continuous_snd)))).isClosed
    disjoint := ?_
    compact := fun i ↦ isCompact_range
      ((hr (b i)).comp (continuous_const.prodMk continuous_id))
    nonempty := fun _ ↦ range_nonempty _
    sub := fun i ↦ range_subset_iff.mpr fun _ ↦ interior_subset (hb i (mem_range_self _))
    irr := ?_
    apart := ?_
    wide := ?_
  }⟩
  · intro n m hn
    apply disjoint_left.mpr
    rintro _ ⟨p, rfl⟩ ⟨q, he⟩
    obtain ⟨he₁, he₂⟩ := inj he
    exact hn (e.injective (Prod.ext he₁ (Subtype.ext
      (congrArg (fun u ↦ u.2.1) he₂)))).symm
  · rintro i _ ⟨p, rfl⟩
    exact (c _).irr _
  · intro i j hn
    apply disjoint_left.mpr
    rintro _ ⟨p, rfl⟩ ⟨q, he⟩
    exact hn (hz (congrArg Prod.fst (inj he).2)).symm
  · rintro i V ho ⟨_, hv, ⟨⟨t, u⟩, rfl⟩⟩ n
    have ho' : IsOpen {a : Bits | r (b i) (z i, a, u) ∈ V} :=
      ho.preimage ((hr _).comp (continuous_const.prodMk (continuous_id.prodMk continuous_const)))
    obtain ⟨a, ha, hD, hn⟩ := (dense_avoid hd (e n).2.val).inter_open_nonempty _ ho' ⟨t, hv⟩
    let m := e.symm (b i, ⟨a, hD⟩)
    have hm : e m = (b i, ⟨a, hD⟩) := e.apply_symm_apply _
    have hmn : m ≠ n := by
      intro he
      rw [he] at hm
      exact hn (congrArg (fun p : ℕ × D ↦ p.2.val) hm.symm)
    have ho'' : IsOpen {v : Bits | r (b i) (z i, a, v) ∈ V} :=
      ho.preimage ((hr _).comp (continuous_const.prodMk (continuous_const.prodMk continuous_id)))
    obtain ⟨f, hf, hs⟩ := bits_open (ho''.mem_nhds (show r (b i) (z i, a, u) ∈ V from ha))
    let g (v : Bits) := r (b i) (z i, a, f v)
    have hsub (v) : g v ∈ V ∩ H i ∩ L m := by
      refine ⟨⟨hs (mem_range_self v), ⟨(a, f v), rfl⟩⟩, ⟨(z i, f v), ?_⟩⟩
      dsimp only
      rw [hm]
    refine ⟨m, hmn, ?_⟩
    rw [← bits_card]
    apply mk_le_of_injective (f := fun v ↦ (⟨g v, hsub v⟩ : ↥(V ∩ H i ∩ L m)))
    intro v w he
    exact hf (congrArg (fun u ↦ u.2.2) (inj (show g v = g w from Subtype.mk.inj he)).2)

end TopologyByExample.OpenProblems.TierS.Op0081

end
end _Consolidated_002

-- Source: TbeOp0081.lean
section _Consolidated_003

/-!
# A group with a countable network and unequal dimensions

We disprove the coincidence of small inductive dimension and covering dimension
for Hausdorff topological groups with a countable network. The witness at bound
one is an abelian group generated by point evaluations. Its generating space
has small inductive dimension greater than one, while all finite powers have
covering dimension at most one.

The construction uses a family of graph coordinates on a subset of the plane.
Here we lift the disjoint horizontal Cantor sets of `Codes` into planar compacta
by minimal compact surjections. This gives the selections needed in `Selection`
to build all the trees defining the graph coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.TierS.Op0081

/-- A compact set over a compact horizontal set contains a minimal compact lift.
Every nonempty relatively open part of the lift projects over a nonempty
relatively open part of the horizontal set. -/
private theorem compact_lift {K : Set (ℝ × ℝ)} {F : Set ℝ}
    (hk : IsCompact K) (hf : IsCompact F) (hs : F ⊆ Prod.fst '' K) :
    ∃ C ⊆ K, IsCompact C ∧ Prod.fst '' C = F ∧
      ∀ V, IsOpen V → (V ∩ C).Nonempty →
        ∃ W, IsOpen W ∧ (W ∩ F).Nonempty ∧ W ∩ F ⊆ Prod.fst '' (V ∩ C) := by
  let A := K ∩ Prod.fst ⁻¹' F
  have ha := hk.inter_right (hf.isClosed.preimage (continuous_fst (Y := ℝ)))
  let P : Set (Set (ℝ × ℝ)) := {T | T ⊆ A ∧ IsCompact T ∧ F ⊆ Prod.fst '' T}
  have hA : A ∈ P := by
    refine ⟨Subset.rfl, ha, fun x hx ↦ ?_⟩
    obtain ⟨z, hz, rfl⟩ := hs hx
    exact ⟨z, ⟨hz, hx⟩, rfl⟩
  have lower (D : Set (Set (ℝ × ℝ))) (hd : D ⊆ P) (hc : IsChain (· ⊆ ·) D) :
      ∃ T ∈ P, ∀ U ∈ D, T ⊆ U := by
    rcases D.eq_empty_or_nonempty with rfl | hn
    · exact ⟨A, hA, by simp⟩
    obtain ⟨U, hu⟩ := hn
    have hsub := (sInter_subset_of_mem hu).trans (hd hu).1
    have hcl := isClosed_sInter fun T ht ↦ (hd ht).2.1.isClosed
    refine ⟨⋂₀ D, ⟨hsub, ha.of_isClosed_subset hcl hsub, fun x hx ↦ ?_⟩,
      fun _ ht ↦ sInter_subset_of_mem ht⟩
    have : Nonempty D := ⟨⟨U, hu⟩⟩
    let B := (Prod.fst : ℝ × ℝ → ℝ) ⁻¹' {x}
    have hB : IsClosed B := isClosed_singleton.preimage continuous_fst
    have hcomp (T : D) := (hd T.prop).2.1.inter_right hB
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun T : D ↦ T.val ∩ B) (fun S T ↦ by
        rcases hc.total S.prop T.prop with h | h
        · exact ⟨S, Subset.rfl, inter_subset_inter_left _ h⟩
        · exact ⟨T, inter_subset_inter_left _ h, Subset.rfl⟩)
      (fun T ↦ by
        obtain ⟨w, hw, he⟩ := (hd T.prop).2.2 hx
        exact ⟨w, hw, he⟩)
      hcomp (fun T ↦ (hcomp T).isClosed)
    exact ⟨z, fun T ht ↦ (mem_iInter.mp hz ⟨T, ht⟩).1, (mem_iInter.mp hz ⟨U, hu⟩).2⟩
  obtain ⟨C, ⟨hsub, hC, him⟩, hmin⟩ := zorn_superset P lower
  have he : Prod.fst '' C = F :=
    Subset.antisymm (image_subset_iff.mpr (hsub.trans inter_subset_right)) him
  refine ⟨C, hsub.trans inter_subset_left, hC, he, ?_⟩
  rintro V ho ⟨z, hv, hz⟩
  have hcomp := hC.inter_right ho.isClosed_compl
  let W := (Prod.fst '' (C ∩ Vᶜ))ᶜ
  have hn : ¬ F ⊆ Prod.fst '' (C ∩ Vᶜ) := fun h ↦
    (hmin ⟨inter_subset_left.trans hsub, hcomp, h⟩ inter_subset_left hz).2 hv
  obtain ⟨x, hx, hx'⟩ := not_subset.mp hn
  refine ⟨W, (hcomp.image continuous_fst).isClosed.isOpen_compl, ⟨x, hx', hx⟩, ?_⟩
  rintro y ⟨hy, hy'⟩
  obtain ⟨w, hw, rfl⟩ := him hy'
  exact ⟨w, ⟨by_contra fun h ↦ hy ⟨w, ⟨hw, h⟩, rfl⟩, hw⟩, rfl⟩

/-- Each relatively open piece of a lift has a Borel portion projecting onto
continuum many positions in some layer other than the prescribed one. -/
theorem exists_reserves : Nonempty Reserves := by
  obtain ⟨R⟩ := exists_columns
  choose C hsub hc he hwide using fun i : Obstacles ↦
    compact_lift i.prop.1 (R.compact i) (R.sub i)
  refine ⟨{
    L := R.L
    C := C
    closed := R.closed
    disjoint := R.disjoint
    compact := hc
    nonempty := ?_
    sub := hsub
    irr := fun i z hz ↦ R.irr i z.1 (he i ▸ mem_image_of_mem _ hz)
    apart := ?_
    select := ?_
  }⟩
  · intro i
    obtain ⟨x, hx⟩ := R.nonempty i
    rw [← he] at hx
    obtain ⟨z, hz, _⟩ := hx
    exact ⟨z, hz⟩
  · intro i j hn
    change Disjoint (Prod.fst '' C i) (Prod.fst '' C j)
    rw [he, he]
    exact R.apart hn
  · intro S hs i V ho hn n
    obtain ⟨W, hw, hw', hi⟩ := hwide i V ho hn
    obtain ⟨m, hmn, hcard⟩ := R.wide i W hw hw' n
    let B := V ∩ C i ∩ Prod.fst ⁻¹' R.L m
    have hb : MeasurableSet B := (ho.measurableSet.inter (hc i).measurableSet).inter
      ((R.closed m).measurableSet.preimage measurable_fst)
    have hB : W ∩ R.H i ∩ R.L m ⊆ Prod.fst '' B := by
      rintro x ⟨hx, hl⟩
      obtain ⟨z, hz, rfl⟩ := hi hx
      exact ⟨z, ⟨hz, hl⟩, rfl⟩
    obtain ⟨z, hz, hV, hm⟩ := hs B hb (hcard.trans (mk_le_mk_of_subset hB))
    exact ⟨z, hV, hz, disjoint_left.mp (R.disjoint hmn) hm, m, hm⟩

/-- The small inductive and covering dimension bounds need not coincide
for Hausdorff topological groups with a countable network. -/
theorem not_arhangelskiiCountableNetworkGroupIndEqDim :
    ¬ TopologicalGroups.ArhangelskiiCountableNetworkGroupIndEqDim := by
  obtain ⟨R⟩ := exists_reserves
  exact disproof_of_reserves R

end TopologyByExample.OpenProblems.TierS.Op0081

end
end _Consolidated_003
