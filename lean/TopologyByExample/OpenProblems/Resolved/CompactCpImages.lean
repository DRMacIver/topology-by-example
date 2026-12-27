/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Cardinals.StandardQualitative
import TopologyByExample.Spaces.HomogeneousCellularity.Properties
import TopologyByExample.Theorems.CpInterpolation

/-!
# Compact images of spaces of continuous functions under CH

For a compact Hausdorff space of cardinality at most the continuum there are at most
continuum many continuous real functions. A nonmetrizable compact Hausdorff image of
the space of continuous functions with the topology of pointwise convergence would
have at least `2 ^ ℵ₁` points. We prove the latter estimate using a Δ-system of finite
coordinate sets and finite interpolation. This yields the positive consistency side of
TBE-OP-0642 under CH.

The cardinal obstruction is the one used by Tkachenko and Tkachuk, *Dyadicity index
and metrizability of compact continuous images of function spaces*, Topology and its
Applications 149 (2005), Theorem 3.18 and Proposition 3.19.

The binary pattern argument also works without compactness of the domain
or surjectivity onto the compact target, provided the range has no countable
network. The generalization for TBE-OP-1457 was written by Codex (OpenAI's
GPT-6 model) under the direction of Evgenii Pavlov.

The original file was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
-/

public section

open Cardinal Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactCpImages

variable {K Y : Type} [TopologicalSpace K] [TopologicalSpace Y]

/-- Closed sublevels of a continuous function can be separated from higher levels by
finite unions of basic open sets. -/
private theorem sublevel [CompactSpace K] {B : Set (Set K)} (hB : IsTopologicalBasis B)
    (g : CpSpace K) (p : {p : ℚ × ℚ // p.1 < p.2}) :
    ∃ t : Finset B, ∀ x, (g.val x ≤ (p.val.1 : ℝ) → ∃ b ∈ t, x ∈ b.val) ∧
      ((∃ b ∈ t, x ∈ b.val) → g.val x < (p.val.2 : ℝ)) := by
  classical
  let C := {x | g.val x ≤ (p.val.1 : ℝ)}
  let U := {x | g.val x < (p.val.2 : ℝ)}
  have hc : IsClosed C := isClosed_le g.property continuous_const
  have hu : IsOpen U := isOpen_lt g.property continuous_const
  have hcov (x : C) : ∃ b : B, x.val ∈ b.val ∧ b.val ⊆ U := by
    have hlt : (p.val.1 : ℝ) < (p.val.2 : ℝ) := Rat.cast_lt.mpr p.property
    have hx : x.val ∈ U := lt_of_le_of_lt (show g.val x.val ≤ (p.val.1 : ℝ) from x.property) hlt
    obtain ⟨b, hb, hx, hsub⟩ := hB.exists_subset_of_mem_open hx hu
    exact ⟨⟨b, hb⟩, hx, hsub⟩
  choose b hb hs using hcov
  obtain ⟨s, hs'⟩ := hc.isCompact.elim_finite_subcover (fun x => (b x).val)
    (fun x => hB.isOpen (b x).property) fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, hb _⟩
  refine ⟨s.image b, fun x => ⟨fun hx => ?_, ?_⟩⟩
  · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hs' hx)
    exact ⟨b y, Finset.mem_image_of_mem _ hy, hxy⟩
  · rintro ⟨a, ha, hxa⟩
    obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp ha
    exact hs y hxa

/-- A compact Hausdorff space of cardinality at most continuum admits at most continuum
many continuous real functions. -/
theorem cp_card_le [CompactSpace K] [T2Space K] (hK : #K ≤ 𝔠) : #(CpSpace K) ≤ 𝔠 := by
  have hw : Cardinals.weight K ≤ 𝔠 :=
    (Cardinals.Standard.weight_le_networkWeight_of_compact K).trans
      ((Cardinals.networkWeight_le_card K).trans (max_le aleph0_le_continuum hK))
  obtain ⟨B, hB, hcard⟩ := (Cardinals.weight_le_iff aleph0_le_continuum).mp hw
  choose t ht using sublevel hB
  have hle (g h : CpSpace K) (he : t g = t h) (x : K) : g.val x ≤ h.val x := by
    by_contra! hx
    obtain ⟨r, hr, hr'⟩ := exists_rat_btwn hx
    obtain ⟨s, hs, hs'⟩ := exists_rat_btwn hr'
    let p : {p : ℚ × ℚ // p.1 < p.2} := ⟨(r, s), Rat.cast_lt.mp hs⟩
    have hmem := (ht h p x).1 hr.le
    rw [← he] at hmem
    exact hs'.not_ge ((ht g p x).2 hmem).le
  have hi : Function.Injective t := by
    intro g h he
    exact Subtype.ext (funext fun x => le_antisymm (hle g h he x) (hle h g he.symm x))
  have hf : #(Finset B) ≤ 𝔠 := by
    rcases finite_or_infinite B with h | h
    · exact mk_le_aleph0.trans aleph0_le_continuum
    · exact (mk_finset_of_infinite B).trans_le hcard
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right hf).trans
    ((power_le_power_left continuum_ne_zero mk_le_aleph0).trans_eq continuum_power_aleph0)

/-- Each neighbourhood of a function contains a basic cylinder on finitely many points. -/
private theorem cylinder {x : CpSpace K} {V : Set (CpSpace K)} (hV : V ∈ 𝓝 x) :
    ∃ (F : Finset K) (U : K → Set ℝ), (∀ k, IsOpen (U k) ∧ x.val k ∈ U k) ∧
      ∀ g : CpSpace K, (∀ k ∈ F, g.val k ∈ U k) → g ∈ V := by
  rw [show 𝓝 x = Filter.comap (fun x : CpSpace K => x.val) (𝓝 x.val) from
    nhds_induced _ _] at hV
  obtain ⟨W, hW, hs⟩ := Filter.mem_comap.mp hV
  rw [nhds_pi] at hW
  obtain ⟨F, t, ht, hsub⟩ := Filter.mem_pi'.mp hW
  refine ⟨F, fun k => interior (t k), fun k => ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr
    (ht k)⟩, fun g hg => hs ?_⟩
  exact hsub (fun k hk => interior_subset (hg k hk))

/-- Two assignments of rational values on a finite set which force disjoint closed
conditions on the image. -/
private structure Pair (f : CpSpace K → Y) where
  supp : Finset K
  val : Bool → K → ℚ
  target : Bool → Set Y
  closed : ∀ b, IsClosed (target b)
  disj : Disjoint (target false) (target true)
  forces : ∀ (b : Bool) (g : CpSpace K),
    (∀ k ∈ supp, g.val k = (val b k : ℝ)) → f g ∈ target b

variable [CompactSpace Y] [T2Space Y] {f : CpSpace K → Y}

omit [CompactSpace Y] [T2Space Y] in
/-- If the range has no countable network, no countable set of coordinates
can suffice for refinement of all neighbourhoods. -/
private theorem bad (hm : ¬ CountableNetwork (range f))
    (S : Set K) (hS : S.Countable) :
    ∃ (x : CpSpace K) (U : Set Y), IsOpen U ∧ f x ∈ U ∧
      ∀ W ∈ 𝓝 (fun k : S => x.val k), ∃ y : CpSpace K,
        (fun k : S => y.val k) ∈ W ∧ f y ∉ U := by
  have : Countable S := hS.to_subtype
  let r (x : CpSpace K) (k : S) := x.val k
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis (S → ℝ)
  by_contra! H
  apply hm
  refine ⟨(fun W => rangeFactorization f '' (r ⁻¹' W)) '' B, hc.image _, ?_⟩
  rintro ⟨_, x, rfl⟩ V hV hx
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.mp hV
  obtain ⟨W, hW, hsub⟩ := H x U hU hx
  obtain ⟨A, ha, hx, hs⟩ := hb.mem_nhds_iff.mp hW
  refine ⟨_, ⟨A, ha, rfl⟩, ⟨x, hx, rfl⟩, ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  exact hsub y (hs hy)

/-- Every countable set of coordinates can be kept fixed while forcing two distinct
outcomes on the image. -/
private theorem exists_pair (hf : Continuous f)
    (hm : ¬ CountableNetwork (range f)) (S : Set K) (hS : S.Countable) :
    ∃ p : Pair f, ∀ k ∈ S, p.val false k = p.val true k := by
  classical
  obtain ⟨x, U, ho, hx, hbad⟩ := bad hm S hS
  obtain ⟨C, hc, hcc, hcu⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hx)
  obtain ⟨F, A, ha, hforce⟩ := cylinder (hf.continuousAt.preimage_mem_nhds hc)
  let W := ⋂ k : S, if k.val ∈ F then (fun g : S → ℝ => g k) ⁻¹' A k.val else univ
  have hW : W ∈ 𝓝 (fun k : S => x.val k) := by
    let T := {k : S | k.val ∈ F}
    have hT : T.Finite := F.finite_toSet.preimage Subtype.val_injective.injOn
    have hw : (T.pi fun k => A k.val) ∈ 𝓝 (fun k : S => x.val k) := by
      rw [nhds_pi]
      exact Filter.pi_mem_pi hT fun k _ => (ha k).1.mem_nhds (ha k).2
    refine Filter.mem_of_superset hw fun g hg => mem_iInter.mpr fun k => ?_
    split
    · exact hg k ‹_›
    · exact mem_univ _
  obtain ⟨y, hy, hyu⟩ := hbad W hW
  obtain ⟨D, hd, hdc, hds⟩ := exists_mem_nhds_isClosed_subset
    (hcc.isOpen_compl.mem_nhds (show f y ∈ Cᶜ from fun h => hyu (hcu h)))
  obtain ⟨G, B, hb, hforce'⟩ := cylinder (hf.continuousAt.preimage_mem_nhds hd)
  have hq (k : K) : ∃ q : ℚ, (q : ℝ) ∈ B k ∧ (k ∈ S → k ∈ F → (q : ℝ) ∈ A k) := by
    by_cases h : k ∈ S ∧ k ∈ F
    · have hya : y.val k ∈ A k := by
        have hi := mem_iInter.mp hy (⟨k, h.1⟩ : S)
        simpa only [h.2, ite_true, mem_preimage] using hi
      obtain ⟨q, hq⟩ := Rat.denseRange_cast.exists_mem_open
        ((hb k).1.inter (ha k).1) ⟨_, (hb k).2, hya⟩
      exact ⟨q, hq.1, fun _ _ => hq.2⟩
    obtain ⟨q, hq⟩ := Rat.denseRange_cast.exists_mem_open (hb k).1 ⟨_, (hb k).2⟩
    exact ⟨q, hq, fun h₁ h₂ => (h ⟨h₁, h₂⟩).elim⟩
  choose q hq using hq
  choose r hr using fun k => Rat.denseRange_cast.exists_mem_open (ha k).1 ⟨_, (ha k).2⟩
  refine ⟨⟨F ∪ G, fun b k => if b then q k else if k ∈ S then q k else r k,
    fun b => if b then D else C, ?_, ?_, ?_⟩, ?_⟩
  · rintro (_ | _)
    · exact hcc
    · exact hdc
  · exact Set.disjoint_left.mpr fun _ h₁ h₂ => hds h₂ h₁
  · rintro (_ | _) g hg
    · apply hforce g
      intro k hk
      rw [hg k (Finset.mem_union_left _ hk)]
      by_cases h : k ∈ S
      · simpa only [Bool.false_eq_true, ↓reduceIte, h] using (hq k).2 h hk
      · simpa only [Bool.false_eq_true, ↓reduceIte, h] using hr k
    · apply hforce' g
      intro k hk
      rw [hg k (Finset.mem_union_right _ hk)]
      exact (hq k).1
  · intro k hk
    simp [hk]

/-- By recursion, then thinning to a Δ-system with a common pair of assignments on
the root, we get pairwise compatible choices across distinct indices. -/
private theorem many_pairs (hf : Continuous f)
    (hm : ¬ CountableNetwork (range f)) :
    ∃ (I : Type) (p : I → Pair f), ℵ₁ ≤ #I ∧
      ∀ i j, i ≠ j → ∀ k ∈ (p i).supp, k ∈ (p j).supp →
        ∀ b c, (p i).val b k = (p j).val c k := by
  classical
  let A := (ℵ₁ : Cardinal.{0}).ord.ToType
  have hA : #A = ℵ₁ := mk_ord_toType _
  have step (i : A) (prev : ∀ j < i, Pair f) :
      ∃ p : Pair f, ∀ j (h : j < i), ∀ k ∈ (prev j h).supp, p.val false k = p.val true k := by
    let S := ⋃ j : Iio i, ((prev j.val j.property).supp : Set K)
    have hc : (Iio i).Countable :=
      mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp
        ((mk_Iio_lt i (by rw [hA, Ordinal.type_toType])).trans_eq hA))
    have : Countable (Iio i) := hc.to_subtype
    have hS : S.Countable := countable_iUnion fun j => (Finset.finite_toSet _).countable
    obtain ⟨p, hp⟩ := exists_pair hf hm S hS
    exact ⟨p, fun j h k hk => hp k (mem_iUnion.mpr ⟨⟨j, h⟩, hk⟩)⟩
  choose next hnext using step
  let p : A → Pair f := WellFoundedLT.fix next
  have hp (i j : A) (hij : i < j) (k : K) (hk : k ∈ (p i).supp) :
      (p j).val false k = (p j).val true k := by
    have eq : p j = next j (fun l _ => p l) := by
      conv_lhs => unfold p; rw [WellFoundedLT.fix_eq]
    rw [eq]
    exact hnext j _ i hij k hk
  obtain ⟨J, _, hJ, Δ, hΔ⟩ := HomogeneousCellularity.exists_delta_system
    isRegular_aleph_one aleph0_lt_aleph_one (univ : Set A) (fun i => (p i).supp)
      (by rw [mk_univ, hA])
  let color (i : J) (k : Δ) (b : Bool) := (p i.val).val b k.val
  have hc : #(Δ → Bool → ℚ) < ℵ₁ := lt_aleph_one_iff.mpr mk_le_aleph0
  obtain ⟨a, ha⟩ := HomogeneousCellularity.exists_fiber_card_ge_of_isRegular
    isRegular_aleph_one hc hJ color
  let I := {i : J // color i = a}
  let q : I → Pair f := fun i => p i.val.val
  have compat (i j : I) (h : i.val.val < j.val.val) (k : K)
      (hi : k ∈ (q i).supp) (hj : k ∈ (q j).supp) (b c : Bool) :
      (q i).val b k = (q j).val c k := by
    have hk : k ∈ Δ := by
      rw [← hΔ _ i.val.property _ j.val.property h.ne]
      exact Finset.mem_inter.mpr ⟨hi, hj⟩
    have hcol : (q i).val b k = (q j).val b k :=
      congrFun (congrFun (i.property.trans j.property.symm) ⟨k, hk⟩) b
    rw [hcol]
    have he := hp _ _ h k hi
    cases b <;> cases c <;> first | rfl | exact he | exact he.symm
  refine ⟨I, q, ha, fun i j hij k hi hj b c => ?_⟩
  rcases lt_trichotomy i.val.val j.val.val with h | h | h
  · exact compat i j h k hi hj b c
  · exact (hij (Subtype.ext (Subtype.ext h))).elim
  · exact (compat j i h k hj hi c b).symm

omit [CompactSpace Y] [T2Space Y] in
/-- A finite compatible list of prescriptions can be interpolated by a continuous
function on the Tychonoff domain. -/
private theorem realize [T35Space K] {I : Type} (p : I → Pair f)
    (h : ∀ i j, i ≠ j → ∀ k ∈ (p i).supp, k ∈ (p j).supp →
      ∀ b c, (p i).val b k = (p j).val c k)
    (a : I → Bool) (s : Finset I) :
    ∃ g : CpSpace K, ∀ i ∈ s, f g ∈ (p i).target (a i) := by
  classical
  let F := s.biUnion (fun i => (p i).supp)
  have hF : ∀ k : F, ∃ i ∈ s, k.val ∈ (p i).supp :=
    fun k => Finset.mem_biUnion.mp k.property
  choose i hi hmem using hF
  let v (k : K) : ℝ := if hk : k ∈ F then
    ((p (i ⟨k, hk⟩)).val (a (i ⟨k, hk⟩)) k : ℝ) else 0
  obtain ⟨g, hg⟩ := PointwiseFunctionSpace.exists_interpolant F.finite_toSet v
  refine ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, fun j hj => (p j).forces (a j) _ ?_⟩
  intro k hk
  let l : F := ⟨k, Finset.mem_biUnion.mpr ⟨j, hj, hk⟩⟩
  have hv : g.toFun k = ((p (i l)).val (a (i l)) k : ℝ) :=
    (hg k l.property).trans (dite_eq_left l.property)
  change g.toFun k = _
  rw [hv]
  by_cases he : i l = j
  · rw [he]
  · rw [h _ _ he k (hmem l) hk]

/-- If the image has no countable network, the compact target contains
uncountably many pairs of disjoint closed sets realizing every binary pattern. -/
theorem patterns [T35Space K] (hf : Continuous f) (hm : ¬ CountableNetwork (range f)) :
    ∃ (I : Type) (D : I → Bool → Set Y), ℵ₁ ≤ #I ∧ (∀ i b, IsClosed (D i b)) ∧
      (∀ i, Disjoint (D i false) (D i true)) ∧
      ∀ a : I → Bool, ∃ y, ∀ i, y ∈ D i (a i) := by
  obtain ⟨I, p, hI, h⟩ := many_pairs hf hm
  refine ⟨I, fun i => (p i).target, hI, fun i => (p i).closed, fun i => (p i).disj, ?_⟩
  have hreal (a : I → Bool) : ∃ y, ∀ i, y ∈ (p i).target (a i) := by
    have hn (s : Finset I) : (Set.univ ∩ ⋂ i ∈ s, (p i).target (a i)).Nonempty := by
      obtain ⟨g, hg⟩ := realize p h a s
      exact ⟨f g, mem_univ _, mem_iInter₂.mpr hg⟩
    obtain ⟨y, _, hy⟩ := isCompact_univ.inter_iInter_nonempty
      (fun i => (p i).target (a i)) (fun i => (p i).closed _) hn
    exact ⟨y, mem_iInter.mp hy⟩
  exact hreal

/-- A nonmetrizable compact Hausdorff image has at least `2 ^ ℵ₁` points. -/
theorem large_image [CompactSpace K] [T2Space K] (hf : Continuous f)
    (hs : Function.Surjective f) (hm : ¬ MetrizableSpace Y) : 2 ^ ℵ₁ ≤ #Y := by
  have hn : ¬ CountableNetwork (range f) := by
    intro h
    rw [hs.range_eq] at h
    obtain ⟨N, hc, hN⟩ := h.out
    have : CountableNetwork Y := by
      refine ⟨(fun A => Subtype.val '' A) '' N, hc.image _, ?_⟩
      intro y V hV hy
      obtain ⟨A, ha, hx, hs⟩ := hN ⟨y, mem_univ _⟩ _
        (hV.preimage continuous_subtypeVal) hy
      exact ⟨_, mem_image_of_mem _ ha, ⟨_, hx, rfl⟩, image_subset_iff.mpr hs⟩
    have : SecondCountableTopology Y := Cardinals.Standard.secondCountable_of_compact
    exact hm (by infer_instance)
  obtain ⟨I, D, hI, _, hd, hreal⟩ := patterns hf hn
  choose y hy using hreal
  have hi : Function.Injective y := by
    intro a b hab
    funext i
    have h₁ := hy a i
    have h₂ := hy b i
    rw [hab] at h₁
    cases ha : a i <;> cases hb : b i <;> try rfl
    · rw [ha] at h₁
      rw [hb] at h₂
      exact (Set.disjoint_left.mp (hd i) h₁ h₂).elim
    · rw [ha] at h₁
      rw [hb] at h₂
      exact (Set.disjoint_left.mp (hd i) h₂ h₁).elim
  have hle := mk_le_of_injective hi
  rw [mk_arrow, lift_id, lift_id, mk_bool] at hle
  exact (power_le_power_left (by norm_num) hI).trans hle

/-- The inequality `𝔠 < 2 ^ ℵ₁` suffices for metrizability in TBE-OP-0642. -/
theorem metrizable_of_luzin (h : (𝔠 : Cardinal.{0}) < 2 ^ ℵ₁) :
    TkachukCpVol4.CompactCardLeCCpCompactImageMetrizable := by
  rintro K Y _ _ _ _ _ hK _ _ ⟨f, hf, hs⟩
  by_contra hm
  exact h.not_ge ((large_image hf hs hm).trans
    ((mk_le_of_surjective hs).trans (cp_card_le hK)))

/-- The positive consistency side of TBE-OP-0642 under CH. -/
theorem metrizable_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TkachukCpVol4.CompactCardLeCCpCompactImageMetrizable :=
  metrizable_of_luzin (h.trans_lt (Cardinal.cantor _))

end TopologyByExample.OpenProblems.Resolved.CompactCpImages
