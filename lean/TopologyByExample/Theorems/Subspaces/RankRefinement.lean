/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Order.OrderIsoNat
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Point-finite compact neighborhoods in ranked spaces

Close a set of points under countably many choices on finite sets. The resulting
closed subspaces admit projections preserving membership in the selected compact
open neighborhoods. Along an increasing chain of these subspaces each change of
projection strictly decreases the rank. This permits a cardinal induction on the
family of neighborhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Subspaces

universe u

namespace RankRefinement

variable {Y : Type u} {R : Type*} {I : Type*}

private def Stable (H : Finset Y → Set Y) (M : Set Y) : Prop :=
  ∀ F : Finset Y, (F : Set Y) ⊆ M → H F ⊆ M

private theorem finite_stage [LinearOrder I] [Nonempty I] {A : I → Set Y}
    (hm : Monotone A) (F : Finset Y) (hF : (F : Set Y) ⊆ ⋃ i, A i) :
    ∃ i, (F : Set Y) ⊆ A i := by
  obtain ⟨J, hj, hs⟩ := finite_subset_iUnion F.finite_toSet hF
  obtain ⟨i, hi⟩ := hj.bddAbove
  exact ⟨i, hs.trans (iUnion₂_subset fun j h ↦ hm (hi h))⟩

private theorem stable_iUnion [LinearOrder I] [Nonempty I] {H : Finset Y → Set Y}
    {A : I → Set Y} (hm : Monotone A) (hs : ∀ i, Stable H (A i)) :
    Stable H (⋃ i, A i) := by
  intro F hF
  obtain ⟨i, hi⟩ := finite_stage hm F hF
  exact (hs i F hi).trans (subset_iUnion _ i)

private theorem countable_union_bound (A : ℕ → Set Y) {μ : Cardinal.{u}}
    (hμ : ℵ₀ ≤ μ) (hA : ∀ n, #↥(A n) ≤ μ) : #(⋃ n, A n) ≤ μ := by
  let B (i : ULift.{u} ℕ) := A i.down
  have hs : (⋃ n, A n) ⊆ ⋃ i, B i :=
    iUnion_subset fun n ↦ subset_iUnion B (ULift.up n)
  have hn : #(ULift.{u} ℕ) ≤ μ := mk_le_aleph0.trans hμ
  have hi : (⨆ i, #↥(B i)) ≤ μ := ciSup_le fun i ↦ hA i.down
  exact (mk_le_mk_of_subset hs).trans ((mk_iUnion_le B).trans
    ((mul_le_mul' hn hi).trans_eq (mul_eq_self hμ)))

private theorem small_hulls (H : Finset Y → Set Y) (hc : ∀ F, (H F).Countable) :
    ∃ M : Set Y → Set Y, Monotone M ∧ (∀ S, S ⊆ M S) ∧
      (∀ S, #(M S) ≤ max ℵ₀ #S) ∧ (∀ S, Stable H (M S)) := by
  classical
  let step (S : Set Y) := S ∪ ⋃ F : Finset S, H (F.image Subtype.val)
  have add (S : Set Y) (F : Finset Y) (hF : (F : Set Y) ⊆ S) : H F ⊆ step S := by
    let G := F.attach.image (fun x ↦ (⟨x.val, hF x.property⟩ : S))
    have he : G.image Subtype.val = F := by
      ext x
      constructor
      · intro hx
        obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hx
        obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hy
        exact z.property
      · intro hx
        exact Finset.mem_image.mpr ⟨⟨x, hF hx⟩, Finset.mem_image.mpr
          ⟨⟨x, hx⟩, Finset.mem_attach _ _, rfl⟩, rfl⟩
    exact he ▸ (show H (G.image Subtype.val) ⊆ step S from
      (subset_iUnion (fun T : Finset S ↦ H (T.image Subtype.val)) G).trans subset_union_right)
  have mono : Monotone step := by
    intro S T h
    refine union_subset (h.trans subset_union_left) (iUnion_subset fun F ↦ add T _ ?_)
    intro x hx
    obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hx
    exact h y.property
  have size (S : Set Y) (μ : Cardinal.{u}) (hμ : ℵ₀ ≤ μ) (hs : #S ≤ μ) : #(step S) ≤ μ := by
    have hfin : #(Finset S) ≤ μ := by
      by_cases h : Infinite S
      · rwa [mk_finset_of_infinite]
      · have : Finite S := not_infinite_iff_finite.mp h
        exact mk_le_aleph0.trans hμ
    refine (mk_union_le _ _).trans (add_le_of_le hμ hs ((mk_iUnion_le _).trans ?_))
    exact (mul_le_mul' hfin (ciSup_le fun F ↦
      (le_aleph0_iff_set_countable.mpr (hc _)).trans hμ)).trans_eq (mul_eq_self hμ)
  let A (S : Set Y) : ℕ → Set Y := Nat.rec S fun _ ↦ step
  have hm (S) : Monotone (A S) := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  let M (S : Set Y) := ⋃ n, A S n
  refine ⟨M, fun S T h ↦ iUnion_mono fun n ↦ ?_, fun S ↦ subset_iUnion (A S) 0,
    fun S ↦ ?_, fun S F hF ↦ ?_⟩
  · induction n with
    | zero => exact h
    | succ n ih => exact mono ih
  · let μ := max ℵ₀ #S
    have hμ : ℵ₀ ≤ μ := le_max_left _ _
    have hA (n : ℕ) : #↥(A S n) ≤ μ := by
      induction n with
      | zero => exact le_max_right _ _
      | succ n ih => exact size _ _ hμ ih
    exact countable_union_bound (A S) hμ hA
  · obtain ⟨n, hn⟩ := finite_stage (hm S) F hF
    exact (add (A S n) F hn).trans (subset_iUnion (A S) (n + 1))

variable [TopologicalSpace Y]

private def Agree (K : Y → Set Y) (M : Set Y) (x p : Y) : Prop :=
  ∀ z ∈ M, x ∈ K z ↔ p ∈ K z

private def Projects (K : Y → Set Y) (M : Set Y) : Prop :=
  ∀ y ∈ M, ∀ x ∈ K y, ∃ p ∈ M, Agree K M x p

-- Add a witness to each finite membership pattern. Compactness then gives
-- a representative realizing every membership test at once.
private theorem projection_rules {K : Y → Set Y} (hk : ∀ y, IsCompact (K y))
    (hc : ∀ y, IsClopen (K y)) {H : Finset Y → Set Y} (hH : ∀ F, (H F).Countable)
    (hclosed : ∀ M, Stable H M → IsClosed M) :
    ∃ G : Finset Y → Set Y, (∀ F, (G F).Countable) ∧
      ∀ M, Stable G M → IsClosed M ∧ Projects K M := by
  classical
  let pattern (F : Finset Y) (x : Y) := {i : F | x ∈ K i}
  choose pick hpick using fun F (p : range (pattern F)) ↦ p.property
  let G (F : Finset Y) := H F ∪ range (pick F)
  refine ⟨G, fun F ↦ (hH F).union (countable_range _), fun M hm ↦ ?_⟩
  have hm' : IsClosed M := hclosed M fun F hF ↦ subset_union_left.trans (hm F hF)
  refine ⟨hm', fun y hy x hx ↦ ?_⟩
  let D (z : M) := {p | x ∈ K z ↔ p ∈ K z}
  have hd (z : M) : IsClosed (D z) := by
    by_cases h : x ∈ K z
    · simpa only [D, h, true_iff, ofPred_mem_eq] using (hc z).isClosed
    · simp only [D, h, false_iff]
      exact (hc z).isOpen.isClosed_compl
  have finite_case (A : Finset M) : ((K y ∩ M) ∩ ⋂ z ∈ A, D z).Nonempty := by
    let F := insert y (A.image Subtype.val)
    have hf : (F : Set Y) ⊆ M := by
      intro z hz
      rcases Finset.mem_insert.mp hz with rfl | h
      · exact hy
      · obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp h
        exact i.property
    let c : range (pattern F) := ⟨pattern F x, mem_range_self x⟩
    let p := pick F c
    have h (z : Y) (hz : z ∈ F) : x ∈ K z ↔ p ∈ K z :=
      Iff.of_eq (congrArg (fun B : Set F ↦ (⟨z, hz⟩ : F) ∈ B) (hpick F c).symm)
    refine ⟨p, ⟨(h y (Finset.mem_insert_self ..)).mp hx, hm F hf (Or.inr (mem_range_self c))⟩,
      mem_iInter₂.mpr fun z hz ↦ h z ?_⟩
    exact Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨z, hz, rfl⟩)
  obtain ⟨p, ⟨_, hp⟩, h⟩ := ((hk y).inter_right hm').inter_iInter_nonempty D hd finite_case
  exact ⟨p, hp, fun z hz ↦ mem_iInter.mp h ⟨z, hz⟩⟩

variable [LinearOrder R] {r : Y → R} {K : Y → Set Y}

-- Shrink around y so that a projection agreeing on the clopens from M
-- cannot belong to a prescribed earlier closed set.
private theorem shrink_away (hk : ∀ y, IsCompact (K y)) (hc : ∀ y, IsClopen (K y))
    (hy : ∀ y, y ∈ K y) (hr : ∀ y, ∀ x ∈ K y, x ≠ y → r x < r y)
    {M A : Set Y} (ha : IsClosed A) (hm : A ⊆ M) {y : Y} (hyM : y ∈ M) (hya : y ∉ A) :
    ∃ V, IsClopen V ∧ y ∈ V ∧ V ⊆ K y ∧
      ∀ x ∈ V, ∀ p ∈ M, Agree K M x p → p ∉ A := by
  let s := K y ∩ A
  obtain ⟨F, hF⟩ := ((hk y).inter_right ha).elim_finite_subcover
    (fun z : s ↦ K z) (fun z ↦ (hc z).isOpen)
    (fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, hy z⟩)
  refine ⟨K y \ ⋃ z ∈ F, K z.val, (hc y).diff (isClopen_biUnion_finset fun z _ ↦ hc z),
    ⟨hy y, fun h ↦ ?_⟩, sdiff_subset, fun x hx p _ h hp ↦ ?_⟩
  · obtain ⟨z, _, hz⟩ := mem_iUnion₂.mp h
    have ne : z.val ≠ y := fun he ↦ hya (he ▸ z.property.2)
    exact (hr y z z.property.1 ne).asymm (hr z y hz ne.symm)
  · obtain ⟨z, hz, hzp⟩ := mem_iUnion₂.mp (hF ⟨(h y hyM).mp hx.1, hp⟩)
    exact hx.2 (mem_iUnion₂.mpr ⟨z, hz, (h z (hm z.property.2)).mpr hzp⟩)

private def Refines (K : Y → Set Y) (S : Set Y) : Prop :=
  ∃ U : Y → Set Y, (∀ y ∈ S, IsClopen (U y) ∧ y ∈ U y ∧ U y ⊆ K y) ∧
    ∀ x, {y ∈ S | x ∈ U y}.Finite

private theorem countable_case [T1Space Y]
    (hk : ∀ y, IsCompact (K y)) (hc : ∀ y, IsClopen (K y))
    (hy : ∀ y, y ∈ K y) (hr : ∀ y, ∀ x ∈ K y, x ≠ y → r x < r y)
    {S M : Set Y} (hs : S ⊆ M) (hm : M.Countable) (hp : Projects K M) :
    Refines K S := by
  classical
  obtain ⟨e, he⟩ := countable_iff_exists_injOn.mp hm
  let A (y : Y) := {z ∈ M | e z < e y}
  have ha (y) : (A y).Finite :=
    (finite_Iio (e y)).of_injOn (f := e) (fun z hz ↦ hz.2) (he.mono fun z hz ↦ hz.1)
  choose! U hu hu' hsub hmiss using fun y (h : y ∈ S) ↦
    shrink_away hk hc hy hr (ha y).isClosed (fun z hz ↦ hz.1) (hs h)
      (fun h ↦ lt_irrefl _ h.2)
  refine ⟨U, fun y h ↦ ⟨hu y h, hu' y h, hsub y h⟩, fun x ↦ ?_⟩
  by_cases h : ∃ y ∈ S, x ∈ U y
  · obtain ⟨y, hys, hxy⟩ := h
    obtain ⟨p, hpm, hag⟩ := hp y (hs hys) x (hsub y hys hxy)
    refine (finite_Iic (e p)).of_injOn (f := e) (fun z hz ↦ ?_)
      (he.mono fun z hz ↦ hs hz.1)
    exact le_of_not_gt fun h ↦ hmiss z hz.1 x hz.2 p hpm hag ⟨hpm, h⟩
  · exact finite_empty.subset fun y h' ↦ (h ⟨y, h'⟩).elim

private def earlier [LinearOrder I] (M : I → Set Y) (i : I) : Set Y :=
  ⋃ j : Iio i, M j.val

private theorem combine [WellFoundedLT R] [LinearOrder I] [WellFoundedLT I] [Nonempty I]
    (hk : ∀ y, IsCompact (K y)) (hc : ∀ y, IsClopen (K y))
    (hy : ∀ y, y ∈ K y) (hr : ∀ y, ∀ x ∈ K y, x ≠ y → r x < r y)
    {S : Set Y} (M : I → Set Y) (hm : Monotone M) (hs : S ⊆ ⋃ i, M i)
    (hcl : ∀ i, IsClosed (earlier M i)) (hp : ∀ i, Projects K (M i))
    (href : ∀ i, Refines K (M i)) : Refines K S := by
  classical
  have ex (y : Y) (h : y ∈ S) : ∃ i, y ∈ M i ∧ y ∉ earlier M i := by
    let J := {i | y ∈ M i}
    have hJ : J.Nonempty := mem_iUnion.mp (hs h)
    refine ⟨wellFounded_lt.min J hJ, wellFounded_lt.min_mem J hJ, fun ht ↦ ?_⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp ht
    exact wellFounded_lt.not_lt_min J hj j.property
  choose! i hi hi' using ex
  choose W hw hfin using href
  choose! V hv hv' hsub hmiss using fun y (h : y ∈ S) ↦
    shrink_away hk hc hy hr (hcl (i y))
      (iUnion_subset fun j : Iio (i y) ↦ hm j.property.le) (hi y h) (hi' y h)
  let U (y : Y) := V y ∩ W (i y) y
  refine ⟨U, fun y h ↦ ⟨(hv y h).inter (hw (i y) y (hi y h)).1,
    ⟨hv' y h, (hw (i y) y (hi y h)).2.1⟩, inter_subset_left.trans (hsub y h)⟩,
    fun x ↦ ?_⟩
  let J := i '' {y ∈ S | x ∈ U y}
  have proj (j : J) : ∃ p ∈ M j, p ∉ earlier M j ∧ Agree K (M j) x p := by
    obtain ⟨y, ⟨hys, hxy⟩, he⟩ := j.property
    rw [← he]
    obtain ⟨p, hpm, hag⟩ := hp (i y) y (hi y hys) x (hsub y hys hxy.1)
    exact ⟨p, hpm, hmiss y hys x hxy.1 p hpm hag, hag⟩
  choose p hpm hpo hag using proj
  have ant : StrictAnti (fun j : J ↦ r (p j)) := by
    intro j k hjk
    have hl : j.val < k.val := hjk
    have hpk : p j ∈ M k := hm hl.le (hpm j)
    have hit : x ∈ K (p j) := (hag j _ (hpm j)).mpr (hy _)
    refine hr (p j) (p k) ((hag k _ hpk).mp hit) (fun he ↦ hpo k ?_)
    exact mem_iUnion.mpr ⟨⟨j, hl⟩, he.symm ▸ hpm j⟩
  have : WellFoundedGT J := ant.wellFoundedGT
  have hj : J.Finite := Finite.of_wellFoundedLT_of_wellFoundedGT J
  refine (hj.biUnion fun j _ ↦ hfin j x).subset fun y h ↦ ?_
  exact mem_iUnion₂.mpr ⟨i y, mem_image_of_mem i h, hi y h.1, h.2.2⟩

private theorem refine_all [T1Space Y] [WellFoundedLT R]
    (hk : ∀ y, IsCompact (K y)) (hc : ∀ y, IsClopen (K y))
    (hy : ∀ y, y ∈ K y) (hr : ∀ y, ∀ x ∈ K y, x ≠ y → r x < r y)
    {H : Finset Y → Set Y} (hH : ∀ F, (H F).Countable)
    (hclosed : ∀ M, Stable H M → IsClosed M) : ∀ S, Refines K S := by
  classical
  obtain ⟨G, hg, hp⟩ := projection_rules hk hc hH hclosed
  obtain ⟨L, hmono, hinc, hsize, hl⟩ := small_hulls G hg
  intro S
  induction S using WellFounded.induction (InvImage.wf (fun A : Set Y ↦ #A) wellFounded_lt) with
  | h S ih =>
    by_cases hs : #S ≤ ℵ₀
    · have hL := (hsize S).trans (max_le le_rfl hs)
      exact countable_case hk hc hy hr (hinc S)
        (le_aleph0_iff_set_countable.mp hL) (hp _ (hl S)).2
    have hlarge : ℵ₀ < #S := lt_of_not_ge hs
    obtain ⟨_, _, hS⟩ := exists_ord_eq_type_lt S
    have : Infinite S := aleph0_le_mk_iff.mp hlarge.le
    let M (i : S) := L (Subtype.val '' Iic i)
    have hm : Monotone M := fun i j h ↦ hmono (image_mono (Iic_subset_Iic.mpr h))
    refine combine hk hc hy hr M hm (fun y hyS ↦ mem_iUnion.mpr
      ⟨⟨y, hyS⟩, hinc _ ⟨⟨y, hyS⟩, le_rfl, rfl⟩⟩) (fun i ↦ ?_)
      (fun i ↦ (hp _ (hl _)).2) (fun i ↦ ih (M i) ?_)
    · cases isEmpty_or_nonempty (Iio i) with
      | inl hn =>
        rw [earlier, iUnion_of_empty]
        exact isClosed_empty
      | inr hn =>
        exact (hp _ (stable_iUnion (A := fun j : Iio i ↦ M j.val)
          (fun _ _ h ↦ hm h) (fun j ↦ hl _))).1
    · exact (hsize _).trans_lt (max_lt hlarge
        (mk_image_le.trans_lt (mk_Iic_lt i hS hlarge.le)))

end RankRefinement

open RankRefinement

/-- In a space with countably many closure rules per finite set, compact open
neighborhoods isolating points among those of at least the same rank admit
a point-finite shrinking by compact open neighborhoods. -/
theorem pointFinite_clopen_of_closure_rules {Y R : Type*} [TopologicalSpace Y] [T1Space Y]
    [LinearOrder R] [WellFoundedLT R] (r : Y → R) (K : Y → Set Y)
    (hk : ∀ y, IsCompact (K y)) (hc : ∀ y, IsClopen (K y)) (hy : ∀ y, y ∈ K y)
    (hr : ∀ y, ∀ x ∈ K y, x ≠ y → r x < r y)
    {H : Finset Y → Set Y} (hH : ∀ F, (H F).Countable)
    (hclosed : ∀ M : Set Y, (∀ F : Finset Y, (F : Set Y) ⊆ M → H F ⊆ M) → IsClosed M) :
    ∃ U : Y → Set Y, (∀ y, IsCompact (U y) ∧ IsClopen (U y) ∧ y ∈ U y ∧ U y ⊆ K y) ∧
      ∀ x, {y | x ∈ U y}.Finite := by
  obtain ⟨U, hu, hfin⟩ := refine_all hk hc hy hr hH hclosed univ
  refine ⟨U, fun y ↦ ?_, fun x ↦ (hfin x).subset fun y h ↦ ⟨mem_univ _, h⟩⟩
  obtain ⟨h, h', h''⟩ := hu y (mem_univ _)
  exact ⟨(hk y).of_isClosed_subset h.isClosed h'', h, h', h''⟩

end TopologyByExample.Subspaces
