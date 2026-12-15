/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import all TopologyByExample.Spaces.DomainTheoryFrontierSpaces
import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Compact sets in the Hofmann–Lawson space

The diagonal argument of `HofmannLawsonSpace.not_locallyCompactSpace` only
uses the presence of a compact set over every point of some real interval.
Thus each compact set projects to a nowhere dense set. The Baire theorem
rules out σ-compactness. The projection is open, ruling out even a single
compact neighbourhood.

For rigidity, mark each point by finite chains encoding its membership
in a countable basis. The finite fork supports give common lower bounds.

The diagonal argument comes from David R. MacIver's
`Spaces/DomainTheoryFrontierSpaces.lean` (Antigravity).
Codex (OpenAI GPT-6) adapted this proof and wrote the new arguments under
the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.HofmannLawsonCovers

open FrontierMined HofmannLawsonSpace

private abbrev X := HofmannLawsonSpace
private abbrev I := Set.Icc (0 : ℝ) 1
private def π (p : X) : I := p.val.1

private theorem onto : Function.Surjective π := by
  intro x
  obtain ⟨y,_,_,hy⟩ := exists_matching_lowerOpenUnit x.val le_rfl zero_lt_one le_rfl
  exact ⟨⟨(x,y),hy⟩,rfl⟩

private theorem projection_open : IsOpenMap π := by
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  rintro _ ⟨x,hx,rfl⟩
  obtain ⟨W,hw,rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨V,O,hv,ho,hxv,hxo,hsub⟩ := isOpen_prod_iff.mp hw x.val.1 x.val.2 hx
  obtain ⟨a,ha,rfl⟩ := LowerOpenUnit.isOpen_iff.mp ho
  refine ⟨V,?_,hv,hxv⟩
  intro b hb
  obtain ⟨y,_,hy,hy'⟩ := exists_matching_lowerOpenUnit b.val le_rfl
    (x.val.2.val.property.1.trans hxo) ha.2
  exact ⟨⟨(b,y),hy'⟩,hsub ⟨hb,hy⟩,rfl⟩

private theorem small_projection {K : Set X} (hKcomp : IsCompact K) :
    ¬(interior (π '' K)).Nonempty := by
  rintro ⟨x₀,hx⟩
  let V := interior (π '' K)
  have hVopen : IsOpen V := isOpen_interior
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.1 hVopen x₀ hx
  let lo : ℝ := max 0 (x₀.val - ε / 2)
  let hi : ℝ := min 1 (x₀.val + ε / 2)
  have hlohi : lo < hi := by
    have h0 := x₀.property.1
    have h1 := x₀.property.2
    dsimp [lo, hi]
    simp only [max_lt_iff, lt_min_iff]
    exact ⟨⟨zero_lt_one, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  obtain ⟨c, hloc, hchi⟩ := exists_rat_btwn hlohi
  obtain ⟨d, hcd, hdhi⟩ := exists_rat_btwn hchi
  have hc0 : (0 : ℚ) ≤ c := by
    have : (0 : ℝ) ≤ c := le_trans (le_max_left _ _) (le_of_lt hloc)
    exact_mod_cast this
  have hd1 : d ≤ (1 : ℚ) := by
    have : (d : ℝ) ≤ 1 := le_trans (le_of_lt hdhi) (min_le_left _ _)
    exact_mod_cast this
  have hcd_sub : ∀ x : ℝ, (c : ℝ) ≤ x → x ≤ (d : ℝ) →
      ∃ hx : x ∈ Set.Icc (0 : ℝ) 1, (⟨x, hx⟩ : Set.Icc (0 : ℝ) 1) ∈ V := fun x hcx hxd ↦ by
    have h0x : 0 ≤ x := le_trans (le_trans (le_max_left _ _) (le_of_lt hloc)) hcx
    have hx1 : x ≤ 1 := le_trans hxd (le_trans (le_of_lt hdhi) (min_le_left _ _))
    refine ⟨⟨h0x, hx1⟩, hεsub ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    have hlo2 : x₀.val - ε / 2 < x :=
      lt_of_le_of_lt (le_max_right _ _) (lt_of_lt_of_le hloc hcx)
    have hhi2 : x < x₀.val + ε / 2 :=
      lt_of_le_of_lt hxd (lt_of_lt_of_le hdhi (min_le_right _ _))
    constructor <;> linarith
  let F : ℚ → Closeds ℝ := fun q ↦
    ⟨Subtype.val '' ((fun p : HofmannLawsonSpace ↦ p.val.1) ''
        (K ∩ {p | (q : ℝ) ≤ p.val.2.val.val})),
      ((isClosed_proj_ge hKcomp q).isCompact.image continuous_subtypeVal).isClosed⟩
  let param₀ : HLParam := (⟨(c, d), Rat.cast_lt.1 hcd, hc0, hd1⟩, F)
  obtain ⟨a, ha⟩ := hlParam_surjective param₀
  let x : ℝ := hlDiagPt a
  have hx_mem : x ∈ Set.Icc (c : ℝ) (d : ℝ) := by
    have hmem := hlDiagPt_mem_interval a
    simp only [hlInterval, ha, param₀] at hmem
    exact hmem
  obtain ⟨hx01, hxV⟩ := hcd_sub x hx_mem.1 hx_mem.2
  let x' : Set.Icc (0 : ℝ) 1 := ⟨x, hx01⟩
  have hfib_ne : ∃ p ∈ K, p.val.1 = x' := interior_subset hxV
  obtain ⟨p, hpK, hpx, hpmax⟩ := exists_max_fibre_of_isCompact hKcomp hfib_ne
  have hF_iff : ∀ q : ℚ, x ∈ (F q).carrier ↔ (q : ℝ) ≤ p.val.2.val.val := fun q ↦ by
    constructor
    · rintro ⟨_, ⟨p₁, ⟨hp₁K, hqle⟩, rfl⟩, hp₁x⟩
      have hEq : p₁.val.1 = x' := Subtype.ext hp₁x
      exact le_trans hqle (hpmax p₁ hp₁K hEq)
    · intro hle
      exact ⟨x', ⟨p, ⟨hpK, hle⟩, hpx⟩, rfl⟩
  have hrat_iff : (∃ q : ℚ, (q : ℝ) = p.val.2.val.val) ↔ IsRatVal F x := by
    constructor
    · rintro ⟨q, hq⟩
      refine ⟨q, (hF_iff q).2 (le_of_eq hq), fun r hqr hmem ↦ ?_⟩
      have hle : (r : ℝ) ≤ p.val.2.val.val := (hF_iff r).1 hmem
      rw [← hq] at hle
      exact not_lt_of_ge hle (Rat.cast_lt.2 hqr)
    · rintro ⟨q, hqF, hqmax⟩
      refine ⟨q, le_antisymm ((hF_iff q).1 hqF) ?_⟩
      by_contra hlt
      push Not at hlt
      obtain ⟨r, hqr, hrp⟩ := exists_rat_btwn hlt
      exact hqmax r (Rat.cast_lt.1 hqr) ((hF_iff r).2 (le_of_lt hrp))
  have hdiag : x ∈ hofmannLawsonDiagSet ↔ ¬ IsRatVal F x := by
    have := hlDiagPt_mem_hlDiagA_iff a
    simpa only [x, ha, param₀] using this
  have hprop : x ∈ hofmannLawsonDiagSet ↔ ∃ q : ℚ, (q : ℝ) = p.val.2.val.val := by
    have := p.prop
    rwa [hpx] at this
  exact iff_not_self (hrat_iff.symm.trans (hprop.symm.trans hdiag))

private theorem not_sigma : ¬SigmaCompactSpace X := by
  intro _
  have hc : Continuous π := continuous_fst.comp isEmbedding_val.continuous
  have ho (n : ℕ) : IsClosed (π '' compactCovering X n) :=
    ((isCompact_compactCovering X n).image hc).isClosed
  have he : (⋃ n, π '' compactCovering X n) = univ := by
    rw [← image_iUnion, iUnion_compactCovering, image_univ, onto.range_eq]
  obtain ⟨n,hn⟩ := nonempty_interior_of_iUnion_of_closed ho he
  exact small_projection (isCompact_compactCovering X n) hn

private theorem not_weak : ¬WeaklyLocallyCompactSpace X := by
  intro _
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨K,hk,hn⟩ := exists_compact_mem_nhds x
  obtain ⟨U,hs,ho,hx⟩ := mem_nhds_iff.mp hn
  exact small_projection hk ⟨π x,(projection_open _ ho).subset_interior_iff.mpr
    (image_mono hs) (mem_image_of_mem _ hx)⟩

private abbrev F := WithTopology ℝ ⊤
private abbrev Arcs := ClosedExtension X × F

private theorem large : ¬CardinalityLessThanContinuum F := by
  unfold CardinalityLessThanContinuum
  rw [Cardinal.mk_congr (WithTopology.equiv ℝ ⊤),Cardinal.mk_real]
  exact lt_irrefl _

local instance : HasGenericPoint (ClosedExtension X) := ClosedExtension.hasGenericPoint
local instance : LocallyPathConnectedSpace (ClosedExtension X) :=
  HasGenericPoint.locally_path_connected
local instance : ContractibleSpace (ClosedExtension X) := HasGenericPoint.contractible

local instance : CoreCompactSpace F := by
  have : BSpace F := bSpace_of_alexandrovDiscrete
  have : CSpace F := cSpace_of_bSpace
  have : LocallyCompactSpace F := locallyCompactSpace_of_cSpace
  exact coreCompactSpace_of_locallyCompactSpace

local instance : InjectivelyPathConnectedSpace Arcs :=
  injectivelyPathConnectedSpace_prod_indiscrete_of_not_small large

local instance : LocallyInjectivelyPathConnectedSpace Arcs :=
  locallyInjectivelyPathConnectedSpace_prod_indiscrete_of_not_small large

private theorem arcs_bad : ¬WeaklyLocallyCompactSpace Arcs :=
  fun h ↦ not_weak (ClosedExtension.weaklyLocallyCompactSpace_iff.mp
    (weaklyLocallyCompactSpace_prod_iff.mp h).1)

/-- TBE-OP-10745. Lindelöf and core compact without σ-compactness. -/
public theorem op10745 : Curated100Frontier10745 :=
  ⟨X,inferInstance,inferInstance,inferInstance,not_sigma⟩

/-- TBE-OP-10746. The same example is second countable. -/
public theorem op10746 : Curated100Frontier10746 :=
  ⟨X,inferInstance,inferInstance,inferInstance,not_sigma⟩

/-- TBE-OP-10837. The same example is hereditarily Lindelöf. -/
public theorem op10837 : Curated100Frontier10837 :=
  ⟨X,inferInstance,inferInstance,inferInstance,not_sigma⟩

/-- TBE-OP-10931. The extra indiscrete coordinate allows injective paths. -/
public theorem op10931 : Curated100Frontier10931 :=
  ⟨Arcs,inferInstance,inferInstance,inferInstance,arcs_bad⟩

/-- TBE-OP-10970. Local arc connectedness without local compactness. -/
public theorem op10970 : Curated100Frontier10970 :=
  ⟨Arcs,inferInstance,inferInstance,inferInstance,fun _ ↦ arcs_bad inferInstance⟩

/-- TBE-OP-10971. The same space fails even weak local compactness. -/
public theorem op10971 : Curated100Frontier10971 :=
  ⟨Arcs,inferInstance,inferInstance,inferInstance,arcs_bad⟩


/-! ### Directed systems of finite markers -/

noncomputable section

/-- The nth bit of the basis code of x is the parity of length. -/
private abbrev Label := X × ℕ
private theorem basis_exists : ∃ B : ℕ → Set X, IsTopologicalBasis (range B) := by
  let B := countableBasis X
  have h : B.Nonempty := by
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    obtain ⟨U,hu,-⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open (mem_univ x)
      isOpen_univ
    exact ⟨U,hu⟩
  obtain ⟨f,hf⟩ := (countable_countableBasis X).exists_eq_range h
  exact ⟨f,hf ▸ isBasis_countableBasis X⟩

private def basis := basis_exists.choose

private theorem basis_good : IsTopologicalBasis (range basis) := basis_exists.choose_spec

open scoped Classical in
private def height (b : Label) : ℕ := 2 * b.2 + if b.1 ∈ basis b.2 then 1 else 0

private inductive Mark where
  | stem (b : Label) (k : Fin (height b + 1))
  | fork (s : Set Label) (hf : s.Finite) (hm : ¬s.Subsingleton)

namespace Mark

private def supp : Mark → Set Label
  | stem b _ => {b}
  | fork s _ _ => s

private def level : Mark → ℕ
  | stem _ k => k.val
  | fork _ _ _ => 0

private theorem finite (m : Mark) : m.supp.Finite := by
  cases m with
  | stem => exact finite_singleton _
  | fork _ h _ => exact h

private theorem nonempty (m : Mark) : m.supp.Nonempty := by
  cases m with
  | stem => exact singleton_nonempty _
  | fork s _ h => exact Set.not_subsingleton_iff.mp h |>.nonempty

private def below (m n : Mark) := n.supp ⊆ m.supp ∧ (m.supp.Subsingleton → n.level ≤ m.level)

private theorem refl (m : Mark) : m.below m := ⟨subset_rfl,fun _ ↦ le_rfl⟩

private theorem trans {m n r : Mark} (h : m.below n) (k : n.below r) : m.below r :=
  ⟨k.1.trans h.1, fun hs ↦ (k.2 (hs.anti h.1)).trans (h.2 hs)⟩

private theorem antisymm {m n : Mark} (h : m.below n) (k : n.below m) : m = n := by
  have he := Subset.antisymm k.1 h.1
  cases m with
  | stem b i =>
    cases n with
    | stem c j =>
      obtain rfl := singleton_eq_singleton_iff.mp he
      exact congrArg _ (Fin.ext (le_antisymm (k.2 (subsingleton_singleton))
        (h.2 subsingleton_singleton)))
    | fork s _ hs => exact (hs (subsingleton_singleton.anti h.1)).elim
  | fork s _ hs =>
    cases n with
    | stem => exact (hs (subsingleton_singleton.anti k.1)).elim
    | fork t _ _ =>
      change s = t at he
      subst t
      rfl

private def tip (b : Label) : Mark := stem b 0

private theorem tip_iff {m : Mark} {b : Label} : m.below (tip b) ↔ b ∈ m.supp :=
  ⟨fun h ↦ h.1 (mem_singleton _),fun h ↦ ⟨singleton_subset_iff.mpr h,fun _ ↦ Nat.zero_le _⟩⟩

private theorem lower (m n : Mark) : ∃ r : Mark, r.below m ∧ r.below n := by
  by_cases h : (m.supp ∪ n.supp).Subsingleton
  · obtain ⟨b,hb⟩ := m.nonempty
    have all (r : Mark) (hr : r.supp ⊆ m.supp ∪ n.supp) :
        (stem b (Fin.last _)).below r := by
      have he : r.supp ⊆ {b} := fun _ hx ↦ h (hr hx) (Or.inl hb)
      refine ⟨he,fun _ ↦ ?_⟩
      cases r with
      | stem c j =>
        obtain rfl : c = b := he (mem_singleton _)
        exact Nat.le_of_lt_succ j.isLt
      | fork => exact Nat.zero_le _
    exact ⟨_,all _ subset_union_left,all _ subset_union_right⟩
  · exact ⟨fork _ (m.finite.union n.finite) h,⟨subset_union_left,fun he ↦ (h he).elim⟩,
      ⟨subset_union_right,fun he ↦ (h he).elim⟩⟩

end Mark

private inductive Space where
  | old (x : X)
  | mark (m : Mark)

open Space

private def traceSet : Space → Set X
  | old x => {x}
  | mark m => Prod.fst '' m.supp

private theorem finite_trace (p : Space) : (traceSet p).Finite := by
  cases p with
  | old => exact finite_singleton _
  | mark m => exact m.finite.image _

private instance : TopologicalSpace Space where
  IsOpen S := IsOpen (old ⁻¹' S) ∧ ∀ m, mark m ∈ S →
    traceSet (mark m) ⊆ old ⁻¹' S ∧ ∀ n, m.below n → mark n ∈ S
  isOpen_univ := ⟨isOpen_univ,fun _ _ ↦ ⟨subset_univ _,fun _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ ha hb := ⟨ha.1.inter hb.1,fun m hm ↦
    ⟨subset_inter (ha.2 m hm.1).1 (hb.2 m hm.2).1,
      fun n hn ↦ ⟨(ha.2 m hm.1).2 n hn,(hb.2 m hm.2).2 n hn⟩⟩⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    intro m hm
    obtain ⟨U,hu,hm'⟩ := mem_sUnion.mp hm
    obtain ⟨hs,hk⟩ := (h U hu).2 m hm'
    exact ⟨fun _ hx ↦ subset_sUnion_of_mem hu (hs hx),
      fun n hn ↦ subset_sUnion_of_mem hu (hk n hn)⟩


private def rises : Space → Mark → Prop
  | old _, _ => False
  | mark m, n => m.below n

private def patch (p : Space) (U : Set X) : Set Space :=
  {q | match q with
       | old x => x ∈ U
       | mark n => rises p n}

private theorem open_patch (p : Space) {U : Set X} (ho : IsOpen U) (h : traceSet p ⊆ U) :
    IsOpen (patch p U) := by
  refine ⟨ho,fun m hm ↦ ?_⟩
  cases p with
  | old => exact False.elim hm
  | mark b =>
    change b.below m at hm
    exact ⟨Subset.trans (image_mono hm.1) h, fun _ hk ↦ Mark.trans hm hk⟩

private theorem mem_patch (p : Space) {U : Set X} (h : traceSet p ⊆ U) :
    p ∈ patch p U := by
  cases p with
  | old => exact h (mem_singleton _)
  | mark m => exact m.refl

private theorem above {p : Space} {S : Set Space} (ho : IsOpen S) (hp : p ∈ S) :
    traceSet p ⊆ old ⁻¹' S ∧ ∀ n, rises p n → mark n ∈ S := by
  cases p with
  | old => exact ⟨singleton_subset_iff.mpr hp,fun _ h ↦ False.elim h⟩
  | mark m => exact ho.2 m hp

private instance : CoreCompactSpace Space where
  exists_wayBelowOpen S ho p hp := by
    classical
    let U := old ⁻¹' S
    have hu : IsOpen U := ho.1
    have hs := (above ho hp).1
    have pick (x : X) : ∃ B : Set X, IsOpen B ∧
        (x ∈ traceSet p → x ∈ B ∧ WayBelowOpen B U) := by
      by_cases h : x ∈ traceSet p
      · obtain ⟨B,hb,hx,hw⟩ := CoreCompactSpace.exists_wayBelowOpen U hu x (hs h)
        exact ⟨B,hb,fun _ ↦ ⟨hx,hw⟩⟩
      exact ⟨∅,isOpen_empty,fun hx ↦ (h hx).elim⟩
    choose B hb hw using pick
    let F := (finite_trace p).toFinset
    let V := ⋃ x ∈ F, B x
    have hV : IsOpen V := isOpen_biUnion fun x _ ↦ hb x
    have htr : traceSet p ⊆ V := fun x hx ↦
      mem_iUnion₂.mpr ⟨x,(finite_trace p).mem_toFinset.mpr hx,(hw x hx).1⟩
    have hv : WayBelowOpen V U :=
      WayBelowOpen.mono subset_rfl
        (wayBelowOpen_biUnion (s := F) (U := fun _ ↦ U)
          fun x h ↦ (hw x ((finite_trace p).mem_toFinset.mp h)).2)
        (iUnion₂_subset fun _ _ ↦ subset_rfl)
    refine ⟨patch p V,open_patch p hV htr,mem_patch p htr,?_,?_⟩
    · rintro (x|n) hx
      · exact hv.1 hx
      · exact (above ho hp).2 n hx
    intro C hc hcov
    obtain ⟨A,ha,hpa⟩ := mem_sUnion.mp (hcov hp)
    have hcov' : U ⊆ ⋃₀ (preimage old '' C) := by
      intro x hx
      obtain ⟨W,hW,hx'⟩ := mem_sUnion.mp (hcov hx)
      exact mem_sUnion.mpr ⟨_,⟨W,hW,rfl⟩,hx'⟩
    obtain ⟨D,hd,hf,hs'⟩ := hv.2 _ (by rintro _ ⟨W,hW,rfl⟩; exact (hc W hW).1) hcov'
    obtain ⟨E,he,hfe,rfl⟩ := hf.exists_subset_finite_image_eq hd
    refine ⟨insert A E,insert_subset ha he,hfe.insert _,?_⟩
    rintro (x|m) hx
    · obtain ⟨_,⟨W,hW,rfl⟩,hx'⟩ := mem_sUnion.mp (hs' hx)
      exact mem_sUnion.mpr ⟨W,mem_insert_of_mem _ hW,hx'⟩
    · exact mem_sUnion.mpr ⟨A,mem_insert _ _,(above (hc A ha) hpa).2 _ hx⟩

private theorem mark_le {m n : Mark} : SpecLE (mark m) (mark n) ↔ m.below n := by
  rw [specLE_iff_forall_isOpen]
  exact ⟨fun h ↦ h _ (open_patch (mark m) isOpen_univ (subset_univ _)) m.refl,
    fun h _ ho hm ↦ (ho.2 _ hm).2 _ h⟩

private theorem old_le {x y : X} : SpecLE (old x) (old y) ↔ SpecLE x y := by
  rw [specLE_iff_forall_isOpen,specLE_iff_forall_isOpen]
  exact ⟨fun h U ho hx ↦ h _ (open_patch (old x) ho (singleton_subset_iff.mpr hx)) hx,
    fun h _ ho hx ↦ h _ ho.1 hx⟩

private theorem tip_le {b : Label} {x : X} :
    SpecLE (mark (Mark.tip b)) (old x) ↔ SpecLE b.1 x := by
  rw [specLE_iff_forall_isOpen,specLE_iff_forall_isOpen]
  constructor
  · intro h U ho hb
    exact h _ (open_patch (mark (Mark.tip b)) ho
      (by simpa [traceSet, Mark.tip, Mark.supp] using hb)) (Mark.refl _)
  · intro h U ho hb
    exact h _ ho.1 ((ho.2 _ hb).1 (mem_image_of_mem _ (mem_singleton b)))

private instance : UltraconnectedSpace Space where
  closure_inter_closure_nonempty x y := by
    have below (z : Space) : ∃ m : Mark, SpecLE (mark m) z := by
      cases z with
      | old x => exact ⟨Mark.tip (x,0),tip_le.mpr (specLE_refl _)⟩
      | mark m => exact ⟨m,specLE_refl _⟩
    obtain ⟨m,hm⟩ := below x
    obtain ⟨n,hn⟩ := below y
    obtain ⟨r,hr,hr'⟩ := Mark.lower m n
    exact ⟨mark r,(mark_le.mpr hr).trans hm,(mark_le.mpr hr').trans hn⟩


private instance : NormalSpace Space where
  normal S T hs ht hd := by
    rcases S.eq_empty_or_nonempty with rfl | ⟨x,hx⟩
    · exact ⟨∅,univ,isOpen_empty,isOpen_univ,subset_rfl,subset_univ _,(disjoint_empty _).symm⟩
    rcases T.eq_empty_or_nonempty with rfl | ⟨y,hy⟩
    · exact ⟨univ,∅,isOpen_univ,isOpen_empty,subset_univ _,subset_rfl,disjoint_empty _⟩
    obtain ⟨z,hz,hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
    exact (disjoint_left.mp hd (closure_minimal (singleton_subset_iff.mpr hx) hs hz)
      (closure_minimal (singleton_subset_iff.mpr hy) ht hz')).elim

private theorem open_box {U : Set X} (hu : IsOpen U) :
    IsOpen {p : Space | traceSet p ⊆ U} := by
  constructor
  · simpa [preimage,traceSet] using hu
  intro m hm
  refine ⟨fun x hx ↦ singleton_subset_iff.mpr (hm hx),fun n hn ↦ ?_⟩
  exact Subset.trans (image_mono hn.1) hm

private theorem compact_trace {K : Set Space} (hk : IsCompact K) :
    IsCompact (⋃ p ∈ K, traceSet p) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  let B := fun s : Finset ι ↦ {p : Space | traceSet p ⊆ ⋃ i ∈ s, U i}
  have hb : K ⊆ ⋃ s, B s := by
    intro p hp
    obtain ⟨s,hs⟩ := (finite_trace p).isCompact.elim_finite_subcover U ho
      ((subset_biUnion_of_mem hp).trans hcov)
    exact mem_iUnion.mpr ⟨s,hs⟩
  obtain ⟨F,hf⟩ := hk.elim_finite_subcover B
    (fun _ ↦ open_box (isOpen_biUnion fun i _ ↦ ho i)) hb
  refine ⟨F.biUnion id,fun x hx ↦ ?_⟩
  obtain ⟨p,hp,hx'⟩ := mem_iUnion₂.mp hx
  obtain ⟨s,hs,hps⟩ := mem_iUnion₂.mp (hf hp)
  obtain ⟨i,hi,hxi⟩ := mem_iUnion₂.mp (hps hx')
  exact mem_iUnion₂.mpr ⟨i,Finset.mem_biUnion.mpr ⟨s,hs,hi⟩,hxi⟩

private theorem space_bad : ¬WeaklyLocallyCompactSpace Space := by
  intro _
  apply not_weak
  constructor
  intro x
  obtain ⟨K,hc,hn⟩ := exists_compact_mem_nhds (old x)
  obtain ⟨U,hu,ho,hx⟩ := mem_nhds_iff.mp hn
  exact ⟨_,compact_trace hc, Filter.mem_of_superset (ho.1.mem_nhds hx)
    (fun y hy ↦ mem_iUnion₂.mpr ⟨old y,hu hy,mem_singleton y⟩)⟩

/-- TBE-OP-10575. The finite markers make all nonempty closed sets intersect. -/
public theorem op10575 : Curated100Frontier10575 :=
  ⟨Space,inferInstance,inferInstance,inferInstance,space_bad⟩

/-- TBE-OP-10748. Every pair of points has a common specialization. -/
public theorem op10748 : Curated100Frontier10748 :=
  ⟨Space,inferInstance,inferInstance,inferInstance,space_bad⟩


/-! ### Rigidity -/

private def marked (p : Space) : Prop :=
  ∃ U : Set Space, IsOpen U ∧ p ∈ U ∧ ∀ q ∈ U, SpecLE q p → q = p

private theorem marked_mark (m : Mark) : marked (mark m) := by
  refine ⟨_,open_patch (mark m) isOpen_univ (subset_univ _),m.refl,?_⟩
  rintro (x|n) hn h
  · have h' := specLE_iff_forall_isOpen.mp h _
      (open_patch (old x) isOpen_univ (subset_univ _)) trivial
    exact False.elim h'
  exact congrArg mark (Mark.antisymm (mark_le.mp h) hn)

private theorem unmarked (x : X) : ¬marked (old x) := by
  rintro ⟨U,ho,hx,h⟩
  obtain ⟨W,hw,he⟩ := isOpen_induced_iff.mp ho.1
  have hx' : x.val ∈ W := show x ∈ HofmannLawsonSpace.val ⁻¹' W from he.symm ▸ hx
  obtain ⟨V,O,-,ho',hxv,hxo,hs⟩ := isOpen_prod_iff.mp hw _ _ hx'
  obtain ⟨a,ha,rfl⟩ := LowerOpenUnit.isOpen_iff.mp ho'
  obtain ⟨y,hy,hy',hp⟩ := exists_matching_lowerOpenUnit x.val.1.val
    x.val.2.val.property.1.le hxo ha.2
  let z : X := ⟨(x.val.1,y),hp⟩
  have hz : z ∈ old ⁻¹' U := he ▸ (show z ∈ HofmannLawsonSpace.val ⁻¹' W from hs ⟨hxv,hy'⟩)
  have hz' : SpecLE z x := specLE_iff.mpr ⟨rfl,hy.le⟩
  have heq : z = x := old.inj (h _ hz (old_le.mpr hz'))
  exact hy.ne (congrArg (fun w : X ↦ w.val.2.val.val) heq.symm)

private theorem move_marked (e : Space ≃ₜ Space) {p : Space} (hp : marked p) :
    marked (e p) := by
  obtain ⟨U,hu,hp,h⟩ := hp
  refine ⟨_,hu.preimage e.symm.continuous,by simpa using hp,fun q hq h' ↦ ?_⟩
  have hl := h'.map e.symm.continuous
  rw [e.symm_apply_apply] at hl
  exact e.symm.injective (by simpa using h _ hq hl)

private theorem move_old (e : Space ≃ₜ Space) (x : X) : ∃ y : X, e (old x) = old y := by
  cases h : e (old x) with
  | old y => exact ⟨y,rfl⟩
  | mark m =>
    have hm := move_marked e.symm (marked_mark m)
    rw [← h,e.symm_apply_apply] at hm
    exact (unmarked x hm).elim

private theorem move_mark (e : Space ≃ₜ Space) (m : Mark) :
    ∃ n : Mark, e (mark m) = mark n := by
  have hm := move_marked e (marked_mark m)
  cases h : e (mark m) with
  | mark n => exact ⟨n,rfl⟩
  | old y => exact (unmarked y (h ▸ hm)).elim

private theorem action (e : Space ≃ₜ Space) :
    ∃ g : Mark ≃ Mark, (∀ m, e (mark m) = mark (g m)) ∧
      ∀ m n, (g m).below (g n) ↔ m.below n := by
  choose f hf using move_mark e
  choose r hr using move_mark e.symm
  have hl : Function.LeftInverse r f := fun m ↦ mark.inj <| by rw [← hr,← hf,e.symm_apply_apply]
  have hri : Function.RightInverse r f := fun m ↦ mark.inj <| by rw [← hf,← hr,e.apply_symm_apply]
  refine ⟨⟨f,r,hl,hri⟩,hf,fun m n ↦ ?_⟩
  change (f m).below (f n) ↔ _
  rw [← mark_le,← mark_le,← hf,← hf]
  exact ⟨fun h ↦ by simpa using h.map e.symm.continuous,fun h ↦ h.map e.continuous⟩

namespace Mark

private theorem tip_character (m : Mark) :
    (∀ q, m.below q → q = m) ↔ ∃ b, m = tip b := by
  constructor
  · intro h
    obtain ⟨b,hb⟩ := m.nonempty
    exact ⟨b,(h _ (tip_iff.mpr hb)).symm⟩
  rintro ⟨b,rfl⟩ q h
  apply antisymm _ h
  obtain ⟨c,hc⟩ := q.nonempty
  obtain rfl : c = b := h.1 hc
  exact tip_iff.mpr hc

private theorem iso_tip {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) (b : Label) :
    ∃ c : Label, g (tip b) = tip c := by
  apply (tip_character _).mp
  intro q hq
  obtain ⟨m,rfl⟩ := g.surjective q
  exact congrArg g ((tip_character _).mpr ⟨b,rfl⟩ m ((hg _ _).mp hq))

private theorem same_branch {m : Mark} {b : Label} :
    m.supp = {b} ↔ ∃ j, m = stem b j := by
  constructor
  · intro h
    cases m with
    | stem c j =>
      obtain rfl : c = b := singleton_eq_singleton_iff.mp h
      exact ⟨j,rfl⟩
    | fork s hf hs =>
      change s = {b} at h
      exact (hs (h.symm ▸ subsingleton_singleton)).elim
  rintro ⟨j,rfl⟩
  rfl

private theorem stem_inj {b : Label} : Function.Injective (stem b) := by
  intro i j h
  exact Fin.ext (congrArg level h)

private theorem carry_axis {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) {b c : Label}
    (h : g (tip b) = tip c) (i : Fin (height b + 1)) :
    ∃ j, g (stem b i) = stem c j := by
  apply same_branch.mp
  ext d
  rw [← tip_iff]
  obtain ⟨m,hm⟩ := g.surjective (tip d)
  obtain ⟨a,rfl⟩ := (tip_character m).mp (by
    intro q hq
    apply g.injective
    apply (tip_character _).mpr ⟨d,hm⟩
    exact (hg _ _).mpr hq)
  rw [← hm,hg,tip_iff]
  change a ∈ ({b} : Set Label) ↔ d ∈ ({c} : Set Label)
  constructor
  · rintro (rfl : a = b)
    exact singleton_eq_singleton_iff.mp (congrArg supp (hm.symm.trans h))
  intro hd
  have he := g.injective (hm.trans ((congrArg tip (show d = c from hd)).trans h.symm))
  exact singleton_eq_singleton_iff.mp (congrArg supp he)


private theorem inverse_order {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) (m n) :
    (g.symm m).below (g.symm n) ↔ m.below n := by
  rw [← hg]
  simp

private theorem same_height {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) {b c : Label}
    (h : g (tip b) = tip c) : height b = height c := by
  choose f hf using carry_axis hg h
  choose r hr using carry_axis (inverse_order hg) (g.symm_apply_eq.mpr h.symm)
  have hi : Function.Injective f := fun i j e ↦ stem_inj (g.injective
    ((hf i).trans ((congrArg _ e).trans (hf j).symm)))
  have hj : Function.Injective r := fun i j e ↦ stem_inj (g.symm.injective
    ((hr i).trans ((congrArg _ e).trans (hr j).symm)))
  simpa using le_antisymm (Fintype.card_le_of_injective f hi) (Fintype.card_le_of_injective r hj)

private theorem stem_increases {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) {b : Label}
    (h : g (tip b) = tip b) (i : Fin (height b + 1)) :
    (g (stem b i)).below (stem b i) := by
  choose f hf using carry_axis hg h
  have hm : StrictMono f := by
    intro a c hlt
    have hle : (g (stem b c)).below (g (stem b a)) :=
      (hg _ _).mpr ⟨subset_rfl,fun _ ↦ hlt.le⟩
    rw [hf,hf] at hle
    refine lt_of_le_of_ne (hle.2 subsingleton_singleton) fun he ↦ hlt.ne ?_
    exact stem_inj (g.injective ((hf a).trans ((congrArg _ he).trans (hf c).symm)))
  rw [hf]
  exact ⟨subset_rfl,fun _ ↦ hm.le_apply⟩

private theorem rigid {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) (ht : ∀ b, g (tip b) = tip b)
    (m : Mark) : g m = m := by
  have hs : (g m).supp = m.supp := by
    ext b
    rw [← tip_iff, ← tip_iff, ← ht b, hg, ht]
  cases m with
  | stem b j =>
    apply antisymm (stem_increases hg (ht b) j)
    rw [← inverse_order hg, g.symm_apply_apply]
    exact stem_increases (inverse_order hg) (g.symm_apply_eq.mpr (ht b).symm) j
  | fork s hf h =>
    exact antisymm ⟨hs.ge,fun hh ↦ (h (hh.anti hs.ge)).elim⟩ ⟨hs.le,fun hh ↦ (h hh).elim⟩

end Mark

private theorem code_eq {b c : Label} (h : height b = height c) :
    b.2 = c.2 ∧ (b.1 ∈ basis b.2 ↔ c.1 ∈ basis c.2) := by
  unfold height at h
  split_ifs at h <;> constructor <;> first | omega | tauto

private theorem xeq {x y : X} (h : SpecLE x y) (k : SpecLE y x) : x = y := by
  apply HofmannLawsonSpace.ext
  apply Prod.ext (specLE_iff.mp h).1
  exact LowerOpenUnit.ext (Subtype.ext (le_antisymm (specLE_iff.mp k).2 (specLE_iff.mp h).2))

private theorem tip_image (e : Space ≃ₜ Space) {b c : Label} {y : X}
    (ht : e (mark (Mark.tip b)) = mark (Mark.tip c)) (hy : e (old b.1) = old y) : c.1 = y := by
  have h := (tip_le.mpr (specLE_refl b.1)).map e.continuous
  rw [ht,hy] at h
  obtain ⟨x,hx⟩ := move_old e.symm c.1
  have k := (tip_le.mpr (specLE_refl c.1)).map e.symm.continuous
  rw [← ht,e.symm_apply_apply,hx] at k
  have hl := (old_le.mpr (tip_le.mp k)).map e.continuous
  rw [hy,← hx,e.apply_symm_apply] at hl
  exact xeq (tip_le.mp h) (old_le.mp hl)

private theorem by_basis {x y : X} (h : ∀ n, x ∈ basis n → y ∈ basis n) :
    SpecLE x y := by
  apply specLE_iff_forall_isOpen.mpr
  intro U hu hx
  obtain ⟨_,⟨n,rfl⟩,hn,hs⟩ := basis_good.exists_subset_of_mem_open hx hu
  exact hs (h n hn)

private instance : RigidSpace Space where
  out e := by
    obtain ⟨g,hg,ho⟩ := action e
    have old_fixed (x : X) : e (old x) = old x := by
      obtain ⟨y,hy⟩ := move_old e x
      have coded (n : ℕ) : x ∈ basis n ↔ y ∈ basis n := by
        obtain ⟨c,hc⟩ := Mark.iso_tip ho (x,n)
        have hy' := tip_image e ((hg _).trans (congrArg mark hc)) hy
        obtain ⟨he,hh⟩ := code_eq (Mark.same_height ho hc)
        rw [hy',← he] at hh
        exact hh
      exact hy.trans (congrArg old (xeq (by_basis fun n ↦ (coded n).mpr)
        (by_basis fun n ↦ (coded n).mp)))
    have tip_fixed (b : Label) : g (Mark.tip b) = Mark.tip b := by
      obtain ⟨c,hc⟩ := Mark.iso_tip ho b
      have h := tip_image e ((hg _).trans (congrArg mark hc)) (old_fixed b.1)
      exact hc.trans (congrArg _ (Prod.ext h (code_eq (Mark.same_height ho hc)).1.symm))
    ext p
    cases p with
    | old x => exact old_fixed x
    | mark m => exact (hg m).trans (congrArg mark (Mark.rigid ho tip_fixed m))

/-- TBE-OP-10972. The marker chains force rigidity. -/
public theorem op10972 : Curated100Frontier10972 :=
  ⟨Space,inferInstance,inferInstance,inferInstance,space_bad⟩

/-- TBE-OP-10974. The rigid space is not locally compact. -/
public theorem op10974 : Curated100Frontier10974 :=
  ⟨Space,inferInstance,inferInstance,inferInstance,fun _ ↦ space_bad inferInstance⟩

/-- TBE-OP-11016. The same example is ultraconnected. -/
public theorem op11016 : Curated100Frontier11016 :=
  ⟨Space,inferInstance,inferInstance,inferInstance,space_bad⟩

end

end TopologyByExample.OpenProblems.Solutions.HofmannLawsonCovers
