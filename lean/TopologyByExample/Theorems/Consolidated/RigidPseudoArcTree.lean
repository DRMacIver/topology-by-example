/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Separation.Connected
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.RigidPseudoArcTree`

Consolidated from 8 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: RigidPseudoArcTree/Basic.lean
section _Consolidated_001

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
        simp only [he, ite_self, f]
      · simp only [hzC, ↓reduceIte, f]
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
    simp only [Compatible, ne_eq, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_union]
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
    · simp only [hN, ↓reduceIte, ite_eq_right_iff, true_or, y]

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
  simp only [trunc, hn.not_gt, ↓reduceIte]

omit [TopologicalSpace P] in
/-- Truncation fixes the retained stage pointwise. -/
theorem trunc_eq_self (hparent : ∀ n ≠ 0, parent n < n) {N : ℕ}
    {x : Attached o parent attachment} (hx : x ∈ finiteStage N) : trunc hparent N x = x := by
  apply Subtype.ext
  funext n
  by_cases h : n < N
  · simp only [trunc, h, ↓reduceIte]
  · simp only [trunc, h, ↓reduceIte, hx n (le_of_not_gt h)]

omit [TopologicalSpace P] in
/-- An earlier truncation absorbs a later one. -/
theorem trunc_trunc (hparent : ∀ n ≠ 0, parent n < n) {N M : ℕ} (hNM : N ≤ M)
    (x : Attached o parent attachment) :
    trunc hparent N (trunc hparent M x) = trunc hparent N x := by
  apply Subtype.ext
  funext n
  by_cases hn : n < N
  · simp only [trunc, hn, ↓reduceIte, hn.trans_le hNM]
  · simp only [trunc, hn, ↓reduceIte]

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
  · simpa only [ne_eq, he, not_false_eq_true,
      Function.update_of_ne] using (continuous_const : Continuous (fun _ : P ↦ x.val i))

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
  simp only [varyLast, Function.update_eq_self, Subtype.coe_eta]

omit [TopologicalSpace P] in
private theorem varyLast_base (hparent : ∀ n ≠ 0, parent n < n) {n : ℕ}
    {x : Attached o parent attachment} (hx : x ∈ finiteStage (n + 1)) (hxn : x.val n ≠ o) :
    varyLast hparent hx hxn o = trunc hparent n x := by
  apply Subtype.ext
  funext i
  rcases lt_trichotomy i n with hi | rfl | hi
  · simp only [varyLast, ne_eq, hi.ne, not_false_eq_true, Function.update_of_ne, trunc, hi,
      ↓reduceIte]
  · simp only [varyLast, Function.update_self, trunc, lt_self_iff_false, ↓reduceIte]
  · simp only [varyLast, ne_eq, hi.ne', not_false_eq_true, Function.update_of_ne, hx i hi, trunc,
      hi.not_gt, ↓reduceIte]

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

end
end _Consolidated_001

-- Source: RigidPseudoArcTree/Punctures.lean
section _Consolidated_002

/-!
# Components of punctured finite trees of continua

Adding a connected piece at one point creates one new component of a puncture exactly when
the attachment occurs at the removed point. Each piece is assumed to have connected,
nonempty punctures. A finite decomposition into relatively closed connected sets gives the
connected-component count.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.RigidPseudoArcTree

variable {X : Type*} [TopologicalSpace X]

/-- A partition into relatively closed connected sets, indexed by a type that will be finite. -/
structure FiniteComponentPartition (S : Set X) (ι : Type*) where
  /-- The indexed parts. -/
  part : ι → Set X
  /-- The parts cover the prescribed subset. -/
  cover : ⋃ i, part i = S
  /-- Distinct parts are disjoint. -/
  disjoint : Pairwise (Disjoint on part)
  /-- Each part is connected and nonempty. -/
  connected : ∀ i, IsConnected (part i)
  /-- Each part is the intersection of the prescribed subset with an ambient closed set. -/
  closed_in : ∀ i, ∃ F : Set X, IsClosed F ∧ part i = S ∩ F

namespace FiniteComponentPartition

variable {S T : Set X} {ι κ : Type*}

/-- Each part lies in the set being partitioned. -/
theorem part_subset (d : FiniteComponentPartition S ι) (i : ι) : d.part i ⊆ S := by
  intro x hx
  have hm : x ∈ ⋃ j, d.part j := mem_iUnion.mpr ⟨i, hx⟩
  rwa [d.cover] at hm

private def reindex (d : FiniteComponentPartition S ι) (e : κ ≃ ι) :
    FiniteComponentPartition S κ where
  part := d.part ∘ e
  cover := (e.surjective.iUnion_comp d.part).trans d.cover
  disjoint := fun _ _ h ↦ d.disjoint (e.injective.ne h)
  connected i := d.connected (e i)
  closed_in i := d.closed_in (e i)

private def singleton (hS : IsConnected S) : FiniteComponentPartition S (Fin 1) where
  part _ := S
  cover := iUnion_const S
  disjoint := fun i j h ↦ (h (Subsingleton.elim i j)).elim
  connected _ := hS
  closed_in _ := ⟨univ, isClosed_univ, (inter_univ S).symm⟩

/-- Each part is closed in the space being partitioned. -/
theorem relativeClosed (d : FiniteComponentPartition S ι) (i : ι) :
    IsClosed (Subtype.val ⁻¹' d.part i : Set S) := by
  obtain ⟨F, hF, he⟩ := d.closed_in i
  have he' : (Subtype.val ⁻¹' d.part i : Set S) = Subtype.val ⁻¹' F := by
    ext x
    simp only [he, preimage_inter, Subtype.coe_preimage_self, subset_univ, inf_of_le_right,
        mem_preimage]
  rw [he']
  exact hF.preimage continuous_subtypeVal

/-- A finite partition into relatively closed connected sets indexes the connected components. -/
noncomputable def componentsEquiv [Finite ι] (d : FiniteComponentPartition S ι) :
    ConnectedComponents S ≃ ι := by
  classical
  let U (i : ι) : Set S := Subtype.val ⁻¹' d.part i
  have hUdisj : Pairwise (Disjoint on U) := fun _ _ hij ↦ (d.disjoint hij).preimage _
  have hUcov : ⋃ i, U i = univ := by
    simp only [← preimage_iUnion, d.cover, Subtype.coe_preimage_self, U]
  have hUconn (i : ι) : IsConnected (U i) := by
    have he : Subtype.val '' U i = d.part i := by
      rw [Subtype.image_preimage_val, inter_eq_right.mpr (d.part_subset i)]
    refine ⟨?_, IsInducing.subtypeVal.isPreconnected_image.mp (he.symm ▸ (d.connected i).2)⟩
    rw [← image_nonempty (f := Subtype.val), he]
    exact (d.connected i).nonempty
  have hUclopen (i : ι) : IsClopen (U i) := by
    refine ⟨relativeClosed d i, ?_⟩
    have he : (U i)ᶜ = ⋃ j : {j // j ≠ i}, U j := by
      ext x
      constructor
      · intro hx
        obtain ⟨j, hj⟩ : ∃ j, x ∈ U j := mem_iUnion.mp (hUcov ▸ mem_univ x)
        have hji : j ≠ i := fun h ↦ hx (h ▸ hj)
        exact mem_iUnion.mpr ⟨⟨j, hji⟩, hj⟩
      · intro hx hxi
        obtain ⟨j, hxj⟩ := mem_iUnion.mp hx
        exact Set.disjoint_left.mp (hUdisj j.property) hxj hxi
    rw [← isClosed_compl_iff, he]
    exact isClosed_iUnion_of_finite fun j ↦ relativeClosed d j
  exact ConnectedComponents.equivOfIsClopenOfIsConnected hUclopen hUdisj hUcov hUconn

private theorem closed_in_union_of_closed (d : FiniteComponentPartition S ι)
    {F : Set X} (hF : IsClosed F) (hS : S = (S ∪ T) ∩ F) (i : ι) :
    ∃ C : Set X, IsClosed C ∧ d.part i = (S ∪ T) ∩ C := by
  obtain ⟨C, hC, he⟩ := d.closed_in i
  refine ⟨F ∩ C, hF.inter hC, ?_⟩
  calc
    d.part i = S ∩ C := he
    _ = ((S ∪ T) ∩ F) ∩ C := congrArg (· ∩ C) hS
    _ = (S ∪ T) ∩ (F ∩ C) := inter_assoc _ _ _

private def addDisjoint (d : FiniteComponentPartition S ι) (hST : Disjoint S T)
    (hT : IsConnected T) {F G : Set X} (hF : IsClosed F) (hG : IsClosed G)
    (hS' : S = (S ∪ T) ∩ F) (hT' : T = (S ∪ T) ∩ G) :
    FiniteComponentPartition (S ∪ T) (Option ι) where
  part := fun i ↦ i.elim T d.part
  cover := by
    ext x
    constructor
    · intro hx
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      cases i with
      | none => exact Or.inr hi
      | some i => exact Or.inl (d.part_subset i hi)
    · rintro (hx | hx)
      · have hx' : x ∈ ⋃ i, d.part i := by rwa [d.cover]
        obtain ⟨i, hi⟩ := mem_iUnion.mp hx'
        exact mem_iUnion.mpr ⟨some i, hi⟩
      · exact mem_iUnion.mpr ⟨none, hx⟩
  disjoint := by
    rintro (_ | i) (_ | j) hij
    · exact (hij rfl).elim
    · exact hST.symm.mono_right (d.part_subset j)
    · exact hST.mono_left (d.part_subset i)
    · exact d.disjoint fun h ↦ hij (congrArg some h)
  connected i := by
    cases i with
    | none => exact hT
    | some i => exact d.connected i
  closed_in i := by
    cases i with
    | none => exact ⟨G, hG, hT'⟩
    | some i => exact d.closed_in_union_of_closed hF hS' i

private noncomputable def addAt (d : FiniteComponentPartition S ι) (a : X)
    (hST : S ∩ T = {a}) (hT : IsConnected T) {F G : Set X}
    (hF : IsClosed F) (hG : IsClosed G) (hS' : S = (S ∪ T) ∩ F)
    (hT' : T = (S ∪ T) ∩ G) : FiniteComponentPartition (S ∪ T) ι := by
  classical
  have ha : a ∈ S ∩ T := hST.symm ▸ mem_singleton a
  have ha' : ∃ i, a ∈ d.part i := by
    apply mem_iUnion.mp
    rw [d.cover]
    exact ha.1
  let i := ha'.choose
  have hi : a ∈ d.part i := ha'.choose_spec
  let U (j : ι) := if j = i then d.part j ∪ T else d.part j
  refine ⟨U, ?_, ?_, ?_, ?_⟩
  · ext x
    constructor
    · intro hx
      obtain ⟨j, hj⟩ := mem_iUnion.mp hx
      by_cases hji : j = i
      · rcases (show x ∈ d.part j ∪ T by simpa [U, hji] using hj) with h | h
        · exact Or.inl (d.part_subset j h)
        · exact Or.inr h
      · exact Or.inl (d.part_subset j (by simpa [U, hji] using hj))
    · rintro (hx | hx)
      · have hx' : x ∈ ⋃ j, d.part j := by rwa [d.cover]
        obtain ⟨j, hj⟩ := mem_iUnion.mp hx'
        apply mem_iUnion.mpr
        refine ⟨j, ?_⟩
        by_cases hji : j = i
        · simp only [U, ite_eq_left hji]
          exact Or.inl hj
        · simpa [U, hji] using hj
      · exact mem_iUnion.mpr ⟨i, by simp [U, hx]⟩
  · have hTD {j : ι} (hji : j ≠ i) : Disjoint (d.part j) T := by
      apply Set.disjoint_left.mpr
      intro x hx hxt
      have hxa : x = a := mem_singleton_iff.mp
        (hST ▸ (show x ∈ S ∩ T from ⟨d.part_subset j hx, hxt⟩))
      exact Set.disjoint_left.mp (d.disjoint hji) (hxa ▸ hx) hi
    intro j k hjk
    change Disjoint (U j) (U k)
    have hD : Disjoint (d.part j) (d.part k) := d.disjoint hjk
    by_cases hj : j = i
    · have hk : k ≠ i := fun h ↦ hjk (hj.trans h.symm)
      simpa only [U, ite_eq_left hj, ite_eq_right hk, disjoint_union_left] using
        And.intro hD (hTD hk).symm
    · by_cases hk : k = i
      · simpa only [U, ite_eq_right hj, ite_eq_left hk, disjoint_union_right] using
          And.intro hD (hTD hj)
      · simpa only [U, ite_eq_right hj, ite_eq_right hk] using hD
  · intro j
    by_cases hj : j = i
    · subst j
      simpa [U] using IsConnected.union ⟨a, hi, ha.2⟩ (d.connected i) hT
    · simpa [U, hj] using d.connected j
  · intro j
    obtain ⟨C, hC, he⟩ := d.closed_in_union_of_closed hF hS' j
    by_cases hj : j = i
    · refine ⟨C ∪ G, hC.union hG, ?_⟩
      rw [show U j = d.part j ∪ T by simp [U, hj], he, inter_union_distrib_left]
      exact congrArg ((S ∪ T) ∩ C ∪ ·) hT'
    · exact ⟨C, hC, (by simp [U, hj, he])⟩

end FiniteComponentPartition

/-- A sequence formed by attaching connected pieces one at a time at single points. -/
structure PunctureStages (X : Type*) [TopologicalSpace X] where
  /-- The retained finite stages. -/
  stage : ℕ → Set X
  /-- The pieces attached successively. -/
  piece : ℕ → Set X
  /-- The attaching point of each noninitial piece. -/
  attach : ℕ → X
  /-- The retained stages are closed in the ambient space. -/
  stage_closed : ∀ n, IsClosed (stage n)
  /-- The pieces are closed in the ambient space. -/
  piece_closed : ∀ n, IsClosed (piece n)
  /-- Each piece is connected. -/
  piece_connected : ∀ n, IsConnected (piece n)
  /-- Each piece remains connected and nonempty when a point is removed. -/
  piece_puncture : ∀ n c, IsConnected (piece n \ {c})
  /-- The first nonempty stage is the initial piece. -/
  stage_one : stage 1 = piece 0
  /-- The next stage consists of the current stage and the new piece. -/
  stage_succ : ∀ n ≠ 0, stage (n + 1) = stage n ∪ piece n
  /-- The new piece meets the current stage exactly at its attaching point. -/
  piece_inter : ∀ n ≠ 0, stage n ∩ piece n = {attach n}

namespace PunctureStages

variable (s : PunctureStages X)

/-- The attaching point of each noninitial piece belongs to both sets being joined. -/
theorem attach_mem {n : ℕ} (hn : n ≠ 0) : s.attach n ∈ s.stage n ∩ s.piece n :=
  (s.piece_inter n hn).symm ▸ mem_singleton _

/-- Retained stages are nested for positive indices. -/
theorem stage_mono {m n : ℕ} (hm : 0 < m) (hmn : m ≤ n) : s.stage m ⊆ s.stage n := by
  induction n, hmn using Nat.le_induction with
  | base => exact Subset.rfl
  | succ n hmn ih =>
    exact ih.trans ((s.stage_succ n (hm.trans_le hmn).ne').symm ▸ subset_union_left)

/-- Positive retained stages are connected. -/
theorem stage_connected {n : ℕ} (hn : 0 < n) : IsConnected (s.stage n) := by
  induction n, hn using Nat.le_induction with
  | base => rw [s.stage_one]; exact s.piece_connected 0
  | succ n hn ih =>
    have hne : n ≠ 0 := by omega
    rw [s.stage_succ n hne]
    exact IsConnected.union ⟨s.attach n, (s.attach_mem hne).1, (s.attach_mem hne).2⟩
      ih (s.piece_connected n)

/-- A puncture has one component for the initial remainder, plus one for each new piece
attached at the puncture point and already included at the given stage. -/
noncomputable def punctureCount (c : X) (N : ℕ) : ℕ := by
  classical
  exact 1 + ((Finset.Ioo 0 N).filter fun n ↦ s.attach n = c).card

open Classical in
private theorem punctureCount_succ (c : X) {n : ℕ} (hn : 0 < n) :
    s.punctureCount c (n + 1) = s.punctureCount c n + if s.attach n = c then 1 else 0 := by
  classical
  have he : Finset.Ioo 0 (n + 1) = insert n (Finset.Ioo 0 n) := by
    ext x
    simp only [Finset.mem_Ioo, Finset.mem_insert]
    omega
  by_cases ha : s.attach n = c
  · simp [punctureCount, he, Finset.filter_insert, ha, Finset.mem_Ioo, Nat.add_assoc]
  · simp [punctureCount, he, Finset.filter_insert, ha]

/-- Once all pieces attached at the puncture lie in the retained stage, the count is one plus the
cardinality of the whole attaching fibre. -/
theorem punctureCount_eq_add_card {c : X} {N : ℕ}
    (hN : ∀ i, i ≠ 0 → s.attach i = c → i < N) :
    s.punctureCount c N = 1 + Nat.card {i : ℕ // i ≠ 0 ∧ s.attach i = c} := by
  classical
  let I := (Finset.Ioo 0 N).filter fun i ↦ s.attach i = c
  have he : ∀ i : ℕ, i ∈ I ↔ i ≠ 0 ∧ s.attach i = c := by
    intro i
    rw [show i ∈ I ↔ (0 < i ∧ i < N) ∧ s.attach i = c by
      simp [I, Finset.mem_Ioo]]
    exact ⟨fun h ↦ ⟨h.1.1.ne', h.2⟩, fun h ↦
      ⟨⟨Nat.pos_of_ne_zero h.1, hN i h.1 h.2⟩, h.2⟩⟩
  let e := Equiv.subtypeEquivRight he
  change 1 + I.card = 1 + _
  rw [← Nat.card_congr e, Nat.card_eq_fintype_card, Fintype.card_coe]

private theorem punctureCount_eq_one_of_not_mem {c : X} {n : ℕ}
    (hc : c ∉ s.stage n) :
    s.punctureCount c (n + 1) = 1 := by
  classical
  have he : (Finset.Ioo 0 (n+1)).filter (fun i ↦ s.attach i = c) = ∅ := by
    ext i
    simp only [Finset.mem_filter, Finset.mem_Ioo, Finset.notMem_empty, iff_false]
    rintro ⟨⟨hi, hin⟩, he⟩
    exact hc (he ▸ s.stage_mono hi (Nat.le_of_lt_succ hin) (s.attach_mem hi.ne').1)
  simp only [punctureCount, he, Finset.card_empty, add_zero]

/-- There exists a finite connected partition of a punctured retained stage. -/
theorem puncturePartition_nonempty {N : ℕ} (hN : 0 < N) {c : X}
    (hc : c ∈ s.stage N) :
    Nonempty (FiniteComponentPartition (s.stage N \ {c}) (Fin (s.punctureCount c N))) := by
  classical
  induction N, hN using Nat.le_induction with
  | base =>
    have hr : s.punctureCount c 1 = 1 := by simp only [punctureCount, Nat.add_eq_left,
        Finset.card_eq_zero, Finset.filter_eq_empty_iff, Finset.mem_Ioo, Order.lt_one_iff, and_imp,
        ↓forallImpEq, lt_self_iff_false, forall_const, IsEmpty.forall_iff]
    rw [s.stage_one, hr]
    exact ⟨FiniteComponentPartition.singleton (s.piece_puncture 0 c)⟩
  | succ n hn ih =>
    have hpos : 0 < n := hn
    have hne : n ≠ 0 := hpos.ne'
    by_cases hcn : c ∈ s.stage n
    · obtain ⟨d⟩ := ih hcn
      let S := s.stage n \ {c}
      by_cases ha : s.attach n = c
      · let T := s.piece n \ {c}
        have hsT : Disjoint S T := by
          refine Set.disjoint_left.mpr fun x hx hy ↦ hx.2 ?_
          exact ha ▸ s.piece_inter n hne ▸ (show x ∈ s.stage n ∩ s.piece n from ⟨hx.1, hy.1⟩)
        have heS : S = (S ∪ T) ∩ s.stage n := by
          ext x
          constructor
          · exact fun hx ↦ ⟨Or.inl hx, hx.1⟩
          · rintro ⟨hx | hx, hxn⟩
            · exact hx
            · exact ⟨hxn, hx.2⟩
        have heT : T = (S ∪ T) ∩ s.piece n := by
          ext x
          constructor
          · exact fun hx ↦ ⟨Or.inr hx, hx.1⟩
          · rintro ⟨hx | hx, hxn⟩
            · exact ⟨hxn, hx.2⟩
            · exact hx
        have he : s.stage (n + 1) \ {c} = S ∪ T := by
          rw [s.stage_succ n hne, union_sdiff_distrib]
        rw [he, s.punctureCount_succ c hn, ite_eq_left ha]
        exact ⟨(d.addDisjoint hsT (s.piece_puncture n c) (s.stage_closed n) (s.piece_closed n)
          heS heT).reindex (finSuccEquiv _)⟩
      · let T := s.piece n
        have hcT : c ∉ T := fun h ↦ ha
          (s.piece_inter n hne ▸ (show c ∈ s.stage n ∩ s.piece n from ⟨hcn, h⟩)).symm
        have heST : S ∩ T = {s.attach n} := by
          ext x
          constructor
          · rintro ⟨hx, hxT⟩
            exact s.piece_inter n hne ▸ (show x ∈ s.stage n ∩ s.piece n from ⟨hx.1, hxT⟩)
          · intro hx
            have hx' : x ∈ s.stage n ∩ s.piece n := (s.piece_inter n hne).symm ▸ hx
            exact ⟨⟨hx'.1, fun he ↦ hcT ((mem_singleton_iff.mp he) ▸ hx'.2)⟩, hx'.2⟩
        have heS : S = (S ∪ T) ∩ s.stage n := by
          ext x
          constructor
          · exact fun hx ↦ ⟨Or.inl hx, hx.1⟩
          · rintro ⟨hx | hx, hxn⟩
            · exact hx
            · exact ⟨hxn, fun he ↦ hcT ((mem_singleton_iff.mp he) ▸ hx)⟩
        have heT : T = (S ∪ T) ∩ s.piece n := by
          ext x
          exact ⟨fun hx ↦ ⟨Or.inr hx, hx⟩, fun hx ↦ hx.2⟩
        have he : s.stage (n + 1) \ {c} = S ∪ T := by
          rw [s.stage_succ n hne, union_sdiff_distrib]
          exact congrArg (S ∪ ·) (sdiff_eq_left.mpr
            (Set.disjoint_singleton_right.mpr hcT))
        rw [he, s.punctureCount_succ c hn, ite_eq_right ha, Nat.add_zero]
        exact ⟨d.addAt (s.attach n) heST (s.piece_connected n) (s.stage_closed n)
          (s.piece_closed n) heS heT⟩
    · rw [s.punctureCount_eq_one_of_not_mem hcn]
      have he : s.stage (n + 1) \ {c} = s.stage n ∪ (s.piece n \ {c}) := by
        rw [s.stage_succ n hne, union_sdiff_distrib,
          sdiff_eq_left.mpr (Set.disjoint_singleton_right.mpr hcn)]
      rw [he]
      exact ⟨FiniteComponentPartition.singleton
        (IsConnected.union
          ⟨s.attach n, (s.attach_mem hne).1, (s.attach_mem hne).2,
            fun h ↦ hcn ((mem_singleton_iff.mp h) ▸ (s.attach_mem hne).1)⟩
          (s.stage_connected hn) (s.piece_puncture n c))⟩

/-- A punctured finite stage has a partition indexed by its prescribed puncture count. -/
noncomputable def puncturePartition {N : ℕ} (hN : 0 < N) {c : X} (hc : c ∈ s.stage N) :
    FiniteComponentPartition (s.stage N \ {c}) (Fin (s.punctureCount c N)) :=
  (s.puncturePartition_nonempty hN hc).some

/-- The connected-component cardinality of the punctured retained stage. -/
theorem card_connectedComponents_puncture {N : ℕ} (hN : 0 < N) {c : X}
    (hc : c ∈ s.stage N) :
    Nat.card (ConnectedComponents (s.stage N \ {c} : Set X)) = s.punctureCount c N :=
  (Nat.card_congr (s.puncturePartition hN hc).componentsEquiv).trans (Nat.card_fin _)

end PunctureStages
end TopologyByExample.RigidPseudoArcTree

end
end _Consolidated_002

-- Source: RigidPseudoArcTree/Schedule.lean
section _Consolidated_003

/-!
# Attachment schedule for a tree of pseudo-arcs

Coordinate zero is the root. For each pair of a parent coordinate and a marked
point, a block of later coordinates attaches at that point. The block has
length one more than the code of the pair, so its size determines the pair.
Each pseudo-arc has an injectively enumerated dense set of marked points
avoiding its base point.

The attachment scheme follows the triangular-block schedule of the
repository's rigid dendrite. This file was written by Codex (OpenAI's AI model)
working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Filter Function Set Topology TopologicalSpace

namespace TopologyByExample.RigidPseudoArcTree.Schedule

/-- An injective dense sequence can avoid a specified point of a nontrivial second-countable
connected T₁ space. -/
theorem exists_dense_marks {P : Type*} [TopologicalSpace P] [SecondCountableTopology P]
    [ConnectedSpace P] [Nontrivial P] [T1Space P] (o : P) :
    ∃ m : ℕ → P, Injective m ∧ DenseRange m ∧ ∀ k, m k ≠ o := by
  have hpunctured : Dense ({o}ᶜ : Set P) := dense_compl_singleton o
  obtain ⟨D, hc, hDo, hDcl⟩ := exists_countable_dense_subset ({o}ᶜ : Set P)
  have hd : Dense D := hpunctured.mono hDcl |>.of_closure
  let : Infinite P := PreconnectedSpace.infinite
  have hi : D.Infinite := by
    intro hfin
    have hD : D = univ := hfin.isClosed.closure_eq.symm.trans hd.closure_eq
    exact Set.infinite_univ (hD ▸ hfin)
  let : Countable D := hc.to_subtype
  let : Infinite D := hi.to_subtype
  let e : ℕ ≃ D := Classical.choice inferInstance
  have hr : range (fun n ↦ (e n : P)) = D := by
    ext p
    constructor
    · rintro ⟨n, rfl⟩
      exact (e n).property
    · intro hp
      obtain ⟨n, hn⟩ := e.surjective ⟨p, hp⟩
      exact ⟨n, congrArg Subtype.val hn⟩
  refine ⟨(fun n ↦ (e n : P)), Subtype.val_injective.comp e.injective, ?_,
    fun n ↦ hDo (e n).property⟩
  change Dense (range (fun n ↦ (e n : P)))
  rwa [hr]

/-- The point serving as the zero coordinate in every pseudo-arc copy. -/
def base : PseudoArcConstruction.Space :=
  ⟨(0, 0), PseudoArcConstruction.zero_mem_carrier⟩

/-- The marked points in each pseudo-arc. -/
def marks : ℕ → PseudoArcConstruction.Space := (exists_dense_marks base).choose

/-- Distinct mark indices identify distinct points. -/
theorem injective_marks : Injective marks := (exists_dense_marks base).choose_spec.1

/-- The marked points are dense in each copy of the pseudo-arc. -/
theorem denseRange_marks : DenseRange marks := (exists_dense_marks base).choose_spec.2.1

/-- No marked point equals the base point. -/
theorem marks_ne_base (k : ℕ) : marks k ≠ base := (exists_dense_marks base).choose_spec.2.2 k

/-- The first coordinate index in the block with the given code. -/
def start : ℕ → ℕ
  | 0 => 1
  | b + 1 => start b + (b + 1)

/-- The block with code `b` has `b+1` coordinates. -/
theorem start_succ (b : ℕ) : start (b + 1) = start b + (b + 1) := rfl

private theorem start_mono : StrictMono start :=
  strictMono_nat_of_lt_succ fun b ↦ by rw [start_succ]; omega

/-- The first index of a block is strictly greater than its block code. -/
theorem lt_start (b : ℕ) : b < start b := by
  induction b with
  | zero => exact Nat.zero_lt_one
  | succ b ih => rw [start_succ]; omega

/-- The right endpoints of the blocks are unbounded. -/
theorem exists_lt_start (n : ℕ) : ∃ b, n < start (b + 1) :=
  ⟨n, (lt_start n).trans (start_mono (Nat.lt_succ_self n))⟩

/-- The code of the block that owns a nonzero coordinate. -/
def block (n : ℕ) : ℕ := Nat.find (exists_lt_start n)

/-- A nonzero coordinate lies between the two ends of its block. -/
theorem block_bounds {n : ℕ} (hn : n ≠ 0) :
    start (block n) ≤ n ∧ n < start (block n + 1) := by
  refine ⟨?_, Nat.find_spec (exists_lt_start n)⟩
  cases hb : block n with
  | zero => exact Nat.one_le_iff_ne_zero.mpr hn
  | succ b =>
      exact not_lt.mp (Nat.find_min (exists_lt_start n) (show b < block n by omega))

/-- The block of a coordinate is determined by its two endpoints. -/
theorem block_eq_of_bounds {n b : ℕ} (hl : start b ≤ n) (hu : n < start (b + 1)) :
    block n = b := by
  apply le_antisymm (Nat.find_min' (exists_lt_start n) hu)
  by_contra! h
  have hn : n ≠ 0 := by have := lt_start b; omega
  have hupper := (block_bounds hn).2
  exact (not_lt_of_ge ((start_mono.monotone (Nat.succ_le_of_lt h)).trans hl)) hupper

/-- The first projection of the decoded block is the parent coordinate. -/
def parent (n : ℕ) : ℕ := (Nat.unpair (block n)).1

/-- The second projection of the decoded block is the mark index on the parent. -/
def markIndex (n : ℕ) : ℕ := (Nat.unpair (block n)).2

/-- The attachment value of coordinate `n` in its parent's pseudo-arc. -/
def attachment (n : ℕ) : PseudoArcConstruction.Space := marks (markIndex n)

/-- All attachment values differ from the base point. -/
theorem attachment_ne_base (n : ℕ) : attachment n ≠ base := marks_ne_base _

/-- Every nonroot coordinate attaches to a strictly earlier copy. -/
theorem parent_lt (n : ℕ) (hn : n ≠ 0) : parent n < n :=
  ((Nat.unpair_left_le _).trans_lt (lt_start (block n))).trans_le (block_bounds hn).1

/-- The first index after all children at the specified marked point. -/
def cutoff (i k : ℕ) : ℕ := start (Nat.pair i k + 1)

/-- The given parent and mark recover the code of a child's block. -/
theorem block_eq_pair {n i k : ℕ} (hp : parent n = i)
    (ha : attachment n = marks k) : block n = Nat.pair i k := by
  change (Nat.unpair (block n)).1 = i at hp
  have hk : (Nat.unpair (block n)).2 = k := injective_marks ha
  rw [← hp, ← hk, Nat.pair_unpair]

/-- All children at the specified marked point occur strictly before its cutoff. -/
theorem child_lt_cutoff {n i k : ℕ} (hn : n ≠ 0) (hp : parent n = i)
    (ha : attachment n = marks k) : n < cutoff i k := by
  rw [cutoff, ← block_eq_pair hp ha]
  exact (block_bounds hn).2

/-- The children of coordinate `i` attached at its `k`-th mark have the prescribed multiplicity. -/
def childEquiv (i k : ℕ) :
    Fin (Nat.pair i k + 1) ≃ {n : ℕ // n ≠ 0 ∧ parent n = i ∧ attachment n = marks k} where
  toFun j := by
    let n := start (Nat.pair i k) + j.val
    have hb : block n = Nat.pair i k :=
      block_eq_of_bounds (Nat.le_add_right _ _) (by
        rw [start_succ]
        exact Nat.add_lt_add_left j.isLt _)
    refine ⟨n, ?_, ?_, ?_⟩
    · have := lt_start (Nat.pair i k)
      dsimp only [ne_eq, n]
      omega
    · simp only [parent, hb, Nat.unpair_pair]
    · simp only [attachment, markIndex, hb, Nat.unpair_pair]
  invFun n := by
    have hb := block_eq_pair n.property.2.1 n.property.2.2
    have h := (block_bounds n.property.1).2
    rw [hb, start_succ] at h
    exact ⟨n.val - start (Nat.pair i k), by omega⟩
  left_inv j := by
    apply Fin.ext
    change start (Nat.pair i k) + j.val - start (Nat.pair i k) = j.val
    omega
  right_inv n := by
    apply Subtype.ext
    change start (Nat.pair i k) + (n.val - start (Nat.pair i k)) = n.val
    have h := (block_bounds n.property.1).1
    rw [block_eq_pair n.property.2.1 n.property.2.2] at h
    omega

/-- Different pairs of parent and mark have different prescribed multiplicities. -/
theorem multiplicity_injective : Injective (fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2 + 1) := by
  intro a b h
  have h' : Nat.pair a.1 a.2 = Nat.pair b.1 b.2 := Nat.add_right_cancel h
  simpa only [Nat.unpair_pair] using congrArg Nat.unpair h'

/-- A dense union of continuous images remains dense after restricting each image to a
fixed dense sequence in its domain. -/
theorem dense_iUnion_range_marks {P X : Type*} [TopologicalSpace P] [TopologicalSpace X]
    {e : ℕ → P → X} (he : ∀ n, Continuous (e n)) {m : ℕ → P} (hm : DenseRange m)
    (hd : Dense (⋃ n, range (e n))) : Dense (⋃ n, range (fun k ↦ e n (m k))) := by
  apply Dense.of_closure
  apply hd.mono
  refine iUnion_subset fun n ↦ ?_
  rintro _ ⟨p, rfl⟩
  have hp : p ∈ closure (range m) := hm p
  have hz := image_closure_subset_closure_image (s := range m) (he n) ⟨p, hp, rfl⟩
  refine closure_mono ?_ hz
  rintro _ ⟨_, ⟨k, rfl⟩, rfl⟩
  exact mem_iUnion.mpr ⟨n, mem_range_self k⟩

end TopologyByExample.RigidPseudoArcTree.Schedule

end
end _Consolidated_003

-- Source: RigidPseudoArcTree/Limit.lean
section _Consolidated_004

/-!
# Puncture components in the limit of attached copies

When the fibre of a finite truncation over a point is a singleton, the retraction
on its complement gives an equivalence of connected components. A point outside
all finite stages has preconnected complement because the union of the finite
stages is dense and preconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.RigidPseudoArcTree

section General

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The number of connected components of a puncture when that number is finite. -/
def punctureComponentCount (p : X) : ℕ := Nat.card (ConnectedComponents ({p}ᶜ : Set X))

/-- A homeomorphism preserves the number of components of every puncture. -/
theorem punctureComponentCount_homeomorph (e : X ≃ₜ Y) (p : X) :
    punctureComponentCount (e p) = punctureComponentCount p := by
  have he : e '' ({p}ᶜ : Set X) = ({e p}ᶜ : Set Y) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩ he
      exact hx (e.injective he)
    · intro hy
      refine ⟨e.symm y, ?_, e.apply_symm_apply y⟩
      intro h
      exact hy ((e.apply_symm_apply y).symm.trans (congrArg e h))
  let f := (e.isEmbedding.homeomorphImage ({p}ᶜ : Set X)).trans (Homeomorph.setCongr he)
  have hF (y : ({e p}ᶜ : Set Y)) : IsConnected (f ⁻¹' {y}) := by
    have hw : f ⁻¹' ({y} : Set ({e p}ᶜ : Set Y)) = {f.symm y} := by
      ext x
      exact ⟨fun hx ↦ f.injective (hx.trans (f.apply_symm_apply y).symm),
        fun hx ↦ (congrArg f hx).trans (f.apply_symm_apply y)⟩
    rw [hw]
    exact isConnected_singleton
  exact Nat.card_congr (f.isQuotientMap.isCoinducing.connectedComponentsHomeomorph hF).toEquiv.symm

/-- A dense set of points uniquely determined by their puncture component counts
forces every autohomeomorphism to fix the entire space. -/
theorem rigidSpace_of_dense_unique_punctureComponentCount [T2Space X]
    {D : Set X} (hD : Dense D)
    (h : ∀ x ∈ D, ∀ y : X, punctureComponentCount y = punctureComponentCount x → y = x) :
    RigidSpace X where
  out e := by
    ext p
    exact congrFun (e.continuous.ext_on hD continuous_id fun x hx ↦
      h x hx (e x) (punctureComponentCount_homeomorph e x)) p

end General

section Attached

variable {P : Type*} [TopologicalSpace P] {o : P} {parent : ℕ → ℕ} {attachment : ℕ → P}

local notation "T" => Attached o parent attachment

/-- Truncation to a finite set of coordinates is continuous. -/
theorem continuous_trunc (hparent : ∀ n ≠ 0, parent n < n) (N : ℕ) :
    Continuous (trunc (o := o) (attachment := attachment) hparent N) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro n
  by_cases hn : n < N
  · simpa [trunc, hn, Function.comp_def] using (continuous_apply n).comp (continuous_subtypeVal :
      Continuous (Subtype.val : T → (ℕ → P)))
  · simpa [trunc, hn] using (continuous_const : Continuous (fun _ : T ↦ o))

/-- A finite truncation whose fibre over `p` is a singleton induces an equivalence of
connected components of the full and finite-stage punctures. -/
def connectedComponentsPunctureEquiv [PreconnectedSpace P] (hparent : ∀ n ≠ 0, parent n < n)
    {N : ℕ} {p : T} (hp : p ∈ finiteStage N)
    (hfibre : ∀ x : T, trunc hparent N x = p → x = p) :
    ConnectedComponents ({p}ᶜ : Set T) ≃ ConnectedComponents (finiteStage N \ {p} : Set T) := by
  let U := ({p}ᶜ : Set T)
  let V : Set T := finiteStage N \ {p}
  let r (x : U) : V := ⟨trunc hparent N x.val, trunc_mem_finiteStage hparent N x.val,
    fun hx ↦ x.property (hfibre x.val hx)⟩
  let i (x : V) : U := ⟨x.val, x.property.2⟩
  have hr : Continuous r := ((continuous_trunc hparent N).comp continuous_subtypeVal).subtype_mk _
  have hi : Continuous i := continuous_subtypeVal.subtype_mk _
  have hri : Function.RightInverse i r := fun x ↦ Subtype.ext
    (trunc_eq_self hparent x.property.1)
  have hco : IsCoinducing r := isCoinducing_iff.2 fun s ↦
    ⟨fun hs ↦ by
      have ho := hs.preimage hi
      change IsOpen ((r ∘ i) ⁻¹' s) at ho
      rwa [hri.comp_eq_id, preimage_id] at ho, fun hs ↦ hs.preimage hr⟩
  have hconn (y : V) : IsConnected (r ⁻¹' {y}) := by
    refine ⟨⟨i y, hri y⟩, IsInducing.subtypeVal.isPreconnected_image.1 ?_⟩
    have he : (Subtype.val : U → T) '' (r ⁻¹' {y}) =
        trunc hparent N ⁻¹' ({y.val} : Set T) := by
      ext x
      constructor
      · rintro ⟨z, hz, rfl⟩
        exact congrArg Subtype.val hz
      · intro hx
        have hxU : x ∈ U := by
          intro h
          have hxp : x = p := h
          subst x
          exact y.property.2 ((trunc_eq_self hparent hp).symm.trans hx).symm
        exact ⟨⟨x, hxU⟩, Subtype.ext hx, rfl⟩
    rw [he]
    exact preconnected_preimage_trunc hparent isPreconnected_singleton
      (singleton_subset_iff.2 y.property.1)
  exact (hco.connectedComponentsHomeomorph hconn).toEquiv

private def baseTuple : T := ⟨fun _ ↦ o, fun _ _ ↦ Or.inl rfl, fun _ _ _ _ _ _ ↦ Or.inl rfl⟩

omit [TopologicalSpace P] in
private theorem baseTuple_mem (N : ℕ) : (baseTuple : T) ∈ finiteStage N := fun _ _ ↦ rfl

omit [TopologicalSpace P] in
private theorem trunc_zero (hparent : ∀ n ≠ 0, parent n < n) (x : T) :
    trunc hparent 0 x = baseTuple := by
  apply Subtype.ext
  funext n
  simp [trunc, baseTuple]

/-- Every finite stage is preconnected when its factors are preconnected. -/
theorem preconnected_finiteStage [PreconnectedSpace P] (hparent : ∀ n ≠ 0, parent n < n)
    (N : ℕ) : IsPreconnected (finiteStage N : Set T) := by
  have hzero : trunc hparent 0 ⁻¹' ({baseTuple} : Set T) = univ := by
    ext x
    simpa only [mem_univ, iff_true, mem_preimage, mem_singleton_iff] using trunc_zero hparent x
  have huniv : IsPreconnected (univ : Set T) := hzero ▸
    preconnected_preimage_trunc hparent isPreconnected_singleton
      (singleton_subset_iff.2 (baseTuple_mem 0))
  have hN : (trunc hparent N) '' (univ : Set T) = finiteStage N := by
    ext x
    exact ⟨by rintro ⟨y, -, rfl⟩; exact trunc_mem_finiteStage hparent N y,
      fun hx ↦ ⟨x, mem_univ x, trunc_eq_self hparent hx⟩⟩
  exact hN ▸ huniv.image _ (continuous_trunc hparent N).continuousOn

/-- The union of finite stages is dense in the space of compatible tuples. -/
theorem dense_finiteStages (hparent : ∀ n ≠ 0, parent n < n) :
    Dense (⋃ N : ℕ, (finiteStage N : Set T)) := by
  intro x
  exact mem_closure_of_tendsto (tendsto_trunc hparent x)
    (.of_forall fun N ↦ mem_iUnion.2 ⟨N, trunc_mem_finiteStage hparent N x⟩)

/-- A set dense on every finite stage is dense in the compatible space. -/
theorem dense_of_finiteStage_subset_closure (hparent : ∀ n ≠ 0, parent n < n)
    {D : Set T} (hD : ∀ N, finiteStage N ⊆ closure D) : Dense D :=
  fun x ↦ closure_minimal (iUnion_subset hD) isClosed_closure (dense_finiteStages hparent x)

/-- A stable finite truncation transfers a finite puncture component count. -/
theorem punctureComponentCount_eq_of_finite_equiv [PreconnectedSpace P]
    (hparent : ∀ n ≠ 0, parent n < n) {N k : ℕ} {p : T} (hp : p ∈ finiteStage N)
    (hfibre : ∀ x : T, trunc hparent N x = p → x = p)
    (e : ConnectedComponents (finiteStage N \ {p} : Set T) ≃ Fin k) :
    punctureComponentCount p = k := by
  rw [punctureComponentCount, Nat.card_congr ((connectedComponentsPunctureEquiv hparent hp
    hfibre).trans e), Nat.card_fin]

/-- A point at infinite depth has preconnected complement. -/
theorem preconnected_puncture_of_infinite [PreconnectedSpace P] (hparent : ∀ n ≠ 0, parent n < n)
    {p : T} (hp : ∀ N, p ∉ finiteStage N) : IsPreconnected ({p}ᶜ : Set T) := by
  have hU : IsPreconnected (⋃ N : ℕ, (finiteStage N : Set T)) :=
    isPreconnected_iUnion ⟨baseTuple, mem_iInter.2 baseTuple_mem⟩
      (preconnected_finiteStage hparent)
  refine hU.subset_closure (iUnion_subset fun N x hx hxp ↦ ?_)
    (fun x _ ↦ dense_finiteStages hparent x)
  exact hp N ((show x = p from hxp) ▸ hx)

/-- A point outside every finite stage has exactly one puncture component. -/
theorem punctureComponentCount_of_infinite [PreconnectedSpace P] (hparent : ∀ n ≠ 0, parent n < n)
    {p : T} (hp : ∀ N, p ∉ finiteStage N) : punctureComponentCount p = 1 := by
  let : PreconnectedSpace ({p}ᶜ : Set T) :=
    isPreconnected_iff_preconnectedSpace.1 (preconnected_puncture_of_infinite hparent hp)
  let : Nonempty ({p}ᶜ : Set T) :=
    ⟨⟨baseTuple, fun h ↦ hp 0 ((show (baseTuple : T) = p from h) ▸ baseTuple_mem 0)⟩⟩
  exact Nat.card_unique

end Attached

end TopologyByExample.RigidPseudoArcTree

end
end _Consolidated_004

-- Source: RigidPseudoArcTree/Stages.lean
section _Consolidated_005

/-!
# Finite stages of a tree of pointed continua

The last active coordinate locates a point of a finite stage on a single copy
of the factor. Each copy meets the preceding stage at its attachment point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RigidPseudoArcTree

variable {P : Type*} {o : P} {parent : ℕ → ℕ} {attachment : ℕ → P}
variable (hp : ∀ n ≠ 0, parent n < n)

/-- Coordinates of a point on a finite branch. -/
noncomputable def pieceSeq (hp : ∀ n ≠ 0, parent n < n) (o : P) (attachment : ℕ → P)
    (n : ℕ) (t : P) : ℕ → P :=
  if _hn : n = 0 then update (fun _ ↦ o) n t
  else update (pieceSeq hp o attachment (parent n) (attachment n)) n t
termination_by n
decreasing_by exact hp n _hn

include hp

private theorem pieceSeq_self (n : ℕ) (t : P) : pieceSeq hp o attachment n t n = t := by
  rw [pieceSeq]
  split <;> simp

private theorem pieceSeq_above {n i : ℕ} (h : n < i) (t : P) :
    pieceSeq hp o attachment n t i = o := by
  induction n using Nat.strong_induction_on generalizing t with
  | ind n ih =>
    rw [pieceSeq]
    split
    · simp only [ne_eq, h.ne', not_false_eq_true, update_of_ne]
    · rename_i hn
      simpa only [ne_eq, h.ne', not_false_eq_true,
          update_of_ne] using ih _ (hp n hn) ((hp n hn).trans h) (attachment n)

/-- The ancestor coordinates satisfy compatibility. -/
theorem pieceSeq_compatible (n : ℕ) (t : P) :
    Compatible o parent attachment (pieceSeq hp o attachment n t) := by
  classical
  induction n using Nat.strong_induction_on generalizing t with
  | ind n ih =>
    rw [pieceSeq]
    split
    · rename_i hn
      subst n
      exact ⟨fun i hi ↦ Or.inl (by simp [hi]), fun i j hi _ _ _ ↦ Or.inl (by simp [hi])⟩
    · rename_i hn
      let x := pieceSeq hp o attachment (parent n) (attachment n)
      have hx : Compatible o parent attachment x := ih _ (hp n hn) _
      constructor
      · intro i hi
        by_cases hin : i = n
        · subst i
          right
          simp only [update_of_ne (hp n hi).ne, pieceSeq_self]
        · by_cases hpi : parent i = n
          · left
            rw [update_of_ne hin]
            apply pieceSeq_above hp
            exact (hp n hn).trans (hpi ▸ hp i hi)
          · simpa only [ne_eq, hin, not_false_eq_true, update_of_ne, hpi] using hx.1 i hi
      · intro i j hi hj hij hs
        by_cases hin : i = n
        · subst i
          right
          rw [update_of_ne hij.symm]
          apply pieceSeq_above hp
          exact hs ▸ hp j hj
        · by_cases hjn : j = n
          · subst j
            left
            rw [update_of_ne hin]
            apply pieceSeq_above hp
            exact hs ▸ hp i hi
          · simpa only [ne_eq, hin, not_false_eq_true, update_of_ne,
              hjn] using hx.2 i j hi hj hij hs

/-- Parametrization of the copy at node `n`. -/
noncomputable def stagePiece (hp : ∀ n ≠ 0, parent n < n) (o : P) (attachment : ℕ → P)
    (n : ℕ) (t : P) :
    Attached o parent attachment :=
  ⟨pieceSeq hp o attachment n t, pieceSeq_compatible hp n t⟩

/-- The varying coordinate recovers the parameter. -/
theorem stagePiece_self (n : ℕ) (t : P) :
    (stagePiece hp o attachment n t).val n = t := pieceSeq_self hp n t

/-- The copy at node `n` lies in stage `n + 1`. -/
theorem stagePiece_mem (n : ℕ) (t : P) : stagePiece hp o attachment n t ∈ finiteStage (n + 1) :=
  fun _ hi ↦ pieceSeq_above hp hi t

/-- The base point of a non-root piece is its parent's point of attachment. -/
theorem stagePiece_base {n : ℕ} (hn : n ≠ 0) :
    stagePiece hp o attachment n o = stagePiece hp o attachment (parent n) (attachment n) := by
  apply Subtype.ext
  funext i
  change pieceSeq .. = _
  rw [pieceSeq, dite_eq_right hn]
  by_cases hi : i = n
  · subst i
    exact (update_self ..).trans (pieceSeq_above hp (hp n hn) _).symm
  · exact update_of_ne hi ..

/-- Two active coordinates occur successively along one branch. -/
theorem le_parent_of_active (ha : ∀ n ≠ 0, attachment n ≠ o)
    (x : Attached o parent attachment) {n k : ℕ} (hkn : k < n)
    (hk : x.val k ≠ o) (hn : x.val n ≠ o) : k ≤ parent n := by
  classical
  induction n using Nat.strong_induction_on generalizing k with
  | ind n ih =>
    by_contra! hgap
    have hsearch : ∃ i : ℕ, parent n < i ∧ i < n ∧ x.val i ≠ o := ⟨k, hgap, hkn, hk⟩
    let j := Nat.find hsearch
    obtain ⟨hlj, hjn, hj⟩ := Nat.find_spec hsearch
    have hj0 : j ≠ 0 := Nat.ne_of_gt ((Nat.zero_le _).trans_lt hlj)
    have hn0 : n ≠ 0 := Nat.ne_of_gt ((Nat.zero_le _).trans_lt hkn)
    have hactive {m : ℕ} (hm : m ≠ 0) (h : x.val m ≠ o) : x.val (parent m) ≠ o := by
      rw [(x.property.1 m hm).resolve_left h]
      exact ha m hm
    rcases lt_trichotomy (parent j) (parent n) with hlt | heq | hgt
    · exact hlt.not_ge (ih j hjn hlj (hactive hn0 hn) hj)
    · exact hn ((x.property.2 j n hj0 hn0 hjn.ne heq).resolve_left hj)
    · exact Nat.find_min hsearch (hp j hj0) ⟨hgt, (hp j hj0).trans hjn, hactive hj0 hj⟩

/-- The last active coordinate identifies its finite-stage point. -/
theorem eq_stagePiece_of_active (ha : ∀ n ≠ 0, attachment n ≠ o)
    {x : Attached o parent attachment} {n : ℕ} (hx : x ∈ finiteStage (n + 1))
    (hn : x.val n ≠ o) : x = stagePiece hp o attachment n (x.val n) := by
  induction n using Nat.strong_induction_on generalizing x with
  | ind n ih =>
    by_cases h0 : n = 0
    · subst n
      apply Subtype.ext
      funext i
      rcases Nat.eq_zero_or_pos i with rfl | hi
      · exact (stagePiece_self hp _ _).symm
      · exact (hx i hi).trans (pieceSeq_above hp hi _).symm
    · let k := parent n
      have hk : k < n := hp n h0
      have ha' : x.val k = attachment n := (x.property.1 n h0).resolve_left hn
      let y := trunc hp n x
      have hy : y ∈ finiteStage (k + 1) := by
        intro j hj
        by_cases hjn : j < n
        · have he : x.val j = o := by
            by_contra hne
            exact (Nat.not_le_of_lt hj) (le_parent_of_active hp ha x hjn hne hn)
          simp [y, trunc, hjn, he]
        · simp [y, trunc, hjn]
      have hyk : y.val k = attachment n := by simpa [y, trunc, hk] using ha'
      have he := ih k hk hy (hyk ▸ ha n h0)
      rw [hyk] at he
      apply Subtype.ext
      funext i
      change x.val i = pieceSeq hp o attachment n (x.val n) i
      rw [pieceSeq, dite_eq_right h0]
      by_cases hin : i = n
      · subst i
        simp
      · rw [update_of_ne hin]
        by_cases hi : i < n
        · have h := congrArg (fun z : Attached o parent attachment ↦ z.val i) he
          simpa [y, trunc, hi, stagePiece, k] using h
        · have hni : n < i := lt_of_le_of_ne (le_of_not_gt hi) (Ne.symm hin)
          exact (hx i hni).trans (pieceSeq_above hp (hk.trans hni) _).symm

/-- Changing the parameter changes the point on a fixed piece. -/
theorem stagePiece_injective (n : ℕ) : Injective (stagePiece hp o attachment n) := by
  intro s t he
  simpa only [stagePiece_self] using congrArg (fun x : Attached o parent attachment ↦ x.val n) he

/-- Non-base parameters on distinct pieces give distinct points. -/
theorem stagePiece_index_eq {n m : ℕ} {s t : P} (hs : s ≠ o) (ht : t ≠ o)
    (he : stagePiece hp o attachment n s = stagePiece hp o attachment m t) : n = m := by
  rcases lt_trichotomy n m with h | h | h
  · have hval := stagePiece_mem (o := o) (attachment := attachment) hp n s m h
    rw [he, stagePiece_self] at hval
    exact (ht hval).elim
  · exact h
  · have hval := stagePiece_mem (o := o) (attachment := attachment) hp m t n h
    rw [← he, stagePiece_self] at hval
    exact (hs hval).elim

/-- Removing the last coordinate from a piece gives its base point. -/
theorem trunc_stagePiece (n : ℕ) (t : P) :
    trunc hp n (stagePiece hp o attachment n t) = stagePiece hp o attachment n o := by
  apply Subtype.ext
  funext i
  by_cases hin : i < n
  · change (if i < n then pieceSeq hp o attachment n t i else o) = pieceSeq hp o attachment n o i
    rw [ite_eq_left hin, pieceSeq, pieceSeq.eq_def hp o attachment n o]
    split <;> simp [hin.ne]
  · rcases lt_or_eq_of_le (le_of_not_gt hin) with hni | rfl
    · exact (ite_eq_right hin).trans (pieceSeq_above hp hni _).symm
    · exact (ite_eq_right hin).trans (stagePiece_self hp n o).symm

/-- The root piece fills the first nontrivial stage. -/
theorem finiteStage_one_eq : finiteStage (o := o) (parent := parent) (attachment := attachment) 1 =
    range (stagePiece hp o attachment 0) := by
  refine Subset.antisymm (fun x hx ↦ ⟨x.val 0, ?_⟩)
    (range_subset_iff.mpr (stagePiece_mem hp 0))
  apply Subtype.ext
  funext i
  rcases Nat.eq_zero_or_pos i with rfl | hi
  · exact stagePiece_self hp 0 _
  · exact (pieceSeq_above hp hi _).trans (hx i hi).symm

/-- One copy of the factor is attached at each successor stage. -/
theorem finiteStage_succ_eq (ha : ∀ n ≠ 0, attachment n ≠ o) (n : ℕ) :
    finiteStage (n + 1) = finiteStage n ∪ range (stagePiece hp o attachment n) := by
  apply Subset.antisymm
  · intro x hx
    by_cases h : x.val n = o
    · exact Or.inl fun i hi ↦ (lt_or_eq_of_le hi).elim (hx i) (fun he ↦ he ▸ h)
    · exact Or.inr ⟨_, (eq_stagePiece_of_active hp ha hx h).symm⟩
  · rintro x (hx | ⟨t, rfl⟩)
    · exact fun i hi ↦ hx i (by omega)
    · exact stagePiece_mem hp n t

/-- A new piece meets earlier pieces only at its attachment point. -/
theorem finiteStage_inter_piece (n : ℕ) :
    finiteStage n ∩ range (stagePiece hp o attachment n) = {stagePiece hp o attachment n o} := by
  ext x
  constructor
  · rintro ⟨hx, t, rfl⟩
    have h := hx n le_rfl
    rw [stagePiece_self] at h
    rw [h]
    rfl
  · rintro rfl
    refine ⟨fun i hi ↦ ?_, o, rfl⟩
    rcases lt_or_eq_of_le hi with h | rfl
    · exact pieceSeq_above hp h _
    · exact stagePiece_self hp n o

variable [TopologicalSpace P]

/-- A finite branch is a continuous copy of the factor. -/
theorem continuous_stagePiece (n : ℕ) : Continuous (stagePiece hp o attachment n) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  change Continuous (fun t : P ↦ pieceSeq hp o attachment n t i)
  by_cases h : i = n
  · subst i
    simp only [pieceSeq_self]
    exact continuous_id
  · by_cases hn : n = 0
    · subst n
      simpa only [pieceSeq, ↓reduceDIte, ne_eq, h, not_false_eq_true,
          update_of_ne] using (continuous_const : Continuous (fun _ : P ↦ o))
    · have he (t : P) : pieceSeq hp o attachment n t i =
          pieceSeq hp o attachment (parent n) (attachment n) i := by
        rw [pieceSeq, dite_eq_right hn, update_of_ne h]
      simp only [he]
      exact continuous_const

/-- Finite stages exhaust a dense subspace of the countable product model. -/
theorem dense_iUnion_stagePiece (ha : ∀ n ≠ 0, attachment n ≠ o) :
    Dense (⋃ n, range (stagePiece hp o attachment n)) := by
  intro x
  apply mem_closure_of_tendsto (tendsto_trunc hp x)
  filter_upwards [Filter.eventually_gt_atTop 0] with n hn
  have hsubset (m : ℕ) (hm : 0 < m) :
      finiteStage m ⊆ ⋃ i, range (stagePiece hp o attachment i) := by
    induction m with
    | zero => omega
    | succ m ih =>
      by_cases hz : m = 0
      · simpa [hz, finiteStage_one_eq hp] using
          subset_iUnion (fun i ↦ range (stagePiece hp o attachment i)) 0
      · rw [finiteStage_succ_eq hp ha]
        exact union_subset (ih (by omega))
          (subset_iUnion (fun i ↦ range (stagePiece hp o attachment i)) m)
  apply hsubset n hn
  intro i hi
  simp only [trunc, hi.not_gt, ↓reduceIte]

omit hp in
/-- A stage is closed because it is cut out by coordinate equations. -/
theorem isClosed_finiteStage [T1Space P] (n : ℕ) :
    IsClosed (finiteStage (o := o) (parent := parent) (attachment := attachment) n) := by
  have he : finiteStage (o := o) (parent := parent) (attachment := attachment) n =
      ⋂ i, ⋂ (_ : n ≤ i), {x | x.val i ∈ ({o} : Set P)} := by
    ext
    simp only [finiteStage, mem_ofPred_eq, mem_singleton_iff, mem_iInter]
  rw [he]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_singleton.preimage ((continuous_apply i).comp continuous_subtypeVal)


end TopologyByExample.RigidPseudoArcTree

end
end _Consolidated_005

-- Source: RigidPseudoArcTree/Fibres.lean
section _Consolidated_006

/-!
# Singleton fibres of stable truncations

An extra active coordinate in a truncation fibre produces a later attachment
at the point defining that fibre. Once all attachments at a retained point have
appeared, its fibre is a singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Set

namespace TopologyByExample.RigidPseudoArcTree

variable {P : Type*} {o : P} {parent : ℕ → ℕ} {attachment : ℕ → P}

/-- The fibre over a retained point is a singleton if there are no later attachments at it. -/
theorem fibre_of_no_late_attachment (hp : ∀ n ≠ 0, parent n < n)
    (ha : ∀ n ≠ 0, attachment n ≠ o) {N : ℕ} {c : Attached o parent attachment}
    (hLate : ∀ i, N ≤ i → stagePiece hp o attachment i o ≠ c)
    (x : Attached o parent attachment) (hx : trunc hp N x = c) : x = c := by
  classical
  by_contra hne
  have hex : ∃ i, N ≤ i ∧ x.val i ≠ o := by
    by_contra! hall
    exact hne ((trunc_eq_self hp (show x ∈ finiteStage N from hall)).symm.trans hx)
  let i := Nat.find hex
  have hi : N ≤ i := (Nat.find_spec hex).1
  have hActive : x.val i ≠ o := (Nat.find_spec hex).2
  have hy : trunc hp i x ∈ finiteStage N := by
    intro j hj
    by_cases hji : j < i
    · have hjo : x.val j = o := by
        by_contra hn
        exact Nat.find_min hex (show j < Nat.find hex from hji) ⟨hj, hn⟩
      simp only [trunc, hji, ↓reduceIte, hjo]
    · simp only [trunc, hji, ↓reduceIte]
  have he : trunc hp i x = c := by
    calc
      trunc hp i x = trunc hp N (trunc hp i x) := (trunc_eq_self hp hy).symm
      _ = trunc hp N x := trunc_trunc hp hi x
      _ = c := hx
  let y := trunc hp (i + 1) x
  have hyi : y.val i ≠ o := by simpa [y, trunc] using hActive
  have hPiece := eq_stagePiece_of_active hp ha
    (trunc_mem_finiteStage hp (i + 1) x) hyi
  apply hLate i hi
  calc
    stagePiece hp o attachment i o = trunc hp i (stagePiece hp o attachment i (y.val i)) :=
      (trunc_stagePiece hp i _).symm
    _ = trunc hp i y := congrArg (trunc hp i) hPiece.symm
    _ = trunc hp i x := trunc_trunc hp (Nat.le_succ i) x
    _ = c := he

/-- Membership of a stage persists when its cutoff increases. -/
theorem mem_later_stage {N M : ℕ} (h : N ≤ M) {x : Attached o parent attachment}
    (hx : x ∈ finiteStage N) : x ∈ finiteStage M :=
  finiteStage_mono h hx

end TopologyByExample.RigidPseudoArcTree

end
end _Consolidated_006

-- Source: RigidPseudoArcTree/Geometry.lean
section _Consolidated_007

/-!
# The scheduled finite stages of the pseudo-arc tree

The closed stages of the scheduled tree satisfy the one-point attachment hypotheses for
counting components of punctured finite stages. Each copy of the pseudo-arc has connected,
nonempty punctures.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.RigidPseudoArcTree

open RigidPseudoArcTree.Schedule

/-- The scheduled pseudo-arc tree as a sequence of one-point finite attachments. -/
noncomputable def treeStages : PunctureStages (Attached base parent attachment) where
  stage := finiteStage
  piece n := range (stagePiece parent_lt base attachment n)
  attach n := stagePiece parent_lt base attachment n base
  stage_closed := isClosed_finiteStage
  piece_closed n := (isCompact_range (continuous_stagePiece parent_lt n)).isClosed
  piece_connected n := isConnected_range (continuous_stagePiece parent_lt n)
  piece_puncture n c := by
    let f := stagePiece parent_lt base attachment n
    have hf : Continuous f := continuous_stagePiece parent_lt n
    by_cases hc : c ∈ range f
    · obtain ⟨p, rfl⟩ := hc
      obtain ⟨q, hq⟩ := exists_ne p
      have hp : IsConnected ({p}ᶜ : Set PseudoArcConstruction.Space) :=
        ⟨⟨q, hq⟩, pseudoArc_preconnected_puncture p⟩
      have he : f '' ({p}ᶜ : Set PseudoArcConstruction.Space) = range f \ {f p} := by
        rw [compl_eq_univ_sdiff, image_sdiff (stagePiece_injective parent_lt n), image_univ,
          image_singleton]
      exact he ▸ hp.image f hf.continuousOn
    · rw [sdiff_eq_left.mpr (Set.disjoint_singleton_right.mpr hc)]
      exact isConnected_range hf
  stage_one := finiteStage_one_eq parent_lt
  stage_succ n _ := finiteStage_succ_eq parent_lt (fun i _ ↦ attachment_ne_base i) n
  piece_inter n _ := finiteStage_inter_piece parent_lt n

end TopologyByExample.RigidPseudoArcTree

end
end _Consolidated_007

-- Source: RigidPseudoArcTree/Marks.lean
section _Consolidated_008

/-!
# Marked points and their attachment counts in the tree of pseudo-arcs

Every marked point is identified by its highest nonzero coordinate and its
parameter on that copy of the pseudo-arc. The finite block of children assigned
to the mark is exactly the set of later copies attached there. The collection
of marks is dense in the full countable product model.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Function Set Topology

namespace TopologyByExample.RigidPseudoArcTree.Schedule

open RigidPseudoArcTree

/-- The concrete tree of pseudo-arcs from the attachment schedule. -/
abbrev Space := Attached base parent attachment

/-- The `k`-th mark on the copy at coordinate `i`. -/
def markPoint (i k : ℕ) : Space := stagePiece parent_lt base attachment i (marks k)

/-- Distinct pairs of a copy and a mark give distinct points of the tree. -/
theorem injective_markPoint : Injective (fun p : ℕ × ℕ ↦ markPoint p.1 p.2) := by
  rintro ⟨i, k⟩ ⟨j, l⟩ h
  have hij : i = j := stagePiece_index_eq parent_lt (marks_ne_base k) (marks_ne_base l) h
  subst j
  exact Prod.ext rfl (injective_marks (stagePiece_injective parent_lt i h))

/-- The marked points are dense in the concrete tree. -/
theorem denseRange_markPoint : DenseRange (fun p : ℕ × ℕ ↦ markPoint p.1 p.2) := by
  have hd := dense_iUnion_range_marks (continuous_stagePiece (o := base)
    (attachment := attachment) parent_lt) denseRange_marks
    (dense_iUnion_stagePiece parent_lt (fun n _ ↦ attachment_ne_base n))
  refine hd.mono ?_
  rintro p hp
  obtain ⟨i, ⟨k, rfl⟩⟩ := mem_iUnion.mp hp
  exact ⟨(i, k), rfl⟩

/-- A nonroot piece is attached at a marked point exactly when its parent and mark match. -/
theorem stagePieceBase_eq_mark_iff {n i k : ℕ} (hn : n ≠ 0) :
    stagePiece parent_lt base attachment n base = markPoint i k ↔
      parent n = i ∧ attachment n = marks k := by
  rw [stagePiece_base parent_lt hn, markPoint]
  constructor
  · intro h
    have hp : parent n = i :=
      stagePiece_index_eq parent_lt (attachment_ne_base n) (marks_ne_base k) h
    exact ⟨hp, stagePiece_injective parent_lt i (by simpa only [hp] using h)⟩
  · rintro ⟨hp, ha⟩
    rw [hp, ha]

/-- At its cutoff, a marked point is present and all its direct attachments already occur. -/
theorem mark_mem_cutoff (i k : ℕ) : markPoint i k ∈ finiteStage (cutoff i k) := by
  have hi : i < cutoff i k :=
    (Nat.left_le_pair i k).trans_lt ((Nat.lt_succ_self _).trans (lt_start _))
  intro j hj
  exact stagePiece_mem parent_lt i (marks k) j (hi.trans_le hj)

open Classical in
/-- Exactly the prescribed number of nonroot pieces attach at the given mark before its cutoff. -/
theorem card_attachments_before_cutoff (i k : ℕ) :
    ((Finset.Ioo 0 (cutoff i k)).filter fun n ↦
      stagePiece parent_lt base attachment n base = markPoint i k).card = Nat.pair i k + 1 := by
  let S := (Finset.Ioo 0 (cutoff i k)).filter fun n ↦
    stagePiece parent_lt base attachment n base = markPoint i k
  let e : {n : ℕ // n ≠ 0 ∧ parent n = i ∧ attachment n = marks k} ≃ S :=
    Equiv.subtypeEquivRight fun n ↦ by
      rw [Finset.mem_filter, Finset.mem_Ioo]
      constructor
      · rintro ⟨hn, hp, ha⟩
        exact ⟨⟨Nat.pos_of_ne_zero hn, child_lt_cutoff hn hp ha⟩,
          (stagePieceBase_eq_mark_iff hn).2 ⟨hp, ha⟩⟩
      · rintro ⟨⟨hn, _⟩, he⟩
        exact ⟨hn.ne', (stagePieceBase_eq_mark_iff hn.ne').1 he⟩
  simpa only [Fintype.card_coe, Fintype.card_fin] using
    (Fintype.card_congr ((childEquiv i k).trans e)).symm

open Classical in
/-- Every mark has a positive finite stage containing all its attachments, with a count
depending injectively on the pair of indices. -/
theorem exists_stage_mark_count (i k : ℕ) :
    ∃ N > 0, markPoint i k ∈ finiteStage N ∧
      (∀ n ≥ N, stagePiece parent_lt base attachment n base ≠ markPoint i k) ∧
      ((Finset.Ioo 0 N).filter fun n ↦
        stagePiece parent_lt base attachment n base = markPoint i k).card = Nat.pair i k + 1 := by
  have hN : 0 < cutoff i k := (Nat.zero_le _).trans_lt (lt_start _)
  refine ⟨cutoff i k, hN, mark_mem_cutoff i k, ?_, card_attachments_before_cutoff i k⟩
  intro n hn he
  have hn' : n ≠ 0 := (hN.trans_le hn).ne'
  obtain ⟨hp, ha⟩ := (stagePieceBase_eq_mark_iff hn').1 he
  exact (child_lt_cutoff hn' hp ha).not_ge hn

end TopologyByExample.RigidPseudoArcTree.Schedule

end
end _Consolidated_008
