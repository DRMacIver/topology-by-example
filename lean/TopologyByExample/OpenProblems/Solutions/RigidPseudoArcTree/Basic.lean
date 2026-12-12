/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.PseudoArc
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Compact trees of attached pseudo-arcs

A tree of copies of a pointed continuum can be represented by a closed subset of a countable
power. Finite truncations are compatible with the defining constraints and converge to each
point. A continuum with nested subcontinua has connected punctures, which applies to the
pseudo-arc used for the factors.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RigidPseudoArcTree

/-- A compact preconnected (T_1) space with nested subcontinua has preconnected punctures. -/
theorem preconnected_puncture_of_nested {X : Type*} [TopologicalSpace X] [T1Space X]
    [CompactSpace X] [PreconnectedSpace X] (hn : HasNestedSubcontinua X) (p : X) :
    IsPreconnected ({p}ᶜ : Set X) := by
  classical
  intro U V hU hV hcov ⟨x, hxp, hxU⟩ ⟨y, hyp, hyV⟩
  by_contra hno
  let A : Set X := (U \ {p})ᶜ
  let B : Set X := (V \ {p})ᶜ
  have hA : IsClosed A := (hU.sdiff isClosed_singleton).isClosed_compl
  have hB : IsClosed B := (hV.sdiff isClosed_singleton).isClosed_compl
  have hpA : p ∈ A := fun hp ↦ hp.2 rfl
  have hpB : p ∈ B := fun hp ↦ hp.2 rfl
  have hxB : x ∈ B := fun hx ↦ hno ⟨x, hxp, hxU, hx.1⟩
  have hyA : y ∈ A := fun hy ↦ hno ⟨y, hyp, hy.1, hyV⟩
  have hcup : A ∪ B = univ := by
    apply eq_univ_of_forall
    intro z
    by_contra hz
    have hzU : z ∈ U \ {p} := not_not.mp fun hz' ↦ hz (Or.inl hz')
    have hzV : z ∈ V \ {p} := not_not.mp fun hz' ↦ hz (Or.inr hz')
    exact hno ⟨z, hzU.2, hzU.1, hzV.1⟩
  have hcap : A ∩ B ⊆ {p} := by
    intro z hz
    by_contra hzp
    rcases hcov hzp with hu | hv
    · exact hz.1 ⟨hu, hzp⟩
    · exact hz.2 ⟨hv, hzp⟩
  have auxiliary {C D : Set X} (hc : IsClosed C) (hd : IsClosed D)
      (hpC : p ∈ C) (hCup : C ∪ D = univ) (hCap : C ∩ D ⊆ {p}) : IsPreconnected C := by
    let f (z : X) := if z ∈ C then z else p
    have hcont : Continuous f := by
      rw [← continuousOn_univ, ← hCup, continuousOn_union_iff_of_isClosed hc hd]
      refine ⟨continuous_id.continuousOn.congr fun z hz ↦ ite_eq_left hz, ?_⟩
      apply (continuous_const : Continuous (fun _ : X ↦ p)).continuousOn.congr
      intro z hz
      by_cases hzC : z ∈ C
      · have he : z = p := hCap ⟨hzC, hz⟩
        simp [f, he]
      · simp [f, hzC]
    have heq : range f = C := by
      ext z
      constructor
      · rintro ⟨w, rfl⟩
        by_cases hw : w ∈ C
        · simpa only [f, ite_eq_left hw] using hw
        · simpa only [f, ite_eq_right hw] using hpC
      · intro hz
        exact ⟨z, by simp [f, hz]⟩
    exact heq ▸ isPreconnected_range hcont
  rcases hn A B hA.isCompact (auxiliary hA hB hpA hcup hcap)
      hB.isCompact (auxiliary hB hA hpB (by rwa [union_comm]) (by rwa [inter_comm]))
      ⟨p, hpA, hpB⟩ with h | h
  · exact (h hyA) ⟨hyV, hyp⟩
  · exact (h hxB) ⟨hxU, hxp⟩

/-- Deleting one point from the pseudo-arc leaves a preconnected space. -/
theorem pseudoArc_preconnected_puncture (p : PseudoArcConstruction.Space) :
    IsPreconnected ({p}ᶜ : Set PseudoArcConstruction.Space) :=
  preconnected_puncture_of_nested PseudoArcConstruction.hasNestedSubcontinua p

section Attached

variable {P : Type*} [TopologicalSpace P]

/-- The compatibility condition for a tree of pointed spaces with an attachment value for each
non-root node. An active node forces its parent's value and excludes active siblings. -/
def Compatible (o : P) (parent : ℕ → ℕ) (attachment : ℕ → P) (x : ℕ → P) : Prop :=
  (∀ n ≠ 0, x n = o ∨ x (parent n) = attachment n) ∧
    ∀ n m, n ≠ 0 → m ≠ 0 → n ≠ m → parent n = parent m → x n = o ∨ x m = o

/-- The countable product subset of compatible tuples. -/
abbrev Attached (o : P) (parent : ℕ → ℕ) (attachment : ℕ → P) :=
  {x : ℕ → P // Compatible o parent attachment x}

/-- The compatibility equations define a closed subset of the product. -/
theorem isClosed_compatible [T2Space P] (o : P) (parent : ℕ → ℕ) (attachment : ℕ → P) :
    IsClosed {x : ℕ → P | Compatible o parent attachment x} := by
  have he : {x : ℕ → P | Compatible o parent attachment x} =
      (⋂ n, ⋂ (_ : n ≠ 0), ({x : ℕ → P | x n = o} ∪
        {x : ℕ → P | x (parent n) = attachment n})) ∩
      (⋂ n, ⋂ m, ⋂ (_ : n ≠ 0), ⋂ (_ : m ≠ 0), ⋂ (_ : n ≠ m),
        ⋂ (_ : parent n = parent m), ({x : ℕ → P | x n = o} ∪ {x : ℕ → P | x m = o})) := by
    ext x
    simp [Compatible]
  rw [he]
  exact (isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
    (isClosed_eq (continuous_apply n) continuous_const).union
      (isClosed_eq (continuous_apply (parent n)) continuous_const)).inter
    (isClosed_iInter fun n ↦ isClosed_iInter fun m ↦ isClosed_iInter fun _ ↦
      isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
      (isClosed_eq (continuous_apply n) continuous_const).union
        (isClosed_eq (continuous_apply m) continuous_const))

/-- Compact factors give a compact space of compatible tuples. -/
theorem compactSpace_attached [T2Space P] [CompactSpace P] (o : P) (parent : ℕ → ℕ)
    (attachment : ℕ → P) : CompactSpace (Attached o parent attachment) :=
  isCompact_iff_compactSpace.mp (isClosed_compatible o parent attachment).isCompact

/-- Polish factors give a Polish space of compatible tuples. -/
theorem polishSpace_attached [PolishSpace P] (o : P) (parent : ℕ → ℕ) (attachment : ℕ → P) :
    PolishSpace (Attached o parent attachment) :=
  (isClosed_compatible o parent attachment).polishSpace

/-- If the factors have only constant paths, so does the space of compatible tuples. -/
theorem totallyPathDisconnectedSpace_attached [TotallyPathDisconnectedSpace P] (o : P)
    (parent : ℕ → ℕ) (attachment : ℕ → P) :
    TotallyPathDisconnectedSpace (Attached o parent attachment) := by
  refine ⟨fun x y h ↦ Subtype.ext (funext fun n ↦ ?_)⟩
  exact TotallyPathDisconnectedSpace.eq_of_joined _ _
    (h.map ((continuous_apply n).comp continuous_subtypeVal))

variable {o : P} {parent : ℕ → ℕ} {attachment : ℕ → P}

/-- Truncation to the coordinates below a given index. -/
def trunc (hparent : ∀ n ≠ 0, parent n < n) (N : ℕ) (x : Attached o parent attachment) :
    Attached o parent attachment := by
  let y (n : ℕ) := if n < N then x.val n else o
  refine ⟨y, ⟨?_, ?_⟩⟩
  · intro n hn
    by_cases hN : n < N
    · simpa [y, hN, (hparent n hn).trans hN] using x.property.1 n hn
    · simp [y, hN]
  · intro n m hn hm hnm hp
    by_cases hN : n < N
    · by_cases hM : m < N
      · simpa [y, hN, hM] using x.property.2 n m hn hm hnm hp
      · simp [y, hM]
    · simp [y, hN]

/-- Every fixed coordinate eventually agrees exactly with the original tuple. -/
theorem tendsto_trunc (hparent : ∀ n ≠ 0, parent n < n) (x : Attached o parent attachment) :
    Tendsto (fun N ↦ trunc hparent N x) atTop (𝓝 x) := by
  apply tendsto_subtype_rng.mpr
  refine tendsto_pi_nhds.mpr fun n ↦ ?_
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop n] with N hN
  simp [trunc, hN]

/-- The retained stage where all coordinates at or above the cutoff equal the base point. -/
def finiteStage (N : ℕ) : Set (Attached o parent attachment) :=
  {x | ∀ n, N ≤ n → x.val n = o}

omit [TopologicalSpace P] in
/-- Truncation lands in the retained stage. -/
theorem trunc_mem_finiteStage (hparent : ∀ n ≠ 0, parent n < n) (N : ℕ)
    (x : Attached o parent attachment) : trunc hparent N x ∈ finiteStage N := by
  intro n hn
  simp [trunc, hn.not_gt]

omit [TopologicalSpace P] in
/-- Truncation fixes the retained stage pointwise. -/
theorem trunc_eq_self (hparent : ∀ n ≠ 0, parent n < n) {N : ℕ}
    {x : Attached o parent attachment} (hx : x ∈ finiteStage N) : trunc hparent N x = x := by
  apply Subtype.ext
  funext n
  by_cases h : n < N
  · simp [trunc, h]
  · simp [trunc, h, hx n (le_of_not_gt h)]

omit [TopologicalSpace P] in
/-- An earlier truncation absorbs a later one. -/
theorem trunc_trunc (hparent : ∀ n ≠ 0, parent n < n) {N M : ℕ} (hNM : N ≤ M)
    (x : Attached o parent attachment) :
    trunc hparent N (trunc hparent M x) = trunc hparent N x := by
  apply Subtype.ext
  funext n
  by_cases hn : n < N
  · simp [trunc, hn, hn.trans_le hNM]
  · simp [trunc, hn]

omit [TopologicalSpace P] in
/-- The retained stages increase with the cutoff. -/
theorem finiteStage_mono {N M : ℕ} (h : N ≤ M) :
    (finiteStage N : Set (Attached o parent attachment)) ⊆ finiteStage M :=
  fun _ hx n hn ↦ hx n (h.trans hn)

private noncomputable def varyLast (hparent : ∀ n ≠ 0, parent n < n) {n : ℕ}
    {x : Attached o parent attachment} (hx : x ∈ finiteStage (n + 1)) (hxn : x.val n ≠ o)
    (t : P) : Attached o parent attachment := by
  let y := Function.update x.val n t
  refine ⟨y, ⟨?_, ?_⟩⟩
  · intro i hi
    by_cases hn : i = n
    · subst i
      right
      simpa [y, (hparent n hi).ne] using (x.property.1 n hi).resolve_left hxn
    · by_cases hp : parent i = n
      · left
        have hin : n < i := hp ▸ hparent i hi
        simp [y, hn, hx i hin]
      · simpa [y, hn, hp] using x.property.1 i hi
  · intro i j hi hj hij hp
    by_cases hin : i = n
    · subst i
      right
      simpa [y, hij.symm] using (x.property.2 n j hi hj hij hp).resolve_left hxn
    · by_cases hjn : j = n
      · subst j
        left
        simpa [y, hin] using (x.property.2 i n hi hj hij hp).resolve_right hxn
      · simpa [y, hin, hjn] using x.property.2 i j hi hj hij hp

private theorem continuous_varyLast (hparent : ∀ n ≠ 0, parent n < n) {n : ℕ}
    {x : Attached o parent attachment} (hx : x ∈ finiteStage (n + 1)) (hxn : x.val n ≠ o) :
    Continuous (varyLast hparent hx hxn) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  by_cases he : i = n
  · subst i
    change Continuous (fun t : P ↦ Function.update x.val n t n)
    simp only [Function.update_self]
    exact continuous_id
  · simpa [varyLast, he] using (continuous_const : Continuous (fun _ : P ↦ x.val i))

omit [TopologicalSpace P] in
private theorem varyLast_mem_stage (hparent : ∀ n ≠ 0, parent n < n) {n : ℕ}
    {x : Attached o parent attachment} (hx : x ∈ finiteStage (n + 1)) (hxn : x.val n ≠ o) (t : P) :
    varyLast hparent hx hxn t ∈ finiteStage (n + 1) := by
  intro i hi
  have h : i ≠ n := by omega
  simp [varyLast, h, hx i hi]

omit [TopologicalSpace P] in
private theorem trunc_varyLast (hparent : ∀ n ≠ 0, parent n < n) {m n : ℕ} (hmn : m ≤ n)
    {x : Attached o parent attachment} (hx : x ∈ finiteStage (n + 1)) (hxn : x.val n ≠ o) (t : P) :
    trunc hparent m (varyLast hparent hx hxn t) = trunc hparent m x := by
  apply Subtype.ext
  funext i
  by_cases hi : i < m
  · have h : i ≠ n := (hi.trans_le hmn).ne
    simp [trunc, varyLast, hi, h]
  · simp [trunc, hi]

omit [TopologicalSpace P] in
private theorem varyLast_self (hparent : ∀ n ≠ 0, parent n < n) {n : ℕ}
    {x : Attached o parent attachment} (hx : x ∈ finiteStage (n + 1)) (hxn : x.val n ≠ o) :
    varyLast hparent hx hxn (x.val n) = x := by
  apply Subtype.ext
  simp [varyLast]

omit [TopologicalSpace P] in
private theorem varyLast_base (hparent : ∀ n ≠ 0, parent n < n) {n : ℕ}
    {x : Attached o parent attachment} (hx : x ∈ finiteStage (n + 1)) (hxn : x.val n ≠ o) :
    varyLast hparent hx hxn o = trunc hparent n x := by
  apply Subtype.ext
  funext i
  rcases lt_trichotomy i n with hi | rfl | hi
  · simp [varyLast, trunc, hi, hi.ne]
  · simp [varyLast, trunc]
  · simp [varyLast, trunc, hi.ne', hi.not_gt, hx i hi]

/-- Retraction to a finite stage preserves preconnectedness when taking the inverse image of a
preconnected part of that stage. -/
theorem preconnected_preimage_trunc [PreconnectedSpace P] (hparent : ∀ n ≠ 0, parent n < n)
    {N : ℕ} {S : Set (Attached o parent attachment)}
    (hS : IsPreconnected S) (hSN : S ⊆ finiteStage N) :
    IsPreconnected (trunc hparent N ⁻¹' S) := by
  rcases S.eq_empty_or_nonempty with rfl | ⟨p, hp⟩
  · simpa using (isPreconnected_empty : IsPreconnected
      (∅ : Set (Attached o parent attachment)))
  let V (k : ℕ) := finiteStage (N + k) ∩ trunc hparent N ⁻¹' S
  have hstage (k : ℕ) : p ∈ V k := by
    refine ⟨finiteStage_mono (Nat.le_add_right _ _) (hSN hp), ?_⟩
    change trunc hparent N p ∈ S
    rwa [trunc_eq_self hparent (hSN hp)]
  have hmono {i j : ℕ} (hij : i ≤ j) : V i ⊆ V j :=
    inter_subset_inter_left _ (finiteStage_mono (Nat.add_le_add_left hij _))
  have hpre (k : ℕ) : IsPreconnected (V k) := by
    induction k with
    | zero =>
      have he : V 0 = S := by
        ext x
        constructor
        · rintro ⟨hsx, hx⟩
          change trunc hparent N x ∈ S at hx
          rwa [trunc_eq_self hparent (show x ∈ finiteStage N from hsx)] at hx
        · intro hx
          refine ⟨hSN hx, ?_⟩
          change trunc hparent N x ∈ S
          rwa [trunc_eq_self hparent (hSN hx)]
      exact he.symm ▸ hS
    | succ k ih =>
      refine isPreconnected_of_forall p fun x hx ↦ ?_
      have hpk := hstage k
      let n := N + k
      have hx' : x ∈ finiteStage (n + 1) := hx.1
      by_cases hxn : x.val n = o
      · have hxk : x ∈ V k := by
          refine ⟨?_, hx.2⟩
          intro i hi
          rcases lt_or_eq_of_le hi with hlt | rfl
          · exact hx' i hlt
          · exact hxn
        exact ⟨V k, hmono (Nat.le_succ _), hpk, hxk, ih⟩
      · let W := range (varyLast hparent hx' hxn)
        have hW : IsPreconnected W := isPreconnected_range (continuous_varyLast hparent hx' hxn)
        have hxW : x ∈ W := ⟨x.val n, varyLast_self hparent hx' hxn⟩
        have hWsub : W ⊆ V (k + 1) := by
          rintro _ ⟨t, rfl⟩
          refine ⟨varyLast_mem_stage hparent hx' hxn t, ?_⟩
          change trunc hparent N (varyLast hparent hx' hxn t) ∈ S
          rw [trunc_varyLast hparent (Nat.le_add_right N k)]
          exact hx.2
        have hzV : trunc hparent n x ∈ V k := by
          refine ⟨trunc_mem_finiteStage hparent n x, ?_⟩
          change trunc hparent N (trunc hparent n x) ∈ S
          rw [trunc_trunc hparent (Nat.le_add_right N k)]
          exact hx.2
        have hzW : trunc hparent n x ∈ W := ⟨o, varyLast_base hparent hx' hxn⟩
        exact ⟨V k ∪ W, union_subset (hmono (Nat.le_succ _)) hWsub, Or.inl hpk,
          Or.inr hxW, ih.union (trunc hparent n x) hzV hzW hW⟩
  have hVconn : IsPreconnected (⋃ k, V k) :=
    isPreconnected_iUnion ⟨p, mem_iInter.mpr hstage⟩ hpre
  apply hVconn.subset_closure (iUnion_subset fun _ ↦ inter_subset_right)
  intro x hx
  refine mem_closure_of_tendsto (tendsto_trunc hparent x) ?_
  filter_upwards [eventually_ge_atTop N] with n hn
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  refine mem_iUnion.mpr ⟨k, trunc_mem_finiteStage hparent _ _, ?_⟩
  change trunc hparent N (trunc hparent (N + k) x) ∈ S
  rw [trunc_trunc hparent hn]
  exact hx

end Attached

end TopologyByExample.RigidPseudoArcTree
