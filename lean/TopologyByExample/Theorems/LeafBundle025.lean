/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Compactness.NhdsKer
public import Mathlib.Topology.DiscreteSubset
import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sequences
import Mathlib.Topology.ShrinkingLemma
import TopologyByExample.ForbiddenTriples.SeparationTransitive
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DowkerInterval
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin029
import all TopologyByExample.Theorems.SparseTwin029
public import TopologyByExample.Theorems.StronglyConnectedCovering

/-!
# `TopologyByExample.Theorems.LeafBundle025`

Sparse DAG bundle of 15 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.PiCWLocal
section _Consolidated_001

/-!
# Contractible open neighbourhoods in CW complexes

A partial family of paths is continuous on its open domain. We extend the family over
successive skeleta by pushing a collar of each attaching sphere radially outward.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Metric Filter ContinuousMap
open scoped unitInterval

namespace TopologyByExample.CWComplexes.Local

open WeakContraction RelCWComplex

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private inductive Slot (X : Type*)
  | empty
  | full (x : X)

open Slot

private instance : TopologicalSpace (Slot X) where
  IsOpen s := (empty ∈ s → s = univ) ∧ IsOpen (full ⁻¹' s)
  isOpen_univ := ⟨fun _ ↦ rfl, isOpen_univ⟩
  isOpen_inter s t hs ht :=
    ⟨fun h ↦ by rw [hs.1 h.1, ht.1 h.2, inter_univ], hs.2.inter ht.2⟩
  isOpen_sUnion s hs := by
    constructor
    · intro h
      obtain ⟨t, ht, he⟩ := mem_sUnion.mp h
      exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨t, ht, by rw [(hs _ ht).1 he]; trivial⟩
    rw [preimage_sUnion]
    exact isOpen_biUnion fun t ht ↦ (hs _ ht).2

private def live (F : Y → Slot X) := {y | ∃ p, F y = full p}

private def get (c : X) : Slot X → X
  | empty => c
  | full p => p

private theorem opened {F : Y → Slot X} (h : Continuous F) : IsOpen (live F) := by
  have ho : IsOpen (range (full : X → Slot X)) := by
    refine ⟨fun he ↦ ?_, ?_⟩
    · obtain ⟨_, he⟩ := he
      contradiction
    · rw [preimage_range]
      exact isOpen_univ
  have e : live F = F ⁻¹' range full := by ext; simp [live, eq_comm]
  exact e.symm ▸ ho.preimage h

private theorem get_cont (c : X) : ContinuousOn (get c) (range full) := by
  rw [continuousOn_iff_continuous_domRestrict, continuous_def]
  intro U hu
  refine isOpen_induced_iff.mpr ⟨full '' U, ⟨?_, ?_⟩, ?_⟩
  · rintro ⟨_, _, h⟩
    contradiction
  · rwa [preimage_image_eq _ (show Function.Injective (full : X → Slot X) from
      fun _ _ h ↦ Slot.full.inj h)]
  ext ⟨_, x, rfl⟩
  simp [get]

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem get_eq {F : Y → Slot X} (c : X) {x : Y} (hx : x ∈ live F) :
    full (get c (F x)) = F x := by
  obtain ⟨p, hp⟩ := hx
  rw [hp]
  rfl

private theorem pack {D : Set Y} (hd : IsOpen D) (P : Y → I → X)
    (hp : ContinuousOn (Function.uncurry P) (D ×ˢ univ)) :
    ∃ F : C(Y, Slot C(I, X)), live F = D ∧
      ∀ y ∈ D, ∀ c : C(I, X), ∀ t, get c (F y) t = P y t := by
  classical
  let Q : C(D × I, X) := ⟨fun p ↦ P p.1.val p.2,
    hp.comp_continuous ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
      fun p ↦ ⟨p.1.property, trivial⟩⟩
  let F (y : Y) := if h : y ∈ D then full (Q.curry ⟨y, h⟩) else empty
  have hc : Continuous F := by
    rw [continuous_def]
    intro U hu
    by_cases h : empty ∈ U
    · rw [hu.1 h, preimage_univ]
      exact isOpen_univ
    have he : F ⁻¹' U = Subtype.val '' (Q.curry ⁻¹' (full ⁻¹' U)) := by
      ext y
      constructor
      · intro hy
        change F y ∈ U at hy
        unfold F at hy
        split at hy
        · next hy' => exact ⟨⟨y, hy'⟩, hy, rfl⟩
        exact (h hy).elim
      rintro ⟨z, hz, rfl⟩
      change F z.val ∈ U
      rw [show F z.val = full (Q.curry z) from dite_eq_left z.property]
      exact hz
    rw [he]
    exact hd.isOpenMap_subtypeVal _ (hu.2.preimage Q.curry.continuous)
  refine ⟨⟨F, hc⟩, ?_, fun y hy c t ↦ ?_⟩
  · ext y
    change (∃ p, F y = full p) ↔ y ∈ D
    by_cases hy : y ∈ D <;> simp [F, hy]
  change get c (F y) t = _
  unfold F
  rw [dite_eq_left hy]
  rfl

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem live_iff {F : Y → Slot X} {y : Y} :
    y ∈ live F ↔ F y ≠ empty := by
  change (∃ p, F y = full p) ↔ _
  cases F y <;> simp

omit [TopologicalSpace X] in
private theorem slot_eq {p q : Slot X} (c : X) (he : p ≠ empty ↔ q ≠ empty)
    (h : p ≠ empty → get c p = get c q) : p = q := by
  cases p <;> cases q <;> simp_all [get]

private def path (c : X) (p : Slot C(I, X)) := get (ContinuousMap.const I c) p

private theorem trace_cont {F : Y → Slot C(I, X)} {S : Set Y} (c : X)
    (h : ContinuousOn F S) (hs : S ⊆ live F) :
    ContinuousOn (fun y ↦ path c (F y)) S :=
  (get_cont _).comp h fun _ hy ↦ ⟨_, get_eq (ContinuousMap.const I c) (hs hy)⟩

private noncomputable def ramp (a b t : I) : I :=
  projIcc 0 1 zero_le_one ((t.val - a.val) / (b.val - a.val))

private theorem ramp_cont (a b : I) : Continuous (ramp a b) :=
  continuous_projIcc.comp ((continuous_subtypeVal.sub continuous_const).div_const _)

private theorem ramp_lo {a b t : I} (hab : a < b) (ht : t ≤ a) : ramp a b t = 0 := by
  have h : (t.val - a.val) / (b.val - a.val) ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr ht) (sub_nonneg.mpr hab.le)
  ext
  simp [ramp, projIcc, h]

private theorem ramp_hi {a b t : I} (hab : a < b) (ht : b ≤ t) : ramp a b t = 1 := by
  have h : 1 ≤ (t.val - a.val) / (b.val - a.val) :=
    (one_le_div (sub_pos.mpr (show a.val < b.val from hab))).mpr
      (sub_le_sub_right (show b.val ≤ t.val from ht) a.val)
  ext
  simp [ramp, projIcc, min_eq_left h]

section Build

variable [T2Space X] [CWComplex (univ : Set X)] {c : X} {U : Set X} {n : ℕ}

private structure Family (c : X) (U : Set X) (n : ℕ) where
  F : X → Slot C(I, X)
  a : I
  pos : 0 < a
  cont : ContinuousOn F (sk X n)
  inside : ∀ y ∈ sk X n, y ∈ live F → y ∈ U
  start : ∀ y ∈ sk X n, y ∈ live F → ∀ t ≤ a, path c (F y) t = y
  stop : ∀ y ∈ sk X n, y ∈ live F → path c (F y) 1 = c
  stays : ∀ y ∈ sk X n, y ∈ live F → ∀ t, path c (F y) t ∈ sk X n ∩ live F

private structure Piece (s : Family c U n) (b : I) (j : Cell X n) where
  H : C(Disk n, Slot C(I, X))
  edge : ∀ v ∈ rim n, H v = s.F (charMap j v)
  inside : ∀ v ∈ live H, charMap j v ∈ U
  start : ∀ v ∈ live H, ∀ t ≤ b, path c (H v) t = charMap j v
  stop : ∀ v ∈ live H, path c (H v) 1 = c
  stays : ∀ v ∈ live H, ∀ t, path c (H v) t ∈ sk X n ∩ live s.F ∨
    ∃ w ∈ live H, charMap j w = path c (H v) t
private lemma extend_cells (s : Family c U n) {b : I} (A : ∀ j : Cell X n, Piece s b j) :
    ∃ F : X → Slot C(I, X), EqOn F s.F (sk X n) ∧ ∀ j v, F (charMap j v) = (A j).H v := by
  classical
  let rep := fun y : X ↦ ∃ j : Cell X n, ∃ v : Disk n, v.val ∈ ball 0 1 ∧ charMap j v = y
  let F : X → Slot C(I, X) := fun y ↦
    if h : rep y then (A h.choose).H h.choose_spec.choose else s.F y
  have hsk : EqOn F s.F (sk X n) := by
    intro y hy
    have hn : ¬ rep y := by
      rintro ⟨j, v, hv, rfl⟩
      exact Set.disjoint_left.mp (disjoint_skeletonLT_openCell (j := j) le_rfl) hy
        ⟨v.val, hv, rfl⟩
    exact dite_eq_right hn
  refine ⟨F, hsk, ?_⟩
  intro j v
  by_cases hv : v.val ∈ ball 0 1
  · have he : rep (charMap j v) := ⟨j, v, hv, rfl⟩
    unfold F
    rw [dite_eq_left he]
    suffices ∀ i : Cell X n, ∀ w : Disk n, w.val ∈ ball 0 1 → charMap i w = charMap j v →
        (A i).H w = (A j).H v from
      this _ _ he.choose_spec.choose_spec.1 he.choose_spec.choose_spec.2
    intro i w hw heq
    have hji : i = j := by
      have h := eq_of_not_disjoint_openCell (j := i) (i := j)
        (Set.not_disjoint_iff.mpr ⟨charMap j v, ⟨w.val, hw, heq⟩, ⟨v.val, hv, rfl⟩⟩)
      simpa using h
    subst i
    have hwv : w = v := Subtype.ext ((RelCWComplex.map n j).injOn
      (by rw [source_eq]; exact hw) (by rw [source_eq]; exact hv) heq)
    rw [hwv]
  · have hvs : v ∈ rim n := by
      change v.val ∈ sphere (0 : Fin n → ℝ) 1
      apply mem_sphere.mpr
      exact le_antisymm (mem_closedBall.mp v.property) (not_lt.mp (mt mem_ball.mpr hv))
    exact (hsk (charMap_rim j hvs)).trans ((A j).edge v hvs).symm

private theorem advance (s : Family c U n) {b : I} (hb : 0 < b) (hle : b ≤ s.a)
    (A : ∀ j : Cell X n, Piece s b j) :
    ∃ s' : Family c U (n + 1), EqOn s'.F s.F (sk X n) ∧
      ∀ j v, s'.F (charMap j v) = (A j).H v := by
  obtain ⟨F, hF, hFA⟩ := extend_cells s A
  have old {x : X} (hx : x ∈ sk X n) : x ∈ live F ↔ x ∈ live s.F := by
    rw [live_iff, live_iff, hF hx]
  have new (j : Cell X n) (v : Disk n) : charMap j v ∈ live F ↔ v ∈ live (A j).H := by
    rw [live_iff, live_iff, hFA]
  have incl : sk X n ∩ live s.F ⊆ sk X (n + 1) ∩ live F :=
    fun _ h ↦ ⟨sk_mono (Nat.le_succ _) h.1, (old h.1).mpr h.2⟩
  refine ⟨⟨F, b, hb, continuousOn_sk _ _ ?_, ?_, ?_, ?_, ?_⟩, hF, hFA⟩
  · intro m hm j
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hm) with hmn | rfl
    · exact (s.cont.congr hF).comp_continuous (charMap j).continuous fun v ↦
        sk_mono hmn (charMap_mem j v)
    exact (show F ∘ charMap j = (A j).H from funext (hFA j)).symm ▸ (A j).H.continuous
  · intro y hy hl
    rcases sk_succ y hy with hy | ⟨j, v, rfl⟩
    · exact s.inside _ hy ((old hy).mp hl)
    exact (A j).inside _ ((new j v).mp hl)
  · intro y hy hl t ht
    rcases sk_succ y hy with hy | ⟨j, v, rfl⟩
    · rw [hF hy]
      exact s.start _ hy ((old hy).mp hl) t (ht.trans hle)
    rw [hFA]
    exact (A j).start _ ((new j v).mp hl) _ ht
  · intro y hy hl
    rcases sk_succ y hy with hy | ⟨j, v, rfl⟩
    · rw [hF hy]
      exact s.stop _ hy ((old hy).mp hl)
    rw [hFA]
    exact (A j).stop _ ((new j v).mp hl)
  · intro y hy hl t
    rcases sk_succ y hy with hy | ⟨j, v, rfl⟩
    · rw [hF hy]
      exact incl (s.stays _ hy ((old hy).mp hl) t)
    rw [hFA]
    rcases (A j).stays _ ((new j v).mp hl) t with h | ⟨w, hw, he⟩
    · exact incl h
    rw [← he]
    exact ⟨charMap_mem j w, (new j w).mpr hw⟩

end Build

private theorem run_compact {U : Set X} (hu : IsOpen U) (p : Y × I → X)
    (hc : ContinuousOn p (univ ×ˢ univ)) : IsOpen {y | ∀ t, p (y, t) ∈ U} := by
  rw [univ_prod_univ, continuousOn_univ] at hc
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨A, B, ha, _, hay, hb, h⟩ := generalized_tube_lemma isCompact_singleton
    isCompact_univ (hu.preimage hc) (show {y} ×ˢ univ ⊆ p ⁻¹' U from by
      rintro ⟨_, t⟩ ⟨rfl, _⟩; exact hy t)
  exact mem_of_superset (ha.mem_nhds (hay rfl)) fun z hz t ↦ h ⟨hz, hb (mem_univ t)⟩

section Collar

variable {k : ℕ}

private abbrev Punct (k : ℕ) := {v : Disk (k + 1) // v.val ≠ 0}

private noncomputable def push (v : Punct k) (t : I) : Disk (k + 1) :=
  ⟨radialPush (t, v.val.val), radialPush_mem t v.val.property v.property⟩

private theorem cont_push : Continuous (Function.uncurry (push (k := k))) := by
  have hn : ∀ p : Punct k × I, ‖p.1.val.val‖ ≠ 0 :=
    fun p ↦ norm_ne_zero_iff.mpr p.1.property
  unfold Function.uncurry push radialPush
  fun_prop (disch := exact hn _)

private theorem push_one (v : Punct k) : push v 1 ∈ rim (k + 1) :=
  radialPush_one_sphere v.property

private theorem push_zero (v : Punct k) : push v 0 = v.val :=
  Subtype.ext (radialPush_zero _)

private theorem push_add (v : Punct k) (s t : I) :
    let w : Punct k := ⟨push v s, radialPush_ne s v.property⟩
    ∃ r : I, push w t = push v r ∧ (t = 1 → r = 1) := by
  let r : I := ⟨s.val + t.val * (1 - s.val), by
    constructor <;> nlinarith [s.property.1, s.property.2, t.property.1, t.property.2]⟩
  refine ⟨r, Subtype.ext ?_, fun ht ↦ by subst t; ext; simp [r]⟩
  change radialPush (t, radialPush (s, v.val.val)) = radialPush (r, v.val.val)
  have ha := norm_ne_zero_iff.mpr v.property
  have hb := norm_ne_zero_iff.mpr (radialPush_ne s v.property)
  rw [radialPush_norm s v.property] at hb
  unfold radialPush
  dsimp only [r]
  rw [show ‖((1 - s.val) + s.val / ‖v.val.val‖) • v.val.val‖ =
    (1 - s.val) * ‖v.val.val‖ + s.val from radialPush_norm s v.property, smul_smul]
  congr 1
  field_simp
  ring

private def collar (f : C(Disk (k + 1), X)) (F : X → Slot C(I, X)) (U : Set X) :=
  {v : Punct k | f (push v 1) ∈ live F ∧ ∀ t, f (push v t) ∈ U}

private theorem collar_stays {f : C(Disk (k + 1), X)} {F : X → Slot C(I, X)}
    {U : Set X} {v : Punct k} (hv : v ∈ collar f F U) (t : I) :
    (⟨push v t, radialPush_ne t v.property⟩ : Punct k) ∈ collar f F U := by
  constructor
  · obtain ⟨r, hr, h1⟩ := push_add v t 1
    rw [hr, h1 rfl]
    exact hv.1
  · intro u
    obtain ⟨r, hr, _⟩ := push_add v t u
    rw [hr]
    exact hv.2 r

private theorem extend_open {D : Set Y} (hd : IsOpen D) (f : C(D, Slot X)) :
    ∃ g : C(Y, Slot X), (∀ y : D, g y = f y) ∧ ∀ y ∈ live g, y ∈ D := by
  classical
  let g (y : Y) := if h : y ∈ D then f ⟨y, h⟩ else empty
  have he (y : D) : g y = f y := dite_eq_left y.property
  have hmiss (y : Y) (hy : y ∉ D) : g y = empty := dite_eq_right hy
  have hc : Continuous g := by
    rw [continuous_def]
    intro T ht
    by_cases h : empty ∈ T
    · rw [ht.1 h, preimage_univ]; exact isOpen_univ
    have eq : g ⁻¹' T = Subtype.val '' (f ⁻¹' T) := by
      ext y
      constructor
      · intro hy
        by_cases hd' : y ∈ D
        · exact ⟨⟨y, hd'⟩, show f ⟨y, hd'⟩ ∈ T by rw [← he]; exact hy, rfl⟩
        exact (h (hmiss y hd' ▸ (show g y ∈ T from hy))).elim
      rintro ⟨y, hy, rfl⟩
      exact show g y ∈ T by rw [he]; exact hy
    rw [eq]
    exact hd.isOpenMap_subtypeVal _ (ht.preimage f.continuous)
  exact ⟨⟨g, hc⟩, he, fun y hy ↦ of_not_not fun h ↦ live_iff.mp hy (hmiss y h)⟩

variable [T2Space X] [CWComplex (univ : Set X)] {c : X} {U : Set X}

private theorem attach (s : Family c U (k + 1)) (hu : IsOpen U) {b : I} (hb : b < s.a)
    (j : Cell X (k + 1)) : Nonempty (Piece s b j) := by
  let f := charMap j
  let g (v : Punct k) := f (push v 1)
  have hg : Continuous g :=
    f.continuous.comp (cont_push.comp (continuous_id.prodMk continuous_const))
  have hm (v : Punct k) : g v ∈ sk X (k + 1) := charMap_rim j (push_one v)
  have hfg := s.cont.comp_continuous hg hm
  let D := collar f s.F U
  have hd : IsOpen D := (opened hfg).inter
    (run_compact hu _ (f.continuous.comp cont_push).continuousOn)
  let L (v : Punct k) (t : I) := f (push v (ramp b s.a t))
  let R (v : Punct k) := path c (s.F (g v))
  let P (v : Punct k) (t : I) := if t ≤ s.a then L v t else R v t
  have hl : Continuous (Function.uncurry L) :=
    f.continuous.comp (cont_push.comp
      (continuous_fst.prodMk ((ramp_cont _ _).comp continuous_snd)))
  have hr : ContinuousOn R D :=
    trace_cont c hfg.continuousOn (fun v hv ↦ hv.1)
  have hp : ContinuousOn (Function.uncurry P) (D ×ˢ univ) := by
    apply ContinuousOn.if (p := fun p : Punct k × I ↦ p.2 ≤ s.a)
    · rintro ⟨v, t⟩ ⟨⟨hv, _⟩, hfront⟩
      have ht : t = s.a :=
        frontier_le_subset_eq continuous_snd continuous_const hfront
      subst t
      change f (push v (ramp b s.a s.a)) = R v s.a
      rw [ramp_hi hb le_rfl]
      exact (s.start _ (hm v) hv.1 _ le_rfl).symm
    · exact hl.continuousOn
    exact ((hr.comp continuousOn_fst (s := D ×ˢ univ) fun _ h ↦ h.1).eval
      continuousOn_snd).mono inter_subset_left
  obtain ⟨H, hD, hH⟩ := pack hd P hp
  have ho : IsOpen {v : Disk (k + 1) | v.val ≠ 0} :=
    isOpen_ne_fun continuous_subtypeVal continuous_const
  obtain ⟨G, he, hsub⟩ := extend_open ho H
  have iff' (v : Punct k) : v.val ∈ live G ↔ v ∈ D := by
    rw [← hD, live_iff, live_iff, he]
  have eq (v : Punct k) (hv : v ∈ D) (t : I) : path c (G v.val) t = P v t := by
    rw [he]
    exact hH v hv _ t
  have old (v : Punct k) (hv : v.val ∈ rim (k + 1)) (t : I) : push v t = v.val :=
    Subtype.ext (radialPush_sphere_fix _ hv)
  refine ⟨⟨G, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro v hv
    have hn : v.val ≠ 0 := norm_ne_zero_iff.mp
      ((mem_sphere_zero_iff_norm.mp hv).trans_ne one_ne_zero)
    let w : Punct k := ⟨v, hn⟩
    have hw : v ∈ live G ↔ f v ∈ live s.F := by
      rw [iff' w]
      change (g w ∈ live s.F ∧ ∀ t, f (push w t) ∈ U) ↔ _
      simp only [g, old w hv]
      exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, fun _ ↦ s.inside _ (charMap_rim j hv) h⟩⟩
    refine slot_eq (ContinuousMap.const I c) (by rw [← live_iff, ← live_iff]; exact hw) ?_
    intro h
    have hm' := hw.mp (live_iff.mpr h)
    apply ContinuousMap.ext
    intro t
    change path c (G w.val) t = path c (s.F (f w.val)) t
    rw [eq w ((iff' w).mp (live_iff.mpr h))]
    unfold P L R g
    simp only [old w hv]
    split
    · next ht => exact (s.start _ (charMap_rim j hv) hm' _ ht).symm
    rfl
  · intro v hv
    let w : Punct k := ⟨v, hsub v hv⟩
    have hh := ((iff' w).mp hv).2 0
    rwa [push_zero] at hh
  · intro v hv t ht
    let w : Punct k := ⟨v, hsub v hv⟩
    change path c (G w.val) t = _
    rw [eq w ((iff' w).mp hv), show P w t = L w t from ite_eq_left (ht.trans hb.le)]
    unfold L
    rw [ramp_lo hb ht, push_zero]
  · intro v hv
    let w : Punct k := ⟨v, hsub v hv⟩
    have hw := (iff' w).mp hv
    change path c (G w.val) 1 = c
    rw [eq w hw]
    unfold P
    split
    · next ht =>
      unfold L
      rw [ramp_hi hb (show s.a ≤ 1 from s.a.property.2)]
      exact (s.start _ (hm w) hw.1 1 ht).symm.trans (s.stop _ (hm w) hw.1)
    exact s.stop _ (hm w) hw.1
  · intro v hv t
    let w : Punct k := ⟨v, hsub v hv⟩
    have hw := (iff' w).mp hv
    have hh : path c (G v) t = P w t := eq w hw t
    rw [hh]
    unfold P
    split
    · exact Or.inr ⟨_, (iff' _).mpr (collar_stays hw (ramp b s.a t)), rfl⟩
    exact Or.inl (s.stays _ (hm w) hw.1 t)

end Collar

section Initial

variable [T2Space X] [cw : CWComplex (univ : Set X)] {c : X} {U : Set X} {n : ℕ}

private def blank (c : X) (U : Set X) (n : ℕ) : Family c U n where
  F := fun _ ↦ empty
  a := 1
  pos := zero_lt_one
  cont := continuousOn_const
  inside := fun _ _ h ↦ (live_iff.mp h rfl).elim
  start := fun _ _ h ↦ (live_iff.mp h rfl).elim
  stop := fun _ _ h ↦ (live_iff.mp h rfl).elim
  stays := fun _ _ h ↦ (live_iff.mp h rfl).elim

private def skip (c : X) (U : Set X) (b : I) (j : Cell X n) : Piece (blank c U n) b j where
  H := ContinuousMap.const _ empty
  edge := fun _ _ ↦ rfl
  inside := fun _ h ↦ (live_iff.mp h rfl).elim
  start := fun _ h ↦ (live_iff.mp h rfl).elim
  stop := fun _ h ↦ (live_iff.mp h rfl).elim
  stays := fun _ h ↦ (live_iff.mp h rfl).elim

private theorem first (hu : IsOpen U) (hc : c ∈ U) (j : Cell X n) {v₀ : Disk n}
    (hv : v₀.val ∈ ball 0 1) (he : charMap j v₀ = c) {b : I} (hb : b < 1) :
    ∃ p : Piece (blank c U n) b j, v₀ ∈ live p.H := by
  let f := cw.map n j
  have hf : ContinuousOn f (ball 0 1) :=
    (cw.continuousOn n j).mono ball_subset_closedBall
  have hnh : f ⁻¹' U ∩ ball 0 1 ∈ 𝓝 v₀.val :=
    inter_mem ((hf.continuousAt (isOpen_ball.mem_nhds hv)).preimage_mem_nhds
      (hu.mem_nhds (show charMap j v₀ ∈ U by rwa [he]))) (isOpen_ball.mem_nhds hv)
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hnh
  let D := {v : Disk n | v.val ∈ ball v₀.val ε}
  have hd : IsOpen D := isOpen_ball.preimage continuous_subtypeVal
  have hd₀ : v₀ ∈ D := mem_ball_self hε
  let z (v : Disk n) (t : I) :=
    (1 - (ramp b 1 t).val) • v.val + (ramp b 1 t).val • v₀.val
  have hz (v : Disk n) (h : v ∈ D) (t : I) : z v t ∈ ball v₀.val ε :=
    convex_ball _ _ h hd₀ (sub_nonneg.mpr (ramp b 1 t).property.2)
      (ramp b 1 t).property.1 (sub_add_cancel _ _)
  have hzc : Continuous (Function.uncurry z) := by
    have ht := ramp_cont b 1
    unfold Function.uncurry z
    fun_prop
  obtain ⟨H, hD, hH⟩ := pack hd (fun v t ↦ f (z v t))
    (hf.comp hzc.continuousOn (s := D ×ˢ univ) fun p h ↦ (hsub (hz p.1 h.1 p.2)).2)
  have eq (v : Disk n) (h : v ∈ live H) (t : I) : path c (H v) t = f (z v t) :=
    hH v (hD ▸ h) _ t
  refine ⟨⟨H, ?_, fun v h ↦ (hsub (show v ∈ D by rwa [← hD])).1, ?_, ?_, ?_⟩,
    hD.symm ▸ hd₀⟩
  · intro v h
    change H v = empty
    by_contra he'
    have hv' : v ∈ D := hD ▸ live_iff.mpr he'
    exact (mem_ball.mp (hsub hv').2).ne (mem_sphere.mp h)
  · intro v h t ht
    rw [eq v h]
    simp [z, ramp_lo hb ht]
    rfl
  · intro v h
    rw [eq v h]
    change f v₀.val = c at he
    simpa [z, ramp_hi hb le_rfl] using he
  · intro v h t
    have hzt := hz v (hD ▸ h) t
    rw [eq v h]
    exact Or.inr ⟨⟨_, ball_subset_closedBall (hsub hzt).2⟩, hD.symm ▸ hzt, rfl⟩

private theorem initial (hu : IsOpen U) (hc : c ∈ U) :
    ∃ n, ∃ s : Family c U (n + 1), c ∈ sk X (n + 1) ∩ live s.F := by
  classical
  have hx : c ∈ ⋃ n, ⋃ j : Cell X n, openCell n j := by
    rw [CWComplex.iUnion_openCell_eq_complex]; trivial
  obtain ⟨n, j, v, hv, he⟩ := mem_iUnion₂.mp hx
  obtain ⟨b, hb, hb'⟩ := exists_between (zero_lt_one : (0 : I) < 1)
  let v₀ : Disk n := ⟨v, ball_subset_closedBall hv⟩
  obtain ⟨p, hp⟩ := first hu hc j (v₀ := v₀) hv he hb'
  let A : ∀ i : Cell X n, Piece (blank c U n) b i :=
    Function.update (skip c U b) j p
  obtain ⟨s, _, h⟩ := advance (blank c U n) hb hb'.le A
  have he' : charMap j v₀ = c := he
  refine ⟨n, s, he' ▸ charMap_mem j v₀, ?_⟩
  rw [live_iff, ← congrArg s.F he', h, show A j = p from Function.update_self ..]
  exact live_iff.mp hp

end Initial

section Limit

variable [T2Space X] [CWComplex (univ : Set X)] {c : X} {U : Set X}

private theorem step (hu : IsOpen U) (n : ℕ) (s : Family c U (n + 1)) :
    ∃ s' : Family c U (n + 2), EqOn s'.F s.F (sk X (n + 1)) := by
  obtain ⟨b, hb, hba⟩ := exists_between s.pos
  obtain ⟨s', h, _⟩ := advance s hb hba.le fun j ↦ (attach s hu hba j).some
  exact ⟨s', h⟩

private theorem neighbourhood (hu : IsOpen U) (hc : c ∈ U) :
    ∃ V ∈ 𝓝 c, IsOpen V ∧ V ⊆ U ∧ ContractibleSpace V := by
  classical
  obtain ⟨k, s, hcs⟩ := initial hu hc
  choose next hn using step (c := c) hu
  let S : (n : ℕ) → Family c U (k + n + 1) :=
    Nat.rec s fun n a ↦ next (k + n) a
  have compat {n m : ℕ} (h : n ≤ m) :
      EqOn (S m).F (S n).F (sk X (k + n + 1)) := by
    induction m, h using Nat.le_induction with
    | base => exact fun _ _ ↦ rfl
    | succ m h ih =>
      intro y hy
      exact (hn (k + m) (S m) (sk_mono (show k + n + 1 ≤ k + m + 1 by omega) hy)).trans
        (ih hy)
  have hex (x : X) : ∃ n, x ∈ sk X (k + n + 1) := by
    have ht : x ∈ ⋃ n, sk X n := by
      unfold sk
      rw [iUnion_skeletonLT_eq_complex]
      exact mem_univ _
    obtain ⟨n, hx⟩ := mem_iUnion.mp ht
    exact ⟨n, sk_mono (by omega : n ≤ k + n + 1) hx⟩
  choose d hd using hex
  let F (x : X) := (S (d x)).F x
  have he (n : ℕ) : EqOn F (S n).F (sk X (k + n + 1)) := by
    intro x hx
    rcases le_total n (d x) with h | h
    · exact compat h hx
    exact (compat h (hd x)).symm
  have hF : Continuous F := by
    rw [continuous_iff_isClosed]
    intro T ht
    rw [CWComplex.closed univ _ (subset_univ _)]
    intro n j
    exact closed_inter F j (((S n).cont.congr (he n)).comp_continuous
      (charMap j).continuous (fun v ↦ sk_mono (by omega : n + 1 ≤ k + n + 1)
        (charMap_mem j v))) ht
  let V := live F
  have hv : IsOpen V := opened hF
  have hcv : c ∈ V := by
    rw [show V = live F from rfl, live_iff, he 0 hcs.1]
    exact live_iff.mp hcs.2
  have inside (x : V) : x.val ∈ U := (S (d x)).inside _ (hd x) x.property
  have stay (x : V) (t : I) : path c (F x) t ∈ V := by
    have h := (S (d x)).stays _ (hd x) x.property t
    exact live_iff.mpr fun heq ↦ live_iff.mp h.2 ((he (d x) h.1).symm.trans heq)
  refine ⟨V, hv.mem_nhds hcv, hv, fun x hx ↦ inside ⟨x, hx⟩,
    (contractible_iff_id_nullhomotopic V).mpr ⟨⟨c, hcv⟩, ⟨?_⟩⟩⟩
  have hpath : Continuous (fun x : V ↦ path c (F x)) :=
    (trace_cont c hF.continuousOn (S := V) subset_rfl).domRestrict
  exact {
    toFun := fun p ↦ ⟨_, stay p.2 p.1⟩
    continuous_toFun := ((hpath.comp continuous_snd).eval continuous_fst).subtype_mk _
    map_zero_left := fun x ↦ Subtype.ext ((S (d x)).start _ (hd x) x.property 0
      (S (d x)).pos.le)
    map_one_left := fun x ↦ Subtype.ext ((S (d x)).stop _ (hd x) x.property) }

end Limit

/-- Every CW complex has a neighbourhood basis of contractible open sets. -/
theorem localContractible [h : CWComplexSpace X] : LocalHomotopy.LocalContractible X := by
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  intro x U hu
  obtain ⟨V, hv, ho, hs, hc⟩ := neighbourhood isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hu)
  exact ⟨V, hv, ho, hs.trans interior_subset, hc⟩

end TopologyByExample.CWComplexes.Local

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.HemicompactKOmega
section _Consolidated_002

/-!
# Hemicompact spaces and compact neighbourhoods; sequential strongly KC spaces

A hemicompact space in which a point has a "countable outer base" at a compact set containing it
(for instance in a Čech-complete space, or when the neighbourhood player wins Gruenhage's
game at the point) has a compact neighbourhood of that point. Hausdorff sequential spaces, and
proximal `T₀` spaces, are strongly KC.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample.SatA

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In a hemicompact space, a compact set with a decreasing sequence of open neighbourhoods which is
outer-cofinal gives each of its points a compact neighbourhood. -/
theorem exists_compact_nhds_of_outer_base [h : CompactTests.Hemicompact X] {x : X} {C : Set X}
    (hC : IsCompact C) (hxC : x ∈ C) {W : ℕ → Set X} (hWo : ∀ n, IsOpen (W n))
    (hWa : Antitone W) (hWC : ∀ n, C ⊆ W n)
    (hbase : ∀ U : Set X, IsOpen U → C ⊆ U → ∃ n, W n ⊆ U) :
    ∃ K : Set X, IsCompact K ∧ K ∈ 𝓝 x := by
  obtain ⟨K, hk, hc⟩ := h.out
  by_contra! hn
  have hex (n : ℕ) : ∃ y ∈ W n, y ∉ K n := by
    by_contra! h'
    exact hn (K n) (hk n) (mem_of_superset ((hWo n).mem_nhds (hWC n hxC)) h')
  choose y hy hy' using hex
  have hS : IsCompact (C ∪ range y) := by
    classical
    refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
    obtain ⟨t, ht⟩ := hC.elim_finite_subcover U hU (subset_union_left.trans hcov)
    obtain ⟨m, hm⟩ := hbase (⋃ i ∈ t, U i) (isOpen_biUnion fun i _ ↦ hU i) ht
    have hF : IsCompact (y '' Iio m) := ((finite_Iio m).image y).isCompact
    obtain ⟨t', ht'⟩ := hF.elim_finite_subcover U hU
      ((image_subset_range _ _).trans (subset_union_right.trans hcov))
    refine ⟨t ∪ t', ?_⟩
    rw [Finset.set_biUnion_union]
    rintro z (hz | ⟨n, rfl⟩)
    · exact Or.inl (ht hz)
    · rcases lt_or_ge n m with hnm | hnm
      · exact Or.inr (ht' (mem_image_of_mem y hnm))
      · exact Or.inl (hm (hWa hnm (hy n)))
  obtain ⟨n, hn⟩ := hc _ hS
  exact hy' n (hn (.inr (mem_range_self n)))

/-- In a compact Hausdorff space, a `Gδ` subspace has an outer base at some compact set about each
of its points. -/
theorem exists_outer_base_of_isGδ {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {e : X → Y} (he : IsEmbedding e) (hg : IsGδ (range e)) (x : X) :
    ∃ (C : Set X) (W : ℕ → Set X), IsCompact C ∧ x ∈ C ∧ (∀ n, IsOpen (W n)) ∧ Antitone W ∧
      (∀ n, C ⊆ W n) ∧ ∀ U : Set X, IsOpen U → C ⊆ U → ∃ n, W n ⊆ U := by
  obtain ⟨G, hGo, hGeq⟩ := isGδ_iff_eq_iInter_nat.mp hg
  have hGx (n : ℕ) : e x ∈ G n := by
    have : e x ∈ range e := mem_range_self x
    rw [hGeq] at this
    exact mem_iInter.mp this n
  have step (S : Set Y) (hS : IsOpen S) (hx : e x ∈ S) :
      ∃ V : Set Y, IsOpen V ∧ e x ∈ V ∧ closure V ⊆ S := by
    obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset (hS.mem_nhds hx)
    exact ⟨interior t, isOpen_interior, mem_interior_iff_mem_nhds.mpr ht,
      (closure_minimal interior_subset htc).trans hts⟩
  let P : Set Y → Prop := fun V ↦ IsOpen V ∧ e x ∈ V
  have step' (n : ℕ) (V : {V : Set Y // P V}) :
      ∃ V' : {V : Set Y // P V}, closure V'.val ⊆ V.val ∩ G (n + 1) := by
    obtain ⟨V', h1, h2, h3⟩ :=
      step (V.val ∩ G (n + 1)) (V.property.1.inter (hGo _)) ⟨V.property.2, hGx _⟩
    exact ⟨⟨V', h1, h2⟩, h3⟩
  choose f hf using step'
  obtain ⟨V0, h0, h0x, h0c⟩ := step (G 0) (hGo 0) (hGx 0)
  let V : ℕ → {V : Set Y // P V} := fun n ↦ Nat.rec ⟨V0, h0, h0x⟩ (fun k v ↦ f k v) n
  have hVsucc (n : ℕ) : V (n + 1) = f n (V n) := rfl
  have hVG (n : ℕ) : closure (V n).val ⊆ G n := by
    cases n with
    | zero => exact h0c
    | succ k => rw [hVsucc]; exact (hf k (V k)).trans inter_subset_right
  have hVs (n : ℕ) : closure (V (n + 1)).val ⊆ (V n).val := by
    rw [hVsucc]; exact (hf n (V n)).trans inter_subset_left
  have hVa : Antitone fun n ↦ (V n).val := by
    refine antitone_nat_of_succ_le fun n ↦ ?_
    exact subset_closure.trans (hVs n)
  have hca : Antitone fun n ↦ closure (V n).val := fun a b hab ↦ closure_mono (hVa hab)
  let C : Set Y := ⋂ n, closure (V n).val
  have hCc : IsCompact C := (isClosed_iInter fun _ ↦ isClosed_closure).isCompact
  have hCr : C ⊆ range e := by
    rw [hGeq]; exact fun z hz ↦ mem_iInter.mpr fun n ↦ hVG n (mem_iInter.mp hz n)
  have hCV (n : ℕ) : C ⊆ (V n).val := fun z hz ↦ hVs n (mem_iInter.mp hz (n + 1))
  refine ⟨e ⁻¹' C, fun n ↦ e ⁻¹' (V n).val, ?_, ?_, fun n ↦ (V n).property.1.preimage he.continuous,
    fun a b hab ↦ preimage_mono (hVa hab), fun n z hz ↦ hCV n hz, ?_⟩
  · rw [he.isCompact_iff, image_preimage_eq_of_subset hCr]; exact hCc
  · exact mem_iInter.mpr fun n ↦ subset_closure (V n).property.2
  · intro U hU hCU
    obtain ⟨O, hO, rfl⟩ := he.isInducing.isOpen_iff.mp hU
    have hCO : C ⊆ O := by
      intro z hz
      obtain ⟨w, rfl⟩ := hCr hz
      exact hCU (show w ∈ e ⁻¹' C from hz)
    obtain ⟨n, hn⟩ := isCompact_univ.elim_directed_cover (fun n ↦ (closure (V n).val)ᶜ ∪ O)
      (fun n ↦ isClosed_closure.isOpen_compl.union hO)
      (fun z _ ↦ by
        by_cases hz : z ∈ C
        · exact mem_iUnion.mpr ⟨0, Or.inr (hCO hz)⟩
        · obtain ⟨n, hn⟩ : ∃ n, z ∉ closure (V n).val := by simpa [C, mem_iInter] using hz
          exact mem_iUnion.mpr ⟨n, Or.inl hn⟩)
      (Monotone.directed_le fun a b hab ↦
        union_subset_union_left _ (compl_subset_compl.mpr (hca hab)))
    refine ⟨n, fun z hz ↦ ?_⟩
    rcases hn (mem_univ (e z)) with h | h
    · exact (h (subset_closure hz)).elim
    · exact h

/-- Čech-complete hemicompact spaces are weakly locally compact. -/
theorem cech_hemicompact_weaklyLocallyCompact [h : CechCompleteSpace X]
    [CompactTests.Hemicompact X] : WeaklyLocallyCompactSpace X := by
  have := h.t35
  constructor
  intro x
  have he : IsDenseEmbedding (stoneCechUnit : X → StoneCech X) := isDenseEmbedding_stoneCechUnit
  obtain ⟨C, W, hC, hxC, hWo, hWa, hWC, hb⟩ :=
    exists_outer_base_of_isGδ he.isEmbedding (CechCompleteSpace.isGδ_range he) x
  exact exists_compact_nhds_of_outer_base hC hxC hWo hWa hWC hb

/-- A finite history determines a legal reply as long as each reply set is nonempty. -/
private theorem play {A : Type*} (U : (n : ℕ) → (Fin n → A) → Set A)
    (h : ∀ n t, (U n t).Nonempty) : ∃ s : ℕ → A, ∀ n, s n ∈ U n (past s n) := by
  choose f hf using h
  let F (n : ℕ) (a : ∀ i < n, A) := f n fun i ↦ a i i.isLt
  let s := Nat.lt_wfRel.wf.fix F
  have he (n) : s n = f n (past s n) := WellFounded.fix_eq _ _ _
  exact ⟨s, fun n ↦ by rw [he]; exact hf _ _⟩

/-- A hemicompact `W`-space is weakly locally compact. -/
theorem wSpace_hemicompact_weaklyLocallyCompact [h : WSpace X] [hh : CompactTests.Hemicompact X] :
    WeaklyLocallyCompactSpace X := by
  obtain ⟨K, hk, hc⟩ := hh.out
  constructor
  intro x
  obtain ⟨U, hu, hw⟩ := h.out x
  by_contra! hn
  obtain ⟨y, hy⟩ := play (fun n t ↦ U n t \ K n) fun n t ↦ by
    by_contra! h'
    exact hn (K n) (hk n) (mem_of_superset (hu n t) (sdiff_eq_empty.mp h'))
  have ht : Tendsto y atTop (𝓝 x) := hw y fun n ↦ (hy n).1
  obtain ⟨n, hn'⟩ := hc _ ht.isCompact_insert_range
  exact (hy n).2 (hn' (.inr (mem_range_self n)))

/-- In a Hausdorff sequential space, countably compact sets are closed. -/
theorem t2_sequential_stronglyKC [T2Space X] [SequentialSpace X] : StronglyKCSpace X := by
  constructor
  intro A hA
  apply IsSeqClosed.isClosed
  intro u z hu hz
  have : (map u atTop).NeBot := map_neBot
  obtain ⟨a, ha, hcl⟩ := hA (f := map u atTop) (by
    rw [le_principal_iff]; exact mem_map.mpr (Eventually.of_forall hu))
  have : a = z := by
    have : (𝓝 a ⊓ 𝓝 z).NeBot := hcl.neBot.mono (inf_le_inf_left _ hz)
    exact eq_of_nhds_neBot this
  exact this ▸ ha

/-- Proximal `T₀` spaces are strongly KC. -/
theorem proximal_t0_stronglyKC [ProximalSpace X] [T0Space X] : StronglyKCSpace X := by
  have : CompletelyRegularSpace X := ProximalSpace.completelyRegular
  have : WSpace X := ProximalSpace.wSpace
  have : FrechetUrysohnSpace X := WSpace.frechet
  exact t2_sequential_stronglyKC

end TopologyByExample.SatA

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.PiCech
section _Consolidated_003

/-!
# Compact subspace tests and separation by cozero sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a perfectly normal F-space the closure of every open set is open. -/
theorem extremal_of_perfect_f [PerfectlyNormalSpace X] [FSpace X] :
    ExtremallyDisconnected X := by
  have aux (U : Set X) (hu : IsOpen U) : ∃ f : C(X, ℝ), {x | f x ≠ 0} = U := by
    obtain ⟨f, hf, he⟩ := isZeroSet_of_closed_perfectlyNormal hu.isClosed_compl
    exact ⟨⟨f, hf⟩, show (f ⁻¹' {0})ᶜ = U by rw [he, compl_compl]⟩
  constructor
  intro U hu
  obtain ⟨f, hf⟩ := aux U hu
  obtain ⟨g, hg⟩ := aux (closure U)ᶜ isClosed_closure.isOpen_compl
  have hd := FSpace.out f g
  rw [hf, hg] at hd
  apply isClosed_compl_iff.mp
  apply closure_subset_iff_isClosed.mp
  exact fun _ hx hy ↦ disjoint_left.mp
    (hd (disjoint_compl_right.mono_left subset_closure)) hy hx

/-- A countable outer base shrinks around a compactum, trapping any sequence
chosen along it in a larger compactum. -/
theorem CechCompleteSpace.coherent [h : CechCompleteSpace X] : CompactlyCoherentSpace X := by
  have := h.t35
  apply CompactlyCoherentSpace.of_isClosed
  intro A ha
  have test (K : Set X) (hk : IsCompact K) : IsClosed (K ∩ A) := by
    have hsub : IsClosedEmbedding (Subtype.val : K → X) := .subtypeVal hk.isClosed
    have ht := hsub.isClosedMap _ (ha K hk)
    rwa [image_preimage_eq_inter_range, Subtype.range_val, inter_comm] at ht
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  have he : IsDenseEmbedding (stoneCechUnit : X → StoneCech X) := isDenseEmbedding_stoneCechUnit
  obtain ⟨C, W, hc, hxc, ho, hw, hs, hb⟩ :=
    SatA.exists_outer_base_of_isGδ he.isEmbedding (CechCompleteSpace.isGδ_range he) x
  obtain ⟨D, hd, hd', hd''⟩ := exists_mem_nhds_isClosed_subset
    ((test C hc).isOpen_compl.mem_nhds (show x ∉ C ∩ A from fun h ↦ hx h.2))
  by_contra hn
  have hex (n : ℕ) : ∃ y ∈ W n, y ∈ D ∧ y ∈ A := by
    by_contra! h
    exact hn (mem_of_superset (inter_mem ((ho n).mem_nhds (hs n hxc)) hd)
      fun _ h' ↦ h _ h'.1 h'.2)
  choose y hy hy' using hex
  have hK : IsCompact (C ∪ range y) := by
    classical
    refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
    obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hU (subset_union_left.trans hcov)
    obtain ⟨m, hm⟩ := hb _ (isOpen_biUnion fun i _ ↦ hU i) ht
    have hF : IsCompact (y '' Iio m) := ((finite_Iio m).image y).isCompact
    obtain ⟨t', ht'⟩ := hF.elim_finite_subcover U hU
      ((image_subset_range _ _).trans (subset_union_right.trans hcov))
    refine ⟨t ∪ t', ?_⟩
    rw [Finset.set_biUnion_union]
    rintro z (hz | ⟨n, rfl⟩)
    · exact Or.inl (ht hz)
    rcases lt_or_ge n m with hnm | hnm
    · exact Or.inr (ht' (mem_image_of_mem y hnm))
    exact Or.inl (hm (hw hnm (hy n)))
  obtain ⟨n, hn⟩ := hb _ ((test _ hK).inter hd').isOpen_compl
    fun _ hc h ↦ hd'' h.2 ⟨hc, h.1.2⟩
  exact hn (hy n) ⟨⟨.inr (mem_range_self n), (hy' n).2⟩, (hy' n).1⟩

namespace CechCompleteSpace

open CoverGames

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y] [CompactSpace Y]

private abbrev Node (e : X → Y) := {U : Set Y // IsOpen U ∧ (e ⁻¹' U).Nonempty}

private theorem split {e : X → Y} (he : IsEmbedding e) (hp : ¬HasIsolatedPoint X)
    (G : Set Y) (hg : IsOpen G) (hs : range e ⊆ G) (U : Node e) :
    ∃ L R : Node e, closure L.val ⊆ U.val ∩ G ∧ closure R.val ⊆ U.val ∩ G ∧
      Disjoint (closure L.val) (closure R.val) := by
  obtain ⟨x, hx⟩ := U.property.2
  have ht : (e ⁻¹' U.val).Nontrivial := (nontrivial_iff_ne_singleton hx).mpr
    fun h ↦ hp ⟨x, h ▸ U.property.1.preimage he.continuous⟩
  obtain ⟨a, ha, b, hb, hn⟩ := ht
  obtain ⟨V, W, hv, hw, hav, hbw, hd⟩ := t2_separation (he.injective.ne hn)
  have shrink (z : X) (hz : z ∈ e ⁻¹' U.val) (S : Set Y) (ho : IsOpen S) (h : e z ∈ S) :
      ∃ D : Node e, closure D.val ⊆ (U.val ∩ G) ∩ S := by
    obtain ⟨D, hd, hc, hs'⟩ := exists_mem_nhds_isClosed_subset
      (((U.property.1.inter hg).inter ho).mem_nhds ⟨⟨hz, hs (mem_range_self z)⟩, h⟩)
    exact ⟨⟨interior D, isOpen_interior, z, mem_interior_iff_mem_nhds.mpr hd⟩,
      (closure_minimal interior_subset hc).trans hs'⟩
  obtain ⟨L, hl⟩ := shrink a ha V hv hav
  obtain ⟨R, hr⟩ := shrink b hb W hw hbw
  exact ⟨L, R, hl.trans inter_subset_left, hr.trans inter_subset_left,
    hd.mono (hl.trans inter_subset_right) (hr.trans inter_subset_right)⟩

private theorem no_cover [Nonempty X] {e : X → Y} (he : IsEmbedding e) (hg : IsGδ (range e))
    (hp : ¬HasIsolatedPoint X) (h : Wins .point .one .sequence X) : False := by
  obtain ⟨G, ho, heq⟩ := hg.eq_iInter_nat
  choose L R hl hr hd using fun n ↦ split he hp (G n) (ho n)
    (show range e ⊆ G n by rw [heq]; exact iInter_subset _ n)
  let root : Node e := ⟨univ, isOpen_univ, Classical.arbitrary X, mem_univ _⟩
  let T : ℕ → Set (Node e) := Nat.rec {root} fun n F ↦ (L n '' F) ∪ (R n '' F)
  have ht (n : ℕ) : (T n).Finite := by
    induction n with
    | zero => exact finite_singleton _
    | succ n ih => exact (ih.image (L n)).union (ih.image (R n))
  let U (n : ℕ) : Set (Set X) := {V | IsOpen V ∧ ∀ P ∈ T n, ∃ Q ∈ T (n + 1),
    closure Q.val ⊆ P.val ∩ G n ∧ Disjoint V (e ⁻¹' closure Q.val)}
  have legal (n) : Legal .point (U n) := by
    have cover (x : X) : ∃ V ∈ U n, x ∈ V := by
      have step (P : Node e) : ∃ Q : Node e, (P ∈ T n → Q ∈ T (n + 1)) ∧
          closure Q.val ⊆ P.val ∩ G n ∧ e x ∉ closure Q.val := by
        by_cases hx : e x ∈ closure (L n P).val
        · exact ⟨R n P, fun h ↦ .inr (mem_image_of_mem _ h), hr n P,
            fun hy ↦ disjoint_left.mp (hd n P) hx hy⟩
        exact ⟨L n P, fun h ↦ .inl (mem_image_of_mem _ h), hl n P, hx⟩
      choose Q hq hs hx using step
      refine ⟨⋂ P ∈ T n, (e ⁻¹' closure (Q P).val)ᶜ,
        ⟨(ht n).isOpen_biInter (fun _ _ ↦
          (isClosed_closure.preimage he.continuous).isOpen_compl), fun P hP ↦
          ⟨Q P, hq P hP, hs P, disjoint_left.mpr fun _ hv hy ↦ mem_iInter₂.mp hv P hP hy⟩⟩,
        mem_iInter₂.mpr fun P _ ↦ hx P⟩
    obtain ⟨V, hv, -⟩ := cover (Classical.arbitrary X)
    refine ⟨⟨V, hv⟩, fun _ h ↦ h.1, fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨V, hv, hx⟩ := cover x
    exact ⟨V, hv, singleton_subset_iff.mpr hx⟩
  obtain ⟨F, -, hw⟩ := h.out
  obtain ⟨hf, hc⟩ := hw U legal
  choose V hv using fun n ↦ show ∃ v, F U n = {v} from (hf n).2
  have step (n : ℕ) (P : T n) : ∃ Q : T (n + 1), closure Q.val.val ⊆ P.val.val ∩ G n ∧
      Disjoint (V n) (e ⁻¹' closure Q.val.val) := by
    have hm : V n ∈ U n := (hf n).1 (by rw [hv]; exact mem_singleton _)
    obtain ⟨Q, hq, hs, hd⟩ := hm.2 P.val P.property
    exact ⟨⟨Q, hq⟩, hs, hd⟩
  choose next hs hd using step
  let B : (n : ℕ) → T n := Nat.rec ⟨root, mem_singleton _⟩ next
  let K (n : ℕ) := closure (B n).val.val
  have hsub (n : ℕ) : K (n + 1) ⊆ K n :=
    (hs n (B n)).trans (inter_subset_left.trans subset_closure)
  have hne (n : ℕ) : (K n).Nonempty := by
    obtain ⟨x, hx⟩ := (B n).val.property.2
    exact ⟨e x, subset_closure hx⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K hsub hne
    isClosed_closure.isCompact (fun _ ↦ isClosed_closure)
  have hm : y ∈ range e := by
    rw [heq]
    exact mem_iInter.mpr fun n ↦ (hs n (B n) (mem_iInter.mp hy (n + 1))).2
  obtain ⟨x, rfl⟩ := hm
  obtain ⟨v, hv', hx⟩ := hc {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv'
  rw [hv] at hn
  obtain rfl := mem_singleton_iff.mp hn
  exact disjoint_left.mp (hd n (B n)) (hx (mem_singleton _)) (mem_iInter.mp hy (n + 1))

/-- A nonempty Čech-complete Rothberger space has an isolated point. -/
theorem isolated [h : CechCompleteSpace X] (hw : Wins .point .one .sequence X) (hne : ¬IsEmpty X) :
    HasIsolatedPoint X := by
  have := h.t35
  have := not_isEmpty_iff.mp hne
  have he : IsDenseEmbedding (stoneCechUnit : X → StoneCech X) := isDenseEmbedding_stoneCechUnit
  exact of_not_not fun hp ↦ no_cover he.isEmbedding (isGδ_range he) hp hw

end CechCompleteSpace

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.PiCollectionMore
section _Consolidated_004

/-!
# Collectionwise separation in subspaces and in Alexandrov spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Paracompact R₁ spaces have open point-star refinements. -/
theorem fullyT4_of_r1_paracompact [R1Space X] [ParacompactSpace X] : FullyT4Space X :=
  fullyT4Space_of_normalSpace_of_paracompactSpace

/-- The R₁ separation property is hereditary. -/
theorem hereditaryCollectionwise_of_r1_hereditaryParacompact [R1Space X]
    [HereditarilyParacompactSpace X] : HereditarilyCollectionwiseNormalSpace X where
  subspace S := by
    have := HereditarilyParacompactSpace.out S
    have := fullyT4_of_r1_paracompact (X := S)
    infer_instance

/-- A discrete family in any subspace has at most one member needing enlargement. -/
theorem hereditaryCollectionwise_of_almostDiscrete [AlmostDiscreteSpace X] :
    HereditarilyCollectionwiseNormalSpace X where
  subspace D := by
    classical
    obtain ⟨p, -, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
    constructor
    intro S hc hd
    have hex (s : S) (h : ¬ IsOpen s.val) : ∃ x ∈ s.val, x.val = p := by
      by_contra! hn
      refine h (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
      have ho : IsOpen ({x} : Set D) := by
        have he : ({x} : Set D) = Subtype.val ⁻¹' ({x.val} : Set X) := by
          ext y
          exact Subtype.ext_iff
        rw [he]
        exact (hp x.val (hn x hx)).preimage continuous_subtypeVal
      exact Filter.mem_of_superset (ho.mem_nhds rfl) (singleton_subset_iff.mpr hx)
    let W (s : S) := (⋃ t ∈ ({s} : Set S)ᶜ, t.val)ᶜ
    have hw {s t : S} (hne : s ≠ t) : Disjoint (W s) t.val :=
      disjoint_left.mpr fun _ hx hy ↦ hx (mem_iUnion₂.mpr ⟨t, hne.symm, hy⟩)
    refine ⟨fun s ↦ if IsOpen s.val then s.val else W s, ?_, ?_, ?_⟩
    · intro s
      dsimp only
      split_ifs with h
      · exact h
      · exact (hd.isClosed_biUnion (fun i ↦ hc _ i.property) _).isOpen_compl
    · intro s
      dsimp only
      split_ifs
      · exact Subset.rfl
      · intro x hx h
        obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.mp h
        exact disjoint_left.mp (hd.pairwiseDisjoint (show t ≠ s from ht)) hxt hx
    · intro s t hst
      dsimp only
      split_ifs with hs ht ht
      · exact hd.pairwiseDisjoint hst
      · exact (hw hst.symm).symm
      · exact hw hst
      · obtain ⟨x, hx, he⟩ := hex s hs
        obtain ⟨y, hy, hf⟩ := hex t ht
        have hxy : x = y := Subtype.ext (he.trans hf.symm)
        exact (disjoint_left.mp (hd.pairwiseDisjoint hst) hx (hxy.symm ▸ hy)).elim

/-- Every point has a closed specialization in a locally relatively compact T₀ space. -/
theorem closed_specialization [LocallyRelativelyCompactSpace X] [T0Space X] (a : X) :
    ∃ p : X, IsClosed ({p} : Set X) ∧ a ⤳ p := by
  obtain ⟨U, -, ha, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure a
  have hk := hc.of_isClosed_subset isClosed_closure (closure_mono (singleton_subset_iff.mpr ha))
  have := isCompact_iff_compactSpace.mp hk
  have : Nonempty ↥(closure ({a} : Set X)) := ⟨⟨a, subset_closure rfl⟩⟩
  obtain ⟨p, hp⟩ := (hasClosedPoint_of_compactSpace_t0Space
    (X := ↥(closure ({a} : Set X)))).exists_isClosed
  refine ⟨p.val, ?_, specializes_iff_mem_closure.mpr p.property⟩
  simpa using isClosed_closure.isClosedEmbedding_subtypeVal.isClosedMap _ hp

/-- Separate disjoint closed sets by their least open neighbourhoods. -/
theorem normal_of_collectionwise_alexandrov [CollectionwiseHausdorffSpace X]
    [LocallyRelativelyCompactSpace X] [AlexandrovDiscrete X] [T0Space X] : NormalSpace X where
  normal A B ha hb hab := by
    refine ⟨nhdsKer A, nhdsKer B, isOpen_nhdsKer, isOpen_nhdsKer,
      subset_nhdsKer, subset_nhdsKer, disjoint_left.mpr ?_⟩
    intro z hza hzb
    obtain ⟨a, hA, hza⟩ := mem_nhdsKer_iff_specializes.mp hza
    obtain ⟨b, hB, hzb⟩ := mem_nhdsKer_iff_specializes.mp hzb
    obtain ⟨p, hp, hap⟩ := closed_specialization a
    obtain ⟨q, hq, hbq⟩ := closed_specialization b
    have hn : p ≠ q := fun e ↦ disjoint_left.mp hab (hap.mem_closed ha hA)
      (e.symm ▸ hbq.mem_closed hb hB)
    let D : Set X := {p, q}
    have hd : IsDiscrete D := by
      rw [isDiscrete_iff_forall_mem_exists_isOpen]
      intro x hx
      rcases (show x = p ∨ x = q from hx) with rfl | rfl
      · exact ⟨_, hq.isOpen_compl, by ext; simp [D]; grind⟩
      · exact ⟨_, hp.isOpen_compl, by ext; simp [D]; grind⟩
    obtain ⟨U, ho, hu, hu'⟩ := CollectionwiseHausdorffSpace.expand D (hp.union hq) hd
    let i : D := ⟨p, by simp [D]⟩
    let j : D := ⟨q, by simp [D]⟩
    exact disjoint_left.mp (hu' (show i ≠ j from fun e ↦ hn (congrArg Subtype.val e)))
      ((hza.trans hap).mem_open (ho i) (hu i)) ((hzb.trans hbq).mem_open (ho j) (hu j))

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.PiClosedPoints
section _Consolidated_005

/-!
# Existence and absence of closed points

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a nonempty locally relatively compact T₀ space, specialise any point to a closed one. -/
theorem hasClosedPoint_of_locallyRelativelyCompact [LocallyRelativelyCompactSpace X] [T0Space X]
    (hne : ¬ IsEmpty X) : HasClosedPoint X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨p, hp, -⟩ := closed_specialization x
  exact ⟨p, hp⟩

/-- With no closed points, there are no nonempty closed discrete subsets. -/
theorem limitPointCompact_of_no_closed_point (hn : ¬ HasClosedPoint X) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  by_contra! h
  obtain ⟨hc, hd⟩ := isClosed_and_isDiscrete_iff_forall_not_accPt.mpr h
  obtain ⟨x, hx⟩ := hs.nonempty
  exact hn ⟨x, isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr hx) hd hc⟩

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.PiCollection
section _Consolidated_006

/-!
# Disjoint expansions of discrete sets and families

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A closed discrete pair admits disjoint open neighbourhoods. -/
theorem CollectionwiseHausdorffSpace.t2Space [CollectionwiseHausdorffSpace X] [T1Space X] :
    T2Space X where
  t2 x y hxy := by
    have hf : ({x, y} : Set X).Finite := (finite_singleton y).insert x
    obtain ⟨U, ho, hu, hd⟩ := CollectionwiseHausdorffSpace.expand _ hf.isClosed hf.isDiscrete
    let a : ↥({x, y} : Set X) := ⟨x, by simp⟩
    let b : ↥({x, y} : Set X) := ⟨y, by simp⟩
    exact ⟨U a, U b, ho a, ho b, hu a, hu b, hd (fun h : a = b ↦ hxy (congrArg Subtype.val h))⟩

/-- Countable compactness reduces disjoint expansion to finite sets. -/
theorem collectionwiseHausdorff_of_countablyCompact [CountablyCompactSpace X] [T2Space X] :
    CollectionwiseHausdorffSpace X where
  expand D hc hd := by
    have hf : D.Finite := by
      by_contra hi
      obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
        (subset_univ D) hi
      exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hc, hd⟩ x hx
    obtain ⟨U, ho, hp⟩ := hf.t2_separation
    exact ⟨fun i ↦ U i.val, fun i ↦ (ho i.val).2, fun i ↦ (ho i.val).1,
      fun i j hij ↦ hp i.property j.property (Subtype.val_injective.ne hij)⟩

/-- Without closed points every closed discrete subset is empty. -/
theorem collectionwiseHausdorff_of_no_closed_point (h : ¬ HasClosedPoint X) :
    CollectionwiseHausdorffSpace X where
  expand D hc hd := by
    have he (i : D) : False := h ⟨i.val,
      isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr i.property) hd hc⟩
    exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun i ↦ (he i).elim, fun i ↦ (he i).elim⟩

private theorem expand_countable [NormalSpace X] {ι : Type*} [Countable ι]
    (F : ι → Set X) (hc : ∀ i, IsClosed (F i)) (hd : IsDiscreteFamily F) :
    ∃ U : ι → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, F i ⊆ U i) ∧
      Pairwise (fun i j ↦ Disjoint (U i) (U j)) := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat ι
  have hs (i : ι) : F i ⊆ (⋃ j ∈ ({i} : Set ι)ᶜ, F j)ᶜ := by
    intro x hx h
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
    exact disjoint_left.mp (hd.pairwiseDisjoint (show j ≠ i from hj)) hxj hx
  choose U ho hu hv using fun i ↦ normal_exists_closure_subset (hc i)
    (hd.isClosed_biUnion hc _).isOpen_compl (hs i)
  let L (i : ι) := e ⁻¹' Iio (e i)
  let V (i : ι) := U i \ ⋃ j ∈ L i, closure (U j)
  refine ⟨V, fun i ↦ (ho i).sdiff (((finite_Iio (e i)).preimage he.injOn).isClosed_biUnion
    fun _ _ ↦ isClosed_closure), ?_, ?_⟩
  · intro i x hx
    refine ⟨hu i hx, ?_⟩
    intro h
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
    exact hv j hxj (mem_iUnion₂.mpr ⟨i, (show e j < e i from hj).ne.symm ∘ congrArg e, hx⟩)
  · have aux {i j : ι} (h : e i < e j) : Disjoint (V i) (V j) :=
      disjoint_left.mpr fun _ hi hj ↦ hj.2 (mem_iUnion₂.mpr ⟨i, h, subset_closure hi.1⟩)
    intro i j hij
    exact (lt_or_gt_of_ne (he.ne hij)).elim aux fun h ↦ (aux h).symm

private theorem collectionwise_of_selectors [NormalSpace X]
    (h : ∀ D : Set X, IsDiscrete D → (T1Space X → IsClosed D) → D.Countable) :
    CollectionwiseNormalSpace X where
  expand S hc hd := by
    let I := S \ {∅}
    choose x hx using fun i : I ↦ ne_empty_iff_nonempty.mp (show i.val ≠ ∅ from i.property.2)
    let f (i : I) : S := ⟨i.val, i.property.1⟩
    have hf : Function.Injective f := fun _ _ he ↦ Subtype.ext (congrArg (fun s : S ↦ s.val) he)
    have hi : Function.Injective x := by
      intro i j he
      by_contra hn
      exact disjoint_left.mp (hd.pairwiseDisjoint (hf.ne hn)) (hx i) (he.symm ▸ hx j)
    have hd' : IsDiscreteFamily (fun i : I ↦ ({x i} : Set X)) := by
      intro y
      obtain ⟨U, ho, hy, hu⟩ := hd y
      refine ⟨U, ho, hy, ?_⟩
      rintro i j ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
      exact hf (hu (f i) (f j) ⟨_, ha, hx i⟩ ⟨_, hb, hx j⟩)
    have hr : IsDiscrete (range x) := by
      rw [isDiscrete_iff_forall_mem_exists_isOpen]
      rintro _ ⟨i, rfl⟩
      obtain ⟨U, ho, hu, hp⟩ := hd' (x i)
      refine ⟨U, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hu, mem_range_self i⟩)⟩
      rintro _ ⟨hj, j, rfl⟩
      exact congrArg x (hp j i ⟨_, hj, rfl⟩ ⟨_, hu, rfl⟩)
    have hcl : T1Space X → IsClosed (range x) := by
      intro ht
      simpa using hd'.locallyFinite.isClosed_iUnion (fun _ ↦ isClosed_singleton)
    have := (h _ hr hcl).to_subtype
    have hI : I.Countable := countable_coe_iff.mp (Equiv.ofInjective x hi).injective.countable
    have := ((hI.insert ∅).mono (show S ⊆ insert ∅ I by
      intro s hs
      by_cases he : s = ∅
      · exact Or.inl he
      · exact Or.inr ⟨hs, he⟩)).to_subtype
    exact expand_countable (fun s : S ↦ s.val) (fun s ↦ hc _ s.property) hd

/-- Countable spread bounds the size of discrete families of nonempty sets. -/
theorem collectionwiseNormal_of_countableSpread [CountableSpread X] [NormalSpace X] :
    CollectionwiseNormalSpace X :=
  collectionwise_of_selectors fun D hd _ ↦ CountableSpread.out D hd

/-- Under the T₁ axiom a discrete family of points has closed union. -/
theorem collectionwiseNormal_of_countableExtent
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (hn : NormalSpace X ∧ T2Space X) :
    CollectionwiseNormalSpace X := by
  have := hn.1
  have := hn.2
  exact collectionwise_of_selectors fun D hd hc ↦ countableExtent_iff.mp he D (hc inferInstance) hd

/-- Countable spread and complete normality both pass to arbitrary subspaces. -/
theorem hereditaryCollectionwiseNormal_of_countableSpread [CountableSpread X]
    [CompletelyNormalSpace X] : HereditarilyCollectionwiseNormalSpace X where
  subspace D := by
    have := countableSpread_of_embedding (X := D) IsEmbedding.subtypeVal
    exact collectionwiseNormal_of_countableSpread

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.PiCompact
section _Consolidated_007

/-!
# Finite compact sets

When all compact sets are finite, compact tests detect openness of the specialization
kernel of each point. In a compactly coherent space these kernels are finite neighbourhoods.
Countability also makes the collection of finite sets a countable cofinal family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Compact sets are countably compact, hence finite when all countable sets are closed. -/
theorem CountableSetsClosed.anticompact [CountableSetsClosed X] : AnticompactSpace X :=
  ⟨fun _ h ↦ CountableSetsClosed.finite h.isCountablyCompact⟩

/-- Apply the finiteness criterion to the whole space. -/
theorem CountableSetsClosed.finite_space [CountableSetsClosed X] [CountablyCompactSpace X] :
    Finite X :=
  finite_univ_iff.mp (CountableSetsClosed.finite CountablyCompactSpace.isCountablyCompact_univ)

/-- A compact set is covered by finitely many finite neighbourhoods. -/
theorem LocallyFiniteSpace.anticompact [h : LocallyFiniteSpace X] : AnticompactSpace X := by
  choose U hU hfin using h.out
  constructor
  intro K hK
  obtain ⟨t, -, ht⟩ := hK.elim_nhds_subcover U fun x _ ↦ hU x
  exact (t.finite_toSet.biUnion fun x _ ↦ hfin x).subset ht

/-- Enumerate all finite subsets, including the empty one. -/
theorem AnticompactSpace.hemicompact [h : AnticompactSpace X] [Countable X] :
    CompactTests.Hemicompact X := by
  obtain ⟨f, hf⟩ := exists_surjective_nat (Finset X)
  refine ⟨fun n ↦ ↑(f n), fun n ↦ (f n).finite_toSet.isCompact, fun K hK ↦ ?_⟩
  obtain ⟨n, hn⟩ := hf (h.finite_of_isCompact K hK).toFinset
  exact ⟨n, by simp [hn]⟩

/-- On each finite compact test the specialization kernel is open. -/
theorem AnticompactSpace.locallyFinite [h : AnticompactSpace X] [CompactlyCoherentSpace X] :
    LocallyFiniteSpace X := by
  constructor
  intro x
  refine ⟨nhdsKer {x}, ?_, h.finite_of_isCompact _ isCompact_singleton.nhdsKer⟩
  suffices ho : IsOpen (nhdsKer {x}) from ho.mem_nhds (subset_nhdsKer rfl)
  apply CompactlyCoherentSpace.isOpen_iff.mpr
  intro K hK
  let : Finite K := h.finite_of_isCompact K hK
  apply isOpen_iff_forall_specializes.mpr
  intro a b hab hb
  exact mem_nhdsKer_singleton.mpr ((hab.map continuous_subtypeVal).trans
    (mem_nhdsKer_singleton.mp hb))

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.TripleCuts
section _Consolidated_008

/-!
# Compact homogeneous spaces have no cut points

Root the space at one point. For every other point choose a separation of its
complement and consider the closed side away from the root. Compactness gives
a minimal such side by Zorn's lemma, but cutting at a different point on that
side gives a smaller one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.ForbiddenTriples

variable {X : Type*} [TopologicalSpace X]

/-- A pair of indistinguishable points cannot occur in a cut-point space. -/
theorem t0Space_of_cutPointSpace [CutPointSpace X] : T0Space X := by
  refine (t0Space_iff_inseparable X).mpr fun x y h ↦ ?_
  by_contra hne
  apply CutPointSpace.cut x
  intro U V hU hV hc hu hv
  have ho := inseparable_iff_forall_isOpen.mp h
  have he : univ ⊆ U ∪ V := by
    intro z _
    by_cases hzx : z = x
    · subst z
      exact (ho _ (hU.union hV)).mpr (hc (show y ≠ x from Ne.symm hne))
    · exact hc hzx
  obtain ⟨z, -, hz⟩ := isPreconnected_univ U V hU hV he
    (hu.mono (inter_subset_inter (subset_univ _) (Subset.refl _)))
    (hv.mono (inter_subset_inter (subset_univ _) (Subset.refl _)))
  by_cases hzx : z = x
  · subst z
    exact ⟨y, Ne.symm hne, (ho _ (hU.inter hV)).mp hz⟩
  · exact ⟨z, hzx, hz⟩

private structure Split (r p : X) where
  near : Set X
  far : Set X
  near_open : IsOpen near
  far_open : IsOpen far
  disjoint : Disjoint near far
  cover : {p}ᶜ ⊆ near ∪ far
  near_omit : p ∉ near
  far_omit : p ∉ far
  root : r ∈ near
  other : far.Nonempty

private theorem split_exists [CutPointSpace X] [T1Space X] {r p : X} (h : p ≠ r) :
    Nonempty (Split r p) := by
  have cut := CutPointSpace.cut p
  unfold IsPreconnected at cut
  push Not at cut
  obtain ⟨U, V, hU, hV, hc, hu, hv, hd⟩ := cut
  let S := ({p}ᶜ : Set X)
  have hs : IsOpen S := isClosed_singleton.isOpen_compl
  have cov : S ⊆ (S ∩ U) ∪ (S ∩ V) := by
    intro x hx
    exact (hc hx).imp (fun h ↦ ⟨hx, h⟩) fun h ↦ ⟨hx, h⟩
  have dis : Disjoint (S ∩ U) (S ∩ V) :=
    disjoint_left.mpr fun {x} hx hy ↦
      (not_nonempty_iff_eq_empty.mpr hd) ⟨x, hx.1, hx.2, hy.2⟩
  have om : ∀ W : Set X, p ∉ S ∩ W := fun _ hp ↦ hp.1 rfl
  rcases cov h.symm with hru | hrv
  · exact ⟨⟨_, _, hs.inter hU, hs.inter hV, dis, cov, om _, om _, hru, hv⟩⟩
  · exact ⟨⟨_, _, hs.inter hV, hs.inter hU, dis.symm, union_comm _ _ ▸ cov,
      om _, om _, hrv, hu⟩⟩

variable {r p q : X}

private theorem Split.only (a : Split r p) {x : X} (hn : x ∉ a.near) (hf : x ∉ a.far) :
    x = p :=
  Classical.byContradiction fun h ↦ hf ((a.cover h).resolve_left hn)

private theorem Split.near_connected [PreconnectedSpace X] (a : Split r p) :
    IsPreconnected a.farᶜ := by
  apply isPreconnected_closed_iff.mpr
  intro F G hF hG hc hf hg
  have aux (U V : Set X) (hU : IsClosed U) (hV : IsClosed V)
      (cov : a.farᶜ ⊆ U ∪ V) (hp : p ∈ U) (hv : (a.farᶜ ∩ V).Nonempty) :
      (a.farᶜ ∩ (U ∩ V)).Nonempty := by
    have cover : univ ⊆ (U ∪ a.nearᶜ) ∪ (a.farᶜ ∩ V) := by
      intro x _
      by_cases hx : x ∈ a.near
      · have hxf : x ∉ a.far := disjoint_left.mp a.disjoint hx
        exact (cov hxf).imp (fun h ↦ Or.inl h) fun h ↦ ⟨hxf, h⟩
      · exact Or.inl (Or.inr hx)
    obtain ⟨x, -, hxn, hxf, hxv⟩ := isPreconnected_closed_iff.mp isPreconnected_univ _ _
      (hU.union a.near_open.isClosed_compl) (a.far_open.isClosed_compl.inter hV) cover
      ⟨p, trivial, Or.inl hp⟩ (hv.mono (subset_inter (subset_univ _) (Subset.refl _)))
    exact ⟨x, hxf, hxn.elim id (fun hx ↦ (a.only hx hxf).symm ▸ hp), hxv⟩
  rcases hc a.far_omit with hp | hp
  · exact aux _ _ hF hG hc hp hg
  · rw [inter_comm F G]
    exact aux _ _ hG hF (union_comm _ _ ▸ hc) hp hf

private theorem Split.nested [PreconnectedSpace X] (a : Split r p) (b : Split r q)
    (h : q ∈ a.far) : b.nearᶜ ⊆ a.nearᶜ ∧ p ∉ b.nearᶜ := by
  have hs : a.farᶜ ⊆ b.near ∪ b.far := fun x hx ↦ b.cover (fun hq ↦ hx (hq.symm ▸ h))
  have hr : r ∉ a.far := disjoint_left.mp a.disjoint a.root
  have sub := a.near_connected.subset_left_of_subset_union b.near_open b.far_open b.disjoint
    hs ⟨r, hr, b.root⟩
  exact ⟨fun _ hn hx ↦ hn (sub (disjoint_left.mp a.disjoint hx)),
    fun hn ↦ hn (sub a.far_omit)⟩

/-- No compact T₁ space is a cut-point space. -/
theorem not_cutPointSpace_of_compact_t1 [CompactSpace X] [T1Space X] : ¬CutPointSpace X := by
  classical
  intro h
  obtain ⟨r⟩ := ‹CutPointSpace X›.toConnectedSpace.toNonempty
  have hne : ({r}ᶜ : Set X).Nonempty := by
    by_contra h
    apply CutPointSpace.cut r
    rw [not_nonempty_iff_eq_empty.mp h]
    exact isPreconnected_empty
  let I := {p : X // p ≠ r}
  let a (p : I) : Split r p.val := Classical.choice (split_exists p.property)
  let B (p : I) := (a p).nearᶜ
  have closed (p : I) : IsClosed (B p) := (a p).near_open.isClosed_compl
  have mem (p : I) : p.val ∈ B p := (a p).near_omit
  have nested (q p : I) (h : q.val ∈ B p) : B q ⊆ B p := by
    by_cases he : q.val ∈ (a p).far
    · exact ((a p).nested (a q) he).1
    · rw [show q = p from Subtype.ext ((a p).only h he)]
  have lb : ∀ c ⊆ range B, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ F ∈ range B, ∀ G ∈ c, F ⊆ G := by
    intro c hsub hch hn
    have hc : ∀ F ∈ c, IsClosed F := by
      intro F hF
      obtain ⟨p, rfl⟩ := hsub hF
      exact closed p
    have hdir : DirectedOn (· ⊇ ·) c := fun U hu V hv ↦ by
      rcases hch.total hu hv with h | h
      · exact ⟨U, hu, Subset.rfl, h⟩
      · exact ⟨V, hv, h, Subset.rfl⟩
    have hne' : ∀ F ∈ c, F.Nonempty := by
      intro F hF
      obtain ⟨p, rfl⟩ := hsub hF
      exact ⟨_, mem p⟩
    have : Nonempty c := hn.to_subtype
    obtain ⟨z, hz⟩ := IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
      hdir hne' (fun F hF ↦ (hc F hF).isCompact) hc
    have hzr : z ≠ r := by
      obtain ⟨F, hf⟩ := hn
      obtain ⟨p, rfl⟩ := hsub hf
      exact fun he ↦ mem_sInter.mp hz _ hf (he.symm ▸ (a p).root)
    refine ⟨_, mem_range_self (f := B) ⟨z, hzr⟩, ?_⟩
    intro F hF
    obtain ⟨p, rfl⟩ := hsub hF
    exact nested _ _ (mem_sInter.mp hz _ hF)
  obtain ⟨w, hw⟩ := hne
  obtain ⟨M, -, ⟨p, rfl⟩, hmin⟩ :=
    zorn_superset_nonempty (range B) lb _ (mem_range_self ⟨w, hw⟩)
  obtain ⟨y, hy⟩ := (a p).other
  have hyr : y ≠ r := fun he ↦ disjoint_left.mp (a p).disjoint (he.symm ▸ (a p).root) hy
  obtain ⟨hs, hout⟩ := (a p).nested (a ⟨y, hyr⟩) hy
  exact hout (hmin (mem_range_self ⟨y, hyr⟩) hs (mem p))

/-- A compact homogeneous space has no cut point, without a separation hypothesis. -/
theorem noCutPoint_of_compact_homogeneous [CompactSpace X] [HomogeneousSpace X] :
    ¬HasCutPoint X := by
  intro h
  have : CutPointSpace X := HasCutPoint.cutPointSpace
  have : T0Space X := t0Space_of_cutPointSpace
  have : T1Space X := Classical.byContradiction
    (s7_1 X inferInstance hasClosedPoint_of_compactSpace_t0Space)
  exact not_cutPointSpace_of_compact_t1 (X := X) inferInstance

end TopologyByExample.ForbiddenTriples

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.PiCut
section _Consolidated_009

/-!
# Open and closed cut points

A closed separation of the punctured space lifts to two closed sets. They either meet
at the cut point, or miss it altogether. In the second case the cut point is isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem eq_singleton_of_misses_compl {p : X} {s : Set X}
    (h : ({p}ᶜ : Set X) ∩ s = ∅) (hs : s.Nonempty) : s = {p} := by
  obtain ⟨x, hx⟩ := hs
  have hsub : s ⊆ {p} := fun y hy ↦ by_contra fun hn ↦
    (show y ∈ (∅ : Set X) from h ▸ ⟨hn, hy⟩)
  exact Subset.antisymm hsub (singleton_subset_iff.mpr ((mem_singleton_iff.mp (hsub hx)) ▸ hx))

/-- A cut point of a connected space is closed or isolated. -/
theorem isClosed_or_isOpen_of_cut [PreconnectedSpace X] {p : X}
    (hp : ¬IsPreconnected ({p}ᶜ : Set X)) : IsClosed ({p} : Set X) ∨ IsOpen ({p} : Set X) := by
  rw [isPreconnected_closed_iff] at hp
  push Not at hp
  obtain ⟨U, V, hu, hv, hcov, ⟨x, -, hx⟩, ⟨y, -, hy⟩, hd⟩ := hp
  by_cases h : p ∈ U ∪ V
  · have hc : Set.univ ⊆ U ∪ V := fun z _ ↦ by
      by_cases hz : z = p
      · exact hz ▸ h
      exact hcov hz
    obtain ⟨z, -, hz⟩ := isPreconnected_closed_iff.mp isPreconnected_univ U V hu hv hc
      ⟨x, trivial, hx⟩ ⟨y, trivial, hy⟩
    exact .inl (eq_singleton_of_misses_compl hd ⟨z, hz⟩ ▸ hu.inter hv)
  · have he : (U ∪ V)ᶜ = {p} := by grind
    exact .inr (he ▸ (hu.union hv).isOpen_compl)

/-- A cut point in a space without closed points is isolated. -/
theorem HasCutPoint.hasIsolatedPoint [h : HasCutPoint X] (hn : ¬ HasClosedPoint X) :
    HasIsolatedPoint X := by
  obtain ⟨p, hp⟩ := h.exists_point
  exact ⟨p, (isClosed_or_isOpen_of_cut hp).resolve_left fun hc ↦ hn ⟨p, hc⟩⟩

/-- A cut-point space cannot have all points isolated. -/
theorem CutPointSpace.hasClosedPoint [CutPointSpace X] : HasClosedPoint X := by
  by_contra hn
  have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun p ↦
    (isClosed_or_isOpen_of_cut (CutPointSpace.cut p)).resolve_left fun hc ↦ hn ⟨p, hc⟩
  exact hn ⟨Classical.arbitrary X, isClosed_discrete _⟩

/-- In a hyperconnected space the two open sets separating a puncture meet at the cut point. -/
theorem HasCutPoint.isolated_of_hyperconnected [PreirreducibleSpace X] [h : HasCutPoint X] :
    HasIsolatedPoint X := by
  obtain ⟨p, hp⟩ := h.exists_point
  unfold IsPreconnected at hp
  push Not at hp
  obtain ⟨U, V, hu, hv, -, ⟨x, -, hx⟩, ⟨y, -, hy⟩, hd⟩ := hp
  have he := eq_singleton_of_misses_compl hd (nonempty_preirreducible_inter hu hv ⟨x, hx⟩ ⟨y, hy⟩)
  exact ⟨p, he ▸ hu.inter hv⟩

/-- In an ultraconnected space the two closed sets separating a puncture meet at the cut point. -/
theorem HasCutPoint.closed_of_ultraconnected [UltraconnectedSpace X] [h : HasCutPoint X] :
    HasClosedPoint X := by
  obtain ⟨p, hp⟩ := h.exists_point
  rw [isPreconnected_closed_iff] at hp
  push Not at hp
  obtain ⟨U, V, hu, hv, -, ⟨x, -, hx⟩, ⟨y, -, hy⟩, hd⟩ := hp
  obtain ⟨z, hzx, hzy⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
  have he := eq_singleton_of_misses_compl hd ⟨z,
    closure_minimal (singleton_subset_iff.mpr hx) hu hzx,
    closure_minimal (singleton_subset_iff.mpr hy) hv hzy⟩
  exact ⟨p, he ▸ hu.inter hv⟩

/-- Removing a dispersion point from a space with at least three points disconnects it. -/
theorem HasDispersionPoint.hasCutPoint [h : HasDispersionPoint X] (hs : 3 ≤ #X) :
    HasCutPoint X := by
  obtain ⟨p, hp⟩ := h.exists_point
  refine { exists_point := ⟨p, fun hc ↦ ?_⟩ }
  have he : insert p ({p}ᶜ : Set X) = Set.univ := by simp [← Set.singleton_union]
  rw [← mk_univ, ← he, mk_insert (by simp)] at hs
  have hb := mk_le_one_iff_set_subsingleton.mpr (hp _ Subset.rfl hc)
  exact (by norm_num : ¬ (3 : Cardinal) ≤ 1 + 1) (hs.trans (add_le_add_left hb _))

/-- A dispersion point cannot coexist with every other point being a cut point. -/
theorem HasDispersionPoint.not_cutPointSpace [h : HasDispersionPoint X] : ¬ CutPointSpace X := by
  intro hcut
  have : HasCutPoint X := CutPointSpace.hasCutPoint
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp
    (SmallCardinalities.not_subsingleton SmallCardinalities.three_of_hasCutPoint)
  obtain ⟨p, hp⟩ := h.exists_point
  obtain ⟨q, hq⟩ := exists_ne p
  obtain ⟨a, b, ha, hb, he, hd⟩ := exists_separatedPair (hcut.cut q)
  have aux {u v : Set X} (hu : u.Nonempty) (he : v ∪ u = {q}ᶜ) (hd : SeparatedPair v u)
      (hpu : p ∉ u) : False := by
    have hs : insert q u ⊆ ({p}ᶜ : Set X) := by grind
    obtain ⟨x, hx⟩ := hu
    have heq := hp _ hs (isPreconnected_insert_of_separatedPair he hd)
      (mem_insert_of_mem q hx) (mem_insert q u)
    have : x ∈ ({q}ᶜ : Set X) := he ▸ Or.inr hx
    exact this heq
  by_cases hpb : p ∈ b
  · exact aux ha ((union_comm b a).trans he) ⟨hd.2, hd.1⟩ fun hpa ↦
      disjoint_left.mp hd.1 hpa (subset_closure hpb)
  exact aux hb he hd hpb

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.PiCompactCuts
section _Consolidated_010

/-!
# A compact space cannot consist of cut points

Use only closed cut points in the family of closed sets ordered by reverse
inclusion. Every nonempty proper closed set contains such a point, since
otherwise it would be open as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter

namespace TopologyByExample.ForbiddenTriples

variable {X : Type*} [TopologicalSpace X] [CutPointSpace X]

private theorem closed_member {F : Set X} (hf : IsClosed F) (hne : F.Nonempty) (h : F ≠ univ) :
    ∃ x ∈ F, IsClosed ({x} : Set X) := by
  by_contra! hn
  have ho : IsOpen F := isOpen_iff_mem_nhds.mpr fun x hx ↦
    mem_of_superset (((isClosed_or_isOpen_of_cut (CutPointSpace.cut x)).resolve_left
      (hn x hx)).mem_nhds (mem_singleton _)) (singleton_subset_iff.mpr hx)
  exact h (IsClopen.eq_univ ⟨hf, ho⟩ hne)

private theorem Split.far_closed_member {r p : X} (a : Split r p) :
    ∃ x ∈ a.far, IsClosed ({x} : Set X) := by
  obtain ⟨q, hq⟩ := a.other
  rcases isClosed_or_isOpen_of_cut (CutPointSpace.cut q) with h | h
  · exact ⟨q, hq, h⟩
  have cut := CutPointSpace.cut q
  rw [isPreconnected_closed_iff] at cut
  push Not at cut
  obtain ⟨U, V, hu, hv, hcov, hnu, hnv, hd⟩ := cut
  have hs : a.farᶜ ⊆ ({q}ᶜ : Set X) := fun x hx he ↦ hx ((show x = q from he).symm ▸ hq)
  have aux (W : Set X) (hw : IsClosed W) (hn : ({q}ᶜ ∩ W).Nonempty)
      (he : ¬(a.farᶜ ∩ W).Nonempty) : ∃ x ∈ a.far, IsClosed ({x} : Set X) := by
    obtain ⟨x, hx, hc⟩ := closed_member (h.isClosed_compl.inter hw) hn
      (fun e ↦ (show q ∈ {q}ᶜ ∩ W by rw [e]; trivial).1 rfl)
    exact ⟨x, by_contra fun hx' ↦ he ⟨x, hx', hx.2⟩, hc⟩
  by_cases h₁ : (a.farᶜ ∩ U).Nonempty
  · by_cases h₂ : (a.farᶜ ∩ V).Nonempty
    · obtain ⟨x, hx, hx'⟩ := isPreconnected_closed_iff.mp a.near_connected U V hu hv
        (hs.trans hcov) h₁ h₂
      exact ((not_nonempty_iff_eq_empty.mpr hd) ⟨x, hs hx, hx'⟩).elim
    exact aux _ hv hnv h₂
  exact aux _ hu hnu h₁

private theorem closed_split {r p : X} (h : p ≠ r) (hp : IsClosed ({p} : Set X)) :
    Nonempty (Split r p) := by
  have cut := CutPointSpace.cut p
  unfold IsPreconnected at cut
  push Not at cut
  obtain ⟨U, V, hU, hV, hc, hu, hv, hd⟩ := cut
  let S := ({p}ᶜ : Set X)
  have hs : IsOpen S := hp.isOpen_compl
  have cov : S ⊆ (S ∩ U) ∪ (S ∩ V) := by
    intro x hx
    exact (hc hx).imp (fun h ↦ ⟨hx, h⟩) fun h ↦ ⟨hx, h⟩
  have dis : Disjoint (S ∩ U) (S ∩ V) :=
    disjoint_left.mpr fun {x} hx hy ↦
      (not_nonempty_iff_eq_empty.mpr hd) ⟨x, hx.1, hx.2, hy.2⟩
  have om : ∀ W : Set X, p ∉ S ∩ W := fun _ hp ↦ hp.1 rfl
  rcases cov h.symm with hru | hrv
  · exact ⟨⟨_, _, hs.inter hU, hs.inter hV, dis, cov, om _, om _, hru, hv⟩⟩
  · exact ⟨⟨_, _, hs.inter hV, hs.inter hU, dis.symm, union_comm _ _ ▸ cov,
      om _, om _, hrv, hu⟩⟩

/-- No cut-point space is compact, even without separation assumptions. -/
theorem not_compact_of_cutPointSpace : ¬CompactSpace X := by
  classical
  intro h
  obtain ⟨p₀, hp₀⟩ := (CutPointSpace.hasClosedPoint (X := X)).exists_isClosed
  have hne : ({p₀}ᶜ : Set X).Nonempty := by
    by_contra h
    apply CutPointSpace.cut p₀
    rw [not_nonempty_iff_eq_empty.mp h]
    exact isPreconnected_empty
  obtain ⟨r, hr⟩ := hne
  let I := {p : X // p ≠ r ∧ IsClosed ({p} : Set X)}
  let a (p : I) : Split r p.val := Classical.choice (closed_split p.property.1 p.property.2)
  let B (p : I) := (a p).nearᶜ
  have closed (p : I) : IsClosed (B p) := (a p).near_open.isClosed_compl
  have mem (p : I) : p.val ∈ B p := (a p).near_omit
  have nested (q p : I) (h : q.val ∈ B p) : B q ⊆ B p := by
    by_cases he : q.val ∈ (a p).far
    · exact ((a p).nested (a q) he).1
    · rw [show q = p from Subtype.ext ((a p).only h he)]
  have lb : ∀ c ⊆ range B, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ F ∈ range B, ∀ G ∈ c, F ⊆ G := by
    intro c hsub hch hn
    have hc : ∀ F ∈ c, IsClosed F := by
      intro F hF
      obtain ⟨p, rfl⟩ := hsub hF
      exact closed p
    have hdir : DirectedOn (· ⊇ ·) c := fun U hu V hv ↦ by
      rcases hch.total hu hv with h | h
      · exact ⟨U, hu, Subset.rfl, h⟩
      · exact ⟨V, hv, h, Subset.rfl⟩
    have hne' : ∀ F ∈ c, F.Nonempty := by
      intro F hF
      obtain ⟨p, rfl⟩ := hsub hF
      exact ⟨_, mem p⟩
    have : Nonempty c := hn.to_subtype
    have hinter := IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
      hdir hne' (fun F hF ↦ (hc F hF).isCompact) hc
    have hroot : r ∉ ⋂₀ c := by
      obtain ⟨F, hf⟩ := hn
      obtain ⟨p, rfl⟩ := hsub hf
      exact fun h ↦ mem_sInter.mp h _ hf (a p).root
    obtain ⟨z, hz, hzc⟩ := closed_member (isClosed_sInter hc) hinter
      (fun e ↦ hroot (by rw [e]; trivial))
    have hzr : z ≠ r := fun e ↦ hroot (e ▸ hz)
    refine ⟨_, mem_range_self (f := B) ⟨z, hzr, hzc⟩, ?_⟩
    intro F hF
    obtain ⟨p, rfl⟩ := hsub hF
    exact nested _ _ (mem_sInter.mp hz _ hF)
  obtain ⟨M, -, ⟨p, rfl⟩, hmin⟩ :=
    zorn_superset_nonempty (range B) lb _ (mem_range_self ⟨p₀, Ne.symm hr, hp₀⟩)
  obtain ⟨y, hy, hyc⟩ := (a p).far_closed_member
  have hyr : y ≠ r := fun he ↦ disjoint_left.mp (a p).disjoint (he.symm ▸ (a p).root) hy
  obtain ⟨hs, hout⟩ := (a p).nested (a ⟨y, hyr, hyc⟩) hy
  exact hout (hmin (mem_range_self ⟨y, hyr, hyc⟩) hs (mem p))

end TopologyByExample.ForbiddenTriples

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.PiCountable
section _Consolidated_011

/-!
# Countable neighbourhoods and closed countable sets

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countable neighbourhood localises any closure witness. -/
theorem LocallyCountableSpace.countablyTightSpace [LocallyCountableSpace X] :
    CountablyTightSpace X where
  out A x hx := by
    obtain ⟨U, hU, hc⟩ := LocallyCountableSpace.out x
    refine ⟨U ∩ A, inter_subset_right, hc.mono inter_subset_left, mem_closure_iff_nhds.mpr ?_⟩
    intro V hV
    obtain ⟨y, ⟨hy, hyU⟩, hyA⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hV hU)
    exact ⟨y, hy, hyU, hyA⟩

/-- In a locally countable P-space arbitrary intersections of open sets are open. -/
theorem LocallyCountableSpace.alexandrovDiscrete [LocallyCountableSpace X] [PSpace X] :
    AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨U, hU, hc⟩ := LocallyCountableSpace.out x
    have := (hc.mono (sdiff_subset : U \ ⋂₀ S ⊆ U)).to_subtype
    have hex : ∀ y : ↥(U \ ⋂₀ S), ∃ V ∈ S, y.val ∉ V := by
      intro y
      simpa using y.property.2
    choose V hV hy using hex
    have ho := PSpace.isOpen_iInter V fun i ↦ hS _ (hV i)
    have hxV : x ∈ ⋂ i, V i := mem_iInter.mpr fun i ↦ mem_sInter.mp hx _ (hV i)
    refine mem_of_superset (inter_mem hU (ho.mem_nhds hxV)) fun y h ↦ ?_
    by_contra hys
    exact hy ⟨y, h.1, hys⟩ (mem_iInter.mp h.2 _)

/-- If countable sets are closed, a countable dense set exhausts the space. -/
theorem CountableSetsClosed.countable [SeparableSpace X] [CountableSetsClosed X] :
    Countable X := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  exact countable_univ_iff.mp (hc.mono fun x _ ↦ (CountableSetsClosed.out D hc).closure_subset
    (hd x))

end TopologyByExample

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.PiFocal
section _Consolidated_012

/-!
# Focal points and open covers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set

namespace TopologyByExample.HasFocalPoint

variable {X : Type*} [TopologicalSpace X]

/-- A closed point meets every point closure in an ultraconnected space. -/
theorem of_ultraconnected_closed [UltraconnectedSpace X] [HasClosedPoint X] :
    HasFocalPoint X := by
  obtain ⟨p, hp⟩ := HasClosedPoint.exists_isClosed (X := X)
  refine ⟨p, fun x ↦ ?_⟩
  obtain ⟨z, hxz, hpz⟩ := UltraconnectedSpace.exists_specializes x p
  exact (mem_singleton_iff.mp (hpz.mem_closed hp (mem_singleton p))) ▸ hxz

/-- Always select the member containing the focal point. -/
theorem markovRothberger [h : HasFocalPoint X] : CoverGames.Wins .point .one .current X := by
  obtain ⟨p, hp⟩ := h.out
  exact CoverGames.markov_of_sequence (fun _ ↦ p)
    fun x ↦ ⟨0, fun _ hu hx ↦ (hp x).mem_open hu hx⟩

private theorem ultra_of_univ
    (h : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ → univ ∈ U) :
    UltraparacompactSpace X := by
  refine ⟨fun U ho hc ↦ ⟨fun _ ↦ {univ}, fun _ ↦ ?_, ?_⟩⟩
  · refine ⟨?_, sUnion_singleton _, ?_⟩
    · rintro _ rfl
      exact isOpen_univ
    · rintro _ rfl
      exact ⟨univ, h U ho hc, subset_rfl⟩
  · exact fun _ _ ha _ hb ↦ (mem_singleton_iff.mp ha.1).trans (mem_singleton_iff.mp hb.1).symm

/-- A cover member containing a focal point is the whole space. -/
theorem ultraparacompact [h : HasFocalPoint X] : UltraparacompactSpace X := by
  obtain ⟨p, hp⟩ := iff_unique_nhds.mp h
  apply ultra_of_univ
  intro U ho hc
  obtain ⟨u, hu, hpu⟩ := Refinements.member hc p
  rwa [← hp u ((ho u hu).mem_nhds hpu)]

/-- A nonempty member of the shrinking is dense. -/
theorem ultra_of_shrinking_hyperconnected [ShrinkingSpace X] [PreirreducibleSpace X] :
    UltraparacompactSpace X := by
  rcases isEmpty_or_nonempty X with he | hn
  · exact ⟨fun _ _ _ ↦ ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp,
      eq_univ_of_forall fun y ↦ isEmptyElim y, by simp⟩,
      fun x ↦ isEmptyElim x⟩⟩
  apply ultra_of_univ
  obtain ⟨x⟩ := hn
  intro U ho hc
  obtain ⟨W, hW, hcov⟩ := ShrinkingSpace.shrink U ho hc
  obtain ⟨u, hu, hxu⟩ := hcov x
  obtain ⟨hop, hsub⟩ := hW u hu
  rw [(hop.dense ⟨x, hxu⟩).closure_eq, univ_subset_iff] at hsub
  rwa [← hsub]

private theorem of_univ
    (h : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ → univ ∈ U) :
    HasFocalPoint X := by
  by_contra hn
  have hmiss (p : X) : ∃ x : X, ¬x ⤳ p := by
    by_contra! ha
    exact hn ⟨p, ha⟩
  have hall := h {u | IsOpen u ∧ u ≠ univ} (fun _ hu ↦ hu.1)
    (eq_univ_of_forall fun p ↦ by
      obtain ⟨x, hx⟩ := hmiss p
      exact mem_sUnion.mpr ⟨(closure {x})ᶜ, ⟨isClosed_closure.isOpen_compl,
        fun he ↦ (he.symm ▸ mem_univ x : x ∈ (closure {x})ᶜ)
          (subset_closure (mem_singleton x))⟩,
        fun hp ↦ hx (specializes_iff_mem_closure.mpr hp)⟩)
  exact hall.2 rfl

/-- In an ultraconnected space a shrinking cannot cover by proper open sets. -/
theorem of_ultraconnected_shrinking [UltraconnectedSpace X] [ShrinkingSpace X]
    (hne : ¬IsEmpty X) : HasFocalPoint X := by
  have := not_isEmpty_iff.mp hne
  exact of_univ SatM.univ_mem_of_ultraconnected_shrinking

/-- A disjoint open cover of a nonempty connected space contains the whole space. -/
theorem of_ultraparacompact_connected [h : UltraparacompactSpace X] [PreconnectedSpace X]
    (hne : ¬IsEmpty X) : HasFocalPoint X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  apply of_univ
  intro U ho hc
  obtain ⟨V, hV, hd⟩ := h.refineCover U ho hc
  obtain ⟨v, hv, hx⟩ := Refinements.member (hV 0).cover x
  have hclosed : IsClosed v := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro y hy
    obtain ⟨w, hw, hyw⟩ := Refinements.member (hV 0).cover y
    exact ⟨w, fun z hzw hzv ↦ hy ((hd z ⟨hw, hzw⟩ ⟨hv, hzv⟩) ▸ hyw),
      (hV 0).isOpen w hw, hyw⟩
  obtain ⟨u, hu, hsub⟩ := (hV 0).refines v hv
  rw [IsClopen.eq_univ ⟨hclosed, (hV 0).isOpen v hv⟩ ⟨x, hx⟩, univ_subset_iff] at hsub
  rwa [← hsub]

end TopologyByExample.HasFocalPoint

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.PiGeneric
section _Consolidated_013

/-!
# Generic points under weak separation axioms

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The generic point itself is isolated by the Alexandrov property. -/
theorem HasGenericPoint.isolated_of_t0_alexandrov [h : HasGenericPoint X] [T0Space X]
    [AlexandrovDiscrete X] : HasIsolatedPoint X := by
  obtain ⟨p, hp⟩ := h.out
  refine ⟨p, isOpen_iff_forall_specializes.mpr ?_⟩
  rintro x y hxy (rfl : y = p)
  exact mem_singleton_iff.mpr (hxy.antisymm (hp x)).eq

/-- Quasi-sobriety supplies a generic point in the nonempty case. -/
theorem indiscrete_of_quasiSober_preirreducible_r0 [QuasiSober X] [PreirreducibleSpace X]
    [R0Space X] : IndiscreteTopology X := by
  cases isEmpty_or_nonempty X with
  | inl h => exact .of_forall_inseparable fun x ↦ isEmptyElim x
  | inr h =>
    have := HasGenericPoint.of_quasi_sober (X := X)
    exact HasGenericPoint.indiscrete

end TopologyByExample

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.PiOmega
section _Consolidated_014

/-!
# Strategies for finite targets from strategies for points

A state can request countably many continuations. A play explores them all by pairing
each turn with the index of a requested continuation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

noncomputable section

open Set

namespace TopologyByExample.CoverGames

universe u

variable {X : Type u} [TopologicalSpace X] {r : Size}

private abbrev Move (k : Kind) (X : Type u) [TopologicalSpace X] :=
  {U : Set (Set X) // Legal k U}

private structure Plan (k : Kind) (r : Size) (X : Type u) [TopologicalSpace X] where
  State : Type u
  start : State
  pick : State → Move k X → Set (Set X)
  next : State → Move k X → ℕ → State
  valid : ∀ s U, pick s U ⊆ U.val ∧ r.allows (pick s U)

private def Plan.ensures {k : Kind} (P : Plan k r X) (goal : Set (Set X) → Prop) :=
  ∀ (B : Set P.State) (A : Set (Set X)), P.start ∈ B →
    (∀ s ∈ B, ∃ U, P.pick s U ⊆ A ∧ ∀ i, P.next s U i ∈ B) → goal A

private theorem pointPlan (h : Wins .point r .history X) :
    ∃ P : Plan .point r X, P.ensures (Covers .point) := by
  classical
  obtain ⟨F, he, hw⟩ := h.out
  let D : Move .point X := ⟨{univ}, singleton_nonempty _, by simp, by simp,
    fun s _ ↦ ⟨univ, rfl, subset_univ s⟩⟩
  let S := ℕ × (ℕ → Move .point X)
  let step (s : S) (U : Move .point X) := Function.update s.2 s.1 U
  let P : Plan .point r X := {
    State := S
    start := (0, fun _ ↦ D)
    pick := fun s U ↦ F (fun i ↦ (step s U i).val) s.1
    next := fun s U _ ↦ (s.1 + 1, step s U)
    valid := by
      intro s U
      simpa only [step, Function.update_self] using
        (hw (fun i ↦ (step s U i).val) (fun i ↦ (step s U i).property)).1 s.1 }
  refine ⟨P, ?_⟩
  intro B A hb ht
  have : Nonempty (Move .point X) := ⟨D⟩
  choose! g hg hnext using ht
  let s : ℕ → S := Nat.rec P.start fun _ t ↦ P.next t (g t) 0
  have hs (n : ℕ) : (s n).1 = n ∧ s n ∈ B := by
    induction n with
    | zero => exact ⟨rfl, hb⟩
    | succ n ih => exact ⟨congrArg Nat.succ ih.1, hnext _ ih.2 0⟩
  have hprev (n i : ℕ) (hi : i ≤ n) : step (s n) (g (s n)) i = g (s i) := by
    induction n with
    | zero => simp [step, (hs 0).1, Nat.eq_zero_of_le_zero hi]
    | succ n ih =>
      by_cases e : i = n + 1
      · simp [step, (hs _).1, e]
      unfold step
      rw [(hs (n+1)).1, Function.update_of_ne e]
      exact ih (by omega)
  intro t ht'
  obtain ⟨u, hu, hu'⟩ := (hw (fun i ↦ (g (s i)).val) (fun i ↦ (g (s i)).property)).2 t ht'
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  refine ⟨u, hg _ (hs n).2 ?_, hu'⟩
  change u ∈ F (fun i ↦ (step (s n) (g (s n)) i).val) (s n).1
  rw [(hs n).1, he _ (fun i ↦ (g (s i)).val) _ (fun i hi ↦ congrArg Subtype.val (hprev n i hi))]
  exact hn

private def lists (n : ℕ) (A : Set (Set X)) :=
  ∀ l : List X, l.length = n → ∃ u ∈ A, ∀ x ∈ l, x ∈ u

private theorem allowed_finite {α : Type*} {s : Set α} (h : r.allows s) : s.Finite := by
  cases r with
  | one => obtain ⟨x, rfl⟩ := h; exact finite_singleton _
  | fin => exact h

private theorem allowed_union {α β : Type*} {s : Set α} {f : α → Set β} (h : r.allows s)
    (hf : ∀ i, r.allows (f i)) : r.allows (⋃ i ∈ s, f i) := by
  cases r with
  | one =>
    obtain ⟨x, rfl⟩ := h
    simpa only [biUnion_singleton] using hf x
  | fin => exact (allowed_finite h).biUnion fun i _ ↦ allowed_finite (hf i)

private def atPoint (U : Move .omega X) (x : X) : Move .omega X := by
  have hc : Covers .omega {u ∈ U.val | x ∈ u} := by
    intro t ht
    obtain ⟨u, hu, he⟩ := U.property.2.2.2 (insert x t) ((show t.Finite from ht).insert x)
    exact ⟨u, ⟨hu, he (mem_insert _ _)⟩, (subset_insert _ _).trans he⟩
  refine ⟨{u ∈ U.val | x ∈ u}, ?_, fun _ h ↦ U.property.2.1 _ h.1,
    fun h e ↦ U.property.2.2.1 h e.1, hc⟩
  obtain ⟨u, hu, -⟩ := hc ∅ finite_empty
  exact ⟨u, hu⟩

private theorem liftPlan [Nonempty X] (Q : Plan .point r X) (hq : Q.ensures (Covers .point))
    {n : ℕ} (P : Plan .omega r X) (hp : P.ensures (lists n)) :
    ∃ R : Plan .omega r X, R.ensures (lists (n+1)) := by
  classical
  let S := P.State × Q.State
  let A (s : S) (U : Move .omega X) (x : X) := P.pick s.1 (atPoint U x)
  let J (s : S) (U : Move .omega X) (x : X) := ⋂ u ∈ A s U x, u
  let M (s : S) (U : Move .omega X) : Move .point X := by
    refine ⟨range (J s U), range_nonempty _, ?_, by simp, ?_⟩
    · rintro _ ⟨x, rfl⟩
      exact (allowed_finite (P.valid s.1 (atPoint U x)).2).isOpen_biInter
        fun u hu ↦ U.property.2.1 _ ((P.valid _ (atPoint U x)).1 hu).1
    · rintro _ ⟨x, rfl⟩
      exact ⟨_, mem_range_self x, singleton_subset_iff.mpr
        (mem_iInter₂.mpr fun u hu ↦ ((P.valid _ (atPoint U x)).1 hu).2)⟩
  let D (s : S) U := Q.pick s.2 (M s U)
  choose! f hf using fun (s : S) U j (hj : j ∈ D s U) ↦
    show ∃ x, J s U x = j from (Q.valid _ (M s U)).1 hj
  choose e he using fun (s : S) U ↦ countable_iff_exists_subset_range.mp
    (show (D s U).Countable from (allowed_finite (Q.valid _ (M s U)).2).countable)
  let R : Plan .omega r X := {
    State := S
    start := (P.start, Q.start)
    pick := fun s U ↦ ⋃ j ∈ D s U, A s U (f s U j)
    next := fun s U i ↦ if i.unpair.1 = 0 then (s.1, Q.next s.2 (M s U) i.unpair.2)
      else (P.next s.1 (atPoint U (f s U (e s U (i.unpair.1 - 1)))) i.unpair.2, Q.start)
    valid := fun s U ↦ ⟨iUnion₂_subset fun j _ u hu ↦
      ((P.valid _ (atPoint U (f s U j))).1 hu).1,
      allowed_union (Q.valid _ (M s U)).2 fun j ↦ (P.valid _ (atPoint U (f s U j))).2⟩ }
  refine ⟨R, ?_⟩
  intro B V hb ht l hl
  cases l with
  | nil => simp at hl
  | cons x l =>
    let C := {p | (p, Q.start) ∈ B}
    let W := {u ∈ V | x ∈ u}
    have hstep (p : P.State) (h : p ∈ C) :
        ∃ U, P.pick p U ⊆ W ∧ ∀ i, P.next p U i ∈ C := by
      let E := {j : Set X | ∃ (q : Q.State) (U : Move .omega X), j ∈ D (p,q) U ∧
        R.pick (p,q) U ⊆ V ∧ ∀ i, R.next (p,q) U i ∈ B}
      have hE : Covers .point E := by
        refine hq {q | (p, q) ∈ B} E h ?_
        intro q hq'
        obtain ⟨U, hu, hn⟩ := ht (p,q) hq'
        refine ⟨M (p,q) U, fun j hj ↦ ⟨q, U, hj, hu, hn⟩, fun i ↦ ?_⟩
        simpa [R] using hn (Nat.pair 0 i)
      obtain ⟨j, ⟨q, U, hj, hu, hn⟩, hx⟩ := hE {x} ⟨x, rfl⟩
      refine ⟨atPoint U (f (p,q) U j), fun u hmem ↦
        ⟨hu (mem_iUnion₂.mpr ⟨j, hj, hmem⟩), ?_⟩, ?_⟩
      · have hm : x ∈ J (p,q) U (f (p,q) U j) := (hf _ _ _ hj).symm ▸ hx rfl
        exact mem_iInter₂.mp hm u hmem
      · obtain ⟨a, ha⟩ := he _ _ hj
        intro i
        simpa [C, R, ha] using hn (Nat.pair (a+1) i)
    obtain ⟨u, hu, hu'⟩ := hp C W hb hstep l (by simpa using hl)
    exact ⟨u, hu.1, by simpa [hu.2] using hu'⟩

private theorem allPlans [Nonempty X] (h : Wins .point r .history X) (n : ℕ) :
    ∃ P : Plan .omega r X, P.ensures (lists n) := by
  obtain ⟨Q, hq⟩ := pointPlan h
  induction n with
  | zero =>
    let a (U : Move .omega X) := U.property.1.choose
    let P : Plan .omega r X := {
      State := X
      start := Classical.arbitrary X
      pick := fun _ U ↦ {a U}
      next := fun x _ _ ↦ x
      valid := by
        intro _ U
        refine ⟨singleton_subset_iff.mpr U.property.1.choose_spec, ?_⟩
        cases r with
        | fin => exact finite_singleton _
        | one => exact ⟨_, rfl⟩ }
    refine ⟨P, ?_⟩
    intro B A hb ht l hl
    obtain ⟨U, hu, -⟩ := ht _ hb
    exact ⟨a U, hu rfl, by simp [List.length_eq_zero_iff.mp hl]⟩
  | succ n ih =>
    obtain ⟨P, hp⟩ := ih
    exact liftPlan Q hq P hp

private def visit (P : Plan .omega r X) (U : ℕ → Move .omega X) : ℕ → P.State
  | 0 => P.start
  | n + 1 => P.next (visit P U n.unpair.1) (U n.unpair.1) n.unpair.2
termination_by n => n
decreasing_by exact Nat.lt_succ_of_le (Nat.unpair_left_le _)

private theorem visit_eq (P : Plan .omega r X) (U V : ℕ → Move .omega X) (n : ℕ)
    (h : ∀ i, i < n → U i = V i) : visit P U n = visit P V n := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    cases n with
    | zero => simp [visit]
    | succ n =>
      have ht := Nat.lt_succ_of_le (Nat.unpair_left_le n)
      rw [visit, visit, ih _ ht (fun i hi ↦ h i (hi.trans ht)), h _ ht]

private theorem omega_strategy (h : Wins .point r .history X) :
    Wins .omega r .history X := by
  classical
  by_cases hd : Nonempty (Move .omega X)
  · obtain ⟨D⟩ := hd
    have : Nonempty X := by
      by_contra! he
      obtain ⟨u, hu⟩ := D.property.1
      exact D.property.2.2.1 (by simp) (Subsingleton.elim u univ ▸ hu)
    choose P hp using allPlans h
    let legal (U : Set (Set X)) : Move .omega X := if hu : Legal .omega U then ⟨U, hu⟩ else D
    let play (U : ℕ → Set (Set X)) (n i : ℕ) := legal (U (Nat.pair n i))
    let F (U : ℕ → Set (Set X)) (n i : ℕ) :=
      (P n).pick (visit (P n) (play U n) i) (play U n i)
    refine ⟨fun U t ↦ F U t.unpair.1 t.unpair.2, ?_, ?_⟩
    · intro U V t he
      have hplay (j : ℕ) (hj : j ≤ t.unpair.2) :
          play U t.unpair.1 j = play V t.unpair.1 j := by
        apply congrArg legal
        apply he
        change Nat.pair t.unpair.1 j ≤ t
        conv_rhs => rw [← Nat.pair_unpair t]
        exact (show StrictMono (Nat.pair t.unpair.1) from fun _ _ ↦
          Nat.pair_lt_pair_right _).monotone hj
      exact congrArg₂ (P t.unpair.1).pick (visit_eq _ _ _ _ fun j hj ↦ hplay j hj.le)
        (hplay _ le_rfl)
    · intro U hu
      refine ⟨?_, ?_⟩
      · intro t
        have hv := (P t.unpair.1).valid (visit (P t.unpair.1) (play U t.unpair.1) t.unpair.2)
          (play U t.unpair.1 t.unpair.2)
        refine ⟨hv.1.trans ?_, hv.2⟩
        simp [play, legal, hu t]
      · intro s hs
        let l := (show s.Finite from hs).toFinset.toList
        let n := l.length
        let B := range (visit (P n) (play U n))
        have hb : (P n).start ∈ B := ⟨0, by rw [visit]⟩
        have hstep : ∀ p ∈ B, ∃ W, (P n).pick p W ⊆ ⋃ i, F U n i ∧
            ∀ j, (P n).next p W j ∈ B := by
          rintro _ ⟨i, rfl⟩
          refine ⟨play U n i, subset_iUnion (F U n) i, fun j ↦ ⟨Nat.pair i j + 1, ?_⟩⟩
          rw [visit, Nat.unpair_pair]
        obtain ⟨u, hu', hsub⟩ := hp n B _ hb hstep l rfl
        obtain ⟨i, hi⟩ := mem_iUnion.mp hu'
        exact ⟨u, mem_iUnion.mpr ⟨Nat.pair n i, by simpa only [Nat.unpair_pair] using hi⟩,
          fun x hx ↦ hsub x (by simpa [l])⟩
  · exact ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hu ↦ (hd ⟨U 0, hu 0⟩).elim⟩

public section

/-- A strategic Menger space is ω-Menger. -/
theorem omegaMenger_of_strategic (h : Wins .point .fin .history X) :
    Wins .omega .fin .sequence X := (omega_strategy h).selection

/-- A strategic Rothberger space is ω-Rothberger. -/
theorem omegaRothberger_of_strategic (h : Wins .point .one .history X) :
    Wins .omega .one .sequence X := (omega_strategy h).selection

/-- When compact sets are finite, the finite-target strategy also handles compact targets. -/
theorem strategicK_of_anticompact [AnticompactSpace X] (h : Wins .point .one .history X) :
    Wins .compact .one .history X := by
  obtain ⟨F, he, hw⟩ := (omega_strategy h).out
  refine ⟨F, he, fun U hu ↦ ?_⟩
  have hl (n : ℕ) : Legal .omega (U n) :=
    ⟨(hu n).1, (hu n).2.1, fun _ ↦ (hu n).2.2.1 (by simp), fun s hs ↦
      (hu n).2.2.2 s (show s.Finite from hs).isCompact⟩
  exact ⟨(hw U hl).1, fun s hs ↦ (hw U hl).2 s (AnticompactSpace.finite_of_isCompact s hs)⟩

end

end TopologyByExample.CoverGames

end
end _Consolidated_014

-- Source: TopologyByExample.Theorems.PiProx
section _Consolidated_015

/-!
# Collectionwise normality of proximal spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter Uniformity

namespace TopologyByExample.ProximalSpace

variable {X : Type*} [u : UniformSpace X]

private theorem smaller {D : SetRel X X} (hd : D ∈ 𝓤 X) :
    ∃ v : UniformSpace X, (𝓤[v]).IsCountablyGenerated ∧ D ∈ 𝓤[v] ∧ 𝓤[u] ≤ 𝓤[v] := by
  choose g hg hs ht using fun t : ↥(𝓤 X).sets ↦ comp_symm_mem_uniformity_sets t.property
  let V : ℕ → ↥(𝓤 X).sets := Nat.rec ⟨D, hd⟩ fun _ t ↦ ⟨g t, hg t⟩
  let B (n) := (V n).val
  have ha : Antitone B := antitone_nat_of_succ_le fun n _ h ↦
    ht (V n) ⟨_, h, refl_mem_uniformity (hg _)⟩
  let F := ⨅ i, 𝓟 (B i)
  have hb : F.HasAntitoneBasis B := HasAntitoneBasis.iInf_principal ha
  have hle : 𝓤 X ≤ F := le_iInf fun i ↦ le_principal_iff.mpr (V i).property
  have symm (R : SetRel X X) (hr : R ∈ F) : Prod.swap ⁻¹' R ∈ F := by
    obtain ⟨i, hi⟩ := hb.mem_iff.mp hr
    have := hs (V i)
    exact mem_of_superset (hb.mem (i+1)) fun _ h ↦ hi (ha (Nat.le_succ i) (SetRel.symm _ h))
  have comp (R : SetRel X X) (hr : R ∈ F) : ∃ t ∈ F, SetRel.comp t t ⊆ R := by
    obtain ⟨i, hi⟩ := hb.mem_iff.mp hr
    exact ⟨_, hb.mem (i+1), (ht (V i)).trans hi⟩
  let v := UniformSpace.Core.mk' F (fun _ h _ ↦ refl_mem_uniformity (hle h)) symm comp
  exact ⟨.ofCore v, hb.toHasBasis.isCountablyGenerated, hb.mem 0, hle⟩

private theorem cells_aux [(𝓤 X).IsCountablyGenerated] {D : SetRel X X} (hd : D ∈ 𝓤 X) :
    ∃ c : X → Set X, (∀ z, ∀ a ∈ c z, ∀ b ∈ c z, (a,b) ∈ D) ∧
      ∀ (x : X) (l : Ultrafilter X), (l : Filter X) ≤ 𝓝 x →
        ∃ C : Set X, x ∈ C ∧ ∀ᶠ z in (l : Filter X), c z = C := by
  classical
  have : PseudoMetrizableSpace X := UniformSpace.pseudoMetrizableSpace
  have : ParacompactSpace X := paracompactSpace_of_pseudoMetrizableSpace
  obtain ⟨E, he, ho, hs, ht⟩ := comp_open_symm_mem_uniformity_sets hd
  let U (x : X) := {y | (x,y) ∈ E}
  obtain ⟨ι, V, hv, hc, hl, hsub⟩ := ParacompactSpace.locallyFinite_refinement X U
    (fun _ ↦ ho.preimage (continuous_const.prodMk continuous_id))
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, refl_mem_uniformity he⟩)
  obtain ⟨K, hk, hcl, hkv⟩ := exists_iUnion_eq_closed_subset hv hl.point_finite hc
  choose i hi using fun z ↦ mem_iUnion.mp (hk.symm ▸ mem_univ z : z ∈ ⋃ i, K i)
  refine ⟨K ∘ i, fun z a ha b hb ↦ ?_, fun x l hx ↦ ?_⟩
  · obtain ⟨y, hy⟩ := hsub (i z)
    exact ht ⟨y, SetRel.symm _ (hy (hkv _ ha)), hy (hkv _ hb)⟩
  obtain ⟨W, hw, hf⟩ := hl x
  have hi' : ∀ᶠ z in (l : Filter X), ∃ j ∈ {j | (V j ∩ W).Nonempty}, i z = j :=
    (show ∀ᶠ z in (l : Filter X), z ∈ W from hx hw).mono fun z hz ↦
      ⟨i z, ⟨z, hkv _ (hi z), hz⟩, rfl⟩
  obtain ⟨j, -, hj⟩ := hf.frequently_exists.mp hi'.frequently
  have hj' := Ultrafilter.frequently_iff_eventually.mp hj
  refine ⟨K j, (hcl j).mem_of_tendsto (tendsto_id.mono_right hx) ?_, ?_⟩
  · exact hj'.mono fun z hz ↦ hz ▸ hi z
  exact hj'.mono fun z hz ↦ congrArg K hz

private theorem cells {D : SetRel X X} (hd : D ∈ 𝓤 X) :
    ∃ c : X → Set X, (∀ z, ∀ a ∈ c z, ∀ b ∈ c z, (a,b) ∈ D) ∧
      ∀ (x : X) (l : Ultrafilter X), (l : Filter X) ≤ 𝓝 x →
        ∃ C : Set X, x ∈ C ∧ ∀ᶠ z in (l : Filter X), c z = C := by
  obtain ⟨v, hv, hd', hle⟩ := smaller hd
  obtain ⟨c, hc, hl⟩ := @cells_aux X v hv D hd'
  refine ⟨c, hc, fun x l hx ↦ hl x l (hx.trans ?_)⟩
  rw [@nhds_eq_comap_uniformity X u x, @nhds_eq_comap_uniformity X v x]
  exact comap_mono hle

section

variable {ι : Type*} {A : Type*}

private def legal (F : ι → Set A) (n : ℕ) (h : Fin n → ι × A)
    (C : Set A) (a : ι × A) : Prop :=
  a.2 ∈ C ∧ a.2 ∈ F a.1 ∧ ∀ j : Fin n, j.val + 1 = n → (h j).1 ≠ a.1

private def run (f : (n : ℕ) → (Fin n → ι × A) → A → ι × A) (z : A) : ℕ → ι × A :=
  Nat.lt_wfRel.wf.fix (fun n (h : ∀ i < n, ι × A) ↦ f n (fun i ↦ h i i.isLt) z)

private theorem run_eq (f : (n : ℕ) → (Fin n → ι × A) → A → ι × A) (z : A) (n : ℕ) :
    run f z n = f n (past (run f z) n) z := WellFounded.fix_eq _ _ _

private theorem past_eq {s : A → ℕ → ι × A} {r : ℕ → ι × A} {l : Filter A}
    {n : ℕ} (h : ∀ i < n, ∀ᶠ z in l, s z i = r i) :
    ∀ᶠ z in l, past (s z) n = past r n := by
  have he := eventually_all.mpr (fun i : Fin n ↦ h i i.isLt)
  exact he.mono fun _ hz ↦ funext hz

private theorem stable (f : (n : ℕ) → (Fin n → ι × A) → A → ι × A) (l : Filter A)
    (hf : ∀ n h, ∃ a, ∀ᶠ z in l, f n h z = a) :
    ∃ r : ℕ → ι × A, ∀ n, ∀ᶠ z in l, run f z n = r n := by
  choose g hg using hf
  let r := run (fun n h _ ↦ g n h)
  by_cases h : Nonempty A
  · let x := Classical.arbitrary A
    refine ⟨r x, fun n ↦ ?_⟩
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      filter_upwards [past_eq ih, hg n (past (r x) n)] with z hz he
      rw [run_eq f, hz, he]
      exact (run_eq (fun n h _ ↦ g n h) x n).symm
  let a := g 0 Fin.elim0
  exact (h ⟨a.2⟩).elim

private def terminal (s : A → ℕ → ι × A) (good : A → ℕ → Prop) (i : ι) : Set A :=
  {z | ∃ m, (∀ j < m + 1, good z j) ∧ ¬ good z (m+1) ∧ (s z m).1 = i}

private theorem unique (s : A → ℕ → ι × A) (good : A → ℕ → Prop) :
    Pairwise fun i j ↦ Disjoint (terminal s good i) (terminal s good j) := by
  intro i j h
  refine disjoint_left.mpr ?_
  rintro z ⟨m, hm, hm', rfl⟩ ⟨n, hn, hn', rfl⟩
  rcases lt_trichotomy m n with hlt | he | hgt
  · exact hm' (hn _ (Nat.succ_lt_succ hlt))
  · exact h (he ▸ rfl)
  exact hn' (hm _ (Nat.succ_lt_succ hgt))

end

section

variable {ι : Type*} {A : Type*} [TopologicalSpace A]

private theorem expand [Nonempty ι] [Nonempty A] (F : ι → Set A)
    (c : (n : ℕ) → (Fin n → ι × A) → A → Set A)
    (hc : ∀ n h x (l : Ultrafilter A), (l : Filter A) ≤ 𝓝 x →
      ∃ C, x ∈ C ∧ ∀ᶠ z in (l : Filter A), c n h z = C)
    (stop : ∀ (x : A) (s : ℕ → ι × A) (C : ℕ → Set A),
      (∀ n, x ∈ C n) → (∀ n, ∃ z, c n (past s n) z = C n) →
      ¬∀ n, legal F n (past s n) (C n) (s n)) :
    ∃ U : ι → Set A, (∀ i, IsOpen (U i)) ∧ (∀ i, F i ⊆ U i) ∧
      Pairwise fun i j ↦ Disjoint (U i) (U j) := by
  classical
  choose! g hg using fun n h C (h' : ∃ a, legal F n h C a) ↦ h'
  let f (n : ℕ) (h : Fin n → ι × A) (z : A) := g n h (c n h z)
  let s := run f
  let good (z : A) (n : ℕ) := legal F n (past (s z) n) (c n (past (s z) n) z) (s z n)
  refine ⟨fun i ↦ interior (terminal s good i), fun _ ↦ isOpen_interior, ?_,
    fun _ _ h ↦ (unique s good h).mono interior_subset interior_subset⟩
  intro i x hx
  apply mem_interior_iff_mem_nhds.mpr
  apply mem_iff_ultrafilter.mpr
  intro l hl
  choose B hb he using fun n h ↦ hc n h x l hl
  obtain ⟨r, hr⟩ := stable f (l : Filter A) fun n h ↦
    ⟨g n h (B n h), (he n h).mono fun z hz ↦ congrArg (g n h) hz⟩
  let C (n) := B n (past r n)
  let P (n) := legal F n (past r n) (C n) (r n)
  have hr' (n) : ∀ᶠ z in (l : Filter A), past (s z) n = past r n ∧
      c n (past (s z) n) z = C n ∧ s z n = r n := by
    have hh : ∀ᶠ z in (l : Filter A), past (s z) n = past r n :=
      past_eq fun i _ ↦ hr i
    filter_upwards [hh, he n (past r n), hr n] with z hz hz' hz''
    exact ⟨hz, by rw [hz]; exact hz', hz''⟩
  have hP (n) : ∀ᶠ z in (l : Filter A), good z n ↔ P n := by
    filter_upwards [hr' n] with z hz
    unfold good P
    rw [hz.2.1, hz.1, hz.2.2]
  have hfail : ∃ n, ¬P n := not_forall.mp (stop x r C (fun _ ↦ hb _ _)
    (fun _ ↦ (he _ _).exists))
  have hfirst := Nat.find_spec hfail
  have hprev : ∃ j : Fin (Nat.find hfail), j.val + 1 = Nat.find hfail ∧
      (past r (Nat.find hfail) j).1 = i := by
    by_contra! hn
    let n := Nat.find hfail
    have hlegal : legal F n (past r n) (C n) (i,x) := ⟨hb _ _, hx, hn⟩
    obtain ⟨z, hz, hz', hz''⟩ := (hr' n).exists
    have hgr : r n = g n (past r n) (C n) := by
      rw [← hz'']
      change run f z n = _
      rw [run_eq]
      change g n (past (s z) n) (c n (past (s z) n) z) = _
      rw [hz', hz]
    apply hfirst
    change legal F n (past r n) (C n) (r n)
    rw [hgr]
    exact hg _ _ _ ⟨_, hlegal⟩
  obtain ⟨j, hj, hj'⟩ := hprev
  have hgood : ∀ᶠ z in (l : Filter A), ∀ m ∈ Iio (Nat.find hfail), good z m :=
    (eventually_all_finite (finite_Iio _)).mpr fun m hm ↦
      (hP m).mono fun _ he ↦ he.mpr (not_not.mp (Nat.find_min hfail hm))
  change ∀ᶠ z in (l : Filter A), z ∈ terminal s good i
  filter_upwards [hgood, hP (Nat.find hfail), hr j.val] with z hz hn hz'
  refine ⟨j.val, ?_, ?_, ?_⟩
  · rw [hj]
    exact hz
  · rw [hj]
    exact mt hn.mp hfirst
  change (run f z j.val).1 = i
  rw [hz']
  exact hj'

end

section

variable {A : Type*} [TopologicalSpace A]

/-- The proximal strategy prevents an infinite play alternating between
different members of a discrete family. -/
theorem collectionwise [h : ProximalSpace A] : CollectionwiseNormalSpace A := by
  classical
  obtain ⟨v, he, D, hd, hw⟩ := h.out
  subst_vars
  constructor
  intro S _ hS
  rcases isEmpty_or_nonempty A with ha | ha
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ x ↦ isEmptyElim x, fun _ _ _ ↦ disjoint_empty _⟩
  rcases isEmpty_or_nonempty S with hs | hs
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun s ↦ isEmptyElim s, fun _ _ _ ↦ disjoint_empty _⟩
  choose E hE hsym ht using fun n t ↦ comp_symm_mem_uniformity_sets (hd n t)
  let prev (n : ℕ) (t : Fin n → A) :=
    match n with
    | 0 => E 0 Fin.elim0
    | n + 1 => E n (t ∘ Fin.castSucc)
  have hprev (n : ℕ) (t : Fin n → A) : prev n t ∈ 𝓤 A := by
    cases n <;> exact hE _ _
  choose c hc hl using fun n t ↦ cells (inter_mem (hE n t) (hprev n t))
  refine expand (fun s : S ↦ s.val) (fun n t ↦ c n (Prod.snd ∘ t)) (fun _ _ ↦ hl _ _) ?_
  intro x s C hx hh hgood
  let y := Prod.snd ∘ s
  have hy (n) : (y n, x) ∈ E n (past y n) ∩ prev n (past y n) := by
    obtain ⟨z, hz⟩ := hh n
    exact hc _ _ z _ (hz.symm ▸ (hgood n).1) _ (hz.symm ▸ hx n)
  have step (n) : (y n, y (n+1)) ∈ D n (past y n) := by
    have := hsym n (past y n)
    exact ht n _ ⟨x, (hy n).1, SetRel.symm _ (hy (n+1)).2⟩
  obtain ⟨a, hy'⟩ := hw y step x fun n ↦ ht n _ ⟨x, (hy n).1, refl_mem_uniformity (hE _ _)⟩
  obtain ⟨U, hu, ha, hdis⟩ := hS a
  obtain ⟨n, hn⟩ := eventually_atTop.mp (hy' (hu.mem_nhds ha))
  exact (hgood (n+1)).2.2 (Fin.last n) rfl (hdis (s n).1 (s (n+1)).1
    ⟨y n, hn n le_rfl, (hgood n).2.1⟩ ⟨y (n+1), hn _ (Nat.le_succ n), (hgood (n+1)).2.1⟩)

/-- Apply the normality criterion to the product with the unit interval. -/
theorem countablyParacompact [h : ProximalSpace A] : CountablyParacompactSpace A := by
  have : ProximalSpace (A × unitInterval) := h.prod of_pseudometrizable
  have : CollectionwiseNormalSpace (A × unitInterval) := collectionwise
  exact countablyParacompactSpace_of_normalSpace_prod_unitInterval

end

end TopologyByExample.ProximalSpace

end
end _Consolidated_015
