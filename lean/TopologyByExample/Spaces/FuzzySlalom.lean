/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sequences
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Spaces.SlalomChain
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.CorkscrewDispersionTree
public import TopologyByExample.Theorems.LeafBundle008
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle032
public import TopologyByExample.Theorems.TreeIncidenceRealisation
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# The fuzzy slalom compactum

Take the slalom chain `(chain a)_{a : Index}` from `SlalomChain`. For every fuzzy small slalom
`f : ℕ × ℕ → unitInterval` (whose support `{i | 0 < f (n, i)}` is a small slalom), record its
membership values `f (n, i)` together with the fuzzy inclusion tests
`⨅ (n, i) ∈ chain a, f (n, i)` for every `a : Index`, and take the closure `Space` in
`((ℕ × ℕ) ⊕ Index) → unitInterval`.

Because pointwise minimum and the coordinatewise homotopy `(x, y, t) ↦ min y (x + t)` commute
with infima over each `chain a`, `Space` is arc connected and locally arc connected.
Merging two fuzzy small slaloms agreeing on a sufficiently long rational head via pointwise
maximum yields the countable chain condition, while `SlalomChain.escape` rules out separability.
Over fixed base coordinates `(ℕ × ℕ) → unitInterval`, the deficit inclusion coordinates are
governed by a single antitone function `Index → unitInterval`, giving cardinality continuum and
sequential compactness.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace TopologyByExample.SlalomChain
open scoped TopologyByExample unitInterval

namespace TopologyByExample.FuzzySlalom

/-- The ambient cube indexed by `ℕ × ℕ` and `SlalomChain.Index`. -/
abbrev Cube := ((ℕ × ℕ) ⊕ SlalomChain.Index) → I

/-- A fuzzy small slalom: values in `[0, 1]` whose nonzero support is bounded by a small slalom. -/
structure FuzzySmall where
  /-- Bounding small slalom containing the support. -/
  supp : SmallSlalom
  /-- Membership values in `[0, 1]`. -/
  val : ℕ × ℕ → I
  /-- Vanishing outside `supp`. -/
  zero_outside : ∀ n i, i ∉ supp.val n → val (n, i) = 0

/-- Membership values and infimum inclusion tests for a fuzzy small slalom. -/
def bits (f : FuzzySmall) : Cube
  | .inl p => f.val p
  | .inr a => ⨅ (n : ℕ) (i : ℕ) (_ : i ∈ (chain a).val n), f.val (n, i)

/-- The fuzzy slalom compactum: closure of `range bits` in `Cube`. -/
def Space : Set Cube := closure (range bits)

instance : CompactSpace Space := isCompact_iff_compactSpace.mp isClosed_closure.isCompact

private def zeroFuzzy : FuzzySmall :=
  { supp := ⟨fun _ ↦ ∅, fun _ ↦ by simp, fun _ ↦ Eventually.of_forall fun _ ↦ by simp⟩
    val := fun _ ↦ 0
    zero_outside := fun _ _ _ ↦ rfl }

private def point (f : FuzzySmall) : Space := ⟨bits f, subset_closure (mem_range_self f)⟩

instance : Nonempty Space := ⟨point zeroFuzzy⟩

private def clampAdd (a b : I) : I :=
  ⟨min 1 ((a : ℝ) + (b : ℝ)), le_min zero_le_one (by linarith [a.property.1, b.property.1]),
    min_le_left _ _⟩

private theorem continuous_clampAdd : Continuous (fun p : I × I ↦ clampAdd p.1 p.2) :=
  Continuous.subtype_mk
    (continuous_const.min ((continuous_subtypeVal.comp continuous_fst).add
      (continuous_subtypeVal.comp continuous_snd))) _

private theorem min_mem_space {x y : Space} : (fun p ↦ min (x.val p) (y.val p)) ∈ Space := by
  let op : Cube × Cube → Cube := fun pq p ↦ min (pq.1 p) (pq.2 p)
  have hopc : Continuous op :=
    continuous_pi fun p ↦ ((continuous_apply p).comp continuous_fst).min
      ((continuous_apply p).comp continuous_snd)
  have hop_range : ∀ f g : FuzzySmall, op (bits f, bits g) ∈ range bits := by
    intro f g
    let h : FuzzySmall :=
      { supp := f.supp
        val := fun p ↦ min (f.val p) (g.val p)
        zero_outside := fun n i hi ↦ by
          rw [f.zero_outside n i hi]
          exact min_eq_left bot_le }
    refine ⟨h, funext fun p ↦ ?_⟩
    rcases p with ⟨n, i⟩ | a
    · rfl
    · change (⨅ (n : ℕ) (i : ℕ) (_ : i ∈ (chain a).val n), min (f.val (n, i)) (g.val (n, i))) =
        min (bits f (.inr a)) (bits g (.inr a))
      apply le_antisymm
      · exact le_min
          (le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦
            iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi (min_le_left _ _))))
          (le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦
            iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi (min_le_right _ _))))
      · exact le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦
          le_min
            (le_trans (min_le_left _ _)
              (iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi le_rfl))))
            (le_trans (min_le_right _ _)
              (iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi le_rfl))))
  have hmem : (x.val, y.val) ∈ closure (range bits ×ˢ range bits) := by
    rw [closure_prod_eq]; exact ⟨x.property, y.property⟩
  have himg := image_closure_subset_closure_image hopc (mem_image_of_mem op hmem)
  refine closure_mono ?_ himg
  rintro _ ⟨⟨_, _⟩, ⟨⟨f, rfl⟩, ⟨g, rfl⟩⟩, rfl⟩
  exact hop_range f g

private def slide (x y : Cube) (t : I) : Cube :=
  fun p ↦ min (y p) (clampAdd (x p) t)

private theorem continuous_slide :
    Continuous (fun q : (Cube × Cube) × I ↦ slide q.1.1 q.1.2 q.2) := by
  refine continuous_pi fun p ↦ ?_
  have h1 : Continuous fun q : (Cube × Cube) × I ↦ q.1.2 p :=
    (continuous_apply p).comp (continuous_snd.comp continuous_fst)
  have h2 : Continuous fun q : (Cube × Cube) × I ↦ clampAdd (q.1.1 p) q.2 := by
    change Continuous ((fun r : I × I ↦ clampAdd r.1 r.2) ∘
      fun q : (Cube × Cube) × I ↦ (q.1.1 p, q.2))
    exact continuous_clampAdd.comp
      (((continuous_apply p).comp (continuous_fst.comp continuous_fst)).prodMk continuous_snd)
  exact h1.min h2

private theorem slide_mem_space {x y : Space} (t : I) : slide x.val y.val t ∈ Space := by
  have hop_range : ∀ (f g : FuzzySmall) (t : I), slide (bits f) (bits g) t ∈ range bits := by
    intro f g t
    let h : FuzzySmall :=
      { supp := g.supp
        val := fun p ↦ min (g.val p) (clampAdd (f.val p) t)
        zero_outside := fun n i hi ↦ by
          rw [g.zero_outside n i hi]
          exact min_eq_left bot_le }
    refine ⟨h, funext fun p ↦ ?_⟩
    rcases p with ⟨n, i⟩ | a
    · rfl
    · change bits h (.inr a) = min (bits g (.inr a)) (clampAdd (bits f (.inr a)) t)
      apply le_antisymm
      · refine le_min
          (le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦
            iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi (min_le_left _ _)))) ?_
        change (bits h (.inr a) : ℝ) ≤ min 1 ((bits f (.inr a) : ℝ) + (t : ℝ))
        refine le_min (bits h (.inr a)).property.2 ?_
        rw [← sub_le_iff_le_add]
        have hinf : (⟨max 0 ((bits h (.inr a) : ℝ) - (t : ℝ)), le_max_left _ _,
            max_le zero_le_one (by linarith [(bits h (.inr a)).property.2, t.property.1])⟩ : I) ≤
            bits f (.inr a) := by
          refine le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦ ?_
          change max 0 ((bits h (.inr a) : ℝ) - (t : ℝ)) ≤ (f.val (n, i) : ℝ)
          refine max_le (f.val (n, i)).property.1 ?_
          have h1 : (bits h (.inr a) : ℝ) ≤ (h.val (n, i) : ℝ) :=
            show bits h (.inr a) ≤ h.val (n, i) from
              iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi le_rfl))
          have h2 : (h.val (n, i) : ℝ) ≤ (f.val (n, i) : ℝ) + (t : ℝ) :=
            le_trans (min_le_right _ _) (min_le_right _ _)
          linarith
        exact le_trans (le_max_right 0 _) hinf
      · refine le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦ le_min ?_ ?_
        · exact le_trans (min_le_left _ _)
            (iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi le_rfl)))
        · refine le_trans (min_le_right _ _) ?_
          change min 1 ((bits f (.inr a) : ℝ) + (t : ℝ)) ≤ min 1 ((f.val (n, i) : ℝ) + (t : ℝ))
          have hle : (bits f (.inr a) : ℝ) ≤ (f.val (n, i) : ℝ) :=
            show bits f (.inr a) ≤ f.val (n, i) from
              iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi le_rfl))
          exact min_le_min_left 1 (by linarith)
  have hmem : ((x.val, y.val), t) ∈ closure ((range bits ×ˢ range bits) ×ˢ ({t} : Set I)) := by
    rw [closure_prod_eq, closure_prod_eq]
    exact ⟨⟨x.property, y.property⟩, subset_closure (mem_singleton t)⟩
  have himg := image_closure_subset_closure_image continuous_slide (mem_image_of_mem _ hmem)
  refine closure_mono ?_ himg
  rintro _ ⟨⟨⟨_, _⟩, s⟩, ⟨⟨⟨f, rfl⟩, ⟨g, rfl⟩⟩, hs⟩, rfl⟩
  exact hop_range f g s

private theorem arcJoined_of_le_in_box {U : Set Cube}
    (hUord : ∀ a b c : Cube, a ∈ U → b ∈ U → (∀ p, a p ≤ c p ∧ c p ≤ b p) → c ∈ U)
    {x y : Space} (hx : x.val ∈ U) (hy : y.val ∈ U) (hle : ∀ p, x.val p ≤ y.val p) :
    ArcJoined (⟨x, hx⟩ : (Subtype.val ⁻¹' U : Set Space)) ⟨y, hy⟩ := by
  intro hne_xy
  have hxy : x ≠ y := fun h ↦ hne_xy (Subtype.ext h)
  let D : Set ℝ := range fun p : (ℕ × ℕ) ⊕ SlalomChain.Index ↦ (y.val p : ℝ) - (x.val p : ℝ)
  have hDbdd : BddAbove D := ⟨1, by
    rintro _ ⟨p, rfl⟩
    linarith [(y.val p).property.2, (x.val p).property.1]⟩
  let T : ℝ := sSup D
  have hTpos : 0 < T := by
    have hex : ∃ p, x.val p ≠ y.val p := by
      by_contra h; push Not at h; exact hxy (Subtype.ext (funext h))
    obtain ⟨p, hp⟩ := hex
    have hlt : (x.val p : ℝ) < (y.val p : ℝ) := lt_of_le_of_ne (hle p) (fun h ↦ hp (Subtype.ext h))
    exact lt_of_lt_of_le (sub_pos.mpr hlt) (le_csSup hDbdd (mem_range_self p))
  have hTle1 : T ≤ 1 := csSup_le ⟨_, mem_range_self (.inl (0, 0))⟩ fun _ ⟨p, hp⟩ ↦ by
    subst hp; linarith [(y.val p).property.2, (x.val p).property.1]
  let sc (s : I) : I :=
    ⟨(s : ℝ) * T, mul_nonneg s.property.1 hTpos.le, by nlinarith [s.property.1, s.property.2]⟩
  have hsc_cont : Continuous sc :=
    Continuous.subtype_mk (continuous_subtypeVal.mul continuous_const) _
  have hslide_U : ∀ s : I, slide x.val y.val (sc s) ∈ U := fun s ↦
    hUord x.val y.val _ hx hy fun p ↦
      ⟨le_min (hle p) (by
        change (x.val p : ℝ) ≤ min 1 ((x.val p : ℝ) + (sc s : ℝ))
        exact le_min (x.val p).property.2 (by linarith [(sc s).property.1])),
       min_le_left _ _⟩
  have hslide_cont : Continuous (fun s : I ↦ slide x.val y.val (sc s)) := by
    change Continuous ((fun q : (Cube × Cube) × I ↦ slide q.1.1 q.1.2 q.2) ∘
      fun s : I ↦ ((x.val, y.val), sc s))
    exact continuous_slide.comp (continuous_const.prodMk hsc_cont)
  let γ : Path (⟨x, hx⟩ : (Subtype.val ⁻¹' U : Set Space)) ⟨y, hy⟩ :=
    { toFun := fun s ↦ ⟨⟨slide x.val y.val (sc s), slide_mem_space (sc s)⟩, hslide_U s⟩
      continuous_toFun := Continuous.subtype_mk (Continuous.subtype_mk hslide_cont _) _
      source' := by
        apply Subtype.ext; apply Subtype.ext; funext p; apply Subtype.ext
        change min (y.val p : ℝ) (min 1 ((x.val p : ℝ) + 0 * T)) = (x.val p : ℝ)
        rw [zero_mul, add_zero, min_eq_right (x.val p).property.2,
          min_eq_right (show (x.val p : ℝ) ≤ (y.val p : ℝ) from hle p)]
      target' := by
        apply Subtype.ext; apply Subtype.ext; funext p; apply Subtype.ext
        have hleT : (y.val p : ℝ) - (x.val p : ℝ) ≤ T := le_csSup hDbdd (mem_range_self p)
        change min (y.val p : ℝ) (min 1 ((x.val p : ℝ) + 1 * T)) = (y.val p : ℝ)
        rw [one_mul, min_eq_left]
        exact le_min (y.val p).property.2 (by linarith) }
  refine ⟨γ, fun s₁ s₂ heq ↦ ?_⟩
  by_contra hne
  have hlt_or : (s₁ : ℝ) < (s₂ : ℝ) ∨ (s₂ : ℝ) < (s₁ : ℝ) :=
    lt_or_gt_of_ne fun h ↦ hne (Subtype.ext h)
  have hstep : ∀ a b : I, (a : ℝ) < (b : ℝ) →
      slide x.val y.val (sc a) ≠ slide x.val y.val (sc b) := by
    intro a b hab hEq
    have hltT : (a : ℝ) * T < T := by nlinarith [b.property.2]
    obtain ⟨_, ⟨p, rfl⟩, hp⟩ := exists_lt_of_lt_csSup ⟨_, mem_range_self (.inl (0, 0))⟩ hltT
    have hp_eq := congrArg Subtype.val (congrFun hEq p)
    change min (y.val p : ℝ) (min 1 ((x.val p : ℝ) + (a : ℝ) * T)) =
      min (y.val p : ℝ) (min 1 ((x.val p : ℝ) + (b : ℝ) * T)) at hp_eq
    have h1 : (x.val p : ℝ) + (a : ℝ) * T < (y.val p : ℝ) := by linarith
    have h2 : (x.val p : ℝ) + (a : ℝ) * T < (x.val p : ℝ) + (b : ℝ) * T := by nlinarith
    have hle1 : (x.val p : ℝ) + (a : ℝ) * T < 1 := lt_of_lt_of_le h1 (y.val p).property.2
    rw [min_eq_right hle1.le, min_eq_right h1.le] at hp_eq
    have h3 : (x.val p : ℝ) + (a : ℝ) * T <
        min (y.val p : ℝ) (min 1 ((x.val p : ℝ) + (b : ℝ) * T)) :=
      lt_min h1 (lt_min hle1 h2)
    linarith
  have hval : slide x.val y.val (sc s₁) = slide x.val y.val (sc s₂) :=
    congrArg (fun z ↦ z.val.val) heq
  rcases hlt_or with h | h
  · exact hstep s₁ s₂ h hval
  · exact hstep s₂ s₁ h hval.symm

private theorem injectivelyPathConnected_box {U : Set Cube}
    (hUbox : ∀ a b c : Cube, a ∈ U → b ∈ U →
      (∀ p, min (a p) (b p) ≤ c p ∧ c p ≤ max (a p) (b p)) → c ∈ U) :
    InjectivelyPathConnectedSpace (Subtype.val ⁻¹' U : Set Space) := by
  have hUord : ∀ a b c : Cube, a ∈ U → b ∈ U → (∀ p, a p ≤ c p ∧ c p ≤ b p) → c ∈ U :=
    fun a b c ha hb h ↦ hUbox a b c ha hb fun p ↦
      ⟨le_trans (min_le_left _ _) (h p).1, le_trans (h p).2 (le_max_right _ _)⟩
  constructor
  intro a b hab
  let z : Space := ⟨fun p ↦ min (a.val.val p) (b.val.val p), min_mem_space⟩
  have hzU : z.val ∈ U := hUbox a.val.val b.val.val z.val a.property b.property fun p ↦
    ⟨le_rfl, min_le_max⟩
  have h1 : ArcJoined ⟨z, hzU⟩ a := arcJoined_of_le_in_box hUord hzU a.property fun p ↦
    min_le_left _ _
  have h2 : ArcJoined ⟨z, hzU⟩ b := arcJoined_of_le_in_box hUord hzU b.property fun p ↦
    min_le_right _ _
  exact (h1.symm.trans h2) hab

/-- `Space` is locally arc connected. -/
theorem locallyArcConnected : LocallyInjectivelyPathConnectedSpace Space := by
  constructor
  intro x U hUo hxU
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
  obtain ⟨F, V, hV, hFV⟩ := isOpen_pi_iff.mp hWo x.val hxU
  have hI : ∀ p ∈ F, ∃ a b : ℝ, a < (x.val p : ℝ) ∧ (x.val p : ℝ) < b ∧
      {t : I | a < (t : ℝ) ∧ (t : ℝ) < b} ⊆ V p := by
    intro p hp
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hV p hp).1 (x.val p) (hV p hp).2
    refine ⟨(x.val p : ℝ) - ε, (x.val p : ℝ) + ε, by linarith, by linarith, fun t ht ↦ hball ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    constructor <;> linarith [ht.1, ht.2]
  choose a b ha hb hsub using hI
  let B : Set Cube := {y | ∀ p (hp : p ∈ F), a p hp < (y p : ℝ) ∧ (y p : ℝ) < b p hp}
  have hBo : IsOpen B := by
    have heq : B = ⋂ p ∈ F.attach,
        {y : Cube | a p.val p.property < (y p.val : ℝ) ∧ (y p.val : ℝ) < b p.val p.property} := by
      ext y; simp only [Sum.forall, Prod.forall, mem_ofPred_eq, Finset.mem_attach, iInter_true,
          mem_iInter, Subtype.forall, B]
    rw [heq]
    refine isOpen_biInter_finset fun p _ ↦ ?_
    have hc : Continuous (fun y : Cube ↦ (y p.val : ℝ)) :=
      continuous_subtypeVal.comp (continuous_apply p.val)
    exact (isOpen_lt continuous_const hc).inter (isOpen_lt hc continuous_const)
  have hxB : x.val ∈ B := fun p hp ↦ ⟨ha p hp, hb p hp⟩
  have hBW : B ⊆ W := fun y hy ↦ hFV fun p hp ↦ hsub p hp (hy p hp)
  have hBbox : ∀ u v w : Cube, u ∈ B → v ∈ B →
      (∀ p, min (u p) (v p) ≤ w p ∧ w p ≤ max (u p) (v p)) → w ∈ B := by
    intro u v w hu hv h p hp
    have h1 := (h p).1
    have h2 := (h p).2
    change min (u p : ℝ) (v p : ℝ) ≤ (w p : ℝ) at h1
    change (w p : ℝ) ≤ max (u p : ℝ) (v p : ℝ) at h2
    exact ⟨lt_of_lt_of_le (lt_min (hu p hp).1 (hv p hp).1) h1,
      lt_of_le_of_lt h2 (max_lt (hu p hp).2 (hv p hp).2)⟩
  exact ⟨Subtype.val ⁻¹' B, hBo.preimage continuous_subtypeVal, hxB, preimage_mono hBW,
    injectivelyPathConnected_box hBbox⟩

/-- `Space` is arc connected. -/
theorem arcConnected : InjectivelyPathConnectedSpace Space := by
  have : InjectivelyPathConnectedSpace (Subtype.val ⁻¹' (univ : Set Cube) : Set Space) :=
    injectivelyPathConnected_box fun _ _ _ _ _ _ ↦ trivial
  let e : (Subtype.val ⁻¹' (univ : Set Cube) : Set Space) ≃ₜ Space :=
    { toFun := Subtype.val
      invFun := fun x ↦ ⟨x, trivial⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_subtypeVal
      continuous_invFun := continuous_id.subtype_mk _ }
  exact injectivelyPathConnectedSpace_of_continuous_bijective e.continuous e.injective e.surjective

private def row (x : Space) (n : ℕ) : Set ℕ := {i | (0 : ℝ) < (x.val (Sum.inl (n, i)) : ℝ)}

private theorem row_bound (x : Space) (n : ℕ) (s : Finset ℕ) (h : ∀ i ∈ s, i ∈ row x n) :
    s.card ≤ n := by
  have he : ∀ᶠ y : Cube in 𝓝 x.val, ∀ i ∈ s, (0 : ℝ) < (y (Sum.inl (n, i)) : ℝ) :=
    (eventually_all_finset s).mpr fun i hi ↦
      (isOpen_lt continuous_const
        (continuous_subtypeVal.comp (continuous_apply (Sum.inl (n, i))))).mem_nhds (h i hi)
  obtain ⟨_, ⟨f, rfl⟩, hf⟩ :=
    ((mem_closure_iff_frequently.mp x.property).and_eventually he).exists
  have hsub : s ⊆ f.supp.val n := fun i hi ↦ by
    by_contra hnot
    have hpos : (0 : ℝ) < (f.val (n, i) : ℝ) := hf i hi
    rw [f.zero_outside n i hnot] at hpos
    exact lt_irrefl 0 hpos
  exact (Finset.card_le_card hsub).trans (f.supp.property.1 n)

private theorem finite_row (x : Space) (n : ℕ) : (row x n).Finite := by
  by_contra h
  obtain ⟨s, hs, hf, hn⟩ := Set.Infinite.exists_subset_ncard_eq h (n + 1)
  have he := row_bound x n hf.toFinset fun i hi ↦ hs (hf.mem_toFinset.mp hi)
  rw [← ncard_eq_toFinset_card _ hf, hn] at he
  exact Nat.not_succ_le_self _ he

private theorem inr_le_base (x : Space) (a : SlalomChain.Index) (n i : ℕ)
    (hi : i ∈ (chain a).val n) : x.val (.inr a) ≤ x.val (.inl (n, i)) := by
  have hcl : IsClosed {y : Cube | y (Sum.inr a) ≤ y (Sum.inl (n, i))} :=
    isClosed_le (continuous_apply (Sum.inr a)) (continuous_apply (Sum.inl (n, i)))
  have hsub : range bits ⊆ {y : Cube | y (Sum.inr a) ≤ y (Sum.inl (n, i))} := by
    rintro _ ⟨f, rfl⟩
    change (⨅ (n : ℕ) (i : ℕ) (_ : i ∈ (chain a).val n), f.val (n, i)) ≤ f.val (n, i)
    exact iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi le_rfl))
  exact closure_minimal hsub hcl x.property

/-- `Space` is not separable. -/
theorem not_separable : ¬SeparableSpace Space := by
  intro _
  obtain ⟨S, hs, hd⟩ := exists_countable_dense Space
  have : Countable S := hs.to_subtype
  let B (x : S) (n : ℕ) := (finite_row x.val n).toFinset
  obtain ⟨a, ha⟩ := escape B fun x n ↦ row_bound _ _ _ fun i hi ↦
    (finite_row x.val n).mem_toFinset.mp hi
  let V : Set Space := {x | (0 : ℝ) < (x.val (Sum.inr a) : ℝ)}
  have hv : IsOpen V := isOpen_lt continuous_const
    (continuous_subtypeVal.comp ((continuous_apply (Sum.inr a)).comp continuous_subtypeVal))
  let f₀ : FuzzySmall :=
    { supp := chain a
      val := fun p ↦ by classical exact if p.2 ∈ (chain a).val p.1 then 1 else 0
      zero_outside := fun n i hi ↦ by simp [hi] }
  have hf₀_mem : point f₀ ∈ V := by
    change (0 : ℝ) < ((⨅ (n : ℕ) (i : ℕ) (_ : i ∈ (chain a).val n), f₀.val (n, i) : I) : ℝ)
    have h1 : (⨅ (n : ℕ) (i : ℕ) (_ : i ∈ (chain a).val n), f₀.val (n, i) : I) = 1 :=
      le_antisymm le_top (le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦ by simp [f₀, hi])
    rw [h1]
    norm_num
  obtain ⟨x, hx, hxs⟩ := hd.inter_open_nonempty V hv ⟨point f₀, hf₀_mem⟩
  exact ha ⟨x, hxs⟩ fun n i hi ↦ (finite_row x n).mem_toFinset.mpr
    (lt_of_lt_of_le hx (show (x.val (.inr a) : ℝ) ≤ (x.val (.inl (n, i)) : ℝ) from
      inr_le_base x a n i hi))

private def Agrees (f g : FuzzySmall) (N : ℕ) : Prop :=
  ∀ n < N, ∀ i, f.val (n, i) = g.val (n, i)

private theorem good_head (f : FuzzySmall) (U : Set Space) (ho : IsOpen U) (hf : point f ∈ U) :
    ∃ N : ℕ, (∀ n ≥ N, 2 * (f.supp.val n).card ≤ n) ∧
      ∀ g : FuzzySmall, (∀ p, f.val p ≤ g.val p) → Agrees f g N → point g ∈ U := by
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, V, hV, hFV⟩ := isOpen_pi_iff.mp hWo (bits f) hf
  obtain ⟨N₀, hN₀⟩ := eventually_atTop.mp (f.supp.property.2 2)
  have hcoord : ∀ p ∈ F, ∃ M : ℕ, ∀ g : FuzzySmall,
      (∀ q, f.val q ≤ g.val q) → Agrees f g M → bits g p ∈ V p := by
    intro p hp
    rcases p with ⟨n, i⟩ | a
    · refine ⟨n + 1, fun g _ hag ↦ ?_⟩
      have heq : bits g (.inl (n, i)) = bits f (.inl (n, i)) := (hag n (Nat.lt_succ_self n) i).symm
      rw [heq]; exact (hV _ hp).2
    · by_cases h1 : (bits f (.inr a) : ℝ) = 1
      · refine ⟨0, fun g hfg _ ↦ ?_⟩
        have hge : bits f (.inr a) ≤ bits g (.inr a) :=
          le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦
            le_trans (iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi le_rfl))) (hfg (n, i))
        have heq : bits g (.inr a) = bits f (.inr a) :=
          Subtype.ext (le_antisymm ((bits g (.inr a)).property.2.trans_eq h1.symm) hge)
        rw [heq]; exact (hV (.inr a) hp).2
      · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hV (.inr a) hp).1 (bits f (.inr a))
          (hV (.inr a) hp).2
        have hlt1 : (bits f (.inr a) : ℝ) < 1 := lt_of_le_of_ne (bits f (.inr a)).property.2 h1
        have hex : ∃ n i, i ∈ (chain a).val n ∧
            (f.val (n, i) : ℝ) < (bits f (.inr a) : ℝ) + ε := by
          by_contra hno
          push Not at hno
          have hle : (⟨min 1 ((bits f (.inr a) : ℝ) + ε),
              le_min zero_le_one (by linarith [(bits f (.inr a)).property.1]),
              min_le_left _ _⟩ : I) ≤ bits f (.inr a) := by
            refine le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦ ?_
            change min 1 ((bits f (.inr a) : ℝ) + ε) ≤ (f.val (n, i) : ℝ)
            exact le_trans (min_le_right _ _) (hno n i hi)
          have hlt2 : (bits f (.inr a) : ℝ) < min 1 ((bits f (.inr a) : ℝ) + ε) :=
            lt_min hlt1 (by linarith)
          exact hlt2.not_ge hle
        obtain ⟨n₀, i₀, hi₀, hfi₀⟩ := hex
        refine ⟨n₀ + 1, fun g hfg hag ↦ hball ?_⟩
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
        have hge : (bits f (.inr a) : ℝ) ≤ (bits g (.inr a) : ℝ) :=
          show bits f (.inr a) ≤ bits g (.inr a) from
            le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦
              le_trans (iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi le_rfl))) (hfg (n, i))
        have hle : (bits g (.inr a) : ℝ) ≤ (g.val (n₀, i₀) : ℝ) :=
          show bits g (.inr a) ≤ g.val (n₀, i₀) from
            iInf_le_of_le n₀ (iInf_le_of_le i₀ (iInf_le_of_le hi₀ le_rfl))
        have heq : g.val (n₀, i₀) = f.val (n₀, i₀) := (hag n₀ (Nat.lt_succ_self n₀) i₀).symm
        rw [heq] at hle
        constructor <;> linarith
  choose M hM using hcoord
  let N := max N₀ (F.attach.sup fun p ↦ M p.val p.property)
  refine ⟨N, fun n hn ↦ hN₀ n ((le_max_left _ _).trans hn), fun g hfg hag ↦ ?_⟩
  change bits g ∈ W
  apply hFV
  intro p hp
  apply hM p hp g hfg
  intro n hn i
  exact hag n (lt_of_lt_of_le hn ((Finset.le_sup (f := fun q : {q // q ∈ F} ↦ M q.val q.property)
    (Finset.mem_attach F ⟨p, hp⟩)).trans (le_max_right _ _))) i

private theorem exists_rational_in_open (U : Set Space) (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ f : FuzzySmall, point f ∈ U ∧
      ∀ n i, ∃ q : ℚ, (f.val (n, i) : ℝ) = (q : ℝ) := by
  have hdense : DenseRange point := by
    intro x
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact closure_mono (show range bits ⊆ Subtype.val '' range point by
      rintro _ ⟨f, rfl⟩; exact ⟨_, mem_range_self f, rfl⟩) x.property
  obtain ⟨f, hf⟩ := hdense.exists_mem_open ho hne
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, V, hV, hFV⟩ := isOpen_pi_iff.mp hWo (bits f) hf
  have hε : ∃ ε : ℝ, 0 < ε ∧ ∀ p ∈ F, Metric.ball (bits f p) ε ⊆ V p := by
    have h1 : ∀ p ∈ F, ∃ ε : ℝ, 0 < ε ∧ Metric.ball (bits f p) ε ⊆ V p :=
      fun p hp ↦ Metric.isOpen_iff.mp (hV p hp).1 (bits f p) (hV p hp).2
    choose ε hεp hεsub using h1
    by_cases hF : F.Nonempty
    · let S_eps := F.attach.image fun p ↦ ε p.val p.property
      have hSne : S_eps.Nonempty := by
        obtain ⟨p, hp⟩ := hF
        exact ⟨ε p hp, Finset.mem_image.mpr ⟨⟨p, hp⟩, Finset.mem_attach _ _, rfl⟩⟩
      let δ := S_eps.min' hSne
      have hδpos : 0 < δ := by
        obtain ⟨q, _, heq⟩ := Finset.mem_image.mp (Finset.min'_mem S_eps hSne)
        change 0 < S_eps.min' hSne
        rw [← heq]
        exact hεp q.val q.property
      refine ⟨δ, hδpos, fun p hp z hz ↦ hεsub p hp ?_⟩
      exact Metric.mem_ball.mpr (lt_of_lt_of_le (Metric.mem_ball.mp hz)
        (Finset.min'_le S_eps _ (Finset.mem_image.mpr ⟨⟨p, hp⟩, Finset.mem_attach _ _, rfl⟩)))
    · exact ⟨1, zero_lt_one, fun p hp ↦ (hF ⟨p, hp⟩).elim⟩
  obtain ⟨ε, hεpos, hεsub⟩ := hε
  have hrat : ∀ p : ℕ × ℕ, ∃ q : ℚ, (0 : ℚ) ≤ q ∧ q ≤ 1 ∧
      |(q : ℝ) - (f.val p : ℝ)| < ε / 2 ∧ (p.2 ∉ f.supp.val p.1 → q = 0) := by
    intro p
    by_cases hp : p.2 ∈ f.supp.val p.1
    · let a : ℝ := max 0 ((f.val p : ℝ) - ε / 4)
      let b : ℝ := min 1 ((f.val p : ℝ) + ε / 4)
      have hab : a < b := by
        dsimp only [a, b]
        rw [max_lt_iff, lt_min_iff, lt_min_iff]
        constructor <;> constructor <;> linarith [(f.val p).property.1, (f.val p).property.2]
      obtain ⟨q, hqa, hqb⟩ := exists_rat_btwn hab
      refine ⟨q, by exact_mod_cast le_trans (le_max_left _ _) hqa.le,
        by exact_mod_cast le_trans hqb.le (min_le_left _ _), abs_lt.mpr ⟨?_, ?_⟩,
        fun h ↦ (h hp).elim⟩
      · linarith [le_max_right (0 : ℝ) ((f.val p : ℝ) - ε / 4)]
      · linarith [min_le_right (1 : ℝ) ((f.val p : ℝ) + ε / 4)]
    · refine ⟨0, le_rfl, zero_le_one, ?_, fun _ ↦ rfl⟩
      rw [f.zero_outside p.1 p.2 hp]
      simp only [Rat.cast_zero, Icc.coe_zero, sub_self, abs_zero, hεpos, div_pos_iff_of_pos_left,
          Nat.ofNat_pos]
  choose q_of hq0 hq1 hqdiff hqzero using hrat
  let g : FuzzySmall :=
    { supp := f.supp
      val := fun p ↦ ⟨(q_of p : ℝ), by exact_mod_cast hq0 p, by exact_mod_cast hq1 p⟩
      zero_outside := fun n i hi ↦ Subtype.ext (by simp [hqzero (n, i) hi]) }
  refine ⟨g, ?_, fun n i ↦ ⟨q_of (n, i), rfl⟩⟩
  change bits g ∈ W
  apply hFV
  intro p hp
  apply hεsub p hp
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
  rcases p with ⟨n, i⟩ | a
  · have h := abs_lt.mp (hqdiff (n, i))
    change -ε < (q_of (n, i) : ℝ) - (f.val (n, i) : ℝ) ∧ (q_of (n, i) : ℝ) - (f.val (n, i) : ℝ) < ε
    constructor <;> linarith
  · have h1 : (bits f (.inr a) : ℝ) - ε / 2 ≤ (bits g (.inr a) : ℝ) := by
      have hlb : (⟨max 0 ((bits f (.inr a) : ℝ) - ε / 2), le_max_left _ _,
          max_le zero_le_one (by linarith [(bits f (.inr a)).property.2])⟩ : I) ≤
          bits g (.inr a) := by
        refine le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦ ?_
        change max 0 ((bits f (.inr a) : ℝ) - ε / 2) ≤ (g.val (n, i) : ℝ)
        refine max_le (g.val (n, i)).property.1 ?_
        have hle : (bits f (.inr a) : ℝ) ≤ (f.val (n, i) : ℝ) :=
          show bits f (.inr a) ≤ f.val (n, i) from
            iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi le_rfl))
        change (bits f (.inr a) : ℝ) - ε / 2 ≤ (q_of (n, i) : ℝ)
        linarith [(abs_lt.mp (hqdiff (n, i))).1]
      exact le_trans (le_max_right 0 _) hlb
    have h2 : (bits g (.inr a) : ℝ) ≤ (bits f (.inr a) : ℝ) + ε / 2 := by
      have hub : (⟨max 0 ((bits g (.inr a) : ℝ) - ε / 2), le_max_left _ _,
          max_le zero_le_one (by linarith [(bits g (.inr a)).property.2])⟩ : I) ≤
          bits f (.inr a) := by
        refine le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦ ?_
        change max 0 ((bits g (.inr a) : ℝ) - ε / 2) ≤ (f.val (n, i) : ℝ)
        refine max_le (f.val (n, i)).property.1 ?_
        have hle : (bits g (.inr a) : ℝ) ≤ (g.val (n, i) : ℝ) :=
          show bits g (.inr a) ≤ g.val (n, i) from
            iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi le_rfl))
        change (bits g (.inr a) : ℝ) - ε / 2 ≤ (f.val (n, i) : ℝ)
        have hle' : (bits g (.inr a) : ℝ) ≤ (q_of (n, i) : ℝ) := hle
        linarith [(abs_lt.mp (hqdiff (n, i))).2]
      linarith [le_trans (le_max_right 0 ((bits g (.inr a) : ℝ) - ε / 2)) hub]
    constructor <;> linarith

private theorem merge_fuzzy (f g : FuzzySmall) {N : ℕ}
    (hf : ∀ n ≥ N, 2 * (f.supp.val n).card ≤ n) (hg : ∀ n ≥ N, 2 * (g.supp.val n).card ≤ n)
    (he : Agrees f g N) (hsupp : ∀ n < N, f.supp.val n = g.supp.val n) :
    ∃ h : FuzzySmall, (∀ p, f.val p ≤ h.val p) ∧ (∀ p, g.val p ≤ h.val p) ∧
      Agrees f h N ∧ Agrees g h N := by
  let C (n : ℕ) := f.supp.val n ∪ g.supp.val n
  have hc : Narrow C := by
    intro n
    by_cases hn : n < N
    · simpa [C, hsupp n hn] using g.supp.property.1 n
    apply (Finset.card_union_le _ _).trans
    have := hf n (not_lt.mp hn)
    have := hg n (not_lt.mp hn)
    omega
  have ht : Thin C := by
    intro k
    filter_upwards [f.supp.property.2 (2 * k), g.supp.property.2 (2 * k)] with n hA hB
    apply (Nat.mul_le_mul_left k (Finset.card_union_le _ _)).trans
    rw [mul_add]
    rw [mul_assoc] at hA hB
    omega
  let h : FuzzySmall :=
    { supp := ⟨C, hc, ht⟩
      val := fun p ↦ max (f.val p) (g.val p)
      zero_outside := fun n i hi ↦ by
        rw [Finset.mem_union, not_or] at hi
        rw [f.zero_outside n i hi.1, g.zero_outside n i hi.2, max_self] }
  refine ⟨h, fun _ ↦ le_max_left _ _, fun _ ↦ le_max_right _ _,
    fun n hn i ↦ by simp [h, he n hn i], fun n hn i ↦ by simp [h, he n hn i]⟩

/-- `Space` is `σ`-linked: nonempty open sets admit a countable colouring such that any two
monochromatic open sets intersect. -/
theorem exists_countable_coloring :
    ∃ (C : Type) (_ : Countable C) (c : {U : Set Space // IsOpen U ∧ U.Nonempty} → C),
      ∀ U V, c U = c V → (U.val ∩ V.val).Nonempty := by
  let OpenNE := {U : Set Space // IsOpen U ∧ U.Nonempty}
  choose f hf hrat using fun s : OpenNE ↦ exists_rational_in_open s.val s.property.1 s.property.2
  choose N hN hgood using fun s : OpenNE ↦ good_head (f s) s.val s.property.1 (hf s)
  choose q_of hq_of using fun s : OpenNE ↦ fun p : ℕ × ℕ ↦ hrat s p.1 p.2
  let color (s : OpenNE) : Σ n : ℕ, Fin n → Finset (ℕ × ℚ) :=
    ⟨N s, fun k ↦ ((f s).supp.val k).image fun i ↦ (i, q_of s (k, i))⟩
  refine ⟨Σ n : ℕ, Fin n → Finset (ℕ × ℚ), inferInstance, color, fun s t hst ↦ ?_⟩
  have hn : N s = N t := congrArg Sigma.fst hst
  have hset : ∀ k (hk : k < N s),
      ((f s).supp.val k).image (fun i ↦ (i, q_of s (k, i))) =
      ((f t).supp.val k).image (fun i ↦ (i, q_of t (k, i))) := by
    intro k hk
    let read (c : Σ n : ℕ, Fin n → Finset (ℕ × ℚ)) := if h : k < c.1 then c.2 ⟨k, h⟩ else ∅
    simpa [read, color, hk, show k < N t from hn ▸ hk] using congrArg read hst
  have hsupp : ∀ k < N s, (f s).supp.val k = (f t).supp.val k := by
    intro k hk
    have h1 := congrArg (Finset.image Prod.fst) (hset k hk)
    simpa only [Finset.image_image, Function.comp_def, Finset.image_id'] using h1
  have hag : Agrees (f s) (f t) (N s) := by
    intro k hk i
    by_cases hi : i ∈ (f s).supp.val k
    · have hmem : (i, q_of s (k, i)) ∈
          ((f t).supp.val k).image (fun j ↦ (j, q_of t (k, j))) := by
        rw [← hset k hk]
        exact Finset.mem_image_of_mem _ hi
      obtain ⟨j, _, hj⟩ := Finset.mem_image.mp hmem
      have hji : j = i := congrArg Prod.fst hj
      have hqeq : q_of t (k, i) = q_of s (k, i) := hji ▸ congrArg Prod.snd hj
      exact Subtype.ext (by rw [hq_of s (k, i), hq_of t (k, i), hqeq])
    · have hi' : i ∉ (f t).supp.val k := hsupp k hk ▸ hi
      rw [(f s).zero_outside k i hi, (f t).zero_outside k i hi']
  obtain ⟨h, h1, h2, h3, h4⟩ := merge_fuzzy (f s) (f t) (hN s) (hn.symm ▸ hN t) hag hsupp
  exact ⟨point h, hgood s h h1 h3, hgood t h h2 (hn ▸ h4)⟩

/-- `Space` satisfies the countable chain condition. -/
theorem ccc : ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro S ho hd
  obtain ⟨C, _, c, hc⟩ := exists_countable_coloring
  let g : S → C := fun s ↦ c ⟨s.val, ho s.val s.property⟩
  have hg_inj : Function.Injective g := by
    intro s t hst
    apply Subtype.ext
    by_contra hne
    obtain ⟨x, hx1, hx2⟩ := hc ⟨s.val, ho s.val s.property⟩ ⟨t.val, ho t.val t.property⟩ hst
    exact disjoint_left.mp (hd s.property t.property hne) hx1 hx2
  exact countable_coe_iff.mp hg_inj.countable

private def base (x : Space) (p : ℕ × ℕ) : I := x.val (.inl p)

private def baseInf (b : (ℕ × ℕ) → I) (a : SlalomChain.Index) : I :=
  ⨅ (n : ℕ) (i : ℕ) (_ : i ∈ (chain a).val n), b (n, i)

private theorem inr_le_baseInf (x : Space) (a : SlalomChain.Index) :
    x.val (.inr a) ≤ baseInf (base x) a :=
  le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦ inr_le_base x a n i hi

private theorem inr_step_ge (x : Space) {a b : SlalomChain.Index} (hab : a < b) :
    ∃ N : ℕ, min (⨅ (n : Fin N) (i : ℕ) (_ : i ∈ (chain a).val n), base x (n, i)) (x.val (.inr b)) ≤
      x.val (.inr a) := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (increasing hab)
  refine ⟨N, ?_⟩
  let S : Finset (ℕ × ℕ) := (Finset.range N).biUnion fun n ↦ ((chain a).val n).image fun i ↦ (n, i)
  have hfin_eq : ∀ y : Cube,
      (⨅ (n : Fin N) (i : ℕ) (_ : i ∈ (chain a).val n), y (.inl (n, i))) =
      S.inf (fun p ↦ y (.inl p)) := by
    intro y
    apply le_antisymm
    · refine Finset.le_inf fun p hp ↦ ?_
      obtain ⟨n, hn, hp'⟩ := Finset.mem_biUnion.mp hp
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hp'
      exact iInf_le_of_le ⟨n, Finset.mem_range.mp hn⟩ (iInf_le_of_le i (iInf_le_of_le hi le_rfl))
    · refine le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦ ?_
      have hmem : ((n : ℕ), i) ∈ S :=
        Finset.mem_biUnion.mpr ⟨n, Finset.mem_range.mpr n.isLt, Finset.mem_image_of_mem _ hi⟩
      exact Finset.inf_le hmem
  have hcl : IsClosed {y : Cube |
      min (S.inf fun p ↦ y (Sum.inl p)) (y (Sum.inr b)) ≤ y (Sum.inr a)} := by
    refine isClosed_le (Continuous.min ?_ (continuous_apply (Sum.inr b)))
      (continuous_apply (Sum.inr a))
    refine Finset.induction_on S continuous_const fun p s _ ih ↦ ?_
    simp only [Finset.inf_insert]
    exact (continuous_apply (Sum.inl p)).min ih
  have hsub : range bits ⊆
      {y : Cube | min (S.inf fun p ↦ y (Sum.inl p)) (y (Sum.inr b)) ≤ y (Sum.inr a)} := by
    rintro _ ⟨f, rfl⟩
    change min (S.inf fun p ↦ f.val p) (bits f (.inr b)) ≤ bits f (.inr a)
    refine le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦ ?_
    by_cases hn : n < N
    · have hmem : (n, i) ∈ S :=
        Finset.mem_biUnion.mpr ⟨n, Finset.mem_range.mpr hn, Finset.mem_image_of_mem _ hi⟩
      exact le_trans (min_le_left _ _) (Finset.inf_le hmem)
    · have hi' : i ∈ (chain b).val n := hN n (not_lt.mp hn) hi
      exact le_trans (min_le_right _ _)
        (iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi' le_rfl)))
  change min (⨅ (n : Fin N) (i : ℕ) (_ : i ∈ (chain a).val n), x.val (.inl (n, i)))
    (x.val (.inr b)) ≤ x.val (.inr a)
  rw [hfin_eq x.val]
  exact closure_minimal hsub hcl x.property

private def deficit (x : Space) (a : SlalomChain.Index) : I :=
  ⨅ (c : SlalomChain.Index) (_ : c ≤ a) (_ : x.val (.inr c) < baseInf (base x) c), x.val (.inr c)

private theorem deficit_antitone (x : Space) : Antitone (deficit x) := by
  intro a₁ a₂ h
  refine le_iInf fun c ↦ le_iInf fun hc ↦ le_iInf fun hlt ↦ ?_
  exact iInf_le_of_le c (iInf_le_of_le (hc.trans h) (iInf_le_of_le hlt le_rfl))

private theorem inr_eq_min_deficit (x : Space) (a : SlalomChain.Index) :
    x.val (.inr a) = min (baseInf (base x) a) (deficit x a) := by
  have hle_def : x.val (.inr a) ≤ deficit x a := by
    refine le_iInf fun c ↦ le_iInf fun hca ↦ le_iInf fun hlt ↦ ?_
    rcases eq_or_lt_of_le hca with rfl | hlt'
    · exact le_rfl
    · obtain ⟨N, hstep⟩ := inr_step_ge x hlt'
      have hhead : baseInf (base x) c ≤
          ⨅ (n : Fin N) (i : ℕ) (_ : i ∈ (chain c).val n), base x (n, i) :=
        le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦
          iInf_le_of_le (n : ℕ) (iInf_le_of_le i (iInf_le_of_le hi le_rfl))
      have hhead_gt : x.val (.inr c) <
          ⨅ (n : Fin N) (i : ℕ) (_ : i ∈ (chain c).val n), base x (n, i) :=
        lt_of_lt_of_le hlt hhead
      rcases min_le_iff.mp hstep with hbad | hgood
      · exact (hhead_gt.not_ge hbad).elim
      · exact hgood
  apply le_antisymm (le_min (inr_le_baseInf x a) hle_def)
  rcases eq_or_lt_of_le (inr_le_baseInf x a) with heq | hlt
  · exact heq ▸ min_le_left _ _
  · exact le_trans (min_le_right _ _)
      (iInf_le_of_le a (iInf_le_of_le le_rfl (iInf_le_of_le hlt le_rfl)))

/-- `Space` has cardinality continuum. -/
theorem card_eq : #Space = 𝔠 := by
  apply le_antisymm
  · let cutOf (x : Space) (q : ℚ) : Option SlalomChain.Index := by
      classical
      exact if h : ∃ a : SlalomChain.Index, (deficit x a : ℝ) ≤ (q : ℝ)
        then some (wellFounded_lt.min {a | (deficit x a : ℝ) ≤ (q : ℝ)} h) else none
    have hinj : Function.Injective (fun x : Space ↦ (base x, cutOf x)) := by
      intro x y h
      have hb : base x = base y := congrArg Prod.fst h
      have hc : cutOf x = cutOf y := congrArg Prod.snd h
      have hdef_eq : deficit x = deficit y := by
        funext a
        by_contra hne
        have hlt_or : (deficit x a : ℝ) < (deficit y a : ℝ) ∨
            (deficit y a : ℝ) < (deficit x a : ℝ) :=
          lt_or_gt_of_ne fun heq ↦ hne (Subtype.ext heq)
        have hcontr : ∀ u v : Space, cutOf u = cutOf v →
            (deficit u a : ℝ) < (deficit v a : ℝ) → False := by
          intro u v huv hlt
          obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
          have hqeq := congrFun huv q
          have hexu : ∃ c : SlalomChain.Index, (deficit u c : ℝ) ≤ (q : ℝ) := ⟨a, hq1.le⟩
          classical
          simp only [cutOf, dite_eq_left hexu] at hqeq
          split at hqeq
          · rename_i hexv
            have hmin_eq : wellFounded_lt.min {c | (deficit u c : ℝ) ≤ (q : ℝ)} hexu =
                wellFounded_lt.min {c | (deficit v c : ℝ) ≤ (q : ℝ)} hexv :=
              Option.some.inj hqeq
            have hle_a : wellFounded_lt.min {c | (deficit v c : ℝ) ≤ (q : ℝ)} hexv ≤ a :=
              hmin_eq ▸ WellFoundedLT.min_le (show (deficit u a : ℝ) ≤ q from hq1.le)
            have hv_le : (deficit v a : ℝ) ≤
                (deficit v (wellFounded_lt.min {c | (deficit v c : ℝ) ≤ (q : ℝ)} hexv) : ℝ) :=
              deficit_antitone v hle_a
            have hv_q :
                (deficit v (wellFounded_lt.min {c | (deficit v c : ℝ) ≤ (q : ℝ)} hexv) : ℝ) ≤ q :=
              wellFounded_lt.min_mem {c | (deficit v c : ℝ) ≤ (q : ℝ)} hexv
            linarith
          · cases hqeq
        rcases hlt_or with h1 | h2
        · exact hcontr x y hc h1
        · exact hcontr y x hc.symm h2
      apply Subtype.ext; funext p
      rcases p with q | a
      · exact congrFun hb q
      · rw [inr_eq_min_deficit x a, inr_eq_min_deficit y a, hb, hdef_eq]
    refine (mk_le_of_injective hinj).trans ?_
    have hI : #I = 𝔠 := by rw [unitInterval, Cardinal.mk_Icc_real zero_lt_one]
    have h1 : #((ℕ × ℕ) → I) = 𝔠 := by
      rw [mk_pi, Cardinal.prod_const, lift_id, mk_denumerable (α := ℕ × ℕ), hI, ← two_power_aleph0,
        ← power_mul, Cardinal.lift_aleph0, mul_eq_self le_rfl]
    have hi : #SlalomChain.Index ≤ 𝔠 := by
      simpa only [← power_def, mk_nat, aleph0_power_aleph0] using index_le
    have h2 : #(ℚ → Option SlalomChain.Index) ≤ 𝔠 := by
      rw [mk_pi, Cardinal.prod_const, lift_id, mk_denumerable (α := ℚ), mk_option, lift_id]
      have hopt : #SlalomChain.Index + 1 ≤ 𝔠 :=
        (add_le_add hi one_le_aleph0).trans continuum_add_aleph0.le
      calc (#SlalomChain.Index + 1) ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := power_le_power_right hopt
        _ = 𝔠 := by rw [← two_power_aleph0, ← power_mul, mul_eq_self le_rfl]
    rw [mk_prod, lift_id, lift_id, h1]
    exact (mul_le_mul_right h2 𝔠).trans continuum_mul_self.le
  · have hI : #I = 𝔠 := by rw [unitInterval, Cardinal.mk_Icc_real zero_lt_one]
    rw [← hI]
    let f_of (c : I) : FuzzySmall :=
      { supp := ⟨fun n ↦ if n = 1 then {0} else ∅,
          fun n ↦ by
            by_cases hn : n = 1
            · subst hn; simp only [↓reduceIte, Finset.card_singleton, Std.le_refl]
            · simp [hn],
          fun k ↦ by
            filter_upwards [eventually_ge_atTop 2] with n hn
            have : n ≠ 1 := by omega
            simp [this]⟩
        val := fun p ↦ if p = (1, 0) then c else 0
        zero_outside := fun n i hi ↦ by
          by_cases hp : (n, i) = (1, 0)
          · rcases Prod.mk.inj hp with ⟨rfl, rfl⟩
            simp at hi
          · simp [hp] }
    refine mk_le_of_injective (f := fun c ↦ point (f_of c)) fun c₁ c₂ heq ↦ ?_
    have h := congrFun (congrArg Subtype.val heq) (.inl (1, 0))
    simpa [point, bits, f_of] using h

private theorem bddAbove_I (f : ℕ → I) : IsBoundedUnder (· ≤ ·) atTop (fun k ↦ (f k : ℝ)) :=
  ⟨1, eventually_map.mpr (Eventually.of_forall fun k ↦ (f k).property.2)⟩

private theorem bddBelow_I (f : ℕ → I) : IsBoundedUnder (· ≥ ·) atTop (fun k ↦ (f k : ℝ)) :=
  ⟨0, eventually_map.mpr (Eventually.of_forall fun k ↦ (f k).property.1)⟩

private theorem limsup_I_le_one (f : ℕ → I) : limsup (fun k ↦ (f k : ℝ)) atTop ≤ 1 :=
  limsup_le_of_le (bddBelow_I f).isCoboundedUnder_le
    (Eventually.of_forall fun k ↦ (f k).property.2)

private theorem zero_le_liminf_I (f : ℕ → I) : 0 ≤ liminf (fun k ↦ (f k : ℝ)) atTop :=
  le_liminf_of_le (bddAbove_I f).isCoboundedUnder_ge
    (Eventually.of_forall fun k ↦ (f k).property.1)

private theorem zero_le_limsup_I (f : ℕ → I) : 0 ≤ limsup (fun k ↦ (f k : ℝ)) atTop :=
  (zero_le_liminf_I f).trans (liminf_le_limsup (bddAbove_I f) (bddBelow_I f))

private theorem limsup_comp_le_I (f : ℕ → I) {ρ : ℕ → ℕ} (hρ : StrictMono ρ) :
    limsup (fun k ↦ (f (ρ k) : ℝ)) atTop ≤ limsup (fun k ↦ (f k : ℝ)) atTop := by
  refine le_of_forall_pos_le_add fun δ hδ ↦ ?_
  have hev : ∀ᶠ k in atTop, (f k : ℝ) ≤ limsup (fun k ↦ (f k : ℝ)) atTop + δ :=
    (eventually_lt_of_limsup_lt (by linarith) (bddAbove_I f)).mono fun _ h ↦ h.le
  exact limsup_le_of_le (bddBelow_I (f ∘ ρ)).isCoboundedUnder_le
    (hρ.tendsto_atTop.eventually hev)

private theorem liminf_le_liminf_comp_I (f : ℕ → I) {ρ : ℕ → ℕ} (hρ : StrictMono ρ) :
    liminf (fun k ↦ (f k : ℝ)) atTop ≤ liminf (fun k ↦ (f (ρ k) : ℝ)) atTop := by
  refine le_of_forall_pos_le_add fun δ hδ ↦ ?_
  have hev : ∀ᶠ k in atTop, liminf (fun k ↦ (f k : ℝ)) atTop - δ ≤ (f k : ℝ) :=
    (eventually_lt_of_lt_liminf (by linarith) (bddBelow_I f)).mono fun _ h ↦ h.le
  have hle : liminf (fun k ↦ (f k : ℝ)) atTop - δ ≤ liminf (fun k ↦ (f (ρ k) : ℝ)) atTop :=
    le_liminf_of_le (bddAbove_I (f ∘ ρ)).isCoboundedUnder_ge (hρ.tendsto_atTop.eventually hev)
  linarith

private theorem exists_subseq_tendsto_liminf_I (f : ℕ → I) :
    ∃ ρ : ℕ → ℕ, StrictMono ρ ∧
      Tendsto (fun k ↦ (f (ρ k) : ℝ)) atTop (𝓝 (liminf (fun k ↦ (f k : ℝ)) atTop)) := by
  let L := liminf (fun k ↦ (f k : ℝ)) atTop
  have hfreq : ∀ n : ℕ, ∃ᶠ k in atTop, (f k : ℝ) < L + 1 / ((n : ℝ) + 1) := fun n ↦
    frequently_lt_of_liminf_lt (bddAbove_I f).isCoboundedUnder_ge (by
      dsimp only [L]
      have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      linarith)
  have hpick : ∀ m : ℕ, ∃ k > m, (f k : ℝ) < L + 1 / ((m : ℝ) + 1) := fun m ↦ by
    obtain ⟨k, hk1, hk2⟩ := (frequently_atTop.mp (hfreq m)) (m + 1)
    exact ⟨k, hk1, hk2⟩
  let ρ : ℕ → ℕ := Nat.rec (hpick 0).choose fun m prev ↦ (hpick (max m prev)).choose
  have hρ_mono : StrictMono ρ := strictMono_nat_of_lt_succ fun m ↦
    lt_of_le_of_lt (le_max_right m (ρ m)) (hpick (max m (ρ m))).choose_spec.1
  have hρ_ub : ∀ m, (f (ρ (m + 1)) : ℝ) < L + 1 / ((m : ℝ) + 1) := fun m ↦ by
    have h1 := (hpick (max m (ρ m))).choose_spec.2
    have h2 : (1 : ℝ) / ((max m (ρ m) : ℕ) + 1 : ℝ) ≤ 1 / ((m : ℝ) + 1) := by
      apply one_div_le_one_div_of_le (by positivity)
      exact_mod_cast Nat.succ_le_succ (le_max_left m (ρ m))
    exact lt_of_lt_of_le h1 (by linarith)
  refine ⟨ρ, hρ_mono, tendsto_order.mpr ⟨fun a ha ↦ ?_, fun b hb ↦ ?_⟩⟩
  · exact hρ_mono.tendsto_atTop.eventually (eventually_lt_of_lt_liminf ha (bddBelow_I f))
  · obtain ⟨N, hN⟩ := exists_nat_one_div_lt (sub_pos.mpr hb)
    filter_upwards [eventually_ge_atTop (N + 1)] with m hm
    have h1 := hρ_ub (m - 1)
    rw [Nat.sub_add_cancel (by omega)] at h1
    have h2 : (1 : ℝ) / (((m - 1 : ℕ) : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by
      apply one_div_le_one_div_of_le (by positivity)
      have : N ≤ m - 1 := by omega
      exact_mod_cast Nat.succ_le_succ this
    linarith

private theorem seq_osc_lt {v : ℕ → Space} {b : (ℕ × ℕ) → I}
    (hv_base : Tendsto (base ∘ v) atTop (𝓝 b)) {ε : ℝ} (hε : 0 < ε)
    (ψ : ℕ → ℕ) (hψ : StrictMono ψ) :
    ∃ χ : ℕ → ℕ, StrictMono χ ∧
      ∀ a : SlalomChain.Index, limsup (fun k ↦ ((v (ψ (χ k))).val (.inr a) : ℝ)) atTop -
        liminf (fun k ↦ ((v (ψ (χ k))).val (.inr a) : ℝ)) atTop < ε := by
  have hloop : ∀ r : ℕ, ∃ χ : ℕ → ℕ, StrictMono χ ∧
      ∀ a : SlalomChain.Index,
        ε ≤ limsup (fun k ↦ ((v (ψ (χ k))).val (.inr a) : ℝ)) atTop -
            liminf (fun k ↦ ((v (ψ (χ k))).val (.inr a) : ℝ)) atTop →
        limsup (fun k ↦ ((v (ψ (χ k))).val (.inr a) : ℝ)) atTop ≤ 1 - (r : ℝ) * ε := by
    intro r
    induction r with
    | zero =>
      refine ⟨id, strictMono_id, fun a _ ↦ ?_⟩
      simp only [Nat.cast_zero, zero_mul, sub_zero]
      exact limsup_I_le_one fun k ↦ (v (ψ k)).val (.inr a)
    | succ r ih =>
      obtain ⟨χ, hχ, hih⟩ := ih
      let Bad : Set SlalomChain.Index := {a |
        ε ≤ limsup (fun k ↦ ((v (ψ (χ k))).val (.inr a) : ℝ)) atTop -
            liminf (fun k ↦ ((v (ψ (χ k))).val (.inr a) : ℝ)) atTop}
      by_cases hBad : Bad.Nonempty
      · let a₀ := wellFounded_lt.min Bad hBad
        have ha₀_mem : a₀ ∈ Bad := wellFounded_lt.min_mem Bad hBad
        have hU₀ := hih a₀ ha₀_mem
        let L₀ := liminf (fun k ↦ ((v (ψ (χ k))).val (.inr a₀) : ℝ)) atTop
        have hL₀ : L₀ ≤ 1 - ((r + 1 : ℕ) : ℝ) * ε := by
          have ha₀_gap : ε ≤ limsup (fun k ↦ ((v (ψ (χ k))).val (.inr a₀) : ℝ)) atTop - L₀ :=
            ha₀_mem
          push_cast
          linarith
        have hL₀_lt_baseInf : L₀ < (baseInf b a₀ : ℝ) := by
          have hU_le : limsup (fun k ↦ ((v (ψ (χ k))).val (.inr a₀) : ℝ)) atTop ≤
              (baseInf b a₀ : ℝ) := by
            have h1 : ∀ n i, i ∈ (chain a₀).val n →
                limsup (fun k ↦ ((v (ψ (χ k))).val (.inr a₀) : ℝ)) atTop ≤ (b (n, i) : ℝ) := by
              intro n i hi
              have hlim_ni : Tendsto (fun k ↦ (base (v (ψ (χ k))) (n, i) : ℝ)) atTop
                  (𝓝 (b (n, i) : ℝ)) :=
                continuous_subtypeVal.continuousAt.tendsto.comp
                  ((continuous_apply (n, i)).continuousAt.tendsto.comp
                    (hv_base.comp (hψ.comp hχ).tendsto_atTop))
              rw [← hlim_ni.limsup_eq]
              exact limsup_le_limsup (Eventually.of_forall fun k ↦ inr_le_base _ a₀ n i hi)
                (bddBelow_I (fun k ↦ (v (ψ (χ k))).val (.inr a₀))).isCoboundedUnder_le
                (bddAbove_I (fun k ↦ base (v (ψ (χ k))) (n, i)))
            have hU0 := zero_le_limsup_I (fun k ↦ (v (ψ (χ k))).val (.inr a₀))
            have hU1 := limsup_I_le_one (fun k ↦ (v (ψ (χ k))).val (.inr a₀))
            change (⟨limsup (fun k ↦ ((v (ψ (χ k))).val (.inr a₀) : ℝ)) atTop, hU0, hU1⟩ : I) ≤
              baseInf b a₀
            exact le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦ h1 n i hi
          have hgap0 : ε ≤ limsup (fun k ↦ ((v (ψ (χ k))).val (.inr a₀) : ℝ)) atTop - L₀ :=
            ha₀_mem
          linarith
        obtain ⟨ρ, hρ, hρ_lim⟩ :=
          exists_subseq_tendsto_liminf_I (fun k ↦ (v (ψ (χ k))).val (.inr a₀))
        refine ⟨χ ∘ ρ, hχ.comp hρ, fun c hcbad ↦ ?_⟩
        dsimp only [Function.comp_apply] at hcbad ⊢
        have hc_in_Bad : c ∈ Bad := by
          have hle_sup := limsup_comp_le_I (fun k ↦ (v (ψ (χ k))).val (.inr c)) hρ
          have hle_inf := liminf_le_liminf_comp_I (fun k ↦ (v (ψ (χ k))).val (.inr c)) hρ
          change ε ≤ _
          linarith
        have ha₀_le_c : a₀ ≤ c := WellFoundedLT.min_le hc_in_Bad
        have ha₀_ne_c : a₀ ≠ c := by
          rintro rfl
          have h1 : limsup (fun k ↦ ((v (ψ (χ (ρ k)))).val (.inr a₀) : ℝ)) atTop = L₀ :=
            hρ_lim.limsup_eq
          have h2 : liminf (fun k ↦ ((v (ψ (χ (ρ k)))).val (.inr a₀) : ℝ)) atTop = L₀ :=
            hρ_lim.liminf_eq
          linarith
        have ha₀_lt_c : a₀ < c := lt_of_le_of_ne ha₀_le_c ha₀_ne_c
        obtain ⟨N, hN⟩ := eventually_atTop.mp (increasing ha₀_lt_c)
        let S : Finset (ℕ × ℕ) :=
          (Finset.range N).biUnion fun n ↦ ((chain a₀).val n).image fun i ↦ (n, i)
        have hS_step : ∀ k, min (S.inf fun p ↦ base (v (ψ (χ (ρ k)))) p)
            ((v (ψ (χ (ρ k)))).val (.inr c)) ≤ (v (ψ (χ (ρ k)))).val (.inr a₀) := by
          intro k
          have hcl : IsClosed {y : Cube |
              min (S.inf fun p ↦ y (Sum.inl p)) (y (Sum.inr c)) ≤ y (Sum.inr a₀)} := by
            refine isClosed_le (Continuous.min ?_ (continuous_apply (Sum.inr c)))
              (continuous_apply (Sum.inr a₀))
            refine Finset.induction_on S continuous_const fun p s _ ih ↦ ?_
            simp only [Finset.inf_insert]
            exact (continuous_apply (Sum.inl p)).min ih
          have hsub : range bits ⊆
              {y : Cube | min (S.inf fun p ↦ y (Sum.inl p)) (y (Sum.inr c)) ≤ y (Sum.inr a₀)} := by
            rintro _ ⟨f, rfl⟩
            change min (S.inf fun p ↦ f.val p) (bits f (.inr c)) ≤ bits f (.inr a₀)
            refine le_iInf fun n ↦ le_iInf fun i ↦ le_iInf fun hi ↦ ?_
            by_cases hn : n < N
            · have hmem : (n, i) ∈ S :=
                Finset.mem_biUnion.mpr ⟨n, Finset.mem_range.mpr hn, Finset.mem_image_of_mem _ hi⟩
              exact le_trans (min_le_left _ _) (Finset.inf_le hmem)
            · have hi' : i ∈ (chain c).val n := hN n (not_lt.mp hn) hi
              exact le_trans (min_le_right _ _)
                (iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi' le_rfl)))
          exact closure_minimal hsub hcl (v (ψ (χ (ρ k)))).property
        have hS_lim : Tendsto (fun k ↦ ((S.inf fun p ↦ base (v (ψ (χ (ρ k)))) p : I) : ℝ))
            atTop (𝓝 ((S.inf fun p ↦ b p : I) : ℝ)) := by
          have hinf_cont : Continuous (fun f : (ℕ × ℕ) → I ↦ (S.inf f : I)) := by
            refine Finset.induction_on S continuous_const fun p s _ ih ↦ ?_
            simp only [Finset.inf_insert]
            exact (continuous_apply p).min ih
          exact continuous_subtypeVal.continuousAt.tendsto.comp
            (hinf_cont.continuousAt.tendsto.comp
              (hv_base.comp (hψ.comp (hχ.comp hρ)).tendsto_atTop))
        have hS_ge_baseInf : (baseInf b a₀ : ℝ) ≤ ((S.inf fun p ↦ b p : I) : ℝ) := by
          change baseInf b a₀ ≤ S.inf b
          refine Finset.le_inf fun p hp ↦ ?_
          obtain ⟨n, _, hp'⟩ := Finset.mem_biUnion.mp hp
          obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hp'
          exact iInf_le_of_le n (iInf_le_of_le i (iInf_le_of_le hi le_rfl))
        have hmid : L₀ < ((S.inf fun p ↦ b p : I) : ℝ) :=
          lt_of_lt_of_le hL₀_lt_baseInf hS_ge_baseInf
        let δ := (((S.inf fun p ↦ b p : I) : ℝ) - L₀) / 2
        have hδpos : 0 < δ := by dsimp only [δ]; linarith
        have hev_S : ∀ᶠ k in atTop,
            L₀ + δ < ((S.inf fun p ↦ base (v (ψ (χ (ρ k)))) p : I) : ℝ) :=
          hS_lim.eventually (lt_mem_nhds (by dsimp only [δ]; linarith))
        have hev_a₀ : ∀ᶠ k in atTop, ((v (ψ (χ (ρ k)))).val (.inr a₀) : ℝ) < L₀ + δ :=
          hρ_lim.eventually (gt_mem_nhds (by linarith))
        have hev_le : ∀ᶠ k in atTop,
            ((v (ψ (χ (ρ k)))).val (.inr c) : ℝ) ≤ ((v (ψ (χ (ρ k)))).val (.inr a₀) : ℝ) := by
          filter_upwards [hev_S, hev_a₀] with k hkS hka₀
          have hs := hS_step k
          change min ((S.inf fun p ↦ base (v (ψ (χ (ρ k)))) p : I) : ℝ)
            ((v (ψ (χ (ρ k)))).val (.inr c) : ℝ) ≤ ((v (ψ (χ (ρ k)))).val (.inr a₀) : ℝ) at hs
          rcases min_le_iff.mp hs with hbad | hgood
          · linarith
          · exact hgood
        have hlim_le : limsup (fun k ↦ ((v (ψ (χ (ρ k)))).val (.inr c) : ℝ)) atTop ≤ L₀ := by
          have hL₀_eq : limsup (fun k ↦ ((v (ψ (χ (ρ k)))).val (.inr a₀) : ℝ)) atTop = L₀ :=
            hρ_lim.limsup_eq
          rw [← hL₀_eq]
          exact limsup_le_limsup hev_le
            (bddBelow_I (fun k ↦ (v (ψ (χ (ρ k)))).val (.inr c))).isCoboundedUnder_le
            (bddAbove_I (fun k ↦ (v (ψ (χ (ρ k)))).val (.inr a₀)))
        exact hlim_le.trans hL₀
      · rw [not_nonempty_iff_eq_empty] at hBad
        refine ⟨χ, hχ, fun a ha ↦ ?_⟩
        have : a ∈ Bad := ha
        rw [hBad] at this
        exact this.elim
  obtain ⟨r, hr⟩ := exists_nat_gt (1 / ε)
  obtain ⟨χ, hχ, hbound⟩ := hloop r
  refine ⟨χ, hχ, fun a ↦ ?_⟩
  by_contra hge
  push Not at hge
  have hle := hbound a hge
  have hneg : 1 - (r : ℝ) * ε < 0 := by
    have : 1 < (r : ℝ) * ε := (div_lt_iff₀ hε).mp hr
    linarith
  have hnonneg := zero_le_limsup_I (fun k ↦ (v (ψ (χ k))).val (.inr a))
  linarith

/-- `Space` is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace Space := by
  rw [seqCompactSpace_iff]
  intro u _
  obtain ⟨b, φ₀, hφ₀, hb_lim⟩ := CompactSpace.tendsto_subseq (base ∘ u)
  let v : ℕ → Space := u ∘ φ₀
  have hv_base : Tendsto (base ∘ v) atTop (𝓝 b) := hb_lim
  have hnext : ∀ (m : ℕ) (ψ : ℕ → ℕ), StrictMono ψ →
      ∃ χ : ℕ → ℕ, StrictMono χ ∧
        ∀ a : SlalomChain.Index, limsup (fun k ↦ ((v (ψ (χ k))).val (.inr a) : ℝ)) atTop -
          liminf (fun k ↦ ((v (ψ (χ k))).val (.inr a) : ℝ)) atTop < 1 / ((m : ℝ) + 1) :=
    fun m ψ hψ ↦ seq_osc_lt hv_base (by positivity) ψ hψ
  let seq : ℕ → {ψ : ℕ → ℕ // StrictMono ψ} :=
    Nat.rec ⟨id, strictMono_id⟩ fun m prev ↦
      ⟨prev.val ∘ (hnext m prev.val prev.property).choose,
        prev.property.comp (hnext m prev.val prev.property).choose_spec.1⟩
  let diag : ℕ → ℕ := fun m ↦ (seq m).val m
  have hdiag_mono : StrictMono diag := by
    refine strictMono_nat_of_lt_succ fun m ↦ ?_
    change (seq m).val m < (seq m).val ((hnext m (seq m).val (seq m).property).choose (m + 1))
    exact (seq m).property (lt_of_lt_of_le (Nat.lt_succ_self m)
      ((hnext m (seq m).val (seq m).property).choose_spec.1.id_le (m + 1)))
  have hconv_inr : ∀ a : SlalomChain.Index, ∃ L : I,
      Tendsto (fun k ↦ (v (diag k)).val (.inr a)) atTop (𝓝 L) := by
    intro a
    have hsub_tail : ∀ m : ℕ, ∃ τ : ℕ → ℕ, StrictMono τ ∧
        ∀ k, diag (m + k) = (seq m).val (τ k) := by
      intro m
      have hfactor : ∀ d : ℕ, ∃ f_sub : ℕ → ℕ, StrictMono f_sub ∧
          (seq (m + d)).val = (seq m).val ∘ f_sub := by
        intro d
        induction d with
        | zero => exact ⟨id, strictMono_id, rfl⟩
        | succ d ih =>
          obtain ⟨f_sub, hf_sub, heq⟩ := ih
          refine ⟨f_sub ∘ (hnext (m + d) (seq (m + d)).val (seq (m + d)).property).choose,
            hf_sub.comp
              (hnext (m + d) (seq (m + d)).val (seq (m + d)).property).choose_spec.1, ?_⟩
          funext k
          exact congrFun heq ((hnext (m + d) (seq (m + d)).val (seq (m + d)).property).choose k)
      choose f_sub hf_sub hf_eq using hfactor
      refine ⟨fun k ↦ f_sub k (m + k), ?_, fun k ↦ by
        change (seq (m + k)).val (m + k) = _
        rw [hf_eq k]; rfl⟩
      refine strictMono_nat_of_lt_succ fun k ↦ ?_
      have h1 : (seq m).val (f_sub k (m + k)) = diag (m + k) := by
        change _ = (seq (m + k)).val (m + k); rw [hf_eq k]; rfl
      have h2 : (seq m).val (f_sub (k + 1) (m + (k + 1))) = diag (m + (k + 1)) := by
        change _ = (seq (m + (k + 1))).val (m + (k + 1)); rw [hf_eq (k + 1)]; rfl
      have hlt : (seq m).val (f_sub k (m + k)) < (seq m).val (f_sub (k + 1) (m + (k + 1))) := by
        rw [h1, h2]; exact hdiag_mono (show m + k < m + (k + 1) by omega)
      exact (seq m).property.lt_iff_lt.mp hlt
    have hgap : limsup (fun k ↦ ((v (diag k)).val (.inr a) : ℝ)) atTop -
        liminf (fun k ↦ ((v (diag k)).val (.inr a) : ℝ)) atTop ≤ 0 := by
      refine le_of_forall_pos_le_add fun δ hδ ↦ ?_
      obtain ⟨m, hm⟩ := exists_nat_one_div_lt hδ
      obtain ⟨τ, hτ, hτeq⟩ := hsub_tail (m + 1)
      have hshift_sup : limsup (fun k ↦ ((v (diag k)).val (.inr a) : ℝ)) atTop =
          limsup (fun k ↦ ((v (diag (m + 1 + k))).val (.inr a) : ℝ)) atTop := by
        simpa [add_comm] using
          (limsup_nat_add (fun k ↦ ((v (diag k)).val (.inr a) : ℝ)) (m + 1)).symm
      have hshift_inf : liminf (fun k ↦ ((v (diag k)).val (.inr a) : ℝ)) atTop =
          liminf (fun k ↦ ((v (diag (m + 1 + k))).val (.inr a) : ℝ)) atTop := by
        simpa [add_comm] using
          (liminf_nat_add (fun k ↦ ((v (diag k)).val (.inr a) : ℝ)) (m + 1)).symm
      rw [hshift_sup, hshift_inf]
      have heq_fn : (fun k ↦ ((v (diag (m + 1 + k))).val (.inr a) : ℝ)) =
          (fun k ↦ ((v ((seq (m + 1)).val (τ k))).val (.inr a) : ℝ)) := by
        funext k; rw [hτeq k]
      rw [heq_fn]
      have hle_sup := limsup_comp_le_I (fun k ↦ (v ((seq (m + 1)).val k)).val (.inr a)) hτ
      have hle_inf := liminf_le_liminf_comp_I (fun k ↦ (v ((seq (m + 1)).val k)).val (.inr a)) hτ
      have hspec := (hnext m (seq m).val (seq m).property).choose_spec.2 a
      change limsup (fun k ↦ ((v ((seq (m + 1)).val k)).val (.inr a) : ℝ)) atTop -
        liminf (fun k ↦ ((v ((seq (m + 1)).val k)).val (.inr a) : ℝ)) atTop < 1 / ((m : ℝ) + 1)
        at hspec
      linarith
    have hinf_le_sup := liminf_le_limsup
      (bddAbove_I (fun k ↦ (v (diag k)).val (.inr a)))
      (bddBelow_I (fun k ↦ (v (diag k)).val (.inr a)))
    let Lr := limsup (fun k ↦ ((v (diag k)).val (.inr a) : ℝ)) atTop
    have hLr_eq : liminf (fun k ↦ ((v (diag k)).val (.inr a) : ℝ)) atTop = Lr := by linarith
    have hLr0 := zero_le_limsup_I (fun k ↦ (v (diag k)).val (.inr a))
    have hLr1 := limsup_I_le_one (fun k ↦ (v (diag k)).val (.inr a))
    refine ⟨⟨Lr, hLr0, hLr1⟩, tendsto_subtype_rng.mpr (tendsto_of_le_liminf_of_limsup_le ?_ ?_
      (bddAbove_I (fun k ↦ (v (diag k)).val (.inr a)))
      (bddBelow_I (fun k ↦ (v (diag k)).val (.inr a))))⟩
    · exact hLr_eq.ge
    · exact le_rfl
  choose L hL using hconv_inr
  let limCube : Cube := Sum.elim b L
  have hlim_tend : Tendsto (fun k ↦ (v (diag k)).val) atTop (𝓝 limCube) := by
    rw [tendsto_pi_nhds]
    rintro (p | a)
    · exact (continuous_apply p).continuousAt.tendsto.comp
        (hv_base.comp hdiag_mono.tendsto_atTop)
    · exact hL a
  have hlim_mem : limCube ∈ Space :=
    isClosed_closure.mem_of_tendsto hlim_tend (Eventually.of_forall fun k ↦ (v (diag k)).property)
  exact ⟨⟨limCube, hlim_mem⟩, mem_univ _, φ₀ ∘ diag, hφ₀.comp hdiag_mono,
    tendsto_subtype_rng.mpr hlim_tend⟩

end TopologyByExample.FuzzySlalom
