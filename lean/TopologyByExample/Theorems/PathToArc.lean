/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.SparseTwin019

/-!
# `TopologyByExample.Theorems.PathToArc`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.PathLoopErasure
section _Consolidated_001

/-!
# Closed domains for path loop erasure

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample
namespace PathLoopErasure

variable {L X : Type*} [LinearOrder L]

/-- Endpoints of every gap in a domain have the same image. -/
def EqualGapEnds (f : L → X) (K : Set L) : Prop :=
  ∀ a ∈ K, ∀ b ∈ K, a ≤ b → (∀ t ∈ K, a < t → t < b → False) → f a = f b

/-- On a densely ordered domain, there are no nontrivial gaps in the whole space. -/
theorem equalGapEnds_univ [DenselyOrdered L] (f : L → X) : EqualGapEnds f univ := by
  intro a _ b _ hab hgap
  have he : a = b := le_antisymm hab (le_of_not_gt (by
    intro hab'
    obtain ⟨t, hat, htb⟩ := exists_between hab'
    exact hgap t (mem_univ t) hat htb))
  exact congrArg f he

/-- Deleting the interior of a loop preserves equality at gap endpoints. -/
theorem EqualGapEnds.erase {f : L → X} {K : Set L} (hK : EqualGapEnds f K)
    {a b : L} (ha : a ∈ K) (hb : b ∈ K) (hab : a ≤ b) (he : f a = f b) :
    EqualGapEnds f (K \ Ioo a b) := by
  intro u hu v hv huv hgap
  by_cases hua : u ≤ a
  · by_cases hva : v ≤ a
    · apply hK u hu.1 v hv.1 huv
      intro t ht hut htv
      exact hgap t ⟨ht, fun h ↦ (not_lt_of_ge (le_trans (le_of_lt htv) hva)) h.1⟩ hut htv
    · have hav : a < v := lt_of_not_ge hva
      have hbv : b ≤ v := le_of_not_gt (fun hvb ↦ hv.2 ⟨hav, hvb⟩)
      have huaeq : f u = f a := hK u hu.1 a ha hua (by
        intro t ht hut hta
        exact hgap t ⟨ht, fun h ↦ (not_lt_of_ge (le_of_lt hta)) h.1⟩ hut
          (lt_trans hta hav))
      have hbveq : f b = f v := hK b hb v hv.1 hbv (by
        intro t ht hbt htv
        exact hgap t ⟨ht, fun h ↦ (not_lt_of_ge (le_of_lt hbt)) h.2⟩
          (lt_of_le_of_lt (le_trans hua hab) hbt) htv)
      exact huaeq.trans (he.trans hbveq)
  · have hau : a < u := lt_of_not_ge hua
    have hbu : b ≤ u := le_of_not_gt (fun hub ↦ hu.2 ⟨hau, hub⟩)
    apply hK u hu.1 v hv.1 huv
    intro t ht hut htv
    exact hgap t ⟨ht, fun h ↦ (not_lt_of_ge (le_trans hbu (le_of_lt hut))) h.2⟩ hut htv

/-- A missing closed interval in a compact domain lies between consecutive domain points. -/
theorem exists_gap_around_interval [TopologicalSpace L] [OrderClosedTopology L]
    {K : Set L} (hK : IsCompact K) {a b c d : L}
    (ha : a ∈ K) (hb : b ∈ K) (hac : a ≤ c) (_hcd : c < d) (hdb : d ≤ b)
    (hmiss : ∀ t ∈ K, c ≤ t → t ≤ d → False) :
    ∃ u ∈ K, ∃ v ∈ K, a ≤ u ∧ u ≤ c ∧ d ≤ v ∧ v ≤ b ∧
      ∀ t ∈ K, u < t → t < v → False := by
  obtain ⟨u, hu⟩ := (hK.inter_right isClosed_Icc).exists_isGreatest
    (show (K ∩ Icc a c).Nonempty from ⟨a, ha, le_rfl, hac⟩)
  obtain ⟨v, hv⟩ := (hK.inter_right isClosed_Icc).exists_isLeast
    (show (K ∩ Icc d b).Nonempty from ⟨b, hb, hdb, le_rfl⟩)
  refine ⟨u, hu.1.1, v, hv.1.1, hu.1.2.1, hu.1.2.2, hv.1.2.1, hv.1.2.2, ?_⟩
  intro t ht hut htv
  by_cases htc : t ≤ c
  · exact (not_lt_of_ge (hu.2 ⟨ht, le_trans hu.1.2.1 (le_of_lt hut), htc⟩)) hut
  by_cases hdt : d ≤ t
  · exact (not_lt_of_ge (hv.2 ⟨ht, hdt, le_trans (le_of_lt htv) hv.1.2.2⟩)) htv
  exact hmiss t ht (le_of_not_ge htc) (le_of_not_ge hdt)

/-- Descending intersections of closed domains preserve equality at gap endpoints. -/
theorem EqualGapEnds.iInter [TopologicalSpace L] [OrderTopology L]
    [CompactSpace L] [DenselyOrdered L] [TopologicalSpace X] [T2Space X]
    {ι : Type*} [Nonempty ι] {K : ι → Set L} {f : L → X}
    (hf : Continuous f) (hclosed : ∀ i, IsClosed (K i))
    (hdir : Directed (· ⊇ ·) K) (hgap : ∀ i, EqualGapEnds f (K i)) :
    EqualGapEnds f (⋂ i, K i) := by
  intro a ha b hb hab hnone
  by_contra hne
  have hab' : a < b := lt_of_le_of_ne hab (fun h ↦ hne (congrArg f h))
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := t2_separation hne
  obtain ⟨m, ham, hmb⟩ := exists_between hab'
  obtain ⟨r, har, hUr⟩ := exists_Ico_subset_of_mem_nhds'
    ((hU.preimage hf).mem_nhds haU) ham
  obtain ⟨c, hac, hcr⟩ := exists_between har.1
  obtain ⟨l, hlb, hVl⟩ := exists_Ioc_subset_of_mem_nhds'
    ((hV.preimage hf).mem_nhds hbV) hmb
  obtain ⟨d, hld, hdb⟩ := exists_between hlb.2
  have hcd : c < d := lt_trans (lt_of_lt_of_le hcr har.2)
    (lt_of_le_of_lt hlb.1 hld)
  have hdis : Disjoint (Icc c d) (⋂ i, K i) := by
    rw [Set.disjoint_left]
    intro t ht htK
    exact hnone t htK (lt_of_lt_of_le hac ht.1) (lt_of_le_of_lt ht.2 hdb)
  obtain ⟨i, hi⟩ := isClosed_Icc.isCompact.elim_directed_family_closed K hclosed hdis hdir
  obtain ⟨u, hu, v, hv, hau, huc, hdv, hvb, huv⟩ :=
    exists_gap_around_interval (hclosed i).isCompact (mem_iInter.mp ha i)
      (mem_iInter.mp hb i) hac.le hcd hdb.le (by
        intro t ht hct htd
        exact Set.disjoint_left.mp hi ⟨hct, htd⟩ ht)
  have he : f u = f v := hgap i u hu v hv (le_trans huc (le_trans hcd.le hdv)) huv
  have huU : f u ∈ U := hUr ⟨hau, lt_of_le_of_lt huc hcr⟩
  have hvV : f v ∈ V := hVl ⟨lt_of_lt_of_le hld hdv, hvb⟩
  exact Set.disjoint_left.mp hUV huU (he ▸ hvV)

/-- A continuous map on a compact densely ordered interval has a minimal closed domain
containing both endpoints and preserving equality at gap endpoints. -/
theorem exists_minimal_domain [TopologicalSpace L] [OrderTopology L]
    [CompactSpace L] [DenselyOrdered L] [OrderBot L] [OrderTop L]
    [TopologicalSpace X] [T2Space X] {f : L → X} (hf : Continuous f) :
    ∃ K : Set L, IsClosed K ∧ ⊥ ∈ K ∧ ⊤ ∈ K ∧ EqualGapEnds f K ∧
      ∀ S ⊆ K, IsClosed S → ⊥ ∈ S → ⊤ ∈ S → EqualGapEnds f S → K ⊆ S := by
  let A := {K : Set L | IsClosed K ∧ ⊥ ∈ K ∧ ⊤ ∈ K ∧ EqualGapEnds f K}
  have hA : univ ∈ A := ⟨isClosed_univ, mem_univ _, mem_univ _, equalGapEnds_univ f⟩
  have hbound : ∀ C ⊆ A, IsChain (· ⊆ ·) C → C.Nonempty →
      ∃ S ∈ A, ∀ T ∈ C, S ⊆ T := by
    intro C hCA hchain hne
    let : Nonempty C := hne.to_subtype
    let F : C → Set L := fun s ↦ s.val
    have hcl : ∀ i, IsClosed (F i) := fun i ↦ (hCA i.property).1
    have hdir : Directed (· ⊇ ·) F := by
      intro i j
      rcases hchain.total i.property j.property with hij | hji
      · exact ⟨i, Subset.rfl, hij⟩
      · exact ⟨j, hji, Subset.rfl⟩
    refine ⟨⋂ i, F i, ⟨isClosed_iInter hcl, ?_, ?_, ?_⟩, ?_⟩
    · exact mem_iInter.mpr (fun i ↦ (hCA i.property).2.1)
    · exact mem_iInter.mpr (fun i ↦ (hCA i.property).2.2.1)
    · exact EqualGapEnds.iInter hf hcl hdir (fun i ↦ (hCA i.property).2.2.2)
    · intro S hS
      exact iInter_subset F ⟨S, hS⟩
  obtain ⟨K, _, hK⟩ := zorn_superset_nonempty A hbound univ hA
  exact ⟨K, hK.prop.1, hK.prop.2.1, hK.prop.2.2.1, hK.prop.2.2.2,
    fun S hSK hS hbot htop hgap ↦ hK.le_of_le ⟨hS, hbot, htop, hgap⟩ hSK⟩

/-- A minimal closed gap-preserving domain has no interior point between equal images. -/
theorem no_interior_of_minimal [TopologicalSpace L] [OrderClosedTopology L]
    [OrderBot L] [OrderTop L]
    {f : L → X} {K : Set L} (hclosed : IsClosed K) (hK : EqualGapEnds f K)
    (hbot : ⊥ ∈ K) (htop : ⊤ ∈ K)
    (hminimal : ∀ S ⊆ K, IsClosed S → ⊥ ∈ S → ⊤ ∈ S → EqualGapEnds f S → K ⊆ S)
    {a b : L} (ha : a ∈ K) (hb : b ∈ K) (hab : a ≤ b) (he : f a = f b) :
    ∀ t ∈ K, a < t → t < b → False := by
  have hsub := hminimal (K \ Ioo a b) sdiff_subset
    (hclosed.sdiff isOpen_Ioo)
    ⟨hbot, fun h ↦ (not_lt_of_ge bot_le) h.1⟩
    ⟨htop, fun h ↦ (not_lt_of_ge le_top) h.2⟩ (hK.erase ha hb hab he)
  intro t ht hat htb
  exact (hsub ht).2 ⟨hat, htb⟩

/-- A continuous map has a closed endpoint-retaining domain whose only repeated values
occur across gaps. -/
theorem exists_reduced_domain [TopologicalSpace L] [OrderTopology L]
    [CompactSpace L] [DenselyOrdered L] [OrderBot L] [OrderTop L]
    [TopologicalSpace X] [T2Space X] {f : L → X} (hf : Continuous f) :
    ∃ K : Set L, IsClosed K ∧ ⊥ ∈ K ∧ ⊤ ∈ K ∧ EqualGapEnds f K ∧
      ∀ a ∈ K, ∀ b ∈ K, a ≤ b → f a = f b →
        ∀ t ∈ K, a < t → t < b → False := by
  obtain ⟨K, hcl, hbot, htop, hgap, hmin⟩ := exists_minimal_domain hf
  exact ⟨K, hcl, hbot, htop, hgap,
    fun _ ha _ hb hab he ↦ no_interior_of_minimal hcl hgap hbot htop hmin ha hb hab he⟩

end PathLoopErasure
end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.GapExtension
section _Consolidated_002

/-!
# Extending a map constantly across gaps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.PathLoopErasure
variable {L X : Type*} [LinearOrder L]

/-- The two domain points enclose no domain point strictly between them. -/
def GapSpan (K : Set L) (a b : L) : Prop :=
  a ∈ K ∧ b ∈ K ∧ ∀ s ∈ K, s ≤ a ∨ b ≤ s

/-- Every point is bracketed by consecutive points of a compact endpoint-retaining domain. -/
theorem exists_gapSpan [TopologicalSpace L] [OrderClosedTopology L]
    [OrderBot L] [OrderTop L] {K : Set L} (hK : IsCompact K)
    (hbot : ⊥ ∈ K) (htop : ⊤ ∈ K) (t : L) :
    ∃ a b, GapSpan K a b ∧ a ≤ t ∧ t ≤ b := by
  obtain ⟨a, ha⟩ := (hK.inter_right isClosed_Iic).exists_isGreatest
    (show (K ∩ Iic t).Nonempty from ⟨⊥, hbot, bot_le⟩)
  obtain ⟨b, hb⟩ := (hK.inter_right isClosed_Ici).exists_isLeast
    (show (K ∩ Ici t).Nonempty from ⟨⊤, htop, le_top⟩)
  refine ⟨a, b, ⟨ha.1.1, hb.1.1, ?_⟩, ha.1.2, hb.1.2⟩
  intro s hs
  rcases le_total s t with hst | hts
  · exact Or.inl (ha.2 ⟨hs, hst⟩)
  · exact Or.inr (hb.2 ⟨hs, hts⟩)

/-- Gap spans have equal endpoint images under a gap-preserving map. -/
theorem GapSpan.eq_image {K : Set L} {f : L → X} (hf : EqualGapEnds f K)
    {a b : L} (h : GapSpan K a b) (hab : a ≤ b) : f a = f b := by
  apply hf a h.1 b h.2.1 hab
  intro s hs has hsb
  rcases h.2.2 s hs with hsa | hbs
  · exact not_lt_of_ge hsa has
  · exact not_lt_of_ge hbs hsb

/-- Overlapping gap spans determine the same value. -/
theorem GapSpan.overlap {K : Set L} {f : L → X} (hf : EqualGapEnds f K)
    {a b c d t : L} (hab : GapSpan K a b) (hcd : GapSpan K c d)
    (hat : a ≤ t) (htb : t ≤ b) (hct : c ≤ t) (htd : t ≤ d) : f a = f c := by
  rcases le_total a c with hac | hca
  · rcases hab.2.2 c hcd.1 with hca | hbc
    · exact congrArg f (le_antisymm hac hca)
    · have hcb : c = b := le_antisymm (le_trans hct htb) hbc
      exact (hab.eq_image hf (le_trans hat htb)).trans (congrArg f hcb.symm)
  · rcases hcd.2.2 a hab.1 with hac | hda
    · exact congrArg f (le_antisymm hac hca)
    · have had : a = d := le_antisymm (le_trans hat htd) hda
      exact (congrArg f had).trans (hcd.eq_image hf (le_trans hct htd)).symm

/-- Triples consisting of gap endpoints and a point between them. -/
def gapTriples (K : Set L) : Set (L × L × L) :=
  {z | GapSpan K z.1 z.2.1 ∧ z.1 ≤ z.2.2 ∧ z.2.2 ≤ z.2.1}

/-- The gap triples of a closed domain form a closed set. -/
theorem isClosed_gapTriples [TopologicalSpace L] [OrderClosedTopology L]
    {K : Set L} (hK : IsClosed K) : IsClosed (gapTriples K) := by
  have hspan : IsClosed {z : L × L × L | GapSpan K z.1 z.2.1} := by
    unfold GapSpan
    simp only [ofPred_and, ofPred_forall]
    refine (hK.preimage continuous_fst).inter
      ((hK.preimage continuous_snd.fst).inter ?_)
    exact isClosed_biInter (fun s _ ↦
      (isClosed_le continuous_const continuous_fst).union
        (isClosed_le continuous_snd.fst continuous_const))
  exact hspan.inter ((isClosed_le continuous_fst continuous_snd.snd).inter
    (isClosed_le continuous_snd.snd continuous_snd.fst))

/-- A continuous gap-preserving map extends constantly across every gap. -/
theorem exists_continuous_gap_extension [TopologicalSpace L] [OrderTopology L]
    [CompactSpace L] [OrderBot L] [OrderTop L] [TopologicalSpace X]
    {K : Set L} (hK : IsClosed K) (hbot : ⊥ ∈ K) (htop : ⊤ ∈ K)
    {f : L → X} (hf : Continuous f) (hgap : EqualGapEnds f K) :
    ∃ g : L → X, Continuous g ∧ (∀ t ∈ K, g t = f t) ∧
      range g ⊆ f '' K ∧
      ∀ a b t, GapSpan K a b → a ≤ t → t ≤ b → g t = f a := by
  classical
  choose a b hspan hat htb using exists_gapSpan hK.isCompact hbot htop
  let g : L → X := fun t ↦ f (a t)
  have hvalue (u v t : L) (huv : GapSpan K u v) (hut : u ≤ t) (htv : t ≤ v) :
      g t = f u := (hspan t).overlap hgap huv (hat t) (htb t) hut htv
  let D := gapTriples K
  let : CompactSpace D := isCompact_iff_compactSpace.mp (isClosed_gapTriples hK).isCompact
  let π : D → L := fun z ↦ z.val.2.2
  have hπ : Continuous π := continuous_subtypeVal.snd.snd
  have hsurj : Function.Surjective π := by
    intro t
    exact ⟨⟨(a t, b t, t), hspan t, hat t, htb t⟩, rfl⟩
  have hquot := IsQuotientMap.of_surjective_continuous hsurj hπ
  have hg : Continuous g := by
    apply hquot.continuous_iff.mpr
    have he : g ∘ π = fun z : D ↦ f z.val.1 := by
      funext z
      exact hvalue z.val.1 z.val.2.1 z.val.2.2 z.property.1
        z.property.2.1 z.property.2.2
    rw [he]
    exact hf.comp continuous_subtypeVal.fst
  refine ⟨g, hg, ?_, ?_, hvalue⟩
  · intro t ht
    exact hvalue t t t ⟨ht, ht, fun s _ ↦ le_total s t⟩ le_rfl le_rfl
  · rintro _ ⟨t, rfl⟩
    exact ⟨a t, (hspan t).1, rfl⟩

/-- Extending a reduced domain across its gaps gives a map with interval fibres. -/
theorem gap_extension_interval_fibres [TopologicalSpace L] [OrderClosedTopology L]
    [OrderBot L] [OrderTop L] {K : Set L} (hK : IsCompact K)
    (hbot : ⊥ ∈ K) (htop : ⊤ ∈ K) {f g : L → X}
    (hred : ∀ a ∈ K, ∀ b ∈ K, a ≤ b → f a = f b →
      ∀ t ∈ K, a < t → t < b → False)
    (hvalue : ∀ a b t, GapSpan K a b → a ≤ t → t ≤ b → g t = f a)
    {s r t : L} (hsr : s ≤ r) (hrt : r ≤ t) (hst : g s = g t) : g r = g s := by
  obtain ⟨a, b, hab, has, hsb⟩ := exists_gapSpan hK hbot htop s
  obtain ⟨c, d, hcd, hct, htd⟩ := exists_gapSpan hK hbot htop t
  have hsa := hvalue a b s hab has hsb
  have htc := hvalue c d t hcd hct htd
  by_cases hrc : r ≤ c
  · have hac : a ≤ c := le_trans has (le_trans hsr hrc)
    have he : f a = f c := hsa.symm.trans (hst.trans htc)
    have hacgap : GapSpan K a c := by
      refine ⟨hab.1, hcd.1, ?_⟩
      intro z hz
      rcases le_or_gt z a with hza | haz
      · exact Or.inl hza
      · exact Or.inr (le_of_not_gt (fun hzc ↦ hred a hab.1 c hcd.1 hac he z hz haz hzc))
    exact (hvalue a c r hacgap (le_trans has hsr) hrc).trans hsa.symm
  · exact (hvalue c d r hcd (le_of_not_ge hrc) (le_trans hrt htd)).trans
      (htc.symm.trans hst.symm)

/-- A path in a Hausdorff space can be replaced by a path with interval fibres,
without changing its endpoints or leaving its image. -/
theorem path_with_interval_fibres [TopologicalSpace X] [T2Space X] {x y : X}
    (p : Path x y) :
    ∃ q : Path x y, range q ⊆ range p ∧
      ∀ s r t : unitInterval, s ≤ r → r ≤ t → q s = q t → q r = q s := by
  obtain ⟨K, hK, hbot, htop, hgap, hred⟩ := exists_reduced_domain p.continuous
  obtain ⟨g, hg, heq, hrange, hvalue⟩ :=
    exists_continuous_gap_extension hK hbot htop p.continuous hgap
  let q : Path x y :=
    { toFun := g
      continuous_toFun := hg
      source' := (heq 0 hbot).trans p.source
      target' := (heq 1 htop).trans p.target }
  refine ⟨q, hrange.trans (image_subset_range _ _), ?_⟩
  intro s r t hsr hrt hst
  exact gap_extension_interval_fibres hK.isCompact hbot htop hred hvalue hsr hrt hst

end TopologyByExample.PathLoopErasure

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.PathParameter
section _Consolidated_003

/-!
# Real parameters for paths with interval fibres

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.PathLoopErasure
variable {L : Type*} [LinearOrder L] [TopologicalSpace L] [OrderTopology L]
  [CompactSpace L]

/-- The maximum of a real-valued function up to a specified point. -/
noncomputable def runningMax (f : L → ℝ) (t : L) : ℝ := sSup (f '' Iic t)

/-- A continuous running maximum is attained. -/
theorem runningMax_attained {f : L → ℝ} (hf : Continuous f) (t : L) :
    ∃ u ≤ t, runningMax f t = f u :=
  isClosed_Iic.isCompact.exists_sSup_image_eq ⟨t, le_rfl⟩ hf.continuousOn

/-- The running maximum dominates each previous value. -/
theorem le_runningMax {f : L → ℝ} (hf : Continuous f) {s t : L} (hst : s ≤ t) :
    f s ≤ runningMax f t :=
  le_csSup (isClosed_Iic.isCompact.image hf).bddAbove ⟨s, hst, rfl⟩

/-- Running maxima are nondecreasing. -/
theorem monotone_runningMax {f : L → ℝ} (hf : Continuous f) : Monotone (runningMax f) := by
  intro s t hst
  obtain ⟨u, hus, hu⟩ := runningMax_attained hf s
  rw [hu]
  exact le_runningMax hf (le_trans hus hst)

/-- Running maxima of continuous functions on compact ordered spaces are continuous. -/
theorem continuous_runningMax {f : L → ℝ} (hf : Continuous f) :
    Continuous (runningMax f) := by
  have he (t : L) : f '' Iic t = (fun u ↦ f (min u t)) '' univ := by
    ext x
    constructor
    · rintro ⟨u, hu, rfl⟩
      exact ⟨u, mem_univ u, by dsimp; rw [min_eq_left hu]⟩
    · rintro ⟨u, _, rfl⟩
      exact ⟨min u t, min_le_right _ _, rfl⟩
  change Continuous (fun t ↦ sSup (f '' Iic t))
  simp_rw [he]
  exact isCompact_univ.continuous_sSup (hf.comp (continuous_snd.min continuous_fst))

/-- A constant interval of a function remains constant under taking running maxima. -/
theorem runningMax_eq_of_constant {f : L → ℝ} (hf : Continuous f) {s t : L}
    (hst : s ≤ t) (hconst : ∀ u, s ≤ u → u ≤ t → f u = f s) :
    runningMax f s = runningMax f t := by
  apply le_antisymm (monotone_runningMax hf hst)
  obtain ⟨u, hut, hu⟩ := runningMax_attained hf t
  rw [hu]
  rcases le_total u s with hus | hsu
  · exact le_runningMax hf hus
  · rw [hconst u hsu hut]
    exact le_runningMax hf le_rfl

/-- A dense family of interval-valued functions separates distinct path fibres by running maxima. -/
theorem dense_family_runningMax_separates {Y : Type*} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] {q : L → Y} (hq : Continuous q)
    (hinterval : ∀ s r t, s ≤ r → r ≤ t → q s = q t → q r = q s)
    {D : ℕ → C(Y, unitInterval)} (hD : DenseRange D)
    {s t : L} (hst : s ≤ t) (hne : q s ≠ q t) :
    ∃ n, runningMax (fun u ↦ (D n (q u) : ℝ)) s <
      runningMax (fun u ↦ (D n (q u) : ℝ)) t := by
  have hmiss : q t ∉ q '' Iic s := by
    rintro ⟨u, hus, hut⟩
    exact hne ((hinterval u s t hus hst hut).trans hut)
  obtain ⟨f, hf0, hf1, hfb⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_Iic.isCompact.image hq).isClosed isClosed_singleton
    (disjoint_singleton_right.mpr hmiss)
  let F : C(Y, unitInterval) :=
    ⟨fun y ↦ ⟨f y, hfb y⟩, f.continuous.subtype_mk hfb⟩
  obtain ⟨n, hn⟩ := hD.exists_dist_lt F (show (0 : ℝ) < 1 / 4 by norm_num)
  rw [dist_comm] at hn
  have happrox (y : Y) : |(D n y : ℝ) - f y| < 1 / 4 := by
    have h := lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist (f := D n) (g := F) y) hn
    simpa only [Subtype.dist_eq, Real.dist_eq, F, ContinuousMap.coe_mk] using h
  have hcont : Continuous (fun u ↦ (D n (q u) : ℝ)) :=
    continuous_subtypeVal.comp ((D n).continuous.comp hq)
  obtain ⟨u, hus, hu⟩ := runningMax_attained hcont s
  have hu0 : f (q u) = 0 := hf0 ⟨u, hus, rfl⟩
  have ht1 : f (q t) = 1 := hf1 (mem_singleton _)
  have hsmall : (D n (q u) : ℝ) < 1 / 4 := by
    have h := (abs_lt.mp (happrox (q u))).2
    linarith
  have hlarge : 3 / 4 < (D n (q t) : ℝ) := by
    have h := (abs_lt.mp (happrox (q t))).1
    linarith
  refine ⟨n, ?_⟩
  rw [hu]
  exact lt_of_lt_of_le (by linarith) (le_runningMax hcont le_rfl)

/-- A compact second-countable Hausdorff path image admits countably many continuous,
nondecreasing interval-valued functions which distinguish exactly its fibres. -/
theorem exists_monotone_separating_family {Y : Type*} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
    {q : L → Y} (hq : Continuous q)
    (hinterval : ∀ s r t, s ≤ r → r ≤ t → q s = q t → q r = q s) :
    ∃ R : ℕ → L → ℝ,
      (∀ n, Continuous (R n) ∧ Monotone (R n) ∧ ∀ t, R n t ∈ Icc (0 : ℝ) 1) ∧
      ∀ s t, q s = q t ↔ ∀ n, R n s = R n t := by
  let D := TopologicalSpace.denseSeq C(Y, unitInterval)
  have hD : DenseRange D := TopologicalSpace.denseRange_denseSeq _
  let R : ℕ → L → ℝ := fun n ↦ runningMax (fun u ↦ (D n (q u) : ℝ))
  have hc (n) : Continuous (fun u ↦ (D n (q u) : ℝ)) :=
    continuous_subtypeVal.comp ((D n).continuous.comp hq)
  refine ⟨R, ?_, ?_⟩
  · intro n
    refine ⟨continuous_runningMax (hc n), monotone_runningMax (hc n), ?_⟩
    intro t
    obtain ⟨u, _, hu⟩ := runningMax_attained (hc n) t
    change runningMax _ t ∈ Icc (0 : ℝ) 1
    rw [hu]
    exact (D n (q u)).property
  · intro s t
    constructor
    · intro he n
      rcases le_total s t with hst | hts
      · exact runningMax_eq_of_constant (hc n) hst
          (fun u hsu hut ↦ congrArg (fun y ↦ (D n y : ℝ)) (hinterval s u t hsu hut he))
      · exact (runningMax_eq_of_constant (hc n) hts
          (fun u htu hus ↦ congrArg (fun y ↦ (D n y : ℝ))
            (hinterval t u s htu hus he.symm))).symm
    · intro he
      by_contra hne
      rcases le_total s t with hst | hts
      · obtain ⟨n, hn⟩ := dense_family_runningMax_separates hq hinterval hD hst hne
        exact (ne_of_lt hn) (he n)
      · obtain ⟨n, hn⟩ := dense_family_runningMax_separates hq hinterval hD hts (fun h ↦ hne h.symm)
        exact (ne_of_lt hn) (he n).symm

omit [OrderTopology L] [CompactSpace L] in
/-- A countable family of bounded nondecreasing functions combines into one continuous
nondecreasing function with exactly the same common fibres. -/
theorem combine_monotone_family {R : ℕ → L → ℝ}
    (hR : ∀ n, Continuous (R n) ∧ Monotone (R n) ∧ ∀ t, R n t ∈ Icc (0 : ℝ) 1) :
    ∃ h : L → ℝ, Continuous h ∧ Monotone h ∧
      ∀ s t, h s = h t ↔ ∀ n, R n s = R n t := by
  let w : ℕ → ℝ := fun n ↦ (1 / 2) ^ n
  have hw (n) : 0 < w n := pow_pos (by norm_num) n
  have hws : Summable w := summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have hb (n) (t : L) : ‖w n * R n t‖ ≤ w n := by
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (hw n).le ((hR n).2.2 t).1)]
    exact mul_le_of_le_one_right (hw n).le ((hR n).2.2 t).2
  have hs (t : L) : Summable (fun n ↦ w n * R n t) :=
    hws.of_norm_bounded (fun n ↦ hb n t)
  let h : L → ℝ := fun t ↦ ∑' n, w n * R n t
  have hle {s t : L} (hst : s ≤ t) (n) : w n * R n s ≤ w n * R n t :=
    mul_le_mul_of_nonneg_left ((hR n).2.1 hst) (hw n).le
  have hm : Monotone h := fun s t hst ↦ (hs s).tsum_le_tsum (hle hst) (hs t)
  have hstrict {s t : L} (hst : s ≤ t) {n : ℕ} (hn : R n s ≠ R n t) : h s < h t :=
    Summable.tsum_lt_tsum (hle hst)
      (mul_lt_mul_of_pos_left (lt_of_le_of_ne ((hR n).2.1 hst) hn) (hw n)) (hs s) (hs t)
  refine ⟨h, continuous_tsum (fun n ↦ continuous_const.mul (hR n).1) hws hb, hm, ?_⟩
  intro s t
  constructor
  · intro he n
    by_contra hn
    rcases le_total s t with hst | hts
    · exact (ne_of_lt (hstrict hst hn)) he
    · exact (ne_of_lt (hstrict hts (fun hh ↦ hn hh.symm))) he.symm
  · intro he
    exact tsum_congr (fun n ↦ congrArg (fun z ↦ w n * z) (he n))

/-- An interval-fibre path in a Hausdorff space has a continuous nondecreasing real
parameter with exactly the same fibres. -/
theorem path_monotone_parameter {X : Type*} [TopologicalSpace X] [T2Space X]
    {x y : X} (p : Path x y)
    (hinterval : ∀ s r t : unitInterval, s ≤ r → r ≤ t → p s = p t → p r = p s) :
    ∃ h : unitInterval → ℝ, Continuous h ∧ Monotone h ∧
      ∀ s t, h s = h t ↔ p s = p t := by
  let : CompactSpace (range p) := Path.compactSpace_range p
  let : SecondCountableTopology (range p) := Path.secondCountableTopology_range p
  let q := rangeFactorization p
  have hq : Continuous q := p.continuous.subtype_mk (fun t ↦ mem_range_self t)
  have hi : ∀ s r t : unitInterval, s ≤ r → r ≤ t → q s = q t → q r = q s := by
    intro s r t hsr hrt he
    exact Subtype.ext (hinterval s r t hsr hrt (congrArg Subtype.val he))
  obtain ⟨R, hR, hRf⟩ := exists_monotone_separating_family hq hi
  obtain ⟨h, hc, hm, hh⟩ := combine_monotone_family hR
  refine ⟨h, hc, hm, fun s t ↦ ?_⟩
  exact (hh s t).trans ((hRf s t).symm.trans Subtype.ext_iff)

end TopologyByExample.PathLoopErasure

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.PathToArc
section _Consolidated_004

/-!
# Extracting an arc from a Hausdorff path

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.PathLoopErasure
variable {X : Type*} [TopologicalSpace X] [T2Space X] {x y : X}

/-- A path with interval fibres and distinct endpoints admits an injective reparametrisation. -/
theorem injective_path_of_interval_fibres (p : Path x y) (hxy : x ≠ y)
    (hinterval : ∀ s r t : unitInterval, s ≤ r → r ≤ t → p s = p t → p r = p s) :
    ∃ r : Path x y, Function.Injective r ∧ range r ⊆ range p := by
  classical
  obtain ⟨h, hc, hm, he⟩ := path_monotone_parameter p hinterval
  choose inv hinv using (fun z : range h ↦ z.property)
  let k : range h → X := fun z ↦ p (inv z)
  have hkval (t : unitInterval) : k ⟨h t, mem_range_self t⟩ = p t :=
    (he _ _).mp (hinv _)
  have hk : Continuous k := by
    have hquot := IsQuotientMap.of_surjective_continuous
      (Set.rangeFactorization_surjective (f := h))
      (hc.subtype_mk (fun t ↦ mem_range_self t))
    apply hquot.continuous_iff.mpr
    convert p.continuous using 1
    exact funext hkval
  have hki : Function.Injective k := by
    intro a b hab
    apply Subtype.ext
    exact (hinv a).symm.trans (((he _ _).mpr hab).trans (hinv b))
  have h01 : h 0 < h 1 := lt_of_le_of_ne (hm (show (0 : unitInterval) ≤ 1 from bot_le)) (by
    intro hh
    exact hxy (p.source.symm.trans (((he 0 1).mp hh).trans p.target)))
  let seg := Path.segment (h 0) (h 1)
  have hmem (t : unitInterval) : seg t ∈ range h := by
    apply (isPreconnected_range hc).ordConnected.out (mem_range_self 0) (mem_range_self 1)
    rw [← segment_eq_Icc h01.le, ← Path.range_segment]
    exact mem_range_self t
  let r : Path x y :=
    { toFun := fun t ↦ k ⟨seg t, hmem t⟩
      continuous_toFun := hk.comp (seg.continuous.subtype_mk hmem)
      source' := by
        simpa only [seg.source] using (hkval 0).trans p.source
      target' := by
        simpa only [seg.target] using (hkval 1).trans p.target }
  refine ⟨r, ?_, ?_⟩
  · intro s t hst
    have hs : seg s = seg t := congrArg Subtype.val (hki hst)
    exact Path.segment_injective_of_ne (ne_of_lt h01) hs
  · rintro _ ⟨t, rfl⟩
    exact ⟨inv ⟨seg t, hmem t⟩, rfl⟩

/-- Every Hausdorff path between distinct points contains an injective path with those endpoints. -/
theorem path_contains_injective (p : Path x y) (hxy : x ≠ y) :
    ∃ r : Path x y, Function.Injective r ∧ range r ⊆ range p := by
  obtain ⟨q, hqp, hq⟩ := path_with_interval_fibres p
  obtain ⟨r, hr, hrq⟩ := injective_path_of_interval_fibres q hxy hq
  exact ⟨r, hr, hrq.trans hqp⟩

end TopologyByExample.PathLoopErasure

namespace TopologyByExample

/-- A Hausdorff path-preconnected space is arc connected. -/
theorem injectivelyPathConnectedSpace_of_t2_pathPreconnected {X : Type*} [TopologicalSpace X]
    [T2Space X] [PathPreconnectedSpace X] : InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  obtain ⟨r, hr, _⟩ := PathLoopErasure.path_contains_injective p hxy
  exact ⟨r, hr⟩

/-- A locally path-connected Hausdorff space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected {X : Type*}
    [TopologicalSpace X]
    [T2Space X] [LocallyPathConnectedSpace X] : LocallyInjectivelyPathConnectedSpace X := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  let V := pathComponentIn U x
  have hV : IsPathConnected V := isPathConnected_pathComponentIn hx
  let : PathConnectedSpace V := isPathConnected_iff_pathConnectedSpace.mp hV
  exact ⟨V, hU.pathComponentIn x, mem_pathComponentIn_self hx,
    pathComponentIn_subset, injectivelyPathConnectedSpace_of_t2_pathPreconnected⟩

end TopologyByExample

end
end _Consolidated_004
