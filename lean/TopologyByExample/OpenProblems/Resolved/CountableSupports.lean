/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Instances.ZMod
import TopologyByExample.OpenProblems.Resolved.RealcompactPSpaces
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Topology.Algebra.Module.Basic

/-!
# Groups of functions with countable support

Let `X` be a set in which every point has a decreasing sequence of basic sets, such that every
point lies in only countably many basic sets and the basic sets behave like open and closed sets of
a Hausdorff space. The characteristic functions of the basic sets map `X` onto a closed subset of a
group of functions with countable support into the group with two elements. Such a group is
Fréchet–Urysohn, by N. Noble, *The continuity of functions on Cartesian products*, Trans. Amer.
Math. Soc. 149 (1970). If `X` is not countably metacompact, then neither is the group.

A Fréchet–Urysohn `T₁` space is radial.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CountableSupports

private theorem admits_addSubgroup {E : Type} [TopologicalSpace E] [AddCommGroup E]
    [IsTopologicalAddGroup E] (H : AddSubgroup E) : AdmitsTopologicalGroupStructure H :=
  ⟨inferInstanceAs (Group (Multiplicative H)),
    inferInstanceAs (IsTopologicalGroup (Multiplicative H))⟩

private theorem exists_order {S : Type} (φ : S → ℕ) (hinj : Function.Injective φ) :
    ∃ _ : LinearOrder S, WellFoundedLT S ∧ ∀ s t : S, s ≤ t ↔ φ s ≤ φ t := by
  let _ : LinearOrder S := LinearOrder.lift' φ hinj
  have hlt {a b : S} (h : a < b) : φ a < φ b :=
    lt_of_le_of_ne (show φ a ≤ φ b from h.le) fun h' ↦ h.ne (hinj h')
  exact ⟨LinearOrder.lift' φ hinj,
    StrictMono.wellFoundedLT (f := φ) fun _ _ ↦ hlt, fun _ _ ↦ Iff.rfl⟩

/-- A Fréchet–Urysohn `T₁` space is radial. -/
public theorem radialSpace_of_frechetUrysohnSpace {X : Type} [TopologicalSpace X] [T1Space X]
    [FrechetUrysohnSpace X] : RadialSpace X := by
  classical
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxA : x ∈ A
  · obtain ⟨o, hwf, -⟩ := exists_order (fun _ : ({x} : Set X) ↦ 0)
      (Function.injective_of_subsingleton _)
    refine ⟨{x}, ⟨⟨x, rfl⟩⟩, o, hwf, singleton_subset_iff.mpr hxA, ?_⟩
    refine tendsto_const_nhds.congr fun s ↦ ?_
    exact s.property.symm
  obtain ⟨y, hyA, hy⟩ := mem_closure_iff_seq_limit.mp hx
  have hex (s : range y) : ∃ n, y n = s := s.property
  let φ : range y → ℕ := fun s ↦ Nat.find (hex s)
  have hφ (s : range y) : y (φ s) = s := Nat.find_spec (hex s)
  have hinj : Function.Injective φ := fun s t h ↦ Subtype.ext (by rw [← hφ s, ← hφ t, h])
  have hinf : Infinite (range y) := by
    refine infinite_coe_iff.mpr fun hfin ↦ hxA ?_
    have h1 : x ∈ range y := hfin.isClosed.mem_of_tendsto hy (Eventually.of_forall mem_range_self)
    obtain ⟨n, rfl⟩ := h1
    exact hyA n
  obtain ⟨o, hwf, hle⟩ := exists_order φ hinj
  refine ⟨range y, inferInstance, o, hwf, range_subset_iff.mpr hyA, ?_⟩
  refine tendsto_def.mpr fun U hU ↦ ?_
  obtain ⟨M, hM⟩ := eventually_atTop.mp (hy.eventually hU)
  obtain ⟨s, hs⟩ : ∃ s, M ≤ φ s := by
    by_contra! h
    exact not_finite_iff_infinite.mpr hinf
      (Finite.of_injective (fun s ↦ (⟨φ s, h s⟩ : Fin M)) fun a b hab ↦
        hinj (congrArg Fin.val hab))
  refine mem_of_superset (Ici_mem_atTop s) fun t ht ↦ ?_
  change (t : X) ∈ U
  rw [← hφ t]
  exact hM _ (hs.trans ((hle s t).mp ht))

/-- A Fréchet–Urysohn space is countably tight. -/
public theorem countablyTightSpace_of_frechetUrysohnSpace {X : Type} [TopologicalSpace X]
    [FrechetUrysohnSpace X] : CountablyTightSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨y, hyA, hy⟩ := mem_closure_iff_seq_limit.mp hx
  exact ⟨range y, range_subset_iff.mpr hyA, countable_range y,
    mem_closure_of_tendsto hy (Eventually.of_forall mem_range_self)⟩

variable {I : Type}

private theorem exists_finset {H : Set (I → ZMod 2)} {O : Set H} (hO : IsOpen O) {z : H}
    (hz : z ∈ O) : ∃ J : Finset I, ∀ w : H, (∀ i ∈ J, w.val i = z.val i) → w ∈ O := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hO
  obtain ⟨J, u, hu, hJ⟩ := isOpen_pi_iff.mp hV z.val hz
  refine ⟨J, fun w hw ↦ hJ fun i hi ↦ ?_⟩
  rw [hw i hi]
  exact (hu i hi).2

private theorem isOpen_eq_coord (H : Set (I → ZMod 2)) (z : H) (i : I) :
    IsOpen {w : H | w.val i = z.val i} :=
  (isOpen_discrete ({z.val i} : Set (ZMod 2))).preimage
    (f := fun w : H ↦ w.val i) ((continuous_apply i).comp continuous_subtypeVal)

/-- A set of functions with countable support is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace [Nonempty I] (H : Set (I → ZMod 2))
    (hH : ∀ z ∈ H, {i | z i ≠ 0}.Countable) : FrechetUrysohnSpace H := by
  classical
  refine ⟨fun B z hz ↦ ?_⟩
  have hdense (J : Finset I) : ∃ b ∈ B, ∀ i ∈ J, b.val i = z.val i := by
    have h1 : IsOpen (⋂ i ∈ J, {w : H | w.val i = z.val i}) :=
      isOpen_biInter_finset fun i _ ↦ isOpen_eq_coord H z i
    obtain ⟨b, hb, hbB⟩ := mem_closure_iff.mp hz _ h1 (mem_iInter₂.mpr fun _ _ ↦ rfl)
    exact ⟨b, hbB, mem_iInter₂.mp hb⟩
  choose e he using fun w : H ↦ countable_iff_exists_subset_range.mp (hH w.val w.property)
  obtain ⟨f, hfP, hfr⟩ := exists_seq_of_forall_finset_exists
    (fun p : ℕ × H ↦ p.2 ∈ B ∧ ∀ t < p.1, p.2.val (e z t) = z.val (e z t))
    (fun p q ↦ p.1 < q.1 ∧ ∀ t < q.1, q.2.val (e p.2 t) = z.val (e p.2 t)) fun s _ ↦ by
      let j := s.sup Prod.fst + 1
      obtain ⟨b, hbB, hb⟩ := hdense ((Finset.range j).image (e z) ∪
        s.biUnion fun p ↦ (Finset.range j).image (e p.2))
      refine ⟨(j, b), ⟨hbB, fun t ht ↦ hb _ (Finset.mem_union_left _
        (Finset.mem_image_of_mem _ (Finset.mem_range.mpr ht)))⟩, fun p hp ↦
        ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp), fun t ht ↦
          hb _ (Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨p, hp,
            Finset.mem_image_of_mem _ (Finset.mem_range.mpr ht)⟩))⟩⟩
  have hmono : StrictMono fun n ↦ (f n).1 := fun m n h ↦ (hfr m n h).1
  refine ⟨fun n ↦ (f n).2, fun n ↦ (hfP n).1, tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr
    fun i ↦ ?_)⟩
  refine tendsto_const_nhds.congr' ?_
  by_cases h1 : i ∈ range (e z)
  · obtain ⟨t, rfl⟩ := h1
    filter_upwards [eventually_gt_atTop t] with n hn
    exact ((hfP n).2 t (hn.trans_le (hmono.id_le n))).symm
  by_cases h2 : ∃ m, i ∈ range (e (f m).2)
  · obtain ⟨m, t, rfl⟩ := h2
    filter_upwards [eventually_gt_atTop t, eventually_gt_atTop m] with n hn hm
    exact ((hfr m n hm).2 t (hn.trans_le (hmono.id_le n))).symm
  · refine Eventually.of_forall fun n ↦ ?_
    have h3 : z.val i = 0 := by
      by_contra h
      exact h1 (he z h)
    have h4 : (f n).2.val i = 0 := by
      by_contra h
      exact h2 ⟨n, he _ h⟩
    exact h3.trans h4.symm

/-! ### The group of a system of basic sets -/

variable {X : Type} (N : ℕ → X → Set X)

open Classical in
/-- The characteristic functions of the basic sets, and of the whole set. -/
private def char (x : X) : Option (ℕ × X) → ZMod 2
  | none => 1
  | some i => if x ∈ N i.1 i.2 then 1 else 0

variable {N}

private theorem char_of_mem {x a : X} {k : ℕ} (h : x ∈ N k a) : char N x (some (k, a)) = 1 :=
  ite_eq_left h

private theorem char_of_notMem {x a : X} {k : ℕ} (h : x ∉ N k a) : char N x (some (k, a)) = 0 :=
  ite_eq_right h

variable (N) in
/-- The group generated by the characteristic functions. -/
private def group : AddSubgroup (Option (ℕ × X) → ZMod 2) :=
  (LinearMap.range (Finsupp.linearCombination (ZMod 2) (char N))).toAddSubgroup

private theorem char_mem (x : X) : char N x ∈ group N :=
  ⟨Finsupp.single x 1, by simp⟩

private theorem countable_support (hcount : ∀ y, {i : ℕ × X | y ∈ N i.1 i.2}.Countable)
    {z : Option (ℕ × X) → ZMod 2} (hz : z ∈ group N) : {i | z i ≠ 0}.Countable := by
  obtain ⟨l, rfl⟩ := hz
  have h1 (x : X) : {i | char N x i ≠ 0}.Countable := by
    refine (((hcount x).image some).insert none).mono fun i hi ↦ ?_
    rcases i with _ | ⟨k, a⟩
    · exact mem_insert _ _
    · refine mem_insert_of_mem _ ⟨(k, a), ?_, rfl⟩
      by_contra h
      exact hi (char_of_notMem h)
  refine (l.support.countable_toSet.biUnion fun x _ ↦ h1 x).mono fun i hi ↦ ?_
  by_contra h
  refine hi ?_
  rw [Finsupp.linearCombination_apply, Finsupp.sum, Finset.sum_apply]
  refine Finset.sum_eq_zero fun x hx ↦ ?_
  by_contra h'
  refine h (mem_iUnion₂.mpr ⟨x, hx, fun h0 ↦ h' ?_⟩)
  rw [Pi.smul_apply, h0, smul_zero]

private theorem isClosed_image (hself : ∀ k x, x ∈ N k x) (hanti : ∀ x, Antitone fun k ↦ N k x)
    (hdis : ∀ x y, x ≠ y → ∃ k, Disjoint (N k x) (N k y)) {F : Set X}
    (hF : ∀ x ∉ F, ∃ k, Disjoint (N k x) F) :
    IsClosed ((fun x ↦ (⟨char N x, char_mem x⟩ : group N)) '' F) := by
  classical
  suffices h : ∀ z : group N, z ∉ (fun x ↦ (⟨char N x, char_mem x⟩ : group N)) '' F →
      ∃ i j, ∀ x ∈ F, ¬ (char N x i = z.val i ∧ char N x j = z.val j) by
    refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_)
    obtain ⟨i, j, hij⟩ := h z hz
    refine mem_of_superset (((isOpen_eq_coord (group N : Set _) z i).inter
      (isOpen_eq_coord (group N : Set _) z j)).mem_nhds ⟨rfl, rfl⟩) ?_
    rintro _ hw ⟨x, hx, rfl⟩
    exact hij x hx hw
  rintro ⟨z, l, rfl⟩ hz
  have hval (i) : Finsupp.linearCombination (ZMod 2) (char N) l i =
      ∑ x ∈ l.support, l x * char N x i := by
    rw [Finsupp.linearCombination_apply, Finsupp.sum, Finset.sum_apply]
    rfl
  have hone {x : X} (hx : x ∈ l.support) : l x = 1 := by
    have h1 := Finsupp.mem_support_iff.mp hx
    revert h1
    generalize l x = c
    revert c
    decide
  -- a coordinate that singles out one point of the support
  have hsep {x : X} (hx : x ∈ l.support) :
      ∀ᶠ k in atTop, Finsupp.linearCombination (ZMod 2) (char N) l (some (k, x)) = 1 := by
    have h1 : ∀ᶠ k in atTop, ∀ y ∈ l.support, y ≠ x → Disjoint (N k x) (N k y) := by
      refine (Filter.eventually_all_finset _).mpr fun y _ ↦ ?_
      by_cases hyx : y = x
      · exact Eventually.of_forall fun _ h ↦ absurd hyx h
      · obtain ⟨k, hk⟩ := hdis x y (Ne.symm hyx)
        filter_upwards [eventually_ge_atTop k] with j hj _
        exact hk.mono (hanti x hj) (hanti y hj)
    filter_upwards [h1] with k hk
    rw [hval, Finset.sum_eq_single x, hone hx, char_of_mem (hself k x), one_mul]
    · intro y hy hyx
      rw [char_of_notMem fun h ↦ disjoint_left.mp (hk y hy hyx) h (hself k y), mul_zero]
    · exact fun h ↦ absurd hx h
  rcases l.support.eq_empty_or_nonempty with h0 | ⟨x, hx⟩
  · refine ⟨none, none, fun y _ h ↦ ?_⟩
    have h1 := h.1
    change (1 : ZMod 2) = Finsupp.linearCombination (ZMod 2) (char N) l none at h1
    rw [hval, h0, Finset.sum_empty] at h1
    exact one_ne_zero h1
  by_cases h2 : ∃ y ∈ l.support, y ≠ x
  · obtain ⟨y, hy, hyx⟩ := h2
    obtain ⟨k0, hk0⟩ := hdis x y (Ne.symm hyx)
    obtain ⟨k, hk, hk1, hk2⟩ := ((eventually_ge_atTop k0).and ((hsep hx).and (hsep hy))).exists
    refine ⟨some (k, x), some (k, y), fun w _ h ↦ ?_⟩
    have h3 : char N w (some (k, x)) = 1 := h.1.trans hk1
    have h4 : char N w (some (k, y)) = 1 := h.2.trans hk2
    have h5 : w ∈ N k x := by
      by_contra h'
      exact zero_ne_one ((char_of_notMem h').symm.trans h3)
    have h6 : w ∈ N k y := by
      by_contra h'
      exact zero_ne_one ((char_of_notMem h').symm.trans h4)
    exact disjoint_left.mp hk0 (hanti x hk h5) (hanti y hk h6)
  · push Not at h2
    have h3 : l.support = {x} := Finset.eq_singleton_iff_unique_mem.mpr ⟨hx, h2⟩
    have h4 : Finsupp.linearCombination (ZMod 2) (char N) l = char N x := by
      funext i
      rw [hval, h3, Finset.sum_singleton, hone hx, one_mul]
    have hxF : x ∉ F := fun h ↦ hz ⟨x, h, Subtype.ext h4.symm⟩
    obtain ⟨k, hk⟩ := hF x hxF
    refine ⟨some (k, x), some (k, x), fun w hw h ↦ ?_⟩
    have h5 : char N w (some (k, x)) = char N x (some (k, x)) := h.1.trans (congrFun h4 _)
    rw [char_of_mem (hself k x), char_of_notMem fun h' ↦ disjoint_left.mp hk h' hw] at h5
    exact zero_ne_one h5

private theorem exists_basic (hself : ∀ k x, x ∈ N k x) (hanti : ∀ x, Antitone fun k ↦ N k x)
    (hclopen : ∀ a k x, ∃ j, N j a ⊆ N k x ∨ Disjoint (N j a) (N k x)) {O : Set (group N)}
    (hO : IsOpen O) {x : X} (hx : (⟨char N x, char_mem x⟩ : group N) ∈ O) :
    ∃ k, ∀ y ∈ N k x, (⟨char N y, char_mem y⟩ : group N) ∈ O := by
  obtain ⟨J, hJ⟩ := exists_finset (H := (group N : Set (Option (ℕ × X) → ZMod 2)))
    (z := ⟨char N x, char_mem x⟩) hO hx
  have h1 : ∀ᶠ k in atTop, ∀ i ∈ J, ∀ y ∈ N k x, char N y i = char N x i := by
    refine (Filter.eventually_all_finset _).mpr fun i _ ↦ ?_
    rcases i with _ | ⟨k, a⟩
    · exact Eventually.of_forall fun _ _ _ ↦ rfl
    obtain ⟨j, hj⟩ := hclopen x k a
    filter_upwards [eventually_ge_atTop j] with m hm y hy
    have hy' := hanti x hm hy
    rcases hj with hj | hj
    · rw [char_of_mem (hj hy'), char_of_mem (hj (hself j x))]
    · rw [char_of_notMem (disjoint_left.mp hj hy'),
        char_of_notMem (disjoint_left.mp hj (hself j x))]
  obtain ⟨k, hk⟩ := h1.exists
  exact ⟨k, fun y hy ↦ hJ _ fun i hi ↦ hk i hi y hy⟩

/-- A system of basic sets that is not countably metacompact gives a Fréchet–Urysohn topological
group that is not countably metacompact. -/
public theorem exists_group {X : Type} {N : ℕ → X → Set X} (hself : ∀ k x, x ∈ N k x)
    (hanti : ∀ x, Antitone fun k ↦ N k x)
    (hdis : ∀ x y, x ≠ y → ∃ k, Disjoint (N k x) (N k y))
    (hclopen : ∀ a k x, ∃ j, N j a ⊆ N k x ∨ Disjoint (N j a) (N k x))
    (hcount : ∀ y, {i : ℕ × X | y ∈ N i.1 i.2}.Countable) {F : ℕ → Set X} (hFa : Antitone F)
    (hFe : ⋂ n, F n = ∅) (hFc : ∀ n, ∀ x ∉ F n, ∃ k, Disjoint (N k x) (F n))
    (hU : ∀ k : ℕ → X → ℕ, ∃ y, ∀ n, ∃ x ∈ F n, y ∈ N (k n x) x) :
    ∃ (G : Type) (_ : TopologicalSpace G), AdmitsTopologicalGroupStructure G ∧
      FrechetUrysohnSpace G ∧ T1Space G ∧ ¬ CountablyMetacompactSpace G := by
  classical
  let f : X → group N := fun x ↦ ⟨char N x, char_mem x⟩
  have hf : Function.Injective f := by
    intro x y hxy
    by_contra hne
    obtain ⟨k, hk⟩ := hdis x y hne
    have h1 : char N x (some (k, x)) = char N y (some (k, x)) :=
      congrFun (congrArg Subtype.val hxy) (some (k, x))
    rw [char_of_mem (hself k x),
      char_of_notMem fun h ↦ disjoint_left.mp hk h (hself k y)] at h1
    exact one_ne_zero h1
  refine ⟨group N, inferInstance, admits_addSubgroup _,
    frechetUrysohnSpace (group N : Set _) fun z hz ↦ countable_support hcount hz,
    inferInstance, fun hcm ↦ ?_⟩
  obtain ⟨U, hUo, hFU, hUe⟩ := exists_open_supersets_of_countablyMetacompactSpace
    (fun n ↦ f '' F n) (fun n ↦ isClosed_image hself hanti hdis (hFc n))
    (fun m n h ↦ image_mono (hFa h)) (by
      refine eq_empty_of_forall_notMem fun w hw ↦ ?_
      obtain ⟨x, -, rfl⟩ := mem_iInter.mp hw 0
      have h1 : x ∈ ⋂ n, F n := mem_iInter.mpr fun n ↦ by
        obtain ⟨y, hy, hxy⟩ := mem_iInter.mp hw n
        exact hf hxy ▸ hy
      rw [hFe] at h1
      exact h1)
  have h1 (n : ℕ) (x : X) : ∃ k, x ∈ F n → ∀ y ∈ N k x, f y ∈ U n := by
    by_cases hx : x ∈ F n
    · obtain ⟨k, hk⟩ := exists_basic hself hanti hclopen (hUo n) (hFU n (mem_image_of_mem f hx))
      exact ⟨k, fun _ ↦ hk⟩
    · exact ⟨0, fun h ↦ absurd h hx⟩
  choose k hk using h1
  obtain ⟨y, hy⟩ := hU k
  have h2 : f y ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦ by
    obtain ⟨x, hx, hyx⟩ := hy n
    exact hk n x hx y hyx
  rw [hUe] at h2
  exact h2

end TopologyByExample.OpenProblems.Resolved.CountableSupports
