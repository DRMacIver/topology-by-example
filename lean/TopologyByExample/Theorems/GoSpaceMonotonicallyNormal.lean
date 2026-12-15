/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import Mathlib.Topology.UniformSpace.Cauchy
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SemimetrizableProperties

/-!
# Generalized ordered spaces, semimetrizable spaces and Dieudonné completeness

* A generalized ordered space is monotonically normal.  The operator takes, for a point `x` and an
  open set `U`, the open interval around `x` whose endpoints are the least points, for a fixed well
  ordering of the underlying set, of the right and of the left room of `x` in `U`.
* Semimetrizable spaces are subparacompact.
* A countably compact Dieudonné complete space is compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter

namespace TopologyByExample.SatV2

universe u

section GO

variable {X : Type u} [TopologicalSpace X] [LinearOrder X]

/-- The points strictly to the right of `x` that can be reached from `x` inside `U`. -/
def rightRoom (x : X) (U : Set X) : Set X := {z | x < z ∧ Icc x z ⊆ U}

/-- The points strictly to the left of `x` that can be reached from `x` inside `U`. -/
def leftRoom (x : X) (U : Set X) : Set X := {z | z < x ∧ Icc z x ⊆ U}

/-- The least element of a set for the fixed well ordering of the underlying type. -/
def wleast (S : Set X) : Set X :=
  {k | k ∈ S ∧ ∀ t ∈ S, t ≠ k → WellOrderingRel k t}

omit [TopologicalSpace X] [LinearOrder X] in
theorem exists_wleast {S : Set X} (hS : S.Nonempty) : ∃ k, k ∈ wleast S := by
  obtain ⟨a, ha, hmin⟩ := (WellOrderingRel.isWellOrder (α := X)).wf.has_min S hS
  refine ⟨a, ha, fun t ht hne ↦ ?_⟩
  rcases trichotomous_of WellOrderingRel a t with h | h | h
  · exact h
  · exact absurd h.symm hne
  · exact absurd h (hmin t ht)

/-- The monotone normality operator of a generalized ordered space. -/
def goOp (x : X) (U : Set X) : Set X :=
  {z | z ∈ insert x (rightRoom x U) ∧ ∀ k ∈ wleast (rightRoom x U), z < k} ∪
  {z | z ∈ insert x (leftRoom x U) ∧ ∀ k ∈ wleast (leftRoom x U), k < z}

omit [TopologicalSpace X] in
theorem mem_goOp_self (x : X) (U : Set X) : x ∈ goOp x U := by
  refine Or.inl ⟨mem_insert _ _, fun k hk ↦ ?_⟩
  exact hk.1.1

omit [TopologicalSpace X] in
theorem goOp_subset {x : X} {U : Set X} (hx : x ∈ U) : goOp x U ⊆ U := by
  rintro z (⟨hz | hz, -⟩ | ⟨hz | hz, -⟩)
  · exact hz ▸ hx
  · exact hz.2 ⟨hz.1.le, le_rfl⟩
  · exact hz ▸ hx
  · exact hz.2 ⟨le_rfl, hz.1.le⟩

variable [T1Space X]
  (hconv : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U)

include hconv in
/-- Open rays are open in a generalized ordered space. -/
theorem isOpen_Ioi' (a : X) : IsOpen (Ioi a) := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨V, hV, hVc, hVs⟩ := hconv x {a}ᶜ (isOpen_compl_singleton.mem_nhds (ne_of_gt hx))
  refine mem_of_superset hV fun v hv ↦ ?_
  by_contra hva
  have hle : v ≤ a := not_lt.mp hva
  exact hVs (hVc.out hv (mem_of_mem_nhds hV) ⟨hle, hx.le⟩) rfl

include hconv in
/-- Open rays are open in a generalized ordered space. -/
theorem isOpen_Iio' (a : X) : IsOpen (Iio a) := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨V, hV, hVc, hVs⟩ := hconv x {a}ᶜ (isOpen_compl_singleton.mem_nhds (ne_of_lt hx))
  refine mem_of_superset hV fun v hv ↦ ?_
  by_contra hva
  have hle : a ≤ v := not_lt.mp hva
  exact hVs (hVc.out (mem_of_mem_nhds hV) hv ⟨hx.le, hle⟩) rfl

omit [TopologicalSpace X] [LinearOrder X] in
theorem wleast_subsingleton (S : Set X) : (wleast S).Subsingleton := by
  intro a ha b hb
  by_contra hne
  exact asymm (r := WellOrderingRel) (ha.2 b hb.1 (Ne.symm hne)) (hb.2 a ha.1 hne)

include hconv in
/-- The operator takes open values. -/
theorem isOpen_goOp {x : X} {U : Set X} (hx : x ∈ U) (hU : IsOpen U) : IsOpen (goOp x U) := by
  refine isOpen_iff_mem_nhds.mpr fun w hw ↦ ?_
  rcases lt_trichotomy w x with hwx | rfl | hwx
  · -- `w` lies left of `x`, in the left clause
    have hwQ : w ∈ leftRoom x U := by
      rcases hw with ⟨⟨h | h, -⟩⟩ | ⟨h | h, -⟩
      · exact absurd h hwx.ne
      · exact absurd h.1 hwx.not_gt
      · exact absurd h hwx.ne
      · exact h
    obtain ⟨k, hk⟩ := exists_wleast (S := leftRoom x U) ⟨w, hwQ⟩
    have hkw : k < w := by
      rcases hw with ⟨⟨h | h, -⟩⟩ | ⟨-, h⟩
      · exact absurd h hwx.ne
      · exact absurd h.1 hwx.not_gt
      · exact h k hk
    have hopen : IsOpen (Ioo k x) := (isOpen_Ioi' hconv k).inter (isOpen_Iio' hconv x)
    refine mem_of_superset (hopen.mem_nhds ⟨hkw, hwx⟩) fun t ht ↦ ?_
    refine Or.inr ⟨Or.inr ?_, fun k' hk' ↦ ?_⟩
    · exact ⟨ht.2, fun v hv ↦ hk.1.2 ⟨ht.1.le.trans hv.1, hv.2⟩⟩
    · rw [wleast_subsingleton _ hk' hk]
      exact ht.1
  · -- the point itself
    obtain ⟨V, hV, hVc, hVU⟩ := hconv w U (hU.mem_nhds hx)
    have hwV : w ∈ V := mem_of_mem_nhds hV
    have hfinP := (wleast_subsingleton (rightRoom w U)).finite
    have hfinQ := (wleast_subsingleton (leftRoom w U)).finite
    have hN : V ∩ (⋂ k ∈ wleast (rightRoom w U), Iio k) ∩ (⋂ k ∈ wleast (leftRoom w U), Ioi k) ∈
        𝓝 w := by
      refine inter_mem (inter_mem hV ?_) ?_
      · refine (Filter.biInter_mem hfinP).mpr fun k hk ↦ ?_
        exact (isOpen_Iio' hconv k).mem_nhds hk.1.1
      · refine (Filter.biInter_mem hfinQ).mpr fun k hk ↦ ?_
        exact (isOpen_Ioi' hconv k).mem_nhds hk.1.1
    refine mem_of_superset hN fun z ⟨⟨hzV, hzP⟩, hzQ⟩ ↦ ?_
    rcases lt_trichotomy z w with hzw | rfl | hzw
    · refine Or.inr ⟨Or.inr ⟨hzw, fun v hv ↦ hVU (hVc.out hzV hwV hv)⟩, fun k hk ↦ ?_⟩
      exact mem_iInter₂.mp hzQ k hk
    · exact mem_goOp_self _ _
    · refine Or.inl ⟨Or.inr ⟨hzw, fun v hv ↦ hVU (hVc.out hwV hzV hv)⟩, fun k hk ↦ ?_⟩
      exact mem_iInter₂.mp hzP k hk
  · -- `w` lies right of `x`, in the right clause
    have hwP : w ∈ rightRoom x U := by
      rcases hw with ⟨h | h, -⟩ | ⟨⟨h | h, -⟩⟩
      · exact absurd h hwx.ne'
      · exact h
      · exact absurd h hwx.ne'
      · exact absurd h.1 hwx.not_gt
    obtain ⟨k, hk⟩ := exists_wleast (S := rightRoom x U) ⟨w, hwP⟩
    have hkw : w < k := by
      rcases hw with ⟨-, h⟩ | ⟨⟨h | h, -⟩⟩
      · exact h k hk
      · exact absurd h hwx.ne'
      · exact absurd h.1 hwx.not_gt
    have hopen : IsOpen (Ioo x k) := (isOpen_Ioi' hconv x).inter (isOpen_Iio' hconv k)
    refine mem_of_superset (hopen.mem_nhds ⟨hwx, hkw⟩) fun t ht ↦ ?_
    refine Or.inl ⟨Or.inr ?_, fun k' hk' ↦ ?_⟩
    · exact ⟨ht.1, fun v hv ↦ hk.1.2 ⟨hv.1, hv.2.trans ht.2.le⟩⟩
    · rw [wleast_subsingleton _ hk' hk]
      exact ht.2

omit [TopologicalSpace X] in
/-- The cross property of the operator, for a pair of points in increasing order. -/
theorem goOp_cross {x y z : X} {U V : Set X} (hxy : x < y) (h1 : z ∈ goOp x U)
    (h2 : z ∈ goOp y V) : x ∈ V ∨ y ∈ U := by
  rcases le_or_gt z x with hzx | hxz
  · -- `z` is left of `x`, so it lies in the left clause of `y`
    left
    rcases h2 with ⟨⟨h | h, -⟩⟩ | ⟨⟨h | h, -⟩⟩
    · exact absurd (h ▸ hzx.trans_lt hxy) (lt_irrefl _)
    · exact absurd (hzx.trans_lt hxy) h.1.not_gt
    · exact absurd (h ▸ hzx.trans_lt hxy) (lt_irrefl _)
    · exact h.2 ⟨hzx, hxy.le⟩
  · -- `z` is right of `x`, so it lies in the right clause of `x`
    obtain ⟨hzP, hk1⟩ : z ∈ rightRoom x U ∧ ∀ k ∈ wleast (rightRoom x U), z < k := by
      rcases h1 with ⟨⟨h | h, hk⟩⟩ | ⟨⟨h | h, -⟩⟩
      · exact absurd h hxz.ne'
      · exact ⟨h, hk⟩
      · exact absurd h hxz.ne'
      · exact absurd h.1 hxz.not_gt
    rcases le_or_gt y z with hyz | hzy
    · right
      exact hzP.2 ⟨hxy.le, hyz⟩
    · obtain ⟨hzQ, hk2⟩ : z ∈ leftRoom y V ∧ ∀ k ∈ wleast (leftRoom y V), k < z := by
        rcases h2 with ⟨⟨h | h, -⟩⟩ | ⟨⟨h | h, hk⟩⟩
        · exact absurd h hzy.ne
        · exact absurd h.1 hzy.not_gt
        · exact absurd h hzy.ne
        · exact ⟨h, hk⟩
      by_contra hcon
      push Not at hcon
      obtain ⟨hxV, hyU⟩ := hcon
      obtain ⟨κ, hκ⟩ := exists_wleast (S := rightRoom x U) ⟨z, hzP⟩
      obtain ⟨l, hl⟩ := exists_wleast (S := leftRoom y V) ⟨z, hzQ⟩
      have hzκ : z < κ := hk1 κ hκ
      have hlz : l < z := hk2 l hl
      have hxl : x < l := by
        by_contra hle
        exact hxV (hl.1.2 ⟨not_lt.mp hle, hxy.le⟩)
      have hκy : κ < y := by
        by_contra hle
        exact hyU (hκ.1.2 ⟨hxy.le, not_lt.mp hle⟩)
      have hlP : l ∈ rightRoom x U := ⟨hxl, fun v hv ↦ hzP.2 ⟨hv.1, hv.2.trans hlz.le⟩⟩
      have hκQ : κ ∈ leftRoom y V := ⟨hκy, fun v hv ↦ hzQ.2 ⟨hzκ.le.trans hv.1, hv.2⟩⟩
      exact asymm (r := WellOrderingRel) (hκ.2 l hlP (hlz.trans hzκ).ne)
        (hl.2 κ hκQ (hlz.trans hzκ).ne')

include hconv in
/-- **Generalized ordered spaces are monotonically normal.** -/
theorem monotonicallyNormal_of_go : MonotonicallyNormalSpace X := by
  refine ⟨⟨goOp, fun x U hU hx ↦ ⟨isOpen_goOp hconv hx hU, mem_goOp_self x U⟩, ?_⟩⟩
  intro x U hU hx y V hV hy ⟨z, hz1, hz2⟩
  rcases lt_trichotomy x y with h | rfl | h
  · exact goOp_cross h hz1 hz2
  · exact Or.inl hy
  · exact (goOp_cross h hz2 hz1).symm

/-- **Generalized ordered spaces are monotonically normal.** -/
theorem monotonicallyNormal_of_generalizedOrdered {X : Type u} [TopologicalSpace X]
    [h : GeneralizedOrderedSpace X] : MonotonicallyNormalSpace X := by
  obtain ⟨o, ho⟩ := h.out
  let := o
  exact monotonicallyNormal_of_go ho

end GO

section Semi

variable {X : Type u} [TopologicalSpace X] [Develop.Semi X]

/-- **Semimetrizable spaces are subparacompact.** -/
theorem subparacompact_of_semi : SubparacompactSpace X := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨r, hwo⟩ : ∃ r : U → U → Prop, IsWellOrder U r := ⟨_, WellOrderingRel.isWellOrder⟩
  let A : U → Set X := Subtype.val
  have hA : ∀ i, IsOpen (A i) := fun i ↦ hUo _ i.property
  have hcov : ∀ x : X, ∃ i, x ∈ A i := fun x ↦ by
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ x)
    exact ⟨⟨u, hu⟩, hxu⟩
  have hd := fun n ↦ SatD.isDiscreteFamily_layer r A hA hcov n
  have hcl := fun n ↦ SatD.isClosed_layer r A hA n
  -- the union of the layers of one level, and the union of all layers but one
  let H : ℕ → Set X := fun n ↦ ⋃ α, SatD.layer r A n α
  let K : ℕ → U → Set X := fun n α ↦ ⋃ β ∈ {β | β ≠ α}, SatD.layer r A n β
  have hHc : ∀ n, IsClosed (H n) := fun n ↦ (hd n).locallyFinite.isClosed_iUnion (hcl n)
  have hKc : ∀ n α, IsClosed (K n α) := fun n α ↦ (hd n).isClosed_biUnion (hcl n) _
  -- a point lies in at most one layer of a level
  have huniq : ∀ n x α β, x ∈ SatD.layer r A n α → x ∈ SatD.layer r A n β → α = β := by
    intro n x α β hα hβ
    by_contra hne
    exact disjoint_left.mp ((hd n).pairwiseDisjoint hne) hα hβ
  have hxK : ∀ n α x, x ∈ SatD.layer r A n α → x ∉ K n α := by
    intro n α x hx hxK
    obtain ⟨β, hβ, hxβ⟩ := mem_iUnion₂.mp hxK
    exact hβ (huniq n x β α hxβ hx)
  refine ⟨fun n ↦ range (fun α ↦ A α \ K n α) ∪ range (fun α ↦ A α \ H n), ?_, ?_⟩
  · intro n
    refine ⟨?_, ?_, ?_⟩
    · rintro v (⟨α, rfl⟩ | ⟨α, rfl⟩)
      · exact (hA α).sdiff (hKc n α)
      · exact (hA α).sdiff (hHc n)
    · refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : x ∈ H n
      · obtain ⟨α, hα⟩ := mem_iUnion.mp hx
        exact mem_sUnion.mpr ⟨A α \ K n α, Or.inl ⟨α, rfl⟩,
          SatD.layer_subset r A n α hα, hxK n α x hα⟩
      · obtain ⟨α, hα⟩ := hcov x
        exact mem_sUnion.mpr ⟨A α \ H n, Or.inr ⟨α, rfl⟩, hα, hx⟩
    · rintro v (⟨α, rfl⟩ | ⟨α, rfl⟩)
      · exact ⟨A α, α.property, sdiff_subset⟩
      · exact ⟨A α, α.property, sdiff_subset⟩
  · intro x
    obtain ⟨n, α, hx⟩ := SatD.exists_mem_layer r A hA hcov x
    refine ⟨n, ?_⟩
    have hxH : x ∈ H n := mem_iUnion.mpr ⟨α, hx⟩
    rintro v ⟨(⟨β, rfl⟩ | ⟨β, rfl⟩), hxv⟩ w ⟨(⟨γ, rfl⟩ | ⟨γ, rfl⟩), hxw⟩
    · have hβ : β = α := by
        by_contra hne
        exact hxv.2 (mem_iUnion₂.mpr ⟨α, hne ∘ Eq.symm, hx⟩)
      have hγ : γ = α := by
        by_contra hne
        exact hxw.2 (mem_iUnion₂.mpr ⟨α, hne ∘ Eq.symm, hx⟩)
      rw [hβ, hγ]
    · exact absurd hxH hxw.2
    · exact absurd hxH hxv.2
    · exact absurd hxH hxv.2

end Semi

section Dieudonne

variable {X : Type u} [TopologicalSpace X]

/-- **A countably compact Dieudonné complete space is compact.** -/
theorem compactSpace_of_countablyCompact_dieudonneComplete [CountablyCompactSpace X]
    [h : DieudonneCompleteSpace X] : CompactSpace X := by
  obtain ⟨u, hu, hc⟩ := h.out
  subst hu
  have htb : TotallyBounded (univ : Set X) := by
    refine totallyBounded_of_forall_isSymm fun V hV hVs ↦ ?_
    obtain ⟨E, hE, hEs, hEV⟩ := comp_symm_mem_uniformity_sets hV
    have := isRefl_of_mem_uniformity hV
    let S : SetRel X X := SetRel.comp E E
    have hchain : ∀ c ⊆ {A : Set X | ∀ a ∈ A, ∀ b ∈ A, a ≠ b → (a, b) ∉ S},
        IsChain (· ⊆ ·) c → ∃ ub ∈ {A : Set X | ∀ a ∈ A, ∀ b ∈ A, a ≠ b → (a, b) ∉ S},
          ∀ s ∈ c, s ⊆ ub := by
      intro c hcS hch
      refine ⟨⋃₀ c, fun a ⟨s, hs, has⟩ b ⟨t, ht, hbt⟩ hab ↦ ?_, fun s hs ↦ subset_sUnion_of_mem hs⟩
      rcases hch.total hs ht with hst | hts
      · exact hcS ht a (hst has) b hbt hab
      · exact hcS hs a has b (hts hbt) hab
    obtain ⟨A, hAsep, hAmax⟩ := zorn_subset
      {A : Set X | ∀ a ∈ A, ∀ b ∈ A, a ≠ b → (a, b) ∉ S} hchain
    · have hAfin : A.Finite := by
        by_contra hinf
        let f := (show A.Infinite from hinf).natEmbedding
        let x : ℕ → X := fun n ↦ (f n : X)
        have hxinj : Function.Injective x := Subtype.val_injective.comp f.injective
        obtain ⟨p, -, hp⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt
          x (Eventually.of_forall fun _ ↦ mem_univ _)
        have hfr := mapClusterPt_iff_frequently.mp hp _ (SetRel.ball_mem_nhds p hE)
        obtain ⟨n₁, -, h₁⟩ := frequently_atTop.mp hfr 0
        obtain ⟨n₂, hn₂, h₂⟩ := frequently_atTop.mp hfr (n₁ + 1)
        have hne : x n₁ ≠ x n₂ := fun h ↦ by
          have := hxinj h
          omega
        refine hAsep (x n₁) (f n₁).property (x n₂) (f n₂).property hne ?_
        exact ⟨p, (show (x n₁, p) ∈ E from h₁), SetRel.symm E (show (x n₂, p) ∈ E from h₂)⟩
      refine ⟨A, hAfin, fun y _ ↦ ?_⟩
      refine mem_iUnion₂.mpr ?_
      by_cases hyA : y ∈ A
      · exact ⟨y, hyA, SetRel.refl V y⟩
      · have hnot : ¬ ∀ a ∈ insert y A, ∀ b ∈ insert y A, a ≠ b → (a, b) ∉ S := fun hsep ↦
          hyA (hAmax hsep (subset_insert y A) (mem_insert y A))
        push Not at hnot
        obtain ⟨a, ha, b, hb, hab, hmem⟩ := hnot
        rcases ha with rfl | ha <;> rcases hb with rfl | hb
        · exact absurd rfl hab
        · exact ⟨b, hb, hEV hmem⟩
        · exact ⟨a, ha, SetRel.symm V (hEV hmem)⟩
        · exact absurd hmem (hAsep a ha b hb hab)
  exact ⟨isCompact_iff_totallyBounded_isComplete.mpr ⟨htb, completeSpace_iff_isComplete_univ.mp hc⟩⟩

end Dieudonne

end TopologyByExample.SatV2
