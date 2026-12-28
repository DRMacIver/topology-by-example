/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Basic
public import TopologyByExample.Theorems.LindelofCones.ListTower

/-!
# Lindelöf cones from a small nonmeagre set

If there is a nonmeagre set of reals of size `ℵ₁`, then there is a space of Lindelöf cones, so a
compact hereditarily Lindelöf Hausdorff space which is not separable.

The space consists of the points `y` such that `y ∈ K a` whenever `y a = true`, where `K` is a
tower of closed sets as in `ListTower`. The points with `y a = true` form a clopen set, the cone of
`a`.

The space is hereditarily Lindelöf: given a family of basic clopen sets, choose a countable
subfamily whose union has the largest possible measure. A point `y` in the union of the family which
is not in the union of the subfamily has `y a = false` for all large `a`, for otherwise one could
find a set of positive measure in a member of the family outside the union of the subfamily. There
are only countably many conditions on such points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology MeasureTheory Filter TopologicalSpace
open scoped ENNReal

namespace TopologyByExample.ConeSpaces

variable {K : OmegaOne → Set Pt}

/-- A family of sets has a countable subfamily whose union contains almost all of each member. -/
theorem exists_countable_essential {X : Type*} [MeasurableSpace X] (μ : Measure X)
    [IsFiniteMeasure μ] {S : Set (Set X)} (hS : ∀ c ∈ S, MeasurableSet c) :
    ∃ V ⊆ S, V.Countable ∧ ∀ c ∈ S, μ (c \ ⋃₀ V) = 0 := by
  let R : Set ℝ≥0∞ := {r | ∃ V ⊆ S, V.Countable ∧ μ (⋃₀ V) = r}
  have hR : R.Nonempty := ⟨_, ∅, empty_subset _, countable_empty, rfl⟩
  obtain ⟨u, -, hu, huR⟩ := exists_seq_tendsto_sSup hR (OrderTop.bddAbove R)
  choose V hVS hVc hV using huR
  have hle : sSup R ≤ μ (⋃₀ ⋃ n, V n) := le_of_tendsto' hu fun n ↦
    hV n ▸ measure_mono (sUnion_subset_sUnion (subset_iUnion V n))
  have hsub : ⋃ n, V n ⊆ S := iUnion_subset hVS
  have hc : (⋃ n, V n).Countable := countable_iUnion hVc
  refine ⟨⋃ n, V n, hsub, hc, fun c hcS ↦ ?_⟩
  have hm : MeasurableSet (⋃₀ ⋃ n, V n) := .sUnion hc fun d hd ↦ hS d (hsub hd)
  have h : μ (⋃₀ ⋃ n, V n) + μ (c \ ⋃₀ ⋃ n, V n) ≤ μ (⋃₀ ⋃ n, V n) + 0 := by
    rw [measure_add_sdiff hm.nullMeasurableSet, add_zero, union_comm, ← sUnion_insert]
    have hcR : μ (⋃₀ insert c (⋃ n, V n)) ∈ R := ⟨_, insert_subset hcS hsub, hc.insert c, rfl⟩
    exact (le_sSup hcR).trans hle
  exact nonpos_iff_eq_zero.1 ((ENNReal.add_le_add_iff_left (measure_ne_top _ _)).1 h)

/-- The points which belong to `K a` whenever their value at `a` is `true`. -/
@[expose] def Twisted (K : OmegaOne → Set Pt) : Set Pt := {y | ∀ a, y a = true → y ∈ K a}

/-- The points with value `true` at `a`. -/
@[expose] def cone (K : OmegaOne → Set Pt) (a : OmegaOne) : Set (Twisted K) := {y | y.val a = true}

/-- The points of the product with value `true` at `a` form a clopen set. -/
theorem isClopen_true (a : OmegaOne) : IsClopen {y : Pt | y a = true} :=
  (isClopen_discrete ({true} : Set Bool)).preimage (continuous_apply a)

/-- The cones are clopen. -/
theorem isClopen_cone (a : OmegaOne) : IsClopen (cone K a) :=
  (isClopen_true a).preimage continuous_subtypeVal

namespace ListTower

variable (h : ListTower K)
include h

/-- The space is a closed subset of the product. -/
theorem isClosed_twisted : IsClosed (Twisted K) := by
  have he : Twisted K = ⋂ a, {y | y a = true}ᶜ ∪ K a := by
    ext y
    simp only [Twisted, mem_ofPred_eq, mem_iInter, mem_union, mem_compl_iff, ← imp_iff_not_or]
  rw [he]
  exact isClosed_iInter fun a ↦ (isClopen_true a).isOpen.isClosed_compl.union (h.closed a)

/-- Each cone has a point with value `false` at all larger ordinals. -/
theorem exists_mem_cone (a : OmegaOne) :
    ∃ y : Twisted K, y ∈ cone K a ∧ ∀ b > a, y.val b = false := by
  classical
  obtain ⟨w, hw⟩ : ∃ w, twist K w ∈ K a := by
    by_contra! hn
    refine h.ne_zero a ?_
    rw [mass, Measure.map_apply (measurable_twist h.measurableSet) (h.measurableSet a)]
    rw [eq_empty_of_forall_notMem (s := twist K ⁻¹' K a) hn, measure_empty]
  let y : Pt := fun b ↦ if b < a then twist K w b else decide (b = a)
  have hy (b : OmegaOne) (hb : b < a) : y b = twist K w b := ite_eq_left hb
  have hy' (b : OmegaOne) (hb : a < b) : y b = false := by
    simp only [y, ite_eq_right hb.not_gt, decide_eq_false hb.ne']
  refine ⟨⟨y, fun b hb ↦ ?_⟩, ?_, hy'⟩
  · rcases lt_trichotomy b a with hba | rfl | hab
    · refine ((h.det b).iff fun c hc ↦ hy c (lt_trans hc hba)).2 ?_
      rw [hy b hba] at hb
      exact ((twist_iff (h.det b) w).1 hb).2
    · exact ((h.det b).iff hy).2 hw
    · exact (Bool.false_ne_true ((hy' b hab).symm.trans hb)).elim
  · change y a = true
    simp only [y, lt_irrefl, ite_false, decide_true]

/-- Different ordinals have different cones. -/
theorem cone_injective : Function.Injective (cone K) := by
  have key : ∀ a b, a < b → cone K a ≠ cone K b := by
    intro a b hab he
    obtain ⟨y, hy, hy'⟩ := h.exists_mem_cone a
    rw [he] at hy
    exact Bool.false_ne_true ((hy' b hab).symm.trans hy)
  intro a b hab
  rcases lt_trichotomy a b with hlt | he | hlt
  · exact (key a b hlt hab).elim
  · exact he
  · exact (key b a hlt hab.symm).elim

/-- Each point has value `true` at only countably many places. -/
theorem countable_cone (y : Twisted K) : {a | y ∈ cone K a}.Countable := by
  suffices hb : BddAbove {a | y ∈ cone K a} by
    obtain ⟨b, hb⟩ := hb
    exact (OmegaOne.countable_Iic b).mono hb
  by_contra hn
  have hnext : ∀ x, ∃ a, y.val a = true ∧ x < a := fun x ↦
    let ⟨a, ha, hx⟩ := not_bddAbove_iff.1 hn x
    ⟨a, ha, hx⟩
  choose next hnext hlt using hnext
  let e : ℕ → OmegaOne := fun n ↦ Nat.rec (next ⊥) (fun _ x ↦ next x) n
  have he (n : ℕ) : y.val (e n) = true := by cases n <;> exact hnext _
  have hes (n : ℕ) : e n < e (n + 1) := hlt _
  have hmono : StrictMono e := strictMono_nat_of_lt_succ hes
  let U : ℕ → Set Pt := fun n ↦ cyl (e '' Iio n) y.val
  have hUc (n : ℕ) : U n ∈ Clop (Iio (e n)) :=
    cyl_mem_clop ((finite_Iio n).image e) (by rintro _ ⟨m, hm, rfl⟩; exact hmono hm) _
  have hU (n : ℕ) : 2 * mass K (U (n + 1)) ≤ mass K (U n) := by
    have hsub : U (n + 1) ⊆ U n ∩ {x | x (e n) = true} := fun x hx ↦
      ⟨fun i hi ↦ hx i ?_, ?_⟩
    · exact (mul_le_mul_right (measure_mono hsub) _).trans (two_mul_mass_le h.measurableSet
        (measurableSet_of_mem_clop (hUc n)) (Clop.det (hUc n)))
    · obtain ⟨m, hm, rfl⟩ := hi
      exact ⟨m, Nat.lt_succ_of_lt hm, rfl⟩
    · exact (hx (e n) ⟨n, Nat.lt_succ_self n, rfl⟩).trans (he n)
  have hU' (n : ℕ) : mass K (U n) ≤ 2⁻¹ ^ n := by
    induction n with
    | zero => exact prob_le_one.trans (pow_zero _).ge
    | succ n ih =>
      rw [pow_succ', ← ENNReal.mul_le_iff_le_inv two_ne_zero ENNReal.ofNat_ne_top]
      exact (hU n).trans ih
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range e)
  -- The set of the points which agree with `y` at all places `e n` is null.
  let F : Set Pt := ⋂ n, U n
  have hF : IsClosed F := isClosed_iInter fun n ↦ (isClopen_of_mem_clop (hUc n)).isClosed
  have hFd : Det (Iio (Order.succ b)) F := fun x z hxz hx ↦ mem_iInter.2 fun n ↦
    ((Clop.det (hUc n)).mono (Iio_subset_Iio ((hb (mem_range_self n)).trans (Order.le_succ b))))
      hxz (mem_iInter.1 hx n)
  have hF0 : mass K F = 0 := nonpos_iff_eq_zero.1 (ge_of_tendsto'
    (ENNReal.tendsto_pow_atTop_nhds_zero_of_lt_one (r := 2⁻¹) (by norm_num))
      fun n ↦ (measure_mono (iInter_subset U n)).trans (hU' n))
  obtain ⟨a', ha'⟩ := h.pos (Order.succ b) F hF hFd
  have hu : univ ∈ Clop (Iio (next a')) := by
    have h := Clop.compl (s := Iio (next a')) empty_mem_clop
    rwa [compl_empty] at h
  refine ha' (next a') (hlt a').le univ hu ?_ (measure_mono_null inter_subset_right hF0)
  exact ⟨y.val, ⟨mem_univ _, y.property _ (hnext a')⟩, mem_iInter.2 fun n ↦ self_mem_cyl _ _⟩

/-- Let `G` be a set such that, for the late sets `K e`, the nonempty relatively open subsets of
`K e ∩ G` have positive measure. Then a finite condition satisfied by a point of `G` with a late
value `true` gives a subset of `G` with positive measure. -/
theorem mass_cyl_ne_zero {G : Set Pt} {b : OmegaOne} (hG : MeasurableSet G) (hGd : Det (Iio b) G)
    (hR : ∀ e ≥ b, ∀ c ∈ Clop (Iio e), (c ∩ K e ∩ G).Nonempty → mass K (c ∩ K e ∩ G) ≠ 0)
    (y : Twisted K) (hy : y.val ∈ G) (F : Finset OmegaOne) :
    (∃ e ∈ F, b ≤ e ∧ y.val e = true) → mass K (cyl F y.val ∩ G) ≠ 0 := by
  classical
  induction F using Finset.induction_on_max with
  | empty => rintro ⟨e, he, -⟩; exact (Finset.notMem_empty e he).elim
  | insert e F hlt ih =>
    rintro ⟨d, hd, hbd, hyd⟩
    have hde : d ≤ e := (Finset.mem_insert.1 hd).elim (fun h ↦ h.le) fun h ↦ (hlt d h).le
    have hbe : b ≤ e := hbd.trans hde
    have hF : cyl F y.val ∈ Clop (Iio e) :=
      cyl_mem_clop F.finite_toSet (fun i hi ↦ hlt i hi) _
    have hsub : ∀ x ∈ cyl F y.val, x e = y.val e → x ∈ cyl (insert e F : Finset _) y.val := by
      intro x hx hxe i hi
      rcases Finset.mem_insert.1 hi with rfl | hi
      · exact hxe
      · exact hx i hi
    cases hye : y.val e with
    | true =>
      have h1 := hR e hbe _ hF ⟨y.val, ⟨self_mem_cyl _ _, y.property e hye⟩, hy⟩
      have h2 := mass_true_ne_zero h.measurableSet
        (((measurableSet_of_mem_clop hF).inter (h.measurableSet e)).inter hG) (h.det e)
        (((Clop.det hF).inter (h.det e)).inter (hGd.mono (Iio_subset_Iio hbe)))
        (inter_subset_left.trans inter_subset_right) h1
      refine fun h0 ↦ h2 (measure_mono_null (fun x hx ↦ ?_) h0)
      exact ⟨hsub x hx.1.1.1 (hx.2.trans hye.symm), hx.1.2⟩
    | false =>
      have hdF : d ∈ F := (Finset.mem_insert.1 hd).resolve_left fun he ↦
        Bool.false_ne_true (hye.symm.trans (he ▸ hyd))
      have h2 := mass_false_ne_zero h.measurableSet ((measurableSet_of_mem_clop hF).inter hG)
        ((Clop.det hF).inter (hGd.mono (Iio_subset_Iio hbe))) (ih ⟨d, hdF, hbd, hyd⟩)
      refine fun h0 ↦ h2 (measure_mono_null (fun x hx ↦ ?_) h0)
      exact ⟨hsub x hx.1.1 (hx.2.trans hye.symm), hx.1.2⟩

/-- A family of finite conditions has a countable subfamily such that the points of the space which
satisfy a member of the family but no member of the subfamily have late values `false`. -/
theorem exists_countable_subfamily {S : Set (Set Pt)} (hS : S ⊆ Clop univ) :
    ∃ V ⊆ S, V.Countable ∧ ∃ b, ∀ y : Twisted K, y.val ∈ ⋃₀ S → y.val ∉ ⋃₀ V →
      ∀ a ≥ b, y.val a = false := by
  classical
  obtain ⟨V, hVS, hVc, hV⟩ := exists_countable_essential (mass K) fun c hc ↦
    measurableSet_of_mem_clop (hS hc)
  have hS' : ∀ c ∈ S, ∃ F : Set OmegaOne, F.Finite ∧ Det F c := fun c hc ↦
    let ⟨F, hF, _, hFd⟩ := hS hc
    ⟨F, hF, hFd⟩
  choose! F hF hFd using hS'
  obtain ⟨b₀, hb₀⟩ := OmegaOne.bddAbove_of_countable
    (hVc.biUnion fun c hc ↦ (hF c (hVS hc)).countable)
  let b₁ := Order.succ b₀
  have hO : IsOpen (⋃₀ V) := isOpen_sUnion fun c hc ↦ (isClopen_of_mem_clop
    (s := univ) ⟨F c, hF c (hVS hc), subset_univ _, hFd c (hVS hc)⟩).isOpen
  have hOd : Det (Iio b₁) (⋃₀ V) := .sUnion fun c hc ↦ (hFd c (hVS hc)).mono fun i hi ↦
    Order.lt_succ_of_le (hb₀ (mem_iUnion₂.2 ⟨c, hc, hi⟩))
  have hOm := measurableSet_of_isOpen (OmegaOne.countable_Iio b₁) hO hOd
  obtain ⟨a', ha'⟩ := h.pos b₁ (⋃₀ V)ᶜ hO.isClosed_compl hOd.compl
  refine ⟨V, hVS, hVc, max a' b₁, fun y hy hyV a ha ↦ ?_⟩
  by_contra hya
  rw [Bool.not_eq_false] at hya
  obtain ⟨c, hc, hyc⟩ := hy
  have hsub := Iio_subset_Iio (le_max_right a' b₁)
  refine h.mass_cyl_ne_zero hOm.compl (hOd.compl.mono hsub)
    (fun e he ↦ ha' e ((le_max_left _ _).trans he)) y hyV
    (insert a (hF c hc).toFinset) ⟨a, Finset.mem_insert_self _ _, ha, hya⟩
      (measure_mono_null (fun x hx ↦ ?_) (hV c hc))
  refine ⟨?_, hx.2⟩
  exact (hFd c hc) (fun i hi ↦ (hx.1 i (Finset.mem_insert_of_mem
    ((hF c hc).mem_toFinset.2 hi))).symm) hyc

/-- The space is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace : HereditarilyLindelofSpace (Twisted K) := by
  refine HereditarilyLindelofSpace.of_forall_isOpen fun W _ ↦
    isLindelof_of_countable_subcover fun {ι} U ho hW ↦ ?_
  suffices h : ∃ J : Set ι, J.Countable ∧ ⋃ i, U i ⊆ ⋃ i ∈ J, U i from
    h.imp fun J hJ ↦ ⟨hJ.1, hW.trans hJ.2⟩
  let S : Set (Set Pt) := {c | c ∈ Clop univ ∧ ∃ i, ∀ y : Twisted K, y.val ∈ c → y ∈ U i}
  obtain ⟨V, hVS, hVc, b, hb⟩ := h.exists_countable_subfamily (S := S) fun c hc ↦ hc.1
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨∅, countable_empty, iUnion_subset fun i ↦ hι.elim i⟩
  choose! f hf using fun c (hc : c ∈ S) ↦ hc.2
  let R : Set (Set Pt) := {c | c ∈ Clop (Iio b) ∧ ∃ i, ∀ y : Twisted K, y.val ∈ c →
    (∀ a ≥ b, y.val a = false) → y ∈ U i}
  have hR : R.Countable := (countable_clop (OmegaOne.countable_Iio b)).mono fun c hc ↦ hc.1
  choose! g hg using fun c (hc : c ∈ R) ↦ hc.2
  refine ⟨f '' V ∪ g '' R, (hVc.image f).union (hR.image g), fun y hy ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 hy
  obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 (ho i)
  obtain ⟨F, hF, -, hFO⟩ := exists_cyl_subset (s := univ) hO
    (fun x z hxz hx ↦ (funext fun j ↦ hxz j (mem_univ j) : x = z) ▸ hx)
    (show y.val ∈ O from hOU.superset hi)
  have hyS : y.val ∈ ⋃₀ S := ⟨cyl F y.val, ⟨cyl_mem_clop hF (subset_univ F) _, i, fun z hz ↦
    hOU.subset (hFO hz)⟩, self_mem_cyl _ _⟩
  by_cases hyV : y.val ∈ ⋃₀ V
  · obtain ⟨c, hc, hyc⟩ := hyV
    exact mem_iUnion₂.2 ⟨f c, Or.inl (mem_image_of_mem f hc), hf c (hVS hc) y hyc⟩
  · have hyb := hb y hyS hyV
    have hcR : cyl (F ∩ Iio b) y.val ∈ R := by
      refine ⟨cyl_mem_clop (hF.inter_of_left _) inter_subset_right _, i, fun z hz hzb ↦
        hOU.subset (hFO fun j hj ↦ ?_)⟩
      rcases lt_or_ge j b with hjb | hjb
      · exact hz j ⟨hj, hjb⟩
      · exact (hzb j hjb).trans (hyb j hjb).symm
    exact mem_iUnion₂.2 ⟨g _, Or.inr (mem_image_of_mem g hcR), hg _ hcR y (self_mem_cyl _ _) hyb⟩

/-- The space is a space of Lindelöf cones. -/
theorem isConeSpace : IsConeSpace (Twisted K) (cone K) fun _ ↦ univ where
  compact := isCompact_iff_compactSpace.1 h.isClosed_twisted.isCompact
  haus := inferInstance
  lindelof := h.hereditarilyLindelofSpace
  clopen := isClopen_cone
  nonempty a := let ⟨y, hy, _⟩ := h.exists_mem_cone a; ⟨y, hy⟩
  inj := h.cone_injective
  countable := h.countable_cone
  clopen' _ := isClopen_univ
  separates _ _ h _ := Subtype.ext (funext fun a ↦ Bool.eq_iff_iff.2 (h a))

end ListTower

/-- If `ℵ₁` sequences of clopen sets capture all closed sets, then there are Lindelöf cones. -/
theorem ClosedLists.lindelofCones (h : ClosedLists) : LindelofCones := by
  obtain ⟨K, hK⟩ := h.exists_listTower
  exact ⟨Twisted K, inferInstance, cone K, _, hK.isConeSpace⟩

end TopologyByExample.ConeSpaces
