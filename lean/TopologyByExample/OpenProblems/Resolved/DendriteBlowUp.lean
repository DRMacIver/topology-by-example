/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Resolved.Combs
import TopologyByExample.Theorems.DendriteFixed
import TopologyByExample.Theorems.CutMore
import Mathlib.Tactic

/-!
# Blowing up points of a dendrite

Let `Y` be a dendrite and `P` a countable set of points of `Y`. Every point `p` of `P` is replaced
by a comb `T`, and the components of the complement of `p` are attached at the tips of different
teeth of this comb. The space `BlowUp P d` obtained in this way is a dendrite, and its projection
to `Y` is monotone.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DendriteBlowUp

open Combs

/-! ### Connected preimages -/

/-- The part of a closed set over a connected set is connected if its fibres are. -/
public theorem isPreconnected_over {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [CompactSpace A] [T2Space B] {f : A → B} (hf : Continuous f) {Q : Set A} (hQ : IsClosed Q)
    {S : Set B} (hS : IsPreconnected S) (h : ∀ s ∈ S, IsConnected (Q ∩ f ⁻¹' {s})) :
    IsPreconnected (Q ∩ f ⁻¹' S) := by
  rw [isPreconnected_closed_iff]
  rintro t t' ht ht' hsub ⟨a, ha, hat⟩ ⟨b, hb, hbt⟩
  have hcl {t : Set A} (ht : IsClosed t) : IsClosed (f '' (Q ∩ t)) :=
    ((hQ.inter ht).isCompact.image hf).isClosed
  obtain ⟨s, hs, ⟨x, ⟨hxQ, hxt⟩, hx⟩, y, ⟨hyQ, hyt⟩, hy⟩ := isPreconnected_closed_iff.1 hS _ _
    (hcl ht) (hcl ht') (fun s hs ↦ by
      obtain ⟨x, hxQ, hx⟩ := (h s hs).nonempty
      have hx' : f x = s := hx
      rcases hsub ⟨hxQ, show f x ∈ S from hx'.symm ▸ hs⟩ with h | h
      · exact Or.inl ⟨x, ⟨hxQ, h⟩, hx'⟩
      · exact Or.inr ⟨x, ⟨hxQ, h⟩, hx'⟩)
    ⟨f a, ha.2, a, ⟨ha.1, hat⟩, rfl⟩ ⟨f b, hb.2, b, ⟨hb.1, hbt⟩, rfl⟩
  have hF : Q ∩ f ⁻¹' {s} ⊆ Q ∩ f ⁻¹' S := fun z hz ↦
    ⟨hz.1, show f z ∈ S from (show f z = s from hz.2).symm ▸ hs⟩
  obtain ⟨z, hz, hz'⟩ := isPreconnected_closed_iff.1 (h s hs).isPreconnected t t' ht ht'
    (hF.trans hsub) ⟨x, ⟨hxQ, hx⟩, hxt⟩ ⟨y, ⟨hyQ, hy⟩, hyt⟩
  exact ⟨z, hF hz, hz'⟩

/-! ### The comb -/

/-- The positions of the teeth. -/
public noncomputable def c (n : ℕ) : ℝ := 1 / (n + 2)

public theorem c_pos (n : ℕ) : 0 < c n := by unfold c; positivity

public theorem c_lt_one (n : ℕ) : c n < 1 := by
  unfold c
  rw [div_lt_one (by positivity)]
  linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]

public theorem tendsto_c : Tendsto c atTop (𝓝 0) := by
  have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
  refine h.congr fun n ↦ ?_
  simp only [comp_apply, c]
  push_cast
  congr 1
  ring

public theorem c_injective : Injective c := fun i j h ↦ by
  unfold c at h
  rw [one_div, one_div] at h
  exact_mod_cast add_right_cancel (inv_injective h)

open Classical in
/-- The heights of the teeth. -/
public noncomputable def φ (x : ℝ) : ℝ := if ∃ n, x = c n then x else 0

public theorem φ_c (n : ℕ) : φ (c n) = c n := ite_eq_left ⟨n, rfl⟩

public theorem φ_of_not {x : ℝ} (h : ¬ ∃ n, x = c n) : φ x = 0 := ite_eq_right h

private theorem φ_le {x : ℝ} (h : 0 ≤ x) : φ x ≤ x := by
  unfold φ; split_ifs
  · exact le_rfl
  · exact h

public theorem null_φ : Null φ := by
  refine ⟨fun x ↦ ?_, fun x ↦ ?_, fun ε hε ↦ ?_⟩
  · by_cases h : ∃ n, x = c n
    · obtain ⟨n, rfl⟩ := h; rw [φ_c]; exact (c_pos n).le
    · rw [φ_of_not h]
  · by_cases h : ∃ n, x = c n
    · obtain ⟨n, rfl⟩ := h; rw [φ_c]; exact (c_lt_one n).le
    · rw [φ_of_not h]; exact zero_le_one
  · obtain ⟨N, hN⟩ := eventually_atTop.1 (tendsto_c.eventually_lt_const hε)
    refine ((finite_Iio N).image c).subset fun x hx ↦ ?_
    by_cases h : ∃ n, x = c n
    · obtain ⟨n, rfl⟩ := h
      refine ⟨n, show n < N from not_le.1 fun hn ↦ ?_, rfl⟩
      have : ε ≤ c n := φ_c n ▸ hx
      exact absurd (hN n hn) (not_lt.2 this)
    · exact absurd (show ε ≤ 0 from φ_of_not h ▸ hx) (not_le.2 hε)

/-- Near a point other than zero there are no other teeth. -/
public theorem φ_isolated {s : ℝ} (hs : 0 < s) :
    ∃ δ > 0, ∀ x, x ≠ s → |x - s| < δ → φ x = 0 := by
  obtain ⟨δ, hδ, hiso⟩ := null_φ.isolate s (half_pos hs)
  refine ⟨min δ (s / 2), lt_min hδ (half_pos hs), fun x hne hx ↦ ?_⟩
  refine φ_of_not fun ⟨n, hn⟩ ↦ ?_
  have h1 := hiso x hne (hx.trans_le (min_le_left _ _))
  rw [hn, φ_c, ← hn] at h1
  linarith [(abs_lt.1 (hx.trans_le (min_le_right _ _))).1]

/-- The comb which replaces a point. -/
public abbrev T : Type := ↥(Comb 0 1 φ)

/-- The tips of the teeth. -/
@[expose] public noncomputable def tip (i : ℕ) : T :=
  ⟨(c i, c i), ⟨(c_pos i).le, (c_lt_one i).le⟩, (c_pos i).le, (φ_c i).ge⟩

public theorem tip_injective : Injective tip := fun _ _ h ↦
  c_injective (congrArg (fun z : T ↦ z.val.1) h)

public theorem dendriteSpace_T : DendriteSpace T := dendriteSpace null_φ zero_lt_one

/-! ### Components of the complement of a point -/

variable {Y : Type} [TopologicalSpace Y] {d : ℕ → Y} {q y y' : Y}

/-- The number of a component of the complement of `q`: the first index of a point of the
sequence `d` in it. -/
@[expose] public noncomputable def idx (d : ℕ → Y) (q y : Y) : ℕ :=
  sInf {i | d i ∈ connectedComponentIn {q}ᶜ y}

section Components

variable [T1Space Y] [LocallyConnectedSpace Y]

/-- The components of the complement of a point are open. -/
public theorem isOpen_comp : IsOpen (connectedComponentIn {q}ᶜ y) :=
  isClosed_singleton.isOpen_compl.connectedComponentIn

omit [T1Space Y] [LocallyConnectedSpace Y] in
private theorem idx_congr (h : y' ∈ connectedComponentIn {q}ᶜ y) : idx d q y' = idx d q y := by
  unfold idx; rw [connectedComponentIn_eq h]

/-- Points with the same number are in the same component. -/
public theorem comp_eq (hd : DenseRange d) (hy : y ≠ q) (hy' : y' ≠ q)
    (h : idx d q y = idx d q y') :
    connectedComponentIn {q}ᶜ y = connectedComponentIn {q}ᶜ y' := by
  have key {y : Y} (hy : y ≠ q) : d (idx d q y) ∈ connectedComponentIn {q}ᶜ y :=
    Nat.sInf_mem (s := {i | d i ∈ connectedComponentIn {q}ᶜ y})
      (hd.exists_mem_open isOpen_comp ⟨y, mem_connectedComponentIn hy⟩)
  have h1 := key hy
  rw [h] at h1
  exact (connectedComponentIn_eq h1).trans (connectedComponentIn_eq (key hy')).symm

/-- The number is locally constant. -/
private theorem isOpen_idx (d : ℕ → Y) (q : Y) (J : Set ℕ) :
    IsOpen {y | y ≠ q ∧ idx d q y ∈ J} := by
  refine isOpen_iff_mem_nhds.2 fun y ⟨hy, hyJ⟩ ↦ ?_
  filter_upwards [isOpen_comp.mem_nhds (mem_connectedComponentIn (F := {q}ᶜ) hy)] with y' h
  exact ⟨connectedComponentIn_subset _ _ h, by rw [idx_congr h]; exact hyJ⟩

/-- A component together with the point `q` is connected. -/
public theorem isPreconnected_insert [ConnectedSpace Y] (hy : y ≠ q) :
    IsPreconnected (insert q (connectedComponentIn {q}ᶜ y)) := by
  refine isPreconnected_connectedComponentIn.subset_closure (subset_insert _ _)
    (insert_subset ?_ subset_closure)
  by_contra hq
  have h1 : closure (connectedComponentIn {q}ᶜ y) ⊆ connectedComponentIn {q}ᶜ y :=
    isPreconnected_connectedComponentIn.closure.subset_connectedComponentIn
      (subset_closure (mem_connectedComponentIn hy)) fun z hz hzq ↦ hq (hzq ▸ hz)
  have h2 := IsClopen.eq_univ ⟨isClosed_of_closure_subset h1, isOpen_comp⟩
    ⟨y, mem_connectedComponentIn (F := {q}ᶜ) hy⟩
  have h3 : q ∈ connectedComponentIn {q}ᶜ y := h2 ▸ mem_univ q
  exact connectedComponentIn_subset _ _ h3 rfl

end Components

/-! ### The blow-up -/

variable {P : Set Y}

/-- The dendrite `Y` with a comb in place of each point of `P`. -/
@[expose] public def BlowUp (P : Set Y) (d : ℕ → Y) : Set (Y × (P → T)) :=
  {x | ∀ q : P, x.1 ≠ q → x.2 q = tip (idx d q x.1)}

/-- The projection to `Y`. -/
@[expose] public def proj (P : Set Y) (d : ℕ → Y) (x : BlowUp P d) : Y := x.val.1

public theorem continuous_proj : Continuous (proj P d) :=
  continuous_fst.comp continuous_subtypeVal

/-- The inclusion of the comb which replaces a point. -/
private noncomputable def incl (P : Set Y) (d : ℕ → Y) (p : P) (w : T) : BlowUp P d := by
  classical
  exact ⟨(p, fun q ↦ if q = p then w else tip (idx d q p)), fun q hq ↦
    ite_eq_right fun h ↦ hq (congrArg Subtype.val h).symm⟩

private theorem incl_self (p : P) (w : T) : (incl P d p w).val.2 p = w := by
  unfold incl; simp

private theorem continuous_incl (p : P) : Continuous (incl P d p) := by
  classical
  refine Continuous.subtype_mk (continuous_const.prodMk (continuous_pi fun q ↦ ?_)) _
  by_cases h : q = p
  · simp only [h, ite_true]; exact continuous_id
  · simp only [h, ite_false]; exact continuous_const

/-- Points over the same point of `Y` differ only in the comb over it. -/
public theorem ext_of {x x' : BlowUp P d} (h : proj P d x = proj P d x')
    (h' : ∀ p : P, proj P d x = p → x.val.2 p = x'.val.2 p) : x = x' := by
  refine Subtype.ext (Prod.ext h (funext fun q ↦ ?_))
  by_cases hq : proj P d x = q
  · exact h' q hq
  · rw [x.property q hq, x'.property q (fun h1 ↦ hq (h.trans h1))]
    change tip (idx d q (proj P d x)) = tip (idx d q (proj P d x'))
    rw [h]

private theorem eq_incl {x : BlowUp P d} {p : P} (h : proj P d x = p) :
    x = incl P d p (x.val.2 p) := by
  refine ext_of h fun q hq ↦ ?_
  obtain rfl : p = q := Subtype.ext (h.symm.trans hq)
  rw [incl_self]

private theorem exists_point (y : Y) : ∃ x : BlowUp P d, proj P d x = y := by
  by_cases h : y ∈ P
  · exact ⟨incl P d ⟨y, h⟩ (tip 0), rfl⟩
  · exact ⟨⟨(y, fun q ↦ tip (idx d q y)), fun _ _ ↦ rfl⟩, rfl⟩

/-- The projection is monotone. -/
public theorem isMonotoneMap_proj : IsMonotoneMap (proj P d) := by
  refine ⟨continuous_proj, exists_point, fun y ↦ ?_⟩
  have hT : ConnectedSpace T := dendriteSpace_T.2.2.1
  by_cases h : y ∈ P
  · convert! isConnected_range (continuous_incl (P := P) (d := d) ⟨y, h⟩) using 1
    ext x
    exact ⟨fun hx ↦ ⟨_, (eq_incl (p := ⟨y, h⟩) hx).symm⟩, by rintro ⟨w, rfl⟩; rfl⟩
  · obtain ⟨x, hx⟩ := exists_point (P := P) (d := d) y
    convert! isConnected_singleton (x := x) using 1
    ext x'
    refine ⟨fun hx' ↦ ext_of (Eq.trans hx' hx.symm) fun p hp ↦ ?_, by rintro rfl; exact hx⟩
    exact absurd (show y ∈ P from (show proj P d x' = y from hx') ▸ hp ▸ p.property) h

variable [CompactSpace Y] [MetrizableSpace Y] [ConnectedSpace Y] [LocallyConnectedSpace Y]

omit [CompactSpace Y] [ConnectedSpace Y] in
private theorem isClosed_blowUp : IsClosed (BlowUp P d) := by
  have : BlowUp P d = ⋂ q : P, {x : Y × (P → T) | x.1 ≠ q.val → x.2 q = tip (idx d q x.1)} := by
    ext x; simp only [BlowUp, mem_iInter, mem_ofPred_eq]
  rw [this]
  refine isClosed_iInter fun q ↦ ⟨?_⟩
  have h : {x : Y × (P → T) | x.1 ≠ q.val → x.2 q = tip (idx d q x.1)}ᶜ =
      ⋃ i : ℕ, {x | (x.1 ≠ q.val ∧ idx d q x.1 ∈ ({i} : Set ℕ)) ∧ x.2 q ≠ tip i} := by
    ext x
    simp only [mem_compl_iff, mem_ofPred_eq, mem_iUnion, mem_singleton_iff, Classical.not_imp]
    exact ⟨fun h ↦ ⟨_, ⟨h.1, rfl⟩, h.2⟩, by rintro ⟨i, ⟨h1, rfl⟩, h2⟩; exact ⟨h1, h2⟩⟩
  rw [h]
  exact isOpen_iUnion fun i ↦ ((isOpen_idx d q {i}).preimage continuous_fst).inter
    (isOpen_compl_singleton.preimage ((continuous_apply q).comp continuous_snd))

omit [ConnectedSpace Y] in
public theorem compactSpace_blowUp : CompactSpace (BlowUp P d) := by
  have : CompactSpace T := dendriteSpace_T.1
  exact isCompact_iff_compactSpace.1 isClosed_blowUp.isCompact

omit [ConnectedSpace Y] in
/-- Preimages of connected sets are connected. -/
public theorem isPreconnected_preimage {S : Set Y} (hS : IsPreconnected S) :
    IsPreconnected (proj P d ⁻¹' S) := by
  have := compactSpace_blowUp (P := P) (d := d)
  have h := isPreconnected_over (continuous_proj (P := P) (d := d)) isClosed_univ hS
    fun s _ ↦ by rw [univ_inter]; exact isMonotoneMap_proj.2.2 s
  rwa [univ_inter] at h

/-- The part of the blow-up over a connected set `V` around `p` and over a connected part `A` of
the comb is connected. -/
public theorem isPreconnected_part (hY : NoSimpleClosedCurve Y) {p : P}
    {V : Set Y} (hV : IsPreconnected V) (hpV : p.val ∈ V) {A : Set T} (hA : IsPreconnected A)
    (hne : A.Nonempty) :
    IsPreconnected {x : BlowUp P d | proj P d x ∈ V ∧ x.val.2 p ∈ A} := by
  have := compactSpace_blowUp (P := P) (d := d)
  let := metrizableSpaceMetric Y
  have : LocallyPathConnectedSpace Y := LocallyConnectedPaths.locallyPathConnectedSpace
  have : InjectivelyPathConnectedSpace Y := Peano.injectivelyPathConnectedSpace
  have hcopy : IsPreconnected (incl P d p '' A) := hA.image _ (continuous_incl p).continuousOn
  have hsub : incl P d p '' A ⊆ {x : BlowUp P d | proj P d x ∈ V ∧ x.val.2 p ∈ A} := by
    rintro _ ⟨w, hw, rfl⟩
    exact ⟨hpV, by rwa [incl_self]⟩
  obtain ⟨w₀, hw₀⟩ := hne
  refine isPreconnected_of_forall (incl P d p w₀) fun x hx ↦ ?_
  by_cases hxp : proj P d x = p
  · exact ⟨_, hsub, ⟨w₀, hw₀, rfl⟩, ⟨_, hx.2, (eq_incl hxp).symm⟩, hcopy⟩
  -- the part over one component
  let C : Set Y := connectedComponentIn {p.val}ᶜ (proj P d x)
  let Q : Set (BlowUp P d) := {x' | x'.val.2 p = x.val.2 p}
  have hQ : IsClosed Q := isClosed_eq (by fun_prop) continuous_const
  have hxt := x.property p hxp
  have hD : IsPreconnected (Q ∩ proj P d ⁻¹' (V ∩ insert p.val C)) := by
    refine isPreconnected_over continuous_proj hQ
      (hY.isPreconnected_inter hV (isPreconnected_insert hxp)) fun s hs ↦ ?_
    rcases hs.2 with rfl | hsC
    · convert! isConnected_singleton (x := incl P d p (x.val.2 p)) using 1
      ext x'
      constructor
      · rintro ⟨h1, h2⟩
        have h3 := eq_incl (p := p) h2
        rw [show x'.val.2 p = x.val.2 p from h1] at h3
        exact h3
      · rintro rfl
        exact ⟨incl_self _ _, rfl⟩
    · convert! isMonotoneMap_proj.2.2 s using 1
      refine inter_eq_right.2 fun x' hx' ↦ ?_
      have hs' : proj P d x' = s := hx'
      have hsp : s ≠ p := connectedComponentIn_subset _ _ hsC
      change x'.val.2 p = x.val.2 p
      rw [x'.property p (show proj P d x' ≠ p from hs' ▸ hsp), hxt]
      change tip (idx d p (proj P d x')) = tip (idx d p (proj P d x))
      rw [hs', idx_congr hsC]
  refine ⟨(Q ∩ proj P d ⁻¹' (V ∩ insert p.val C)) ∪ incl P d p '' A, union_subset ?_ hsub,
    Or.inr ⟨w₀, hw₀, rfl⟩, Or.inl ⟨rfl, hx.1, Or.inr (mem_connectedComponentIn hxp)⟩,
    hD.union (incl P d p (x.val.2 p)) ⟨incl_self _ _, hpV, Or.inl rfl⟩ ⟨_, hx.2, rfl⟩ hcopy⟩
  rintro x' ⟨h1, h2, -⟩
  exact ⟨h2, (show x'.val.2 p = _ from h1) ▸ hx.2⟩

/-- The blow-up is locally connected. -/
private theorem locallyConnectedSpace_blowUp (hY : NoSimpleClosedCurve Y) :
    LocallyConnectedSpace (BlowUp P d) := by
  have hT : LocallyConnectedSpace T := dendriteSpace_T.2.2.2.1
  refine locallyConnectedSpace_iff_connected_subsets.2 fun x U hU ↦ ?_
  obtain ⟨U', hU', hUU'⟩ := mem_nhds_subtype _ _ _ |>.1 hU
  obtain ⟨O, hO, R, hR, hOR⟩ := mem_nhds_prod_iff.1 hU'
  rw [nhds_pi, Filter.mem_pi] at hR
  obtain ⟨F, hF, W, hW, hWR⟩ := hR
  -- the points of `Y` near the projection for which the coordinates in `F` are right
  let N : Set Y := {y | y ∈ O ∧ ∀ q ∈ F, q.val ≠ proj P d x → y ≠ q ∧ tip (idx d q y) ∈ W q}
  have hN : N ∈ 𝓝 (proj P d x) := by
    refine Filter.inter_mem hO ((Filter.eventually_all_finite hF).2 fun q hq ↦ ?_)
    by_cases h : q.val = proj P d x
    · exact Eventually.of_forall fun _ h' ↦ absurd h h'
    · have h1 := (isOpen_idx d q.val {i | tip i ∈ W q}).mem_nhds
        (x := proj P d x) ⟨Ne.symm h, by
          have := mem_of_mem_nhds (hW q)
          rw [x.property q (Ne.symm h)] at this
          exact this⟩
      filter_upwards [h1] with y hy _ using hy
  obtain ⟨V, hVN, hVo, hxV, hVc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 inferInstance _ N hN
  have hsub {x' : BlowUp P d} (h1 : proj P d x' ∈ V)
      (h2 : ∀ q ∈ F, q.val = proj P d x → x'.val.2 q ∈ W q) : x' ∈ U := by
    refine hUU' (hOR ⟨(hVN h1).1, hWR fun q hq ↦ ?_⟩)
    by_cases h : q.val = proj P d x
    · exact h2 q hq h
    · have h3 := (hVN h1).2 q hq h
      rw [x'.property q h3.1]; exact h3.2
  by_cases hxP : proj P d x ∈ P
  · let p : P := ⟨_, hxP⟩
    obtain ⟨A, hAW, hAo, hxA, hAc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 hT _ (W p) (hW p)
    refine ⟨{x' | proj P d x' ∈ V ∧ x'.val.2 p ∈ A}, IsOpen.mem_nhds ?_ ⟨hxV, hxA⟩,
      isPreconnected_part hY (p := p) hVc.isPreconnected hxV hAc.isPreconnected hAc.nonempty,
      fun x' hx' ↦ hsub hx'.1 fun q _ hqx ↦ ?_⟩
    · exact (hVo.preimage continuous_proj).inter (hAo.preimage
        ((continuous_apply p).comp (continuous_snd.comp continuous_subtypeVal)))
    · obtain rfl : q = p := Subtype.ext hqx
      exact hAW hx'.2
  · exact ⟨proj P d ⁻¹' V, (hVo.preimage continuous_proj).mem_nhds hxV,
      isPreconnected_preimage hVc.isPreconnected, fun x' hx' ↦
        hsub hx' fun q _ hqx ↦ absurd (hqx ▸ q.property) hxP⟩

/-- The blow-up contains no simple closed curve. -/
private theorem noSimpleClosedCurve_blowUp (hY : NoSimpleClosedCurve Y) (hP : P.Countable) :
    NoSimpleClosedCurve (BlowUp P d) := by
  intro g hg
  let := metrizableSpaceMetric Y
  have : LocallyPathConnectedSpace Y := LocallyConnectedPaths.locallyPathConnectedSpace
  have : InjectivelyPathConnectedSpace Y := Peano.injectivelyPathConnectedSpace
  have hh : Continuous (proj P d ∘ g) := continuous_proj.comp g.continuous
  by_cases hc : ∀ u v, proj P d (g u) = proj P d (g v)
  · -- a circle in one of the combs
    by_cases h1 : proj P d (g 1) ∈ P
    · let p : P := ⟨_, h1⟩
      refine dendriteSpace_T.2.2.2.2 ⟨fun u ↦ (g u).val.2 p, by fun_prop⟩ fun u v huv ↦ ?_
      refine hg (ext_of (hc u v) fun q hq ↦ ?_)
      obtain rfl : p = q := Subtype.ext ((hc 1 u).trans hq)
      exact huv
    · have h2 : (1 : Circle) = -1 := hg (ext_of (hc _ _) fun q hq ↦ absurd (hq ▸ q.property) h1)
      have h3 := congrArg (fun z : Circle ↦ (z : ℂ).re) h2
      norm_num at h3
  · push Not at hc
    obtain ⟨u, v, huv⟩ := hc
    obtain ⟨r, hr⟩ := InjectivelyPathConnectedSpace.exists_injective_path _ _ huv
    -- a point of the arc which is not blown up
    obtain ⟨t, ht, ht0, ht1⟩ : ∃ t, r t ∉ P ∧ t ≠ 0 ∧ t ≠ 1 := by
      have h1 : (r ⁻¹' P ∪ {0, 1}).Countable :=
        (hP.preimage hr).union (Set.toFinite _).countable
      by_contra! h
      have h2 : r ⁻¹' P ∪ {0, 1} = univ := eq_univ_of_forall fun t ↦ by
        by_cases h3 : r t ∈ P
        · exact Or.inl h3
        · by_cases h4 : t = 0
          · exact Or.inr (Or.inl h4)
          · exact Or.inr (Or.inr (h t h3 h4))
      rw [h2] at h1
      exact Set.not_countable_univ (α := unitInterval) h1
    have hcon : IsPreconnected {s | proj P d (g s) ≠ r t} := by
      by_cases h : ∃ s₀, proj P d (g s₀) = r t
      · obtain ⟨s₀, hs₀⟩ := h
        convert! CutMore.circle_puncture s₀ using 1
        ext s
        refine ⟨fun h1 h2 ↦ h1 (h2 ▸ hs₀), fun h1 h2 ↦ h1 (hg (ext_of (h2.trans hs₀.symm) ?_))⟩
        exact fun q hq ↦ absurd (h2 ▸ hq ▸ q.property) ht
      · push Not at h
        convert! isPreconnected_univ (α := Circle) using 1
        exact eq_univ_of_forall h
    have h1 := hY.arc_subset_of_isPreconnected (hcon.image _ hh.continuousOn)
      ⟨u, fun h ↦ ht0 (hr (h.symm.trans r.source.symm)), rfl⟩
      ⟨v, fun h ↦ ht1 (hr (h.symm.trans r.target.symm)), rfl⟩ r hr
    obtain ⟨s, hs, hs'⟩ := h1 ⟨t, rfl⟩
    exact hs hs'

/-- The blow-up of a dendrite at countably many points is a dendrite. -/
public theorem dendriteSpace_blowUp (hY : NoSimpleClosedCurve Y) (hP : P.Countable) :
    DendriteSpace (BlowUp P d) := by
  have : Countable P := hP.to_subtype
  have : MetrizableSpace T := dendriteSpace_T.2.1
  refine ⟨compactSpace_blowUp, inferInstance, ?_, locallyConnectedSpace_blowUp hY,
    noSimpleClosedCurve_blowUp hY hP⟩
  obtain ⟨y⟩ : Nonempty Y := inferInstance
  obtain ⟨x, -⟩ := exists_point (P := P) (d := d) y
  exact { toNonempty := ⟨x⟩
          isPreconnected_univ := isPreconnected_preimage isPreconnected_univ }

end TopologyByExample.OpenProblems.Resolved.DendriteBlowUp
