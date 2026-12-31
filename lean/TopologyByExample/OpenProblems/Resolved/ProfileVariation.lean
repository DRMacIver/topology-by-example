/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle047
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic

/-!
# Continuous variation on point-finite families in completely normal compacta

Suppose uncountably many continua in a point-finite open family cross a common
interval under a continuous real function. Some member must meet the set of
condensation points of the family of continua, by complete normality applied
at one level of the function. Boundary bumping then gives another uncountable
family localised inside that member. Nested compactness contradicts point-finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ProfileVariation

variable {X I : Type} [TopologicalSpace X]

/-- A component in a closed cut of a continuum meets the opposite closed side. -/
public theorem bump {D S : Set X} [T2Space X] (hk : IsCompact D) (hc : IsPreconnected D)
    (hs : IsClosed S) (he : ¬ D ⊆ S) {x : X} (hx : x ∈ D ∩ S) :
    ∃ z ∈ connectedComponentIn (D ∩ S) x, z ∈ closure Sᶜ := by
  obtain ⟨z, hz, hn⟩ := not_subset.mp he
  have hcomp : IsCompact (D \ Sᶜ) := by rw [sdiff_compl]; exact hk.inter_right hs
  obtain ⟨y, hy, hy'⟩ :=
    MillerTheory.connectedComponentIn_diff_inter_closure_nonempty_of_compact_diff
      (U := Sᶜ) (x := x) hc hcomp ⟨z, hz, hn⟩ (by rwa [sdiff_compl])
  rw [sdiff_compl] at hy
  exact ⟨y, hy, hy'⟩

private def large (C : I → Set X) (V : Set X) : Set I := {i | (V ∩ C i).Nonempty}

private def heavy (C : I → Set X) : Set X :=
  {x | ∀ W : Set X, IsOpen W → x ∈ W → ¬ (large C W).Countable}

private theorem heavy_compl {C : I → Set X} {x : X} (hx : x ∉ heavy C) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (large C W).Countable := by
  by_contra! h
  exact hx h

private theorem heavy_closed (C : I → Set X) : IsClosed (heavy C) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨W, ho, hw, hc⟩ := heavy_compl hx
  exact ⟨W, fun _ hy h ↦ h W ho hy hc, ho, hw⟩

private theorem few_of_disjoint {C : I → Set X} {K : Set X} (hk : IsCompact K)
    (hd : Disjoint K (heavy C)) : (large C K).Countable := by
  choose W ho hw hc using fun x : K ↦
    heavy_compl (hd.notMem_of_mem_left x.property)
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover W ho fun x hx ↦
    mem_iUnion.mpr ⟨⟨x, hx⟩, hw ⟨x, hx⟩⟩
  refine (t.finite_toSet.countable.biUnion (fun x _ ↦ hc x)).mono ?_
  rintro i ⟨y, hy, hz⟩
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp (ht hy)
  exact mem_iUnion₂.mpr ⟨x, hx, y, hyx, hz⟩

private theorem move_level {C W : Set X} (hk : IsCompact C)
    (hw : IsOpen W) {f : X → ℝ} (hf : Continuous f)
    {a b : ℝ} (hab : a < b) (h : Icc a b ⊆ f '' C) (ha : ∀ x ∈ C, f x = a → x ∈ W) :
    ∃ q : ℚ, a < q ∧ ∃ x ∈ C, x ∈ W ∧ f x = q := by
  have hmiss : a ∉ f '' (C \ W) := by
    rintro ⟨x, ⟨hx, hxw⟩, he⟩
    exact hxw (ha x hx he)
  have ho := ((hk.diff hw).image hf).isClosed.isOpen_compl
  obtain ⟨r, har, hr⟩ := exists_Ico_subset_of_mem_nhds
    ((ho.inter (isOpen_Iio' b)).mem_nhds
      (show a ∈ (f '' (C \ W))ᶜ ∩ Iio b from ⟨hmiss, hab⟩)) ⟨b, hab⟩
  obtain ⟨q, hq, hqr⟩ := exists_rat_btwn har
  have hm := hr (show (q : ℝ) ∈ Ico a r from ⟨hq.le, hqr⟩)
  obtain ⟨x, hx, he⟩ := h (show (q : ℝ) ∈ Icc a b from ⟨hq.le, le_of_lt hm.2⟩)
  exact ⟨q, hq, x, hx, by_contra fun hn ↦ hm.1 ⟨x, ⟨hx, hn⟩, he⟩, he⟩

variable [T2Space X] [CompactSpace X] [CompletelyNormalSpace X]

omit [T2Space X] in
private theorem hit_heavy [Uncountable I] (C : I → Set X) (hk : ∀ i, IsCompact (C i))
    {f : X → ℝ} (hf : Continuous f)
    {a b : ℝ} (hab : a < b) (hs : ∀ i, Icc a b ⊆ f '' C i) :
    ∃ i, (C i ∩ heavy C).Nonempty := by
  by_contra hn
  let A := (⋃ i, C i) ∩ f ⁻¹' {a}
  let B := heavy C \ f ⁻¹' {a}
  have h1 : Disjoint (closure A) B := by
    have hsub : closure A ⊆ f ⁻¹' {a} :=
      closure_minimal inter_subset_right (isClosed_singleton.preimage hf)
    exact disjoint_left.mpr fun _ hx hy ↦ hy.2 (hsub hx)
  have h2 : Disjoint A (closure B) := by
    have hsub : closure B ⊆ heavy C := closure_minimal sdiff_subset (heavy_closed C)
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx.1
    exact hn ⟨i, x, hi, hsub hy⟩
  obtain ⟨W, V, hW, hV, ha, hb, hd⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal h1 h2)
  let K (q : ℚ) := closure W ∩ f ⁻¹' {(q : ℝ)}
  have few (q : ℚ) (hq : a < q) : (large C (K q)).Countable := by
    apply few_of_disjoint (isClosed_closure.inter (isClosed_singleton.preimage hf)).isCompact
    exact disjoint_left.mpr fun _ hx hy ↦
      (hd.closure_left hV).notMem_of_mem_left hx.1 (hb ⟨hy, fun he ↦
        hq.ne ((show f _ = a from he).symm.trans hx.2)⟩)
  have hall : (univ : Set I).Countable := by
    refine ((countable_univ : (univ : Set ℚ).Countable).mono
      (subset_univ {q : ℚ | a < q}) |>.biUnion few).mono ?_
    intro i _
    obtain ⟨q, hq, x, hx, hxw, he⟩ :=
      move_level (hk i) hW hf hab (hs i) fun x hx hx' ↦
        ha ⟨mem_iUnion.mpr ⟨i, hx⟩, hx'⟩
    exact mem_iUnion₂.mpr ⟨q, hq, x, ⟨subset_closure hxw, he⟩, hx⟩
  exact not_countable_univ hall

private def spans (f : X → ℝ) (a b : ℝ) (W : Set X) : Prop :=
  ∃ C ⊆ W, IsCompact C ∧ IsPreconnected C ∧ Icc a b ⊆ f '' C

private def Rich (U : I → Set X) (K : Set X) : Prop :=
  ∃ (f : X → ℝ) (a b : ℝ), Continuous f ∧ a < b ∧
    ¬ {i | spans f a b (K ∩ U i)}.Countable

private theorem rich_step {U : I → Set X} (ho : ∀ i, IsOpen (U i)) {K : Set X}
    (hk : IsClosed K) (hr : Rich U K) {F : Set I} (hF : F.Finite) :
    ∃ i ∉ F, ∃ L ⊆ K ∩ U i, IsClosed L ∧ Rich U L := by
  classical
  obtain ⟨f, a, b, hf, hab, hn⟩ := hr
  let S := {i | spans f a b (K ∩ U i)} \ F
  have : Uncountable S := by
    rw [← not_countable_iff]
    intro h
    exact hn ((countable_coe_iff.mp h).union hF.countable |>.mono (subset_sdiff_union _ _))
  choose C hC hc hp hs using fun i : S ↦ i.property.1
  obtain ⟨i, x, hx, hx'⟩ := hit_heavy C hc hf hab hs
  obtain ⟨t, ht, hne⟩ : ∃ t ∈ Icc a b, f x ≠ t := by
    by_cases he : f x = a
    · exact ⟨b, right_mem_Icc.mpr hab.le, he.symm ▸ hab.ne⟩
    exact ⟨a, left_mem_Icc.mpr hab.le, he⟩
  let W := U i.val ∩ (f ⁻¹' {t})ᶜ
  have hw : IsOpen W := (ho _).inter (isClosed_singleton.preimage hf).isOpen_compl
  obtain ⟨g, hg, hgx, -⟩ := exists_continuous_zero_one_of_isClosed
    hw.isClosed_compl (isClosed_singleton (x := x))
    (disjoint_singleton_right.mpr (not_not.mpr ⟨(hC i hx).2, hne⟩))
  let D := {y | 1 / 4 ≤ g y}
  have hd : IsClosed D := isClosed_le continuous_const g.continuous
  have hsub : D ⊆ W := by
    intro y hy
    change 1 / 4 ≤ g y at hy
    by_contra h
    rw [show g y = 0 from hg h] at hy
    norm_num at hy
  refine ⟨i, i.property.2, K ∩ D, inter_subset_inter_right _ (hsub.trans inter_subset_left),
    hk.inter hd, g, 1 / 4, 1 / 2, g.continuous, by norm_num, ?_⟩
  intro hcnt
  apply hx' {y | 1 / 2 < g y} (isOpen_lt continuous_const g.continuous)
    (by change 1 / 2 < g x; rw [show g x = 1 from hgx rfl]; norm_num)
  refine (hcnt.preimage Subtype.val_injective).mono ?_
  rintro j ⟨y, hy, hyj⟩
  change 1 / 2 < g y at hy
  have hyD : y ∈ C j ∩ D := ⟨hyj, show 1 / 4 ≤ g y by linarith⟩
  have hout : ¬ C j ⊆ D := by
    intro h
    obtain ⟨z, hz, he⟩ := hs j ht
    exact (hsub (h hz)).2 he
  obtain ⟨z, hz, hb⟩ := bump (hc j) (hp j) hd hout hyD
  have hz' : g z ≤ 1 / 4 := by
    refine closure_minimal (s := Dᶜ) (t := {x | g x ≤ 1 / 4}) ?_
      (isClosed_le g.continuous continuous_const) hb
    exact fun x h ↦ le_of_not_ge (show ¬ 1 / 4 ≤ g x from h)
  refine ⟨connectedComponentIn (C j ∩ D) y, ?_,
    (isClosed_connectedComponentIn_of_isClosed ((hc j).isClosed.inter hd) _).isCompact,
    isPreconnected_connectedComponentIn, ?_⟩
  · intro u hu
    obtain ⟨hcj, hd'⟩ := connectedComponentIn_subset _ _ hu
    exact ⟨⟨(hC j hcj).1, hd'⟩, (hC j hcj).2⟩
  exact (Icc_subset_Icc hz' hy.le).trans (isPreconnected_connectedComponentIn.intermediate_value
    hz (mem_connectedComponentIn hyD) g.continuous.continuousOn)

private structure Step (U : I → Set X) where
  K : Set X
  F : Set I
  closed : IsClosed K
  rich : Rich U K
  fin : F.Finite
  sub : ∀ i ∈ F, K ⊆ U i

private theorem not_rich {U : I → Set X} (ho : ∀ i, IsOpen (U i))
    (hp : ∀ x, {i | x ∈ U i}.Finite) : ¬ Rich U univ := by
  classical
  intro hr
  have grow (s : Step U) : ∃ t : Step U, t.K ⊆ s.K ∧ s.F ⊂ t.F := by
    obtain ⟨i, hi, L, hl, hc, hh⟩ := rich_step ho s.closed s.rich s.fin
    have hs : ∀ j ∈ insert i s.F, L ⊆ U j := by
      rintro j (rfl | hj)
      · exact hl.trans inter_subset_right
      exact (hl.trans inter_subset_left).trans (s.sub j hj)
    exact ⟨⟨L, insert i s.F, hc, hh, s.fin.insert _, hs⟩,
      hl.trans inter_subset_left, ssubset_insert hi⟩
  choose next hn using grow
  let seq : ℕ → Step U :=
    Nat.rec ⟨univ, ∅, isClosed_univ, hr, finite_empty, by simp⟩ (fun _ s ↦ next s)
  have hne (n : ℕ) : (seq n).K.Nonempty := by
    obtain ⟨f, a, b, -, hab, hcnt⟩ := (seq n).rich
    obtain ⟨j, C, hc, -, -, h⟩ := Set.Infinite.nonempty (mt Set.Finite.countable hcnt)
    obtain ⟨x, hx, -⟩ := h (left_mem_Icc.mpr hab.le)
    exact ⟨x, (hc hx).1⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ (seq n).K) (fun n ↦ (hn (seq n)).1) hne (seq 0).closed.isCompact
    (fun n ↦ (seq n).closed)
  have hmono : StrictMono (fun n ↦ (seq n).F) :=
    strictMono_nat_of_lt_succ fun n ↦ (hn (seq n)).2
  exact (infinite_of_injective_forall_mem hmono.injective fun n ↦
    show (seq n).F ∈ 𝒫 {i | x ∈ U i} from fun i hi ↦
      (seq n).sub i hi (mem_iInter.mp hx n)) (hp x).powerset

private def Varies (f : X → ℝ) (W : Set X) : Prop :=
  ∃ C ⊆ W, IsCompact C ∧ IsPreconnected C ∧ ∃ x ∈ C, ∃ y ∈ C, f x ≠ f y

private theorem countable_varies {U : I → Set X} (ho : ∀ i, IsOpen (U i))
    (hp : ∀ x, {i | x ∈ U i}.Finite) {f : X → ℝ} (hf : Continuous f) :
    {i | Varies f (U i)}.Countable := by
  let S (p : ℚ × ℚ) := {i | (p.1 : ℝ) < p.2 ∧ spans f p.1 p.2 (univ ∩ U i)}
  have hS (p : ℚ × ℚ) : (S p).Countable := by
    by_cases h : (p.1 : ℝ) < p.2
    · exact (show {i | spans f p.1 p.2 (univ ∩ U i)}.Countable from
        by_contra fun hn ↦ not_rich ho hp ⟨f, _, _, hf, h, hn⟩).mono fun _ hs ↦ hs.2
    exact countable_empty.mono fun i hi ↦ (h hi.1).elim
  refine (countable_iUnion hS).mono ?_
  rintro i ⟨C, hs, hk, hc, x, hx, y, hy, hne⟩
  obtain ⟨u, hu, v, hv, hlt⟩ : ∃ u ∈ C, ∃ v ∈ C, f u < f v :=
    (lt_or_gt_of_ne hne).elim (fun h ↦ ⟨x, hx, y, hy, h⟩) (fun h ↦ ⟨y, hy, x, hx, h⟩)
  obtain ⟨a, ha, ha'⟩ := exists_rat_btwn hlt
  obtain ⟨b, hb, hb'⟩ := exists_rat_btwn ha'
  exact mem_iUnion.mpr ⟨(a, b), hb, C, subset_inter (subset_univ _) hs, hk, hc,
    (Icc_subset_Icc ha.le hb'.le).trans (hc.intermediate_value hu hv hf.continuousOn)⟩


/-- For a point-finite open family, countably many indices suffice to see every
compact connected set on which a continuous function varies. -/
public theorem detect {U : I → Set X} (ho : ∀ i, IsOpen (U i))
    (hp : ∀ x, {i | x ∈ U i}.Finite) {f : X → ℝ} (hf : Continuous f) :
    ∃ N : Set I, N.Countable ∧ ∀ C : Set X, IsCompact C → IsPreconnected C →
      (∃ x ∈ C, ∃ y ∈ C, f x ≠ f y) → ∃ x ∈ C, ∀ i, x ∈ U i → i ∈ N := by
  classical
  let W (s : Set I) := ⋃ i ∈ s, U i
  let P (s : Set I) := s.Finite ∧ Varies f (W s)
  obtain ⟨A, hA⟩ := zorn_subset {A : Set (Set I) | (∀ s ∈ A, P s) ∧ A.PairwiseDisjoint id}
    fun c hc h ↦ ⟨⋃₀ c, ⟨fun s ⟨t, ht, hs⟩ ↦ (hc ht).1 s hs,
      (pairwiseDisjoint_sUnion h.directedOn).mpr fun t ht ↦ (hc ht).2⟩,
      fun _ ht ↦ subset_sUnion_of_mem ht⟩
  have hfin (x : X) : {s : A | x ∈ W s}.Finite := by
    let D := {s : A | x ∈ W s}
    choose i hi hx using fun s : D ↦ mem_iUnion₂.mp s.property
    have hin : Injective i := by
      intro s t he
      by_contra h
      have hne : s.val.val ≠ t.val.val := fun h' ↦ h (Subtype.ext (Subtype.ext h'))
      exact (hA.prop.2 s.val.property t.val.property hne).notMem_of_mem_left (hi s)
        (he.symm ▸ hi t)
    have : Finite {i | x ∈ U i} := (hp x).to_subtype
    exact Set.finite_coe_iff.mp (Finite.of_injective (fun s : D ↦
      (⟨i s, hx s⟩ : {i | x ∈ U i})) fun _ _ he ↦ hin (congrArg Subtype.val he))
  have hwo (s : A) : IsOpen (W s) := isOpen_biUnion fun i _ ↦ ho i
  have ha : A.Countable := by
    apply countable_coe_iff.mp
    apply countable_univ_iff.mp
    exact (countable_varies hwo hfin hf).mono fun s _ ↦ (hA.prop.1 _ s.property).2
  refine ⟨⋃₀ A, ha.sUnion (fun s hs ↦ (hA.prop.1 _ hs).1.countable), ?_⟩
  intro C hk hc hxy
  by_contra! hn
  have hcov : C ⊆ W (⋃₀ A)ᶜ := by
    intro x hx
    obtain ⟨i, hi, h⟩ := hn x hx
    exact mem_iUnion₂.mpr ⟨i, h, hi⟩
  obtain ⟨s, hs, ht, hcs⟩ := hk.elim_finite_subcover_image
    (c := U) (fun i _ ↦ ho i) hcov
  have hP : P s := ⟨ht, C, hcs, hk, hc, hxy⟩
  have hmem : s ∈ A := by
    refine hA.le_of_ge ⟨?_, hA.prop.2.insert ?_⟩ (subset_insert s A) (mem_insert s A)
    · rintro t (rfl | h)
      exacts [hP, hA.prop.1 _ h]
    exact fun t h _ ↦ disjoint_left.mpr fun _ hi hj ↦ hs hi (subset_sUnion_of_mem h hj)
  obtain ⟨x, hx, -⟩ := hxy
  obtain ⟨i, hi, -⟩ := mem_iUnion₂.mp (hcs hx)
  exact hs hi (subset_sUnion_of_mem hmem hi)

end TopologyByExample.OpenProblems.Resolved.ProfileVariation
